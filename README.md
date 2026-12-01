# Muni Yau — SENATI
**Gestión municipal inteligente.** Sistema automatizado de gestión documental con Machine Learning para la Municipalidad Provincial de Yau (caso del curso Taller de Desarrollo de Aplicaciones con Machine Learning, PIAD-528).

## Resumen
Digitaliza expedientes, centraliza PDFs, registra cambios de estado, notifica al ciudadano y estima el riesgo de exceder el plazo mediante regresión logística entrenada en PHP. Incluye revisión humana de currículos, encuestas y reportes. La predicción es una ayuda, no una decisión administrativa.

## Instalación local en Windows (XAMPP)
1. Colocar la carpeta `Muni_Yau` en `C:\xampp\htdocs\`.
2. Iniciar Apache y MySQL desde XAMPP. Se requiere PHP 8 y las extensiones pdo_mysql y fileinfo. Apache debe permitir .htaccess (AllowOverride All) y mod_authz_core; comprobar que http://localhost/Muni_Yau/storage/ y /database/database.sql devuelvan 403. No usar el servidor integrado de PHP para servir este proyecto.
3. Si MySQL usa una contraseña o puerto distinto, editar `config.php` (por defecto base de datos `muni_yau`, usuario `root` sin contraseña, puerto 3306, solo para desarrollo local).
4. Abrir http://localhost/Muni_Yau/install.php y pulsar Crear base de datos y usuarios. Alternativamente importar `database/database.sql` en phpMyAdmin y después ejecutar el instalador para crear usuarios. El instalador no elimina expedientes existentes.
5. Eliminar `install.php` después de instalar. Abrir http://localhost/Muni_Yau/.

## Cuentas de prueba
| Rol | Correo | Contraseña |
|---|---|---|
| Administrador | admin@muniyau.pe | AdminDemo2026! |
| Trabajador | trabajador@muniyau.pe | Trabajador2026! |
| Ciudadano | ciudadano@muniyau.pe | Ciudadano2026! |

## Demostración recomendada
1. Iniciar como administrador, ir a Inteligencia artificial, generar 1000 registros sintéticos y entrenar. Revisar exactitud, precisión, sensibilidad, F1, matriz de confusión y curva de pérdida.
2. Entrar como ciudadano, registrar un trámite, abrir el expediente y adjuntar un PDF de hasta 5 MB. Se genera un código, historial y notificación.
3. Entrar como trabajador y abrir el expediente. Revisar predicción, actualizar documentos faltantes, estado, área y observación. Se recalcula el riesgo si sigue abierto. Pulsar Calcular riesgo para actualizarlo manualmente.
4. Entrar como ciudadano, revisar notificaciones (contador actualizado cada 10 segundos), historial y documentos. Tras cerrar el expediente, calificar atención.
5. Entrar como administrador, revisar reportes y exportar CSV. En Currículos se puede registrar información profesional y guardar revisión humana.

## Machine Learning
Variables: días transcurridos, días restantes, carga pendiente del área, documentos faltantes, observaciones y derivaciones. Etiqueta 1 = atendido fuera de plazo; 0 = atendido dentro. Se normaliza con estadísticas del entrenamiento, se optimizan pesos mediante descenso de gradiente durante 350 iteraciones y se evalúa en el último 20% del dataset. Las versiones y predicciones se guardan en MySQL. Umbrales demostrativos: bajo <40%, medio 40–69.99%, alto >=70%. Los CSV deben tener cabecera `elapsed,remaining,backlog,missing,observations,transfers,label`, estar ordenados cronológicamente y contener variables observadas antes de la resolución. Importar o generar reemplaza el dataset, no los modelos guardados. Entrenar activa una nueva versión.

## Alcance y limitaciones
No se dispone de datos municipales reales; los datos de entrenamiento sintéticos no acreditan eficacia institucional. Los expedientes empiezan vacíos. Los plazos son demostrativos (15 días calendario), no plazos legales. El currículo se registra como ficha estructurada con revisión humana; no incluye extracción de PDF ni selección automatizada. Las alertas son internas, no SMS ni correo; el riesgo se muestra a personal autorizado y se recalcula al registrar/actualizar o manualmente. Trabajadores comparten acceso a expedientes y no hay asignación individual de permisos por área. No incluye recuperación de contraseña, administración de usuarios desde interfaz ni tareas programadas. Es un prototipo local, no un producto listo para producción: antes de desplegar, implementar HTTPS, roles más granulares, credenciales no predeterminadas, almacenamiento privado fuera de la raíz web, auditoría ampliada, copias de seguridad y revisión de normativa aplicable. Las carpetas protegidas por .htaccess requieren Apache correctamente configurado.

## Verificación
Ejecutar `php tests/model_test.php` desde la carpeta del proyecto. Se incluye salida real en `tests/model_results.json`. Se comprobaron sintaxis PHP y JavaScript, y entrenamiento/inferencia sin base de datos. No se pudo ejecutar MySQL ni verificar el flujo web de extremo a extremo en el entorno de generación. Probar en XAMPP antes de presentar evidencias.
