param(
    [string]$fitxer = "Dades\usuaris_a_crear.csv"
)

Import-Module ActiveDirectory

$ruta_usuaris = "CN=Users,DC=musiccloud,DC=local"
$logs = "Logs\usuaris"



function crear_usuari {
    param(
        $nom,
        $ruta
    )

    New-ADUser -Name $nom -Path $ruta
}

crear_usuari "Marc" $ruta_usuaris