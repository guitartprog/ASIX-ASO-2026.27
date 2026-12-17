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

## 5. Creació de la funció comprovar_usuari

He creat la funció `comprovar_usuari` per evitar que el script intenti crear usuaris que ja existeixen a Active Directory.

També he modificat la funció `processar_csv` per tal que abans de crear cada usuari comprovi si ja existeix.

## 6. Prova amb usuaris existents

He tornat a executar el script amb el mateix fitxer CSV de la prova anterior per comprovar el funcionament de `comprovar_usuari`.

Resultat: No s'ha colepsat i no ha sortit cap error.

## 7. Prova amb usuaris existents i inexistents

He afegit un nou usuari al fitxer CSV mantenint els dos usuaris creats anteriorment.


Resultat: Ha detectat que en Pere i en Jordi ja existeixen i ha creat  únicament l'usuari Anna.

## 8. Creació de la funció comprovar_ruta

He creat la funció `comprovar_ruta` per comprovar si la ruta indicada al fitxer CSV existeix a Active Directory.

També he modificat la funció `processar_csv` per comprovar la ruta abans de crear cada usuari.

## 9. Prova amb una ruta existent

He afegit un usuari al CSV amb una ruta existent a Active Directory.

Carles,"OU=Administracio,OU=UO_Usuaris,OU=UO_MusicCloud,DC=musiccloud,DC=local"

Resultat: S'ha creat correctament l'usuari Carles dins de l'OU Administracio.

## 10. Prova amb una ruta inexistent

He afegit un usuari al CSV amb una ruta que no existeix a Active Directory.

Marta,"OU=Inventada,DC=musiccloud,DC=local"

Resultat: Ha detectat que la ruta no existeix i ha creat l'usuari Marta dins del contenidor Users utilitzant la ruta per defecte.

## 11. Creació de la funció comprovar_fitxer + Creació de la funció executar_script

He creat la funció comprovar_fitxer per comprovar si existeix el fitxer CSV abans de processar-lo.

He creat la funció executar_script per centralitzar l'execució del script, de la mateixa manera que vaig fer amb els scripts d'OU i grups. En cas que el fitxer no existeixi, finalitza l'execució mitjançant un return.

## 12. Prova amb un fitxer CSV existent

He executat el script amb el fitxer usuaris_a_crear.csv per comprovar que continua funcionant correctament.

Resultat: Ha detectat que el fitxer existeix i ha executat la funció processar_csv correctament.

## 13. Prova amb un fitxer CSV inexistent

He modificat temporalment el nom del fitxer usuaris_a_crear.csv per inventat.csv dins del script.

Resultat: Ha detectat que el fitxer no existeix i ha finalitzat l'execució del script sense intentar llegir el CSV ni mostrar errors per consola.

## 14. Creació de la funció inicialitzar_logs

He creat la funció inicialitzar_logs i l'he afegit a executar_script.

Resultat: S'ha creat correctament la carpeta usuaris amb els tres fitxers .log, .warn i .err.

## 15. Creació de la funció registrar_log
He creat la funció registrar_log i he fet una prova amb els tres nivells de missatges INFO, WARN i ERR.
Perimer resultat: s'han exeuctat el script i sortien els errors tant per terminal com per el fitxer.
Resultat: S'han guardat correctament els missatges als fitxers corresponents sense mostrar res per consola.

## 16d Incorporació de registrar_log a les funcions

He incorporat la funció registrar_log a les diferents funcions del script i he repetit les proves anteriors.

Resultat: S'han registrat correctament els missatges INFO, WARN i ERR als fitxers corresponents sense mostrar missatges per consola.

## 17. Creació dels usuaris de MusicCloud

He emplenat el fitxer usuaris_a_crear.csv amb tots els treballadors de MusicCloud i les seves rutes corresponents.

Resultat: S'han creat correctament els 17 usuaris dins de les seves respectives OU.