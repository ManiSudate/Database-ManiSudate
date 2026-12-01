# 🗄️ Database
 
Raccolta dei miei progetti di basi di dati: dallo schema E-R alla realizzazione fisica in SQL, con script di creazione e dati di esempio pronti da eseguire.
 
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![MariaDB](https://img.shields.io/badge/MariaDB-003545?logo=mariadb&logoColor=white)
![SQL](https://img.shields.io/badge/language-SQL-orange)
 
## 📚 Progetti
 
| Progetto | Descrizione | Cartella |
|---|---|---|
| **Gestione eventi** | Database per la gestione di concerti, palchi, artisti, biglietti e spettatori | [`gestione_eventi/`](./gestione_eventi) |
 
> Altri database verranno aggiunti qui man mano che li realizzo.
 
## 🎫 Gestione eventi
 
Database relazionale per un'organizzazione di concerti. Gestisce le aree eventi con i loro palchi, i concerti e gli artisti che vi si esibiscono, i brani e gli album degli artisti, il personale di sicurezza con i turni di controllo e gli spettatori con i biglietti acquistati.
 
### Schema E-R
 
Le entità principali sono:
 
- **Luoghi**: `AREA_EVENTI`, `PALCO`
- **Spettacoli**: `CONCERTO`, `ARTISTA`
- **Musica**: `BRANO`, `ALBUM`
- **Pubblico**: `SPETTATORE`, `BIGLIETTO`
- **Sicurezza**: `PERSONALE_SICUREZZA`
- **Geografia**: `CONTINENTE`, `NAZIONE`, `REGIONE`, `PROVINCIA`, `COMUNE`
Le relazioni molti-a-molti (`SI_ESIBISCE`, `COMPONE`, `SUPERVISIONA`) sono realizzate con tabelle di collegamento. La relazione `SUPERVISIONA` contiene anche i turni di controllo (data, ora di inizio e ora di fine).
 
### Integrazione geografica
 
Le aree eventi sono collegate a un comune italiano (`AREA_EVENTI.id_comune`), che a sua volta appartiene a una provincia e a una regione. Gli artisti sono collegati a una nazione, che appartiene a un continente.
 
Lo script include già i dati di partenza:
 
- 6 continenti e 42 nazioni
- 20 regioni, 107 province e i 107 comuni capoluogo
### Convenzione dei nomi
 
- Chiave primaria: `id_nometabella` (es. `id_palco`, `id_concerto`)
- Chiave esterna: stesso nome della chiave a cui punta (es. `id_area_eventi` in `PALCO`)
- Nelle tabelle geografiche il nome è sempre nella colonna `denominazione`
## ▶️ Come eseguire gli script
 
Serve MySQL o MariaDB (ad esempio tramite XAMPP).
 
**phpMyAdmin**
1. Avvia Apache e MySQL dal pannello di XAMPP e apri `localhost/phpmyadmin`.
2. Dalla home (senza selezionare database) apri la scheda **SQL**.
3. Incolla il contenuto di `gestione_eventi.sql` ed esegui.
**Terminale**
```bash
mysql -u root -p < gestione_eventi/gestione_eventi.sql
```
 
Lo script parte con `DROP DATABASE IF EXISTS`: se esiste già un database con lo stesso nome viene sostituito, quindi attenzione se contiene dati tuoi.
 
## 🗂️ Struttura della repo
 
```
.
├── README.md
└── gestione_eventi/
    └── gestione_eventi.sql
```
 
## 🛠️ Strumenti
 
- MySQL / MariaDB
- phpMyAdmin / MySQL Workbench
- draw.io per gli schemi E-R
## 📄 Licenza
 
Progetti realizzati a scopo didattico. Puoi consultarli e riutilizzarli liberamente citando la fonte.
 
