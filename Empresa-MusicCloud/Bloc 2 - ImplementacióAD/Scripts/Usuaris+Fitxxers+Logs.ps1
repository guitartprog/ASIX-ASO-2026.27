param(
    [string]$fitxer = "Dades\usuaris_a_crear.csv"
)

Import-Module ActiveDirectory

$ruta_usuaris = "CN=Users,DC=musiccloud,DC=local"
$logs = "Logs\usuaris"

function inicializar_logs {
    
}


function comprovar_fitxer{
    if (-not (Test-Path $fitxer -PathType Leaf)) {
        return $false
    }

    return $true
}

function comprovar_ruta{
    param(
        $ruta
    )

    try {
        Get-ADObject -Identity $ruta -ErrorAction Stop | Out-Null
        return $ruta
    }
    catch {
        return $ruta_usuaris
    }
}


function comprovar_usuari {
    param(
        $nom
    )

    if (Get-ADUser -Filter "Name -eq '$nom'" -ErrorAction SilentlyContinue) {
        return $true
    }

    return $false
}

function crear_usuari {
    param(
        $nom,
        $ruta
    )

    New-ADUser -Name $nom -Path $ruta
}


function processar_csv {
    foreach ($fila in (Import-Csv $fitxer)) {
        $nom = $fila.NOM
        $ruta = $fila.RUTA

        $ruta = comprovar_ruta $ruta


        if (-not (comprovar_usuari $nom)) {
            crear_usuari $nom $ruta
        }

    }
}

function executar_script {

    if (-not (comprovar_fitxer)) {
        return
    }

    processar_csv
}

executar_script