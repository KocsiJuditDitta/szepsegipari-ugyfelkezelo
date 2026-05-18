CREATE TABLE vendegek (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nev VARCHAR(100) NOT NULL,
    telefon VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE szolgaltatasok (
    id INT AUTO_INCREMENT PRIMARY KEY,
    megnevezes VARCHAR(100) NOT NULL,
    ar INT NOT NULL,
    idotartam_perc INT NOT NULL
);

CREATE TABLE idopontok (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vendeg_id INT,
    szolgaltatas_id INT,
    idopont DATETIME NOT NULL,
    FOREIGN KEY (vendeg_id) REFERENCES vendegek(id),
    FOREIGN KEY (szolgaltatas_id) REFERENCES szolgaltatasok(id)
);
