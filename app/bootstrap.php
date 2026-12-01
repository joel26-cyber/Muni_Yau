<?php
session_start();$cfg=require __DIR__.'/../config.php';
function connect(bool $db=true): PDO {global $cfg;return new PDO('mysql:host='.$cfg['host'].';port='.$cfg['port'].($db?';dbname='.$cfg['db']:'').';charset=utf8mb4',$cfg['user'],$cfg['pass'],[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,PDO::ATTR_EMULATE_PREPARES=>false]);}
function h($s):string{return htmlspecialchars((string)$s,ENT_QUOTES,'UTF-8');}
function q($sql,$args=[]){global $pdo;$s=$pdo->prepare($sql);$s->execute($args);return $s;}
function csrf(){return $_SESSION['csrf']??=bin2hex(random_bytes(32));}
function token(){return '<input type="hidden" name="csrf" value="'.h(csrf()).'">';}
function check(){if(!hash_equals(csrf(),$_POST['csrf']??''))throw new Exception('Solicitud inválida.');}
function go($p='dashboard'){header('Location: index.php?p='.$p);exit;}
function staff(){return in_array($_SESSION['user']['role']??'', ['admin','worker']);}
function admin(){return ($_SESSION['user']['role']??'')==='admin';}
function requireStaff(){if(!staff())throw new Exception('Acceso no autorizado.');}
function requireAdmin(){if(!admin())throw new Exception('Acceso no autorizado.');}
function getcase($id){$c=q('SELECT * FROM cases WHERE id=?',[$id])->fetch();if(!$c||(!staff()&&$c['user_id']!=$_SESSION['user']['id']))throw new Exception('Expediente no disponible.');return $c;}
function notify($c,$msg){q('INSERT INTO notifications(user_id,case_id,message) VALUES(?,?,?)',[$c['user_id'],$c['id'],$msg]);}
function casecode($id){return 'EXP-'.str_pad((string)$id,5,'0',STR_PAD_LEFT);}
function risk($p){return $p>=.7?'Alto':($p>=.4?'Medio':'Bajo');}
function inputs($c){return ['elapsed'=>max(0,(strtotime(date('Y-m-d'))-strtotime(substr($c['created'],0,10)))/86400),'remaining'=>(strtotime($c['deadline'])-strtotime(date('Y-m-d')))/86400,'backlog'=>q("SELECT COUNT(*) FROM cases WHERE area=? AND resolved IS NULL",[$c['area']])->fetchColumn(),'missing'=>$c['missing'],'observations'=>$c['observations'],'transfers'=>$c['transfers']];}
function predictcase($c){$model=q('SELECT * FROM models ORDER BY id DESC LIMIT 1')->fetch();if(!$model||$c['resolved'])return null;$p=probability(json_decode($model['params'],true),inputs($c));q('INSERT INTO predictions(case_id,model_id,probability) VALUES(?,?,?)',[$c['id'],$model['id'],$p]);return $p;}
function setting(string $k,string $default='0'):string{try{$v=q('SELECT v FROM settings WHERE k=?',[$k])->fetchColumn();return $v===false?$default:(string)$v;}catch(Throwable $e){return $default;}}
function setsetting(string $k,string $v):void{q('CREATE TABLE IF NOT EXISTS settings(k VARCHAR(50) PRIMARY KEY,v TEXT NOT NULL)');try{q('ALTER TABLE settings MODIFY v TEXT NOT NULL');}catch(Throwable $e){}q('INSERT INTO settings(k,v) VALUES(?,?) ON DUPLICATE KEY UPDATE v=VALUES(v)',[$k,$v]);}
function ensureResumeCols():void{static $done=false;if($done)return;$done=true;try{if(!q("SHOW COLUMNS FROM resumes LIKE 'file_path'")->fetch())q('ALTER TABLE resumes ADD COLUMN file_path VARCHAR(100) NULL, ADD COLUMN file_name VARCHAR(255) NULL, ADD COLUMN extracted_text TEXT NULL');}catch(Throwable $e){}}
function ensureDocBlob():void{static $done=false;if($done)return;$done=true;try{if(!q("SHOW COLUMNS FROM documents LIKE 'content'")->fetch())q('ALTER TABLE documents ADD COLUMN content LONGBLOB NULL');}catch(Throwable $e){}}
function cvFilename(string $name,string $dir):string{$clean=strtr($name,['á'=>'a','é'=>'e','í'=>'i','ó'=>'o','ú'=>'u','ü'=>'u','ñ'=>'n','Á'=>'A','É'=>'E','Í'=>'I','Ó'=>'O','Ú'=>'U','Ü'=>'U','Ñ'=>'N']);$clean=trim(preg_replace('/[^A-Za-z0-9]+/','_',$clean),'_');if($clean==='')$clean='Postulante';$base='CV_'.substr($clean,0,60);$file=$base.'.pdf';$n=2;while(is_file($dir.'/'.$file)){$file=$base.'_'.$n.'.pdf';$n++;}return $file;}
