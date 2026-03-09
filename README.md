# Baze de Date – Proiect  
## Gestionarea unui Lanț Hotelier

**Universitatea Tehnică „Gheorghe Asachi” Iași**  
**Facultatea de Automatică și Calculatoare**  
**Specializarea:** Calculatoare și Tehnologia Informației  

**Student:** Chelarașu Ana-Maria  
**Grupa:** 1307A  
**Cadru didactic coordonator:** ș.l. dr. ing. Mironeanu Cătălin  

---

# Tema proiectului
Gestionarea unui lanț de hoteluri

---

# Descrierea proiectului

Proiectul urmărește implementarea unei **baze de date relaționale** cu scopul de a gestiona un lanț hotelier.

Baza de date permite stocarea și gestionarea informațiilor despre:

- hoteluri
- camerele disponibile și caracteristicile acestora
- clienți
- adrese
- rezervări
- plăți
- recenzii ale clienților

Hotelurile pot avea **tipuri diferite de camere**, diferențiate prin:

- facilități
- capacitate
- preț

Gestionarea clienților se face prin stocarea:

- datelor de identificare
- adreselor de contact

Sistemul monitorizează **fluxul rezervărilor**, inclusiv:

- data sosirii
- data plecării

Pentru fiecare rezervare sunt înregistrate:

- metoda de plată
- suma plătită

De asemenea, sistemul permite colectarea **recenziilor clienților**, cu scopul de a:

- îmbunătăți calitatea serviciilor
- informa alți potențiali clienți.

Aplicația este construită pentru a **asigura integritatea datelor** și pentru a preveni introducerea datelor incorecte.

---

# Restricții impuse

- Hotelul trebuie să aibă **număr de camere strict pozitiv**
- Prețul camerei trebuie să fie **strict pozitiv**
- Capacitatea camerei este între **1 și 6 persoane**
- Email-ul clientului trebuie să respecte **un format valid**
- Telefonul trebuie să conțină **10 cifre**
- CNP-ul trebuie să conțină **13 cifre**
- Codul poștal trebuie să conțină **6 cifre**
- Metoda de plată trebuie să fie una acceptată:
  - `card`
  - `numerar`
  - `voucher_vacanta`
- Suma plătită trebuie să fie **strict pozitivă**
- Data plecării trebuie să fie **mai mare decât data sosirii**
- Ambele date trebuie să fie **mai mari decât data curentă**
- Statusul rezervării poate fi doar:
  - `anulat`
  - `asteptare`
  - `confirmat`
  - `finalizat`

---

# Schema bazei de date

**Fig. 1:** ![Schema relațională](images/Relational_1.svg)  
**Fig. 2:** ![Schema logică](images/Logical.svg)

---

# Normalizarea bazei de date

Baza de date este proiectată conform regulilor de **normalizare până la forma normală 3 (3NF)** pentru a evita redundanțele și a asigura consistența datelor.

Acest lucru este realizat prin separarea datelor în mai multe tabele conectate prin **chei primare și chei externe**.

### Forma normală 1 (1NF)

Este respectată deoarece:

- valorile din coloane sunt **atomice**
- nu există **grupuri de valori repetate**

Exemplu: entitatea **Clienți** are cheie primară auto-incrementată.

### Forma normală 2 (2NF)

Este respectată deoarece:

- toate coloanele non-cheie depind complet de cheia primară

Exemplu: toate atributele entității **Rezervări** depind de `id_rezervare`.

### Forma normală 3 (3NF)

Este respectată deoarece:

- nu există **dependențe tranzitive între coloanele non-cheie**

Exemplu: prețul camerei depinde doar de `id_detalii_camera`.

---

# Descrierea tabelelor

## 1. Adrese
- `id_adresa` – cheie primară  
- `strada`  
- `cod_postal` – 6 cifre  
- `oras`  
- `id_client` – cheie străină

## 2. Camere
- `id_camera` – cheie primară  
- `capacitate`  
- `tip_camera`  
- `id_detalii_camera` – cheie străină

## 3. Clienți
- `id_client` – cheie primară  
- `nume`  
- `email`  
- `telefon`  
- `CNP` – cheie unică

Atributele **telefon** și **CNP** sunt de tip `VARCHAR2` deoarece nu se efectuează operații matematice asupra acestora.

## 4. Detalii_Camera
- `id_detalii_camera` – cheie primară  
- `facilitati`  
- `pret`  
- `id_hotel` – cheie străină

## 5. Hoteluri
- `id_hotel` – cheie primară  
- `denumire`  
- `adresa`  
- `nr_camere`  
- `facilitati`

## 6. Plăți
- `id_plata` – cheie primară  
- `data_plata` – tip `DATE`  
- `metoda_plata`  
- `suma_plata`  
- `id_rezervare` – cheie străină

## 7. Recenzii
- `id_recenzie` – cheie primară  
- `stele` – valori între 1 și 5  
- `comentariu`  
- `data_recenzie` – tip `DATE`  
- `id_rezervare` – cheie străină

## 8. Rezervări
- `id_rezervare` – cheie primară  
- `data_sosire`  
- `data_plecare`  
- `status`  
- `id_hotel` – cheie străină  
- `id_detalii_camera` – cheie străină  
- `id_client` – cheie străină

---

# Constrângeri utilizate

## PRIMARY KEY

- `Hoteluri_PK`
- `Rezervari_PK`
- `Plati_PK`
- `Detalii_Camera_PK`
- `Camere_PK`
- `Recenzii_PK`
- `Clienti_PK`
- `Adrese_PK`

---

## FOREIGN KEY

- `Rezervari_Clienti_FK`
- `Rezervari_Detalii_Camera_FK`
- `Rezervari_Hoteluri_FK`
- `Plati_Rezervari_FK`
- `Detalii_Camera_Hoteluri_FK`
- `Camere_Detalii_Camera_FK`
- `Recenzii_Rezervari_FK`
- `Adrese_Clienti_FK`

---

## UNIQUE

- `Clienti_CNP_UN` – asigură unicitatea CNP-ului

---

## NOT NULL

Atribute esențiale care nu pot fi nule pentru fiecare tabel.

---

## CHECK

Validări ale datelor introduse:

- `Adrese_cod_postal_ck` – cod poștal de 6 cifre
- `Camere_capacitate_ck` – valori între 1 și 6
- `Camere_tip_camera_ck` –  
  `apartament`, `double`, `single`, `suite`
- `Clienti_nume_ck` – lungime > 0
- `Clienti_email_ck` – verificare regex
- `Clienti_telefon_ck` – 10 cifre
- `Clienti_CNP_ck` – 13 cifre
- `Detalii_Camera_pret_ck` – preț > 0
- `Hoteluri_nr_camere_ck` – > 0
- `Plati_metoda_plata_ck` –  
  `card`, `numerar`, `voucher_vacanta`
- `Plati_suma_plata_ck` – > 0
- `Recenzii_stele_ck` – valori 1–5
- `Rezervari_data_plecare_ck` – `data_plecare > data_sosire`
- `Rezervari_status_ck` –  
  `anulat`, `asteptare`, `confirmat`, `finalizat`

---

# Indexuri

- `Plati_IDX` – unic pentru `id_rezervare`
- `Adrese_IDX` – unic pentru `id_client`

---

# Triggere

Asigură validarea datelor de tip `DATE` față de `SYSDATE`.

- `trg_Plati_data_plata`
- `trg_Recenzii_data_recenzie`
- `trg_Rezervari_data_sosire`

---

# Autoincrement

Cheile primare sunt generate automat prin triggere:

- `Adrese_id_adresa_TRG`
- `Clienti_id_client_TRG`
- `Hoteluri_id_hotel_TRG`
- `Plati_id_plata_TRG`
- `Recenzii_id_recenzie_TRG`
- `Rezervari_id_rezervare_TRG`#
