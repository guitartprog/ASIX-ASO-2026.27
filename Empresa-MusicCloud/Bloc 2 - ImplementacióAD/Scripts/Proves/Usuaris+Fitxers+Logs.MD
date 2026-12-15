Proves del script de creació d'usuaris

## 1. Creació de la funció crear_usuari

Inicialment he creat una funció bàsica per crear usuaris a Active Directory, seguint la mateixa estructura que he utilitzat en els scripts de creació d'OU i grups.

## 2. Prova de creació d'un usuari

Per comprovar el funcionament de la funció he afegit la següent línia al final del script:

crear_usuari "Marc" $ruta_usuaris


Resultat: l'usuari Marc dins del contenidor Users del domini musiccloud.local.