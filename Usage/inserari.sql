--Tabela Clienti - inserare + testare auto-increment
INSERT INTO Clienti (nume, email, telefon, CNP)  VALUES ('Chelarasu Ana-Maria', 'ana.chelarasu@gmail.com', '0747873775', '1234567890123');
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Ionescu Maria', 'maria.ionescu@gmail.com', '0722334455', '9876543210123');
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Stan Radu', 'radu.stan@gmail.com', '0733112233', '1928374650123');
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Gheorghe Elena', 'elena.gheorghe@gmail.com', '0744556677', '5647382910123');
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Paul Surugiu', 'paul.surugiu@gmail.com', '0755667788', '1231231231231');
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Mircea Cartarescu', 'mircea.cartarescu@gmail.com', '0766778899', '3213213213210');
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Maia Morgenstern', 'maia.m@gmail.com', '0711222333', '9999999999999');
INSERT INTO Clienti (nume, email, telefon, CNP) VALUES ('Simona Halep', 'simona.halep@gmail.com', '0744555666', '1212121212123');



--Tabela Adrese - 
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. Lalelelor', '123456', 'Iasi', 1);
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. Narciselor', '654321', 'Cluj', 2);
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. Trandafirilor', '111111', 'Bucuresti', 3);
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. Liliecilor', '222222', 'Timisoara', 4);
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. Zambilelor', '333333', 'Brasov', 5);
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. Garoafelor', '444444', 'Bucuresti', 6);
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. Orhideelor', '444411', 'Timisoara', 7);
INSERT INTO Adrese (strada, cod_postal, oras, id_client) VALUES ('Str. Veseliei', '444422', 'Brasov', 8);

--Tabela Hoteluri
INSERT INTO Hoteluri (denumire, adresa, nr_camere, facilitati) VALUES ('Hotel Bahlui', 'Str. Bahlui 1', 30, 'Piscina, Spa, Parcare');
INSERT INTO Hoteluri (denumire, adresa, nr_camere, facilitati) VALUES ('Hotel Somes', 'Str. Somes 1', 20, 'Restaurant, Bar');
INSERT INTO Hoteluri (denumire, adresa, nr_camere, facilitati) VALUES ('Hotel Dambovita', 'Str. Dambovita 1', 20, 'Piscina, Gym');
INSERT INTO Hoteluri (denumire, adresa, nr_camere, facilitati) VALUES ('Hotel Bega', 'Str. Bega 1', 15, 'Parcare, Gym');
INSERT INTO Hoteluri (denumire, adresa, nr_camere, facilitati) VALUES ('Hotel Munte', 'Str. Munte 1', 40, 'Sauna, Restaurant');

--Tabela Detalii camera
INSERT INTO Detalii_Camera (id_detalii_camera, facilitati, pret, id_hotel) VALUES (1, 'WiFi, TV, AC', 250.00, 1);
INSERT INTO Detalii_Camera (id_detalii_camera, facilitati, pret, id_hotel) VALUES (2, 'WiFi, TV, Balcon', 250.00, 2);
INSERT INTO Detalii_Camera (id_detalii_camera, facilitati, pret, id_hotel) VALUES (3, 'WiFi, TV, MiniBar', 300.00, 3);
INSERT INTO Detalii_Camera (id_detalii_camera, facilitati, pret, id_hotel) VALUES (4, 'WiFi, TV, AC, MiniBar', 350.00, 4);
INSERT INTO Detalii_Camera (id_detalii_camera, facilitati, pret, id_hotel) VALUES (5, 'TV, Jacuzzi', 450, 5);
INSERT INTO Detalii_Camera (id_detalii_camera, facilitati, pret, id_hotel) VALUES (6, 'TV, AC', 200.00, 2);
INSERT INTO Detalii_Camera (id_detalii_camera, facilitati, pret, id_hotel) VALUES (7, 'WiFi, TV, Priveliste_natura', 400, 1);
INSERT INTO Detalii_Camera (id_detalii_camera, facilitati, pret, id_hotel) VALUES (8, 'WiFi, TV, Priveliste_cladiri', 320, 1);

--Tabela Camere
INSERT INTO Camere (id_camera, capacitate, tip_camera, id_detalii_camera) VALUES (101, 2, 'double', 1);
INSERT INTO Camere (id_camera, capacitate, tip_camera, id_detalii_camera) VALUES (102, 3, 'suite', 2);
INSERT INTO Camere (id_camera, capacitate, tip_camera, id_detalii_camera) VALUES (301, 1, 'single', 3);
INSERT INTO Camere (id_camera, capacitate, tip_camera, id_detalii_camera) VALUES (302, 2, 'double', 4);
INSERT INTO Camere (id_camera, capacitate, tip_camera, id_detalii_camera) VALUES (303, 4, 'apartament', 5);
INSERT INTO Camere (id_camera, capacitate, tip_camera, id_detalii_camera) VALUES (401, 1, 'single', 7);
INSERT INTO Camere (id_camera, capacitate, tip_camera, id_detalii_camera) VALUES (411, 2, 'double', 6);
INSERT INTO Camere (id_camera, capacitate, tip_camera, id_detalii_camera) VALUES (510, 4, 'apartament', 8);

--Tabela Rezervari
INSERT INTO Rezervari (data_sosire, data_plecare, status, id_hotel, id_detalii_camera, id_client)
VALUES (TO_DATE('15-12-2025','DD-MM-YYYY'),
        TO_DATE('20-12-2025','DD-MM-YYYY'),
        'confirmat', 1, 1, 1);
        
INSERT INTO Rezervari (data_sosire, data_plecare, status, id_hotel, id_detalii_camera, id_client)
VALUES (TO_DATE('10-01-2026','DD-MM-YYYY'),
        TO_DATE('15-01-2026','DD-MM-YYYY'),
        'asteptare', 1, 2, 2);
        
INSERT INTO Rezervari (data_sosire, data_plecare, status, id_hotel, id_detalii_camera, id_client)
VALUES (TO_DATE('05-02-2026','DD-MM-YYYY'),
        TO_DATE('12-02-2026','DD-MM-YYYY'),
        'confirmat', 2, 3, 3);
        
INSERT INTO Rezervari (data_sosire, status, id_hotel, id_detalii_camera, id_client)
VALUES (TO_DATE('13-2-2026','DD-MM-YYYY'),
        'confirmat', 1, 2, 4);

INSERT INTO Rezervari (data_sosire, data_plecare, status, id_hotel, id_detalii_camera, id_client)
VALUES (TO_DATE('12-08-2026','DD-MM-YYYY'),
        TO_DATE('12-09-2026','DD-MM-YYYY'),
        'confirmat', 4, 6, 5);

INSERT INTO Rezervari (data_sosire, data_plecare, status, id_hotel, id_detalii_camera, id_client)
VALUES (TO_DATE('25-09-2027','DD-MM-YYYY'),
        TO_DATE('28-11-2027','DD-MM-YYYY'),
        'confirmat', 5, 7, 6);
        
---Tabela PLATI
INSERT INTO Plati (data_plata, metoda_plata, suma_plata, id_rezervare) VALUES (SYSDATE + 1, 'card', 500.00, 1);
INSERT INTO Plati (data_plata, metoda_plata, suma_plata, id_rezervare) VALUES (SYSDATE + 1, 'numerar', 1200, 2);
INSERT INTO Plati (data_plata, metoda_plata, suma_plata, id_rezervare) VALUES (SYSDATE + 2, 'voucher_vacanta', 900, 3);
INSERT INTO Plati (data_plata, metoda_plata, suma_plata, id_rezervare) VALUES  (SYSDATE + 4, 'card', 400, 4);
INSERT INTO Plati (data_plata, metoda_plata, suma_plata, id_rezervare) VALUES (SYSDATE + 6, 'numerar', 960, 5);
INSERT INTO Plati (data_plata, metoda_plata, suma_plata, id_rezervare) VALUES  (SYSDATE + 7, 'card', 500, 6);

--Tabela RECENZII
INSERT INTO Recenzii (stele, comentariu, data_recenzie, id_rezervare) VALUES (5, 'Execelent', TO_DATE('25-12-2025','DD-MM-YYYY'), 1);
INSERT INTO Recenzii (stele, comentariu, data_recenzie, id_rezervare) VALUES (1, 'Foarte rau.', TO_DATE('18-01-2026','DD-MM-YYYY'), 2);
INSERT INTO Recenzii (stele, comentariu, data_recenzie, id_rezervare) VALUES (3, 'A fost ok.', TO_DATE('20-02-2026','DD-MM-YYYY'), 3);  
INSERT INTO Recenzii (stele, comentariu, data_recenzie, id_rezervare) VALUES (2, 'Nu se merita.', TO_DATE('2025-12-20', 'YYYY-MM-DD'), 2);
INSERT INTO Recenzii (stele, comentariu, data_recenzie, id_rezervare) VALUES (5, 'Foarte frumos, mai venim.', TO_DATE('2025-12-22', 'YYYY-MM-DD'), 3);
