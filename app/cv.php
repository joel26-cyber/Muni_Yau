<?php
declare(strict_types=1);

function pdfDecodeString(string $s): string {
    $out = '';
    $len = strlen($s);
    for ($i = 0; $i < $len; $i++) {
        if ($s[$i] === '\\' && $i + 1 < $len) {
            $next = $s[++$i];
            if ($next === 'n') $out .= "\n";
            elseif ($next === 'r') $out .= "\r";
            elseif ($next === 't') $out .= "\t";
            elseif ($next === 'b') $out .= "\x08";
            elseif ($next === 'f') $out .= "\f";
            elseif ($next === '(' || $next === ')' || $next === '\\') $out .= $next;
            elseif ($next >= '0' && $next <= '7') {
                $oct = $next;
                if ($i + 1 < $len && $s[$i + 1] >= '0' && $s[$i + 1] <= '7') $oct .= $s[++$i];
                if ($i + 1 < $len && $s[$i + 1] >= '0' && $s[$i + 1] <= '7') $oct .= $s[++$i];
                $out .= chr(octdec($oct) & 0xFF);
            } elseif ($next === "\r" || $next === "\n") {
                if ($next === "\r" && $i + 1 < $len && $s[$i + 1] === "\n") $i++;
            } else {
                $out .= $next;
            }
        } else {
            $out .= $s[$i];
        }
    }
    if (!mb_check_encoding($out, 'UTF-8')) {
        $out = @mb_convert_encoding($out, 'UTF-8', 'Windows-1252') ?: $out;
    }
    return $out;
}

function pdfHexToUtf8(string $hex, array $cmap = []): string {
    $hex = strtoupper(preg_replace('/\s+/', '', $hex));
    if ($hex === '') return '';
    if (strlen($hex) % 2 === 1) $hex .= '0';

    if ($cmap) {
        $step = isset($cmap['_len']) ? (int)$cmap['_len'] : 4;
        if ($step > 0 && strlen($hex) % $step === 0) {
            $out = '';
            $matched = 0;
            for ($i = 0; $i < strlen($hex); $i += $step) {
                $code = substr($hex, $i, $step);
                if (isset($cmap[$code])) {
                    $out .= $cmap[$code];
                    $matched++;
                }
            }
            if ($matched > 0) return $out;
        }
    }

    $bin = @hex2bin($hex);
    if ($bin === false) return '';
    if (str_starts_with($bin, "\xFE\xFF")) {
        return @mb_convert_encoding(substr($bin, 2), 'UTF-8', 'UTF-16BE') ?: '';
    }
    if (strlen($bin) >= 2 && strlen($bin) % 2 === 0 && substr_count($bin, "\x00") >= strlen($bin) / 4) {
        return @mb_convert_encoding($bin, 'UTF-8', 'UTF-16BE') ?: '';
    }
    return mb_check_encoding($bin, 'UTF-8') ? $bin : (@mb_convert_encoding($bin, 'UTF-8', 'Windows-1252') ?: $bin);
}

function pdfParseCmap(string $stream): array {
    $map = [];
    $codeLen = 4;
    if (preg_match_all('/beginbfchar(.*?)endbfchar/s', $stream, $blocks)) {
        foreach ($blocks[1] as $blk) {
            if (preg_match_all('/<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>/', $blk, $pairs, PREG_SET_ORDER)) {
                foreach ($pairs as $p) {
                    $src = strtoupper($p[1]);
                    $codeLen = strlen($src);
                    $bin = @hex2bin(strlen($p[2]) % 2 ? $p[2] . '0' : $p[2]);
                    if ($bin !== false) {
                        $map[$src] = @mb_convert_encoding($bin, 'UTF-8', 'UTF-16BE') ?: '';
                    }
                }
            }
        }
    }
    if (preg_match_all('/beginbfrange(.*?)endbfrange/s', $stream, $blocks)) {
        foreach ($blocks[1] as $blk) {
            if (preg_match_all('/<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>/', $blk, $ranges, PREG_SET_ORDER)) {
                foreach ($ranges as $r) {
                    $start = hexdec($r[1]);
                    $end = min($start + 512, hexdec($r[2]));
                    $dst = hexdec($r[3]);
                    $codeLen = strlen($r[1]);
                    $dstLen = max(4, strlen($r[3]));
                    for ($c = $start; $c <= $end; $c++) {
                        $src = strtoupper(str_pad(dechex($c), $codeLen, '0', STR_PAD_LEFT));
                        $dHex = str_pad(dechex($dst + ($c - $start)), $dstLen, '0', STR_PAD_LEFT);
                        $bin = @hex2bin(strlen($dHex) % 2 ? '0' . $dHex : $dHex);
                        if ($bin !== false) {
                            $map[$src] = @mb_convert_encoding($bin, 'UTF-8', 'UTF-16BE') ?: '';
                        }
                    }
                }
            }
        }
    }
    if ($map) $map['_len'] = $codeLen;
    return $map;
}

function pdfAscii85Decode(string $in): string {
    $in = preg_replace('/\s+/', '', $in);
    $end = strpos($in, '~>');
    if ($end !== false) $in = substr($in, 0, $end);
    $out = '';
    $len = strlen($in);
    $i = 0;
    while ($i < $len) {
        if ($in[$i] === 'z') {
            $out .= "\0\0\0\0";
            $i++;
            continue;
        }
        $chunk = '';
        while ($i < $len && strlen($chunk) < 5) {
            $c = ord($in[$i++]);
            if ($c >= 33 && $c <= 117) $chunk .= chr($c);
        }
        $n = strlen($chunk);
        if ($n === 0) break;
        if ($n < 5) $chunk = str_pad($chunk, 5, 'u');
        $val = 0;
        for ($k = 0; $k < 5; $k++) $val = $val * 85 + (ord($chunk[$k]) - 33);
        $bytes = pack('N', $val);
        $out .= $n < 5 ? substr($bytes, 0, $n - 1) : $bytes;
    }
    return $out;
}

function extractPdfText(string $filePath): string {
    $data = @file_get_contents($filePath);
    if ($data === false) return '';

    $streams = [];
    $pos = 0;
    while (($s = strpos($data, 'stream', $pos)) !== false) {
        $e = strpos($data, 'endstream', $s + 6);
        if ($e === false) break;
        $hdr = substr($data, max(0, $s - 250), 250);
        $raw = substr($data, $s + 6, $e - ($s + 6));
        if (str_starts_with($raw, "\r\n")) $raw = substr($raw, 2);
        elseif (str_starts_with($raw, "\n") || str_starts_with($raw, "\r")) $raw = substr($raw, 1);
        $raw = rtrim($raw, "\r\n");

        if (stripos($hdr, '/ASCII85Decode') !== false) {
            $raw = pdfAscii85Decode($raw);
        } elseif (stripos($hdr, '/ASCIIHexDecode') !== false) {
            $hex = preg_replace('/[^0-9A-Fa-f]/', '', $raw);
            if (strlen($hex) % 2 === 1) $hex .= '0';
            $raw = @hex2bin($hex) ?: $raw;
        }

        $dec = @gzuncompress($raw);
        if ($dec === false) $dec = @gzinflate($raw);
        if ($dec === false) $dec = $raw;
        $streams[] = $dec;
        $pos = $e + 9;
    }

    // Collect ToUnicode CMaps first
    $cmap = [];
    foreach ($streams as $st) {
        if (str_contains($st, 'beginbfchar') || str_contains($st, 'beginbfrange')) {
            $cmap = array_merge($cmap, pdfParseCmap($st));
        }
    }

    $lines = [];
    foreach ($streams as $st) {
        if (!str_contains($st, 'BT') || !str_contains($st, 'ET')) continue;
        if (preg_match_all('/BT(.*?)ET/s', $st, $btBlocks)) {
            foreach ($btBlocks[1] as $blk) {
                $chunk = '';
                // Match string/hex tokens and positioning/newline operators in order
                $pattern = '/\(((?:[^()\\\\]|\\\\.)*)\)\s*(?:Tj|\'|")|<([0-9A-Fa-f\s]+)>\s*Tj|\[(.*?)\]\s*TJ|(T\*|-?\d+(?:\.\d+)?\s+-?\d+(?:\.\d+)?\s+T[dD])/s';
                if (preg_match_all($pattern, $blk, $matches, PREG_SET_ORDER)) {
                    foreach ($matches as $m) {
                        if ($m[1] !== '') {
                            $chunk .= pdfDecodeString($m[1]);
                        } elseif (isset($m[2]) && $m[2] !== '') {
                            $chunk .= pdfHexToUtf8($m[2], $cmap);
                        } elseif (isset($m[3]) && $m[3] !== '') {
                            if (preg_match_all('/\(((?:[^()\\\\]|\\\\.)*)\)|<([0-9A-Fa-f\s]+)>|(-?\d+(?:\.\d+)?)/s', $m[3], $arrM, PREG_SET_ORDER)) {
                                foreach ($arrM as $am) {
                                    if ($am[1] !== '') $chunk .= pdfDecodeString($am[1]);
                                    elseif (isset($am[2]) && $am[2] !== '') $chunk .= pdfHexToUtf8($am[2], $cmap);
                                    elseif (isset($am[3]) && (float)$am[3] <= -180) $chunk .= ' ';
                                }
                            }
                        } elseif (isset($m[4]) && $m[4] !== '') {
                            $chunk .= "\n";
                        }
                    }
                }
                $chunk = trim($chunk);
                if ($chunk !== '') $lines[] = $chunk;
            }
        }
    }

    $text = implode("\n", $lines);
    $text = preg_replace('/[ \t]+/', ' ', $text);
    $text = preg_replace('/\n{3,}/', "\n\n", $text);
    return trim($text);
}

function parseCvText(string $text, string $fallbackFilename = ''): array {
    $norm = str_replace(["\r\n", "\r"], "\n", trim($text));
    $lines = array_values(array_filter(array_map('trim', explode("\n", $norm)), fn($l) => $l !== ''));

    $grab = function (array $labels) use ($norm): string {
        $al = implode('|', array_map(fn($l) => preg_quote($l, '/'), $labels));
        if (preg_match('/(?:^|\n)\s*(?:' . $al . ')\s*[:\-]\s*(.+)/iu', $norm, $m)) {
            return trim($m[1]);
        }
        return '';
    };

    $name = $grab(['Nombre completo', 'Apellidos y nombres', 'Nombres y apellidos', 'Nombre', 'Postulante', 'Candidato']);
    if ($name === '' && $lines) {
        foreach (array_slice($lines, 0, 5) as $l) {
            if (!preg_match('/curr[ií]cul|hoja de vida|municipalidad|@|http|\d{5,}/iu', $l) && mb_strlen($l, 'UTF-8') >= 5 && mb_strlen($l, 'UTF-8') <= 80) {
                $name = $l;
                break;
            }
        }
    }
    if ($name === '' && $fallbackFilename !== '') {
        $name = ucwords(str_replace(['_', '-'], ' ', pathinfo($fallbackFilename, PATHINFO_FILENAME)));
    }

    $position = $grab(['Puesto al que postula', 'Puesto solicitado', 'Puesto', 'Cargo', 'Perfil profesional', 'Objetivo']);
    if ($position === '') {
        if (preg_match('/(Analista de Sistemas|Asistente Administrativo|Especialista en Gesti[oó]n Documental|T[eé]cnico de Atenci[oó]n Ciudadana|Desarrollador|Contador|Abogado|Secretaria|Ingeniero[^\n,.;]{0,30})/iu', $norm, $m)) {
            $position = trim($m[1]);
        } else {
            $position = 'Postulante municipal';
        }
    }

    $education = $grab(['Formación académica', 'Formacion academica', 'Formación', 'Formacion', 'Educación', 'Educacion', 'Estudios', 'Grado académico', 'Título', 'Titulo']);
    if ($education === '') {
        if (preg_match('/((?:Maestr[ií]a|Posgrado|Doctorado|Ingenier[oía]|Licenciad[oa]|Bachiller|Titulad[oa]|T[eé]cnico|Egresad[oa]|Secundaria)[^\n]{0,80})/iu', $norm, $m)) {
            $education = trim($m[1]);
        } else {
            $education = 'No especificada en PDF';
        }
    }

    $exp = 0;
    $expRaw = $grab(['Años de experiencia', 'Anos de experiencia', 'Experiencia laboral', 'Experiencia']);
    if ($expRaw !== '' && preg_match('/(\d{1,2})/', $expRaw, $m)) {
        $exp = min(50, (int)$m[1]);
    } elseif (preg_match('/(\d{1,2})\s*\+?\s*a[ñn]os?\s+de\s+experiencia/iu', $norm, $m)) {
        $exp = min(50, (int)$m[1]);
    } elseif (preg_match('/experiencia[^\n\d]{0,25}(\d{1,2})\s*a[ñn]os?/iu', $norm, $m)) {
        $exp = min(50, (int)$m[1]);
    }

    $skills = $grab(['Habilidades técnicas', 'Habilidades tecnicas', 'Habilidades', 'Competencias', 'Conocimientos', 'Skills']);
    $softLabel = $grab(['Habilidades blandas', 'Competencias blandas', 'Soft skills']);
    if ($softLabel !== '') {
        $skills = $skills !== '' ? ($skills . ', ' . $softLabel) : $softLabel;
    }
    if ($skills === '') {
        $dict = ['PHP', 'Python', 'SQL', 'MySQL', 'Excel', 'Ofimática', 'Gestión documental', 'Atención al ciudadano', 'Machine Learning', 'JavaScript', 'HTML', 'CSS', 'Redacción', 'Archivo', 'Administración pública', 'Trámite documentario', 'Contabilidad', 'Derecho administrativo', 'Sistemas', 'Power BI', 'Trabajo en equipo', 'Liderazgo', 'Comunicación efectiva', 'Comunicación', 'Resolución de problemas', 'Empatía', 'Ética', 'Responsabilidad', 'Proactividad', 'Adaptabilidad', 'Organización', 'Orientación al ciudadano', 'Negociación', 'Gestión del tiempo', 'Vocación de servicio', 'Pensamiento crítico'];
        $found = [];
        foreach ($dict as $kw) {
            if (mb_stripos($norm, $kw, 0, 'UTF-8') !== false) $found[] = $kw;
        }
        $skills = $found ? implode(', ', $found) : 'Sin habilidades detectadas';
    }

    return [
        'name' => mb_substr($name ?: 'Postulante sin nombre', 0, 120, 'UTF-8'),
        'position' => mb_substr($position, 0, 120, 'UTF-8'),
        'education' => mb_substr($education, 0, 200, 'UTF-8'),
        'experience' => $exp,
        'skills' => mb_substr($skills, 0, 500, 'UTF-8'),
        'extracted_text' => mb_substr($norm, 0, 8000, 'UTF-8'),
    ];
}
