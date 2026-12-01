Proves del script de creació d'OU

## 1. Modificació del script per utilitzar funcions

Seguint les indicacions del professor, s'ha modificat el script inicial per separar les diferents tasques en funcions independents.

S'han creat les següents funcions:

- `inicialitzar_logs`: crea la carpeta i els fitxers dels logs.
- `registrar_log`: registra els missatges d'informació, advertència i error.
- `comprovar_fitxer`: comprova si existeix el fitxer CSV.
- `comprovar_ruta`: comprova si existeix la ruta de l'OU a Active Directory.
- `comprovar_ou`: comprova si l'OU ja existeix.
- `crear_ou`: crea una nova unitat organitzativa.
- `processar_csv`: recorre les files del CSV i gestiona la creació de les OU.
- `executar_script`: coordina l'execució de totes les funcions.