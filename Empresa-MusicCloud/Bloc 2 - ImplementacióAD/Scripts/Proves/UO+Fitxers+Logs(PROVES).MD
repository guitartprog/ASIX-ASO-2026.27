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

## 2. Modificació dels paràmetres de les funcions

Cuan vaig parlar amb en miquel me va demanar de canviar la manera de declarar els paràmetres de les funcions.

Inicialment, s'utilitzava aquesta estructura:

```powershell
function registrar_log($nivell, $missatge)
```

S'ha substituït per l'estructura `param()`:

```powershell
function registrar_log {
    param(
        $nivell,
        $missatge
    )
}
```

Aquest canvi s'ha aplicat a totes les funcions que reben paràmetres.


## 3. Modificació del registre de missatges

S'ha revisat la funció `registrar_log` seguint les indicacions den miquel per utilitzar els comandaments propis de PowerShell per mostrar els diferents nivells de missatges:

- `Write-Information` per als missatges INFO.
- `Write-Warning` per als missatges WARN.
- `Write-Error` per als missatges ERR.

S'ha mantingut també l'escriptura dels missatges als fitxers de logs corresponents.


## 4. Prova de creació dels fitxers de logs

S'ha executat el script per comprovar que es crea correctament la carpeta dels logs i els tres fitxers:

- `crear_ou.log`
- `crear_ou.warn`
- `crear_ou.err`

## 5. Prova amb un fitxer CSV inexistent

S'ha indicat una ruta d'un fitxer CSV que no existeix per comprovar el funcionament de `comprovar_fitxer`.

Resultat: registrar un error i aturar l'execució del script.