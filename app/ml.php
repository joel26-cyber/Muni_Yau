<?php
function sigmoid(float $z): float {return 1/(1+exp(-max(-40,min(40,$z))));}
function features(): array {return ['elapsed','remaining','backlog','missing','observations','transfers'];}
function probability(array $model,array $row): float {
 $z=$model['w'][0]; foreach(features() as $i=>$key) $z+=$model['w'][$i+1]*(((float)$row[$key]-$model['mean'][$i])/$model['std'][$i]); return sigmoid($z);
}
function train(array $rows): array {
 if(count($rows)<40) throw new Exception('Se necesitan al menos 40 registros.');
 $cut=(int)(count($rows)*.8); $a=array_slice($rows,0,$cut);$b=array_slice($rows,$cut);
 foreach([$a,$b] as $set) if(count(array_unique(array_column($set,'label')))<2) throw new Exception('Ambos conjuntos deben contener las dos clases.');
 $m=['w'=>array_fill(0,7,0.0),'mean'=>[],'std'=>[]];
 foreach(features() as $key){$v=array_map('floatval',array_column($a,$key));$mean=array_sum($v)/count($v);$m['mean'][]=$mean;$m['std'][]=max(.00001,sqrt(array_sum(array_map(fn($x)=>($x-$mean)**2,$v))/count($v)));}
 $loss=[];for($epoch=0;$epoch<350;$epoch++){ $g=array_fill(0,7,0.0);$l=0;foreach($a as $r){$p=probability($m,$r);$y=(int)$r['label'];$e=$p-$y;$g[0]+=$e;foreach(features() as $i=>$key)$g[$i+1]+=$e*($r[$key]-$m['mean'][$i])/$m['std'][$i];$l-= $y*log(max(1e-9,$p))+(1-$y)*log(max(1e-9,1-$p));}foreach($g as $i=>$v)$m['w'][$i]-=.12*$v/count($a);if($epoch%25===0||$epoch===349)$loss[]=round($l/count($a),5);}
 $tp=$tn=$fp=$fn=0;foreach($b as $r){$pred=probability($m,$r)>=.5;$y=(int)$r['label'];if($pred&&$y)$tp++;elseif($pred)$fp++;elseif($y)$fn++;else $tn++;}
 $precision=$tp/max(1,$tp+$fp);$recall=$tp/max(1,$tp+$fn);return [$m,['accuracy'=>($tp+$tn)/count($b),'precision'=>$precision,'recall'=>$recall,'f1'=>2*$precision*$recall/max(1e-9,$precision+$recall),'tp'=>$tp,'tn'=>$tn,'fp'=>$fp,'fn'=>$fn,'train'=>count($a),'test'=>count($b),'loss'=>$loss,'sources'=>array_values(array_unique(array_column($rows,'source')))]];
}
function synthetic(int $n=1000): array {mt_srand(528);$rows=[];for($i=0;$i<$n;$i++){ $e=mt_rand(0,20);$r=mt_rand(-3,25);$b=mt_rand(1,65);$m=mt_rand(0,4);$o=mt_rand(0,5);$t=mt_rand(0,4);$p=sigmoid(-2.8+.09*$e-.17*$r+.045*$b+.5*$m+.27*$o+.22*$t);$rows[]=['elapsed'=>$e,'remaining'=>$r,'backlog'=>$b,'missing'=>$m,'observations'=>$o,'transfers'=>$t,'label'=>mt_rand()/mt_getrandmax()<$p?1:0,'source'=>'sintetico'];}return $rows;}
function resumeFeatures(array $r): array {
 $exp=min(1.0,max(0,(int)($r['experience']??0))/7);
 $edTxt=mb_strtolower((string)($r['education']??''),'UTF-8');
 $edu=preg_match('/maestr|posgrad|doctor/u',$edTxt)?1.0:(preg_match('/titul|ingenier|licenciad|bachiller|universit|abogad|contador|arquitect/u',$edTxt)?0.85:(preg_match('/técnic|tecnic|senati|instituto|egresad/u',$edTxt)?0.60:(preg_match('/secundaria|b[aá]sic|estudiante|curso/u',$edTxt)?0.22:($edTxt!==''?0.35:0.0))));
 $skillsList=array_values(array_filter(array_map('trim',preg_split('/[,;\n]+/',(string)($r['skills']??''))),fn($s)=>mb_strlen($s,'UTF-8')>2&&stripos($s,'sin habilidades')===false));
 $skills=min(1.0,count($skillsList)/7);
 $softSrc=mb_strtolower(($r['skills']??'').' '.($r['extracted_text']??''),'UTF-8');
 preg_match_all('/trabajo en equipo|lideraz|comunicaci|resoluci[oó]n|empat[ií]|proactiv|[eé]tica|responsabil|adaptabil|organizaci[oó]n|negociaci[oó]n|gesti[oó]n del tiempo|orientaci[oó]n al|servicio al|trato al|tolerancia|pensamiento cr[ií]tico|creatividad|iniciativa|colaboraci[oó]n|asertiv|puntualidad|vocaci[oó]n de servicio/u',$softSrc,$sm);
 $soft=min(1.0,count(array_unique($sm[0]??[]))/4);
 $posWords=array_values(array_filter(preg_split('/[^\p{L}\p{N}]+/u',mb_strtolower((string)($r['position']??''),'UTF-8')),fn($w)=>mb_strlen($w,'UTF-8')>=4&&!in_array($w,['para','municipal','municipalidad','area','puesto'],true)));
 $profile=mb_strtolower(($r['education']??'').' '.($r['skills']??''),'UTF-8');
 $hits=0;foreach($posWords as $w){$stem=mb_substr($w,0,min(6,mb_strlen($w,'UTF-8')),'UTF-8');if(mb_strpos($profile,$stem,0,'UTF-8')!==false)$hits++;}
 $domain=preg_match_all('/gesti[oó]n|administr|sistemas|datos|excel|sql|python|php|tr[aá]mit|p[uú]blic|atenci[oó]n|contab|derech|archivo|ofim[aá]t|machine|autocad|civil|presupuest|siaf|siga|tribut|auditor|planific|arquitect/u',$profile);
 $match=min(1.0,($posWords?$hits/count($posWords)*0.60:0.15)+min(0.65,$domain*0.16));
 return [$exp,$edu,$skills,$soft,$match];
}
function scoreResume(array $r,?array $learned=null): array {
 [$exp,$edu,$skills,$soft,$match]=resumeFeatures($r);
 $useLearned=$learned&&isset($learned['w'])&&count($learned['w'])===6;
 $w=$useLearned?$learned['w']:[-4.10,2.35,1.85,1.05,0.95,1.95];
 $p=sigmoid($w[0]+$w[1]*$exp+$w[2]*$edu+$w[3]*$skills+$w[4]*$soft+$w[5]*$match);
 $level=$p>=0.72?'Alta':($p>=0.45?'Media':'Baja');
 $cls=$p>=0.72?'bajo':($p>=0.45?'medio':'alto');
 return ['score'=>$p,'pct'=>(int)round($p*100),'level'=>$level,'class'=>$cls,'exp'=>(int)round($exp*100),'edu'=>(int)round($edu*100),'skills'=>(int)round($skills*100),'soft'=>(int)round($soft*100),'match'=>(int)round($match*100),'learned'=>$useLearned];
}
function trainResumeModel(array $resumes): ?array {
 $samples=[];
 foreach($resumes as $r){
  $st=$r['status']??'';
  if($st==='Apto'||$st==='No apto')$samples[]=[resumeFeatures($r),$st==='Apto'?1:0];
 }
 if(count($samples)<2)return null;
 $priors=[
  [[0.85,0.85,0.9,0.85,0.9],1],[[0.75,0.8,0.8,0.75,0.8],1],
  [[0.1,0.25,0.3,0.2,0.15],0],[[0.0,0.3,0.2,0.1,0.1],0],
 ];
 $w=[-4.10,2.35,1.85,1.05,0.95,1.95];
 $all=array_merge($priors,$samples,$samples);
 for($ep=0;$ep<200;$ep++){
  $g=[0.0,0.0,0.0,0.0,0.0,0.0];
  foreach($all as [$x,$y]){
   $p=sigmoid($w[0]+$w[1]*$x[0]+$w[2]*$x[1]+$w[3]*$x[2]+$w[4]*$x[3]+$w[5]*$x[4]);
   $e=$p-$y;
   $g[0]+=$e;for($i=0;$i<5;$i++)$g[$i+1]+=$e*$x[$i];
  }
  for($i=0;$i<6;$i++)$w[$i]-=0.15*$g[$i]/count($all);
 }
 $ok=0;foreach($samples as [$x,$y]){$p=sigmoid($w[0]+$w[1]*$x[0]+$w[2]*$x[1]+$w[3]*$x[2]+$w[4]*$x[3]+$w[5]*$x[4]);if(($p>=0.5?1:0)===$y)$ok++;}
 return ['w'=>array_map(fn($v)=>round($v,4),$w),'samples'=>count($samples),'accuracy'=>round($ok/count($samples)*100,1),'updated'=>date('Y-m-d H:i')];
}
