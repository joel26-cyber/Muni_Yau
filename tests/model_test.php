<?php
require __DIR__.'/../app/ml.php';
[$model,$m]=train(synthetic());
$low=probability($model,['elapsed'=>1,'remaining'=>20,'backlog'=>2,'missing'=>0,'observations'=>0,'transfers'=>0]);
$high=probability($model,['elapsed'=>19,'remaining'=>0,'backlog'=>60,'missing'=>4,'observations'=>4,'transfers'=>3]);
if($high<=$low||$m['train']!==800||$m['test']!==200||$m['tp']+$m['tn']+$m['fp']+$m['fn']!==200||end($m['loss'])>=$m['loss'][0])throw new RuntimeException('Prueba fallida');
echo json_encode(['metrics'=>$m,'low'=>$low,'high'=>$high],JSON_PRETTY_PRINT).PHP_EOL;
