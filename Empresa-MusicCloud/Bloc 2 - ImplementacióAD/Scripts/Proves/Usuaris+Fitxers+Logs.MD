Proves del script de creació d'usuaris

## 1. Creació de la funció crear_usuari

Inicialment he creat una funció bàsica per crear usuaris a Active Directory, seguint la mateixa estructura que he utilitzat en els scripts de creació d'OU i grups.

## 2. Prova de creació d'un usuari

Per comprovar el funcionament de la funció he afegit la següent línia al final del script:

crear_usuari "Marc" $ruta_usuaris


Resultat: l'usuari Marc dins del contenidor Users del domini musiccloud.local.

## 3. Creació de la funció processar_csv

He modificat el script per tal que agafi les dades dels usuaris del fitxer fitxer CSV.

## 4. Prova de creació d'usuaris mitjançant un CSV

He afegit dos usuaris de prova al fitxer usuaris_a_crear.csv amb el següent contingut:


Resultat: ha creat els dos usuaris dins del contenidor Users a Active Directory, pero a el executar-lo 2 cops ha donat errors