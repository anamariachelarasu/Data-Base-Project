--Cerinta: Afisati detaliile rezervarilor clientilor care si-au confirmat sederea in ordinea crescatoare platii pe care trebuie sa o achite
SELECT 
    c.nume AS "Client",
    h.denumire AS "Hotel",
    dc.pret AS "Tarif pe noapte",
    r.data_sosire AS "Check-in",
    p.metoda_plata AS "Metoda de plata", 
    p.suma_plata AS "Total de plata", 
    rec.stele AS "Stele"
FROM Clienti c
JOIN Rezervari r ON r.id_client = c.id_client
JOIN Hoteluri h ON h.id_hotel = r.id_hotel
JOIN Detalii_Camera dc ON dc.id_detalii_camera = r.id_detalii_camera
JOIN Plati p ON p.id_rezervare = r.id_rezervare
JOIN Recenzii rec ON rec.id_rezervare = r.id_rezervare
WHERE r.status = 'confirmat'
ORDER BY p.suma_plata;

/*
Client,Hotel,Tarif pe noapte,Check-in,Metoda de plata,Total de plata,Stele
Chelarasu Ana-Maria,Hotel Bahlui,250,15-Dec-2025,card,500,5
Stan Radu,Hotel Somes,300,05-Feb-2026,voucher_vacanta,900,3
Stan Radu,Hotel Somes,300,05-Feb-2026,voucher_vacanta,900,5
*/

--Cerinta: Afisati pentru fiecare recenzie in parte numele clientului, data sosirii si a plecarii celei mai recente rezervari ale acestuia.
-- Pe langa afisati denumirea hotelului, facilitatile camerei sale si toate recenziile sale (recenzia e compusa din numarul de stele si comentariul). 
SELECT
    c.nume,
    e.data_sosire,
    e.data_plecare,
    h.denumire,
    d.facilitati,
    r.stele,
    r.comentariu
FROM Rezervari e
JOIN Clienti c ON c.id_client = e.id_client
JOIN Hoteluri h ON e.id_hotel = h.id_hotel
JOIN Detalii_Camera d ON d.id_detalii_camera = e.id_detalii_camera
JOIN Recenzii r ON r.id_rezervare = e.id_rezervare
ORDER BY e.id_client;

/*
NUME,DATA_SOSIRE,DATA_PLECARE,DENUMIRE,FACILITATI,STELE,COMENTARIU
Chelarasu Ana-Maria,15-Dec-2025,20-Dec-2025,Hotel Bahlui,"WiFi, TV, AC",5,Execelent
Ionescu Maria,10-Jan-2026,15-Jan-2026,Hotel Bahlui,"WiFi, TV, Balcon",2,Nu se merita.
Ionescu Maria,10-Jan-2026,15-Jan-2026,Hotel Bahlui,"WiFi, TV, Balcon",1,Foarte rau.
Stan Radu,05-Feb-2026,12-Feb-2026,Hotel Somes,"WiFi, TV, MiniBar",5,"Foarte frumos, mai venim."
Stan Radu,05-Feb-2026,12-Feb-2026,Hotel Somes,"WiFi, TV, MiniBar",3,A fost ok.
*/

--Cerinta: Afisati numele, emailul si numarul de telefon al clientilor si strada, orasul si codul postal
--ale  adreselor sale
SELECT
    c.nume,
    c.email,
    c.telefon,
    a.strada,
    a.oras,
    a.cod_postal
FROM Clienti c
JOIN Adrese a ON c.id_client = a.id_client;

/*
NUME,EMAIL,TELEFON,STRADA,ORAS,COD_POSTAL
Chelarasu Ana-Maria,ana.chelarasu@gmail.com,0747873775,Str. Lalelelor,Iasi,123456
Ionescu Maria,maria.ionescu@gmail.com,0722334455,Str. Narciselor,Cluj,654321
Stan Radu,radu.stan@gmail.com,0733112233,Str. Trandafirilor,Bucuresti,111111
Gheorghe Elena,elena.gheorghe@gmail.com,0744556677,Str. Liliecilor,Timisoara,222222
Paul Surugiu,paul.surugiu@gmail.com,0755667788,Str. Zambilelor,Brasov,333333
Mircea Cartarescu,mircea.cartarescu@gmail.com,0766778899,Str. Garoafelor,Bucuresti,444444
Maia Morgenstern,maia.m@gmail.com,0711222333,Str. Orhideelor,Timisoara,444411
Simona Halep,simona.halep@gmail.com,0744555666,Str. Veseliei,Brasov,444422
*/

--Cerinta: Sa se afiseze numarul rezervarii, numele si facilitatile hotelului, perioada de sedere a clientului
--si statusul rezervarii
SELECT
    r.id_rezervare,
    c.nume,
    h.denumire,
    h.facilitati,
    r.data_sosire,
    r.data_plecare,
    r.status
FROM Rezervari r
JOIN Clienti c ON r.id_client = c.id_client
JOIN Hoteluri h ON r.id_hotel = h.id_hotel
JOIN Detalii_Camera d ON r.id_detalii_camera = d.id_detalii_camera;

/*
ID_REZERVARE,NUME,DENUMIRE,FACILITATI,DATA_SOSIRE,DATA_PLECARE,STATUS
1,Chelarasu Ana-Maria,Hotel Bahlui,"Piscina, Spa, Parcare",15-Dec-2025,20-Dec-2025,confirmat
2,Ionescu Maria,Hotel Bahlui,"Piscina, Spa, Parcare",10-Jan-2026,15-Jan-2026,asteptare
3,Stan Radu,Hotel Somes,"Restaurant, Bar",05-Feb-2026,12-Feb-2026,confirmat
4,Gheorghe Elena,Hotel Bahlui,"Piscina, Spa, Parcare",13-Feb-2026,,confirmat
5,Paul Surugiu,Hotel Bega,"Parcare, Gym",12-Aug-2026,12-Sep-2026,confirmat
6,Mircea Cartarescu,Hotel Munte,"Sauna, Restaurant",25-Sep-2027,28-Nov-2027,confirmat
*/

--Cerinta: Afisati numarul platii, numele clientului, numarul rezervarii, detaliile platii, suma de plata
--si data platii.
SELECT
    p.id_plata,
    c.nume,
    r.id_rezervare,
    p.metoda_plata,
    p.suma_plata,
    p.data_plata
FROM Plati p
JOIN Rezervari r ON p.id_rezervare = r.id_rezervare
JOIN Clienti c ON r.id_client = c.id_client;

/*
ID_PLATA,NUME,ID_REZERVARE,METODA_PLATA,SUMA_PLATA,DATA_PLATA
1,Chelarasu Ana-Maria,1,card,500,08-Dec-2025
2,Ionescu Maria,2,numerar,1200,08-Dec-2025
3,Stan Radu,3,voucher_vacanta,900,09-Dec-2025
4,Gheorghe Elena,4,card,400,11-Dec-2025
5,Paul Surugiu,5,numerar,960,13-Dec-2025
6,Mircea Cartarescu,6,card,500,14-Dec-2025

*/

--testarea constrangerilor PK, NN, UK, CK, FK
--test pk: vom incerca sa inseram un alt client si sa ii dam un id_client deja existent.
INSERT INTO Clienti (id_client, nume, telefon, CNP) VALUES (1, 'Vasile', '0774474355', '0000000000000');
--Raspuns: vom avea o eroare pentru ca am incalcat de constrangere unica pentru primary key id_client.
--In tabel deja avem o inregistrare cu id_client = 1.

/*
ORA-00001: unique constraint (RO_A285_SQL_S11.CLIENTI_PK) violated
ORA-06512: at "SYS.DBMS_SQL", line 1721
1. INSERT INTO Clienti (id_client, nume, telefon, CNP) VALUES (1, 'Vasile', '0774474355', '0000000000000');
*/

--test nn: vom incerca sa inseram un client fara nume.
INSERT INTO Clienti (email, telefon, CNP) VALUES ('0774474355', '0000000000000');
--Rasuns: vom avea o eroare ca nu furnizam destule valori, deci am incalcat constrangerea de not null.

/*
Error at line 1/43: ORA-00947: not enough values
ORA-06512: at "SYS.WWV_DBMS_SQL_APEX_220200", line 828
ORA-06512: at "SYS.DBMS_SYS_SQL", line 1658
ORA-06512: at "SYS.WWV_DBMS_SQL_APEX_220200", line 813
ORA-06512: at "APEX_220200.WWV_FLOW_DYNAMIC_EXEC", line 2046
1. INSERT INTO Clienti (email, telefon, CNP) VALUES ('0774474355', '0000000000000');
*/

--test uk: vom incerca sa inseram un client care are acelasi CNP cu un client existent.
--In tabela, clientul deja existent MIRCEA CARTARESCU are CNP = 1231231231231
INSERT INTO Clienti (nume, telefon, CNP) VALUES ('Vasile', '0774474355', '1231231231231');
--Raspuns: primim eroarea ca am incalcat o constrangere unica, pentru ca se doreste a insera un client
--cu un CNP deja existent

/*
ORA-00001: unique constraint (RO_A285_SQL_S11.CLIENTI_CNP_UN) violated
ORA-06512: at "SYS.DBMS_SQL", line 1721
1. INSERT INTO Clienti (nume, telefon, CNP) VALUES ('Vasile', '0774474355', '1231231231231');
*/

--test ck: 
--1: 
--Vom incerca sa inseram un hotel care are numarul de camere = 0. 
--Constrangerea existenta este: nr_camere > 0
INSERT INTO Hoteluri (denumire, adresa, nr_camere, facilitati) VALUES ('Hotel Eroare', 'Str. eroare', 0, 'Piscina, Spa, Parcare');
--Raspuns: primim eroarea ca am incalcat constrangere check, pentru ca nu se respecta conditiile impuse

/*
ORA-02290: check constraint (RO_A285_SQL_S11.HOTELURI_NR_CAMERE_CK) violated
ORA-06512: at "SYS.DBMS_SQL", line 1721
1. INSERT INTO Hoteluri (denumire, adresa, nr_camere, facilitati) VALUES ('Hotel Eroare', 'Str. eroare', 0, 'Piscina, Spa, Parcare');
*/

--2: 
--Cerinta: vom incerca sa inseram o rezervare care are status = 'indecis'.
--Constrangerea existenta este: status are lista de valori ANULAT, ASTEPTARE, CONFIRMAT, FINALIZAT
INSERT INTO Rezervari (data_sosire, status, id_hotel, id_detalii_camera, id_client) VALUES (TO_DATE('13
-2-2030','DD-MM-YYYY'), 'indecis', 1, 2, 2);
--Raspuns: primim eroarea ca am incalcat constrangere check, pentru ca nu se respecta conditiile impuse

/*
ORA-02290: check constraint (RO_A285_SQL_S11.REZERVARI_STATUS_CK) violated
ORA-06512: at "SYS.DBMS_SQL", line 1721
1. INSERT INTO Rezervari (data_sosire, status, id_hotel, id_detalii_camera, id_client) VALUES (TO_DATE('13-2-2030','DD-MM-YYYY'), 'indecis', 1, 2, 2);
*/

--3: 
--Cerinta: vom incerca sa inseram o recenzie care are stele = 100.
--Constrangerea existenta este: stele are lista de valori de la 1 la 5
INSERT INTO Recenzii (stele, comentariu, data_recenzie, id_rezervare) VALUES (100, 'rau', TO_DATE('18-01-2026','DD-MM-YYYY'), 2);
--Raspuns: primim eroarea ca valoarea este mai mare decat intervalul de valori disponibil pentru stele.

/*
ORA-01438: value larger than specified precision allowed for this column
ORA-06512: at "SYS.DBMS_SQL", line 1721
1. INSERT INTO Recenzii (stele, comentariu, data_recenzie, id_rezervare) VALUES (100, 'rau', TO_DATE('18-01-2026','DD-MM-YYYY'), 2);
*/

--4:email
--Cerinta: Vom incerca o inseram un client cu un email gresit.
--Constrangerea existenta este: regexp_like(email, '[a-z0-9._%-]+@[a-z0-9._%-]+\.[a-z]{2.4}')
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Vasile', 'vasile1', '0774474355', '5555555555555');
--Raspuns: primim eroarea ca nu se respecta constrangerile de check

/*
ORA-02290: check constraint (RO_A285_SQL_S11.CLIENTI_EMAIL_CK) violated
ORA-06512: at "SYS.DBMS_SQL", line 1721
1. INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Vasile', 'vasile1', '0774474355', '5555555555555');
*/

--5
--Cerinta: Vom incerca o inseram un CNP invalid.
--Constrangerea existenta este: length(CNP) = 13
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Vasile', 'vasile.vasile@gmail.com', '0774474355', '5');
--Raspuns: primim eroarea ca nu se respecta constrangerile de check

/*
ORA-02290: check constraint (RO_A285_SQL_S11.CLIENTI_CNP_CK) violated
ORA-06512: at "SYS.DBMS_SQL", line 1721
1. INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Vasile', 'vasile.vasile@gmail.com', '0774474355', '5');
*/


--test fk:
--1:
--Cerinta: vom incerca sa creem o adresa pentru un client inexistent.
--Vom pune cheia inexistenta id_client = 100
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. eroare', '101010', 'Botosani', 100);
--Raspuns: primim eroarea ca nu a fost gasita cheia parinte, prin urmare nu se poate inregistra o adresa daca clientul nu exista.

/*
ORA-02291: integrity constraint (RO_A285_SQL_S11.ADRESE_CLIENTI_FK) violated - parent key not found
ORA-06512: at "SYS.DBMS_SQL", line 1721
1. INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. eroare', '101010', 'Botosani', 100);
*/

--test Trigger 
--Cerinta: vom incerca sa inregistram o recenzie din data.
--Conditia impusa: data_sosire trebuie sa fie mai mare decat data curenta
--pentru id_rezervare = 2, data_sosirii = 10-01-2026
INSERT INTO Recenzii (stele, comentariu, data_recenzie, id_rezervare) VALUES (5, 'eroare', TO_DATE('11-01-1400','DD-MM-YYYY'), 2);
--Raspuns: Primim eroarea nu am respectat conditia impusa in trigger.

/*
ORA-20001: Data invalida: 11.01.1400 00:00:00 data_sosire trebuie sa fie mai mare decat data curenta.
ORA-06512: at "RO_A285_SQL_S11.TRG_RECENZII_DATA_RECENZIE", line 4
ORA-04088: error during execution of trigger 'RO_A285_SQL_S11.TRG_RECENZII_DATA_RECENZIE'
ORA-06512: at "SYS.DBMS_SQL", line 1721
*/