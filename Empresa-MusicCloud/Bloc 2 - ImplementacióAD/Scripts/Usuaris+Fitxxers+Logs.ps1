param(
    [string]$fitxer = "Dades\usuaris_a_crear.csv"
)

Import-Module ActiveDirectory

$ruta_usuaris = "CN=Users,DC=musiccloud,DC=local"
$logs = "Logs\usuaris"

function crear_usuaris {
    
}