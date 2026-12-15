param(
    [string]$fitxer = "Dades\usuaris_a_crear.csv"
)

Import-Module ActiveDirectory

$ruta_usuaris = "CN=Users,DC=musiccloud,DC=local"
$logs = "Logs\usuaris"

function comprovar_usuari {
    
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

        crear_usuari $nom $ruta
    }
}

processar_csv