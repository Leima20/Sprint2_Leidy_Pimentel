/*Exercici 1
A partir dels documents adjunts (estructura_dades i dades_introduir),
importa les dues taules. Mostra les característiques principals de l'esquema 
creat i explica les diferents taules i variables que existeixen. 
Assegura't d'incloure un diagrama que il·lustri la relació entre les diferents
taules i variables.*/

-- creación de la base de datos:

    CREATE DATABASE IF NOT EXISTS transactions;
    USE transactions;

-- Creamos la tabla company
    CREATE TABLE IF NOT EXISTS company (
        id VARCHAR(15) PRIMARY KEY,
        company_name VARCHAR(255),
        phone VARCHAR(15),
        email VARCHAR(100),
        country VARCHAR(100),
        website VARCHAR(255)
    );


    -- Creamos la tabla transaction
    CREATE TABLE IF NOT EXISTS transaction (
        id VARCHAR(255) PRIMARY KEY,
        credit_card_id VARCHAR(15) REFERENCES credit_card(id),
        company_id VARCHAR(20), 
        user_id INT REFERENCES user(id),
        lat FLOAT,
        longitude FLOAT,
        timestamp TIMESTAMP,
        amount DECIMAL(10, 2),
        declined BOOLEAN,
        FOREIGN KEY (company_id) REFERENCES company(id) 
    );


--Se han de intorducir los datos ´dades_introduir.sql´

USE transactions;

-- inserción de registros mediante sentencias INSERT INTO a la tabla 'company'.

Muestra de los datos introducidos: 

INSERT INTO company (id, company_name, phone, email, country, website) VALUES (        'b-2222', 'Ac Fermentum Incorporated', '06 85 56 52 33', 'donec.porttitor.tellus@yahoo.net', 'Germany', 'https://instagram.com/site');
INSERT INTO company (id, company_name, phone, email, country, website) VALUES (        'b-2226', 'Magna A Neque Industries', '04 14 44 64 62', 'risus.donec.nibh@icloud.org', 'Australia', 'https://whatsapp.com/group/9');
INSERT INTO company (id, company_name, phone, email, country, website) VALUES (        'b-2230', 'Fusce Corp.', '08 14 97 58 85', 'risus@protonmail.edu', 'United States', 'https://pinterest.com/sub/cars');
INSERT INTO company (id, company_name, phone, email, country, website) VALUES (        'b-2234', 'Convallis In Incorporated', '06 66 57 29 50', 'mauris.ut@aol.couk', 'Germany', 'https://cnn.com/user/110');
INSERT INTO company (id, company_name, phone, email, country, website) VALUES (        'b-2238', 'Ante Iaculis Nec Foundation', '08 23 04 99 53', 'sed.dictum.proin@outlook.ca', 'New Zealand', 'https://netflix.com/settings');
INSERT INTO company (id, company_name, phone, email, country, website) VALUES (        'b-2242', 'Donec Ltd', '01 25 51 37 37', 'at.iaculis@hotmail.couk', 'Norway', 'https://nytimes.com/user/110');
INSERT INTO company (id, company_name, phone, email, country, website) VALUES (        'b-2246', 'Sed Nunc Ltd', '02 62 64 73 48', 'nibh@yahoo.org', 'United Kingdom', 'https://cnn.com/one');

/*Exercici 2
Utilitzant JOIN realitzaràs les següents consultes:*/

--Llistat dels països que estan generant vendes.

USE transactions;
SELECT DISTINCT 
    c.country
FROM company AS c
JOIN transaction AS t ON c.id = t.company_id
WHERE t.declined = 0
ORDER BY c.country ASC;

--Des de quants països es generen les vendes.

USE transactions;
SELECT 
    COUNT(DISTINCT c.country) AS total_paisos
FROM company AS c
JOIN transaction AS t ON c.id = t.company_id
WHERE t.declined = 0;

--Identifica la companyia amb la mitjana més gran de vendes.

USE transactions;
SELECT 
    c.company_name, 
    ROUND(AVG(t.amount), 2) AS Avg_ventas
FROM company AS c
JOIN transaction AS t ON c.id = t.company_id
WHERE t.declined = 0
GROUP BY c.company_name
ORDER BY Avg_ventas DESC
LIMIT 1;

/*Exercici 3
Utilitzant només subconsultes (sense utilitzar JOIN):*/

--Mostra totes les transaccions realitzades per empresesd'Alemanya.

USE transactions;
SELECT 
    id, 
    credit_card_id, 
    company_id, 
    amount
FROM transaction AS t
WHERE t.declined = 0
  AND EXISTS (
      SELECT 1 
      FROM company AS c 
      WHERE c.id = t.company_id 
        AND c.country = 'Germany'
  );

    
/*Llista les empreses que han realitzat transaccions per un amount superior a la mitjana de totes les transaccions.*/

USE transactions;
SELECT c.company_name 
FROM company AS c
WHERE EXISTS (
    SELECT 1 
    FROM transaction AS t 
    WHERE t.company_id = c.id 
      AND t.declined = 0
      AND t.amount > (
          SELECT AVG(amount) 
          FROM transaction 
          WHERE declined = 0
      )
);

/*Eliminaran del sistema les empreses que no tenen transaccions registrades, entrega el llistat d'aquestes empreses.*/

USE transactions;

SELECT c.company_name 
FROM company AS c
WHERE NOT EXISTS (
    SELECT 1 
    FROM transaction AS t 
    WHERE t.company_id = c.id
);

/*Exercici 4
La teva tasca és dissenyar i crear una taula anomenada "credit_card" 
que emmagatzemi detalls crucials sobre les targetes de crèdit. La nova taula ha de
ser capaç d'identificar de manera única cada targeta i establir una relació adequada amb les altres dues taules ("transaction" i "company").
Després de crear la taula serà necessari que ingressis la informació del document denominat "dades_introduir_credit".
Recorda mostrar el diagrama i realitzar una breu descripció d'aquest.*/

CREATE TABLE credit_card (
    id VARCHAR(15) PRIMARY KEY,
    iban VARCHAR(50),
    pan VARCHAR(30),
    pin VARCHAR(4),
    cvv INT,
    expiring_date VARCHAR(10)
);

-- 2.	inserción de registros mediante sentencias INSERT INTO tomando los datos de  "datos_introduir_credit":

--Muestra de los datos introducidos en la tabla 'credit_card: 

INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2938', 'TR301950312213576817638661', '5424465566813633', '3257', '984', '10/30/22');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2945', 'DO26854763748537475216568689', '5142423821948828', '9080', '887', '08/24/23');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2952', 'BG45IVQL52710525608255', '4556 453 55 5287', '4598', '438', '06/29/21');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2959', 'CR7242477244335841535', '372461377349375', '3583', '667', '02/24/23');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2966', 'BG72LKTQ15627628377363', '448566 886747 7265', '4900', '130', '10/29/24');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2973', 'PT87806228135092429456346', '544 58654 54343 384', '8760', '887', '01/30/25');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2980', 'DE39241881883086277136', '402400 7145845969', '5075', '596', '07/24/22');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2987', 'GE89681434837748781813', '3763 747687 76666', '2298', '797', '10/31/23');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-2994', 'BH62714428368066765294', '344283273252593', '7545', '595', '02/28/22');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-3001', 'CY49087426654774581266832110', '511722 924833 2244', '9562', '867', '09/16/22');
INSERT INTO credit_card (id, iban, pan, pin, cvv, expiring_date) VALUES ('CcU-3008', 'LU507216693616119230', '4485744464433884', '1856', '740', '04/05/25');


--Asignación de la Foreign Key 

ALTER TABLE transaction
ADD CONSTRAINT fk_transaction_credit_card
FOREIGN KEY (credit_card_id) REFERENCES credit_card(id);

/*Exercici 5
El departament de Recursos Humans ha identificat un error en el 
número de compte associat a la targeta de crèdit amb ID CcU-2938.
La informació que ha de mostrar-se per a aquest registre és: TR323456312213576817699999. 
Recorda mostrar que el canvi es va realitzar.*/

Hacemos la modificacion:

UPDATE credit_card
SET iban = 'TR323456312213576817699999'
WHERE id = 'CcU-2938';

Verificar si se ha efectuado el cambio: 

SELECT id, iban 
FROM credit_cards
WHERE id = 'CcU-2938';

/*Exercici 6
En la taula "transaction" ingressa una nova transacció amb la següent informació:
id 108B1D1D-5B23-A76C-55EF-C568E49A99DD
credit_card_id CcU-9999
company_id b-9999 
user_id 9999 
lat 829.999 
longitude -117.999 
amount 111.11 
declined 0 */


INSERT INTO credit_card (id) VALUES ('CcU-9999');
INSERT INTO company (id) VALUES ('b-9999');

INSERT INTO transaction (id, credit_card_id, company_id, user_id, lat, longitude, amount, declined)
VALUES ('108B1D1D-5B23-A76C-55EF-C568E49A99DD', 'CcU-9999', 'b-9999', '9999', '829.999', '-117.999', 
		'111.11', '0');

/*Exercici 7
Des de recursos humans et sol·liciten eliminar la columna "pan" de la taula credit_card. Recorda mostrar el canvi realitzat.*/

--inicio: 
SELECT * FROM credit_card;

--Columna 'pan' eliminada:

ALTER TABLE credit_card
DROP COLUMN pan;

--Resultado final:
SELECT * FROM credit_card;

/*Exercici 8
Descarrega els arxius CSV que trobaràs a l'apartat de recursos:

--american_users.csv
--european_users.csv
--companies.csv
--credit_cards.csv
--transactions.csv
--Estudia'ls i dissenya una base de dades amb un esquema d'estrella que contingui, almenys 4 taules de les quals puguis realitzar les següents consultes:
--La taula de products.csv l'utilitzarem més endavant.*/

DROP DATABASE IF EXISTS db_proyecto;
CREATE DATABASE db_proyecto;
USE db_proyecto;

--Create companies
USE db_proyecto;
CREATE TABLE companies (
    company_id VARCHAR(10) PRIMARY KEY,
    company_name VARCHAR(100),
    phone VARCHAR(50),
    email VARCHAR(150),
    country VARCHAR(100),
    website VARCHAR(255),
    merchant_category VARCHAR(50),
    merchant_price_position VARCHAR(50)
);

--Create users
USE db_proyecto;
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    original_id INT UNIQUE, 
    origin VARCHAR(20),
    name VARCHAR(100),
    surname VARCHAR(100),
    phone VARCHAR(50),
    email VARCHAR(255),
    birth_date DATE,
    country VARCHAR(100),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    address VARCHAR(255),
    signup_date DATE,
    user_segment VARCHAR(50),
    income_band VARCHAR(20)
);


--Create credit_cards
USE db_proyecto;
CREATE TABLE credit_cards (
    id VARCHAR(10) PRIMARY KEY,
    user_id INT,
    iban VARCHAR(50),
    pan VARCHAR(50),
    pin INT,
    cvv INT,
    track1 VARCHAR(255),
    track2 VARCHAR(255),
    expiring_date VARCHAR(10), 
    card_type VARCHAR(30),
    card_renewal_flag TINYINT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


--Create transactions
USE db_proyecto;
CREATE TABLE transactions (
    id VARCHAR(50) PRIMARY KEY,
    card_id VARCHAR(10),
    business_id VARCHAR(10),
    user_id INT,
    timestamp DATETIME,
    amount DECIMAL(10, 2),
    declined TINYINT,
    product_ids VARCHAR(255),
    lat DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    discount_amount DECIMAL(10, 2),
    tax_amount DECIMAL(10, 2),
    shipping_amount DECIMAL(10, 2),
    channel VARCHAR(50),
    campaign_id VARCHAR(50),
    device_type VARCHAR(50),
    is_international TINYINT,
    decline_reason VARCHAR(255),
    distance_km DECIMAL(10, 2),
    FOREIGN KEY (card_id) REFERENCES credit_cards(id),
    FOREIGN KEY (business_id) REFERENCES companies(company_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
----------
--carga de datos a la tabla 'companies':
USE db_proyecto;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/N1-Ex.8__companies.csv'
INTO TABLE companies
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

--carga de datos a la tabla 'american_users':
USE db_proyecto;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/american_users.csv'
INTO TABLE users
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS
(user_id, name, surname, phone, email, @birth, country, city, postal_code, address, @signup, user_segment, income_band)
SET origin = 'American', 
    birth_date = STR_TO_DATE(@birth, '%b %d, %Y'), 
    signup_date = STR_TO_DATE(@signup, '%Y-%m-%d');

-- carga de datos a la tabla 'european_users':

USE db_proyecto;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/european_users.csv' 
INTO TABLE users
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS
(user_id, name, surname, phone, email, @birth, country, city, postal_code, address, @signup, user_segment, income_band)
SET origin = 'European', 
    birth_date = STR_TO_DATE(@birth, '%b %d, %Y'), 
    signup_date = STR_TO_DATE(@signup, '%Y-%m-%d');

--carga de datos a la tabla 'credit_cards':
USE db_proyecto;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/credit_cards.csv'
INTO TABLE credit_cards
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

--carga de datos a la tabla 'transactions':

USE db_proyecto;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/transactions.csv'
IGNORE INTO TABLE transactions
FIELDS TERMINATED BY ';' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS
(id, card_id, business_id, @timestamp, amount, declined, product_ids, user_id, lat, longitude, discount_amount, tax_amount, shipping_amount, channel, campaign_id, device_type, is_international, decline_reason, distance_km)
SET timestamp = STR_TO_DATE(@timestamp, '%Y-%m-%d %H:%i:%s');


/*Exercici 9
Realitza una subconsulta que mostri tots els usuaris amb més de 80 transaccions utilitzant almenys 2 taules.*/

USE db_proyecto;
SELECT 
    u.id,
    u.name, 
    u.surname
FROM users AS u
WHERE EXISTS (
    SELECT 1 
    FROM transactions AS t
    WHERE t.user_id = u.id
      AND t.declined = 0
    GROUP BY t.user_id
    HAVING COUNT(t.id) > 80
);

/*Exercici 10
Mostra la mitjana d'amount per IBAN de les targetes de crèdit a la companyia Donec Ltd, utilitza almenys 2 taules.*/

USE db_proyecto;
SELECT
    cc.iban,
    ROUND(AVG(t.amount), 2) AS avg_amount, company_name
FROM transactions AS t
JOIN credit_cards AS cc ON t.card_id = cc.id
JOIN companies AS comp ON t.business_id = comp.company_id
WHERE comp.company_name = 'Donec Ltd'
    AND t.declined = 0
GROUP BY cc.iban;

/*NIVEL 2

Exercici 1
identifica els cinc dies que es va generar la quantitat més gran d'ingressos a l'empresa per vendes. 
Mostra la data de cada transacció juntament amb el total de les vendes.*/


USE db_proyecto;
SELECT 
    DATE(timestamp) AS dia, 
    ROUND(SUM(amount), 2) AS total_ingresos
FROM transactions
WHERE declined = 0
GROUP BY dia
ORDER BY total_ingresos DESC
LIMIT 5;

/*Exercici 2
 Presenta el nom, telèfon, país, data i amount, d'aquelles empreses que van realitzar transaccions amb 
un valor comprès entre 350 i 400 euros i en alguna d'aquestes dates: 29 d'abril del 2015, 20 de juliol del 2018 i 13 de març del 2024.
 Ordena els resultats de major a menor quantitat.*/

USE db_proyecto;
SELECT c.company_name, c.phone, c.country, t.timestamp, t.amount
FROM companies c
INNER JOIN transactions t ON c.company_id = t.business_id
WHERE t.amount BETWEEN 350 AND 400
AND DATE(timestamp) IN ('2015-04-29', '2018-07-20', '2024-03-13')
ORDER BY t.amount DESC;

/*Exercici 3
Necessitem optimitzar l'assignació dels recursos i dependrà de la capacitat operativa que es requereixi,
per la qual cosa et demanen la informació sobre la quantitat de transaccions que realitzen les empreses, 
però el departament de recursos humans és exigent i vol un llistat de les empreses on especifiquis si tenen
igual o més de 400 transaccions o menys.*/

USE db_proyecto;

SELECT 
    c.company_name, 
    COUNT(t.id) AS total_transaccions,
    CASE 
        WHEN COUNT(t.id) >= 400 THEN 'Alta capacitat (>= 400)'
        ELSE 'Baixa capacitat (< 400)'
    END AS categoria_operativa
FROM companies AS c
JOIN transactions AS t ON c.company_id = t.business_id
WHERE t.declined = 0
GROUP BY c.company_id, c.company_name
ORDER BY total_transaccions DESC;


/*Exercici 4
Elimina de la taula transaction el registre amb ID 000447FE-B650-4DCF-85DE-C7ED0EE1CAAD de la base de dades.*/

--Antes de eliminar la fila:
SELECT * FROM transactions 
WHERE id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';

--para eliminarla:
DELETE FROM transactions
WHERE id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';

--select para mostrar que se eliminó:

USE db_proyecto;
SELECT * FROM transactions 
WHERE id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';

/*Exercici 5 
 La secció de màrqueting desitja tenir accés a informació específica per a realitzar anàlisi i estratègies efectives.
 S'ha sol·licitat crear una vista que proporcioni detalls clau sobre les companyies i les seves transaccions.
  Serà necessària que creïs una vista anomenada VistaMarketing que contingui la següent informació: 
Nom de la companyia. Telèfon de contacte. País de residència. Mitjana de compra realitzat per cada companyia. 
Presenta la vista creada, ordenant les dades de major a menor mitjana de compra.*/

--Crear la vista

USE db_proyecto;
DROP VIEW IF EXISTS VistaMarketing;
CREATE VIEW VistaMarketing AS
SELECT 
    c.company_name, 
    c.phone, 
    c.country, 
    ROUND(AVG(t.amount), 2) AS mitjana_compra
FROM companies AS c
JOIN transactions AS t ON c.company_id = t.business_id
GROUP BY c.company_id, c.company_name, c.phone, c.country;

--Consultar y ordenar la vista:

USE db_proyecto;
SELECT * FROM VistaMarketing
ORDER BY mitjana_compra DESC;

--Nivell 3

/*Exercici1: Crea una nova taula que reflecteixi l'estat de les targetes de crèdit basat en si les tres últimes transaccions han estat 
declinades aleshores és inactiu, si almenys una no és rebutjada aleshores és actiu. Partint d’aquesta taula respon:
Quantes targetes estan actives? */

DROP TABLE IF EXISTS card_status;

CREATE TABLE card_status AS
WITH RankedTransactions AS (
    SELECT 
        card_id, 
        declined,
        ROW_NUMBER() OVER (PARTITION BY card_id ORDER BY timestamp DESC) as rn
    FROM transactions
)
SELECT 
    c.id AS card_id,
    CASE 
        WHEN SUM(CASE WHEN rn <= 3 AND declined = 1 THEN 1 ELSE 0 END) = 3 THEN 'inactive'
        ELSE 'active'
    END AS status
FROM credit_cards c
LEFT JOIN RankedTransactions t ON c.id = t.card_id
GROUP BY c.id;

--Se crea la Foreign Key:


ALTER TABLE card_status
ADD CONSTRAINT fk_card_status_id
FOREIGN KEY (card_id) REFERENCES credit_cards(id);

--Consulta de verificación: Listado de tarjetas:

SELECT * FROM card_status;

Consulta final: ¿Cuantas tarjetas estan activas?

SELECT status, COUNT(*) AS total
FROM card_status
GROUP BY status;

/*Exercici 2
Crea una taula amb la qual puguem unir les dades de l'arxiu de products.csv amb la base de dades creada (ja que fins ara no podíem fer-ho), 
tenint en compte que des de transaction tens product_ids. Genera la següent consulta:
Necessitem conèixer el nombre de vegades*/

-- Usamos un Drop table para evitar duplicados.

DROP TABLE IF EXISTS products;

-- Creación de la tabla segun la estructura del CSV
CREATE TABLE products (
    id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10, 2),
    colour VARCHAR(50),
    weight DECIMAL(5, 2),
    warehouse_id VARCHAR(50),
    category VARCHAR(100),
    brand VARCHAR(100),
    cost DECIMAL(10, 2),
    launch_date DATE
);

--Se han de intorducir los datos ´productos.csv´

--Cargar registros a la tabla 'products':


LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/products.csv'
INTO TABLE products
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS
(id, product_name, @v_price, colour, weight, warehouse_id, category, brand, @v_cost, launch_date)
SET 
    price = CAST(REPLACE(@v_price, '$', '') AS DECIMAL(10,2)),
    cost  = CAST(REPLACE(@v_cost, '$', '') AS DECIMAL(10,2));


--Se crea una tabla intermedia 'transaction_product' con las foreign keys:

CREATE TABLE transaction_product (
    transaction_id VARCHAR(50),
    product_id INT,
    CONSTRAINT fk_transaction FOREIGN KEY (transaction_id) REFERENCES transactions(id),
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES products(id)
);

--Insertar:

INSERT INTO transaction_product (transaction_id, product_id)
SELECT t.id, CAST(jt.product_id AS UNSIGNED)
FROM transactions t
CROSS JOIN JSON_TABLE(
    CONCAT('[', t.product_ids, ']'), 
    '$[*]' COLUMNS(product_id VARCHAR(50) PATH '$')
) AS jt
INNER JOIN products p ON CAST(jt.product_id AS UNSIGNED) = p.id
WHERE jt.product_id IS NOT NULL AND jt.product_id <> '';

--Número de veces que ha vendido el producto:

SELECT 
    p.product_name, 
    COUNT(tp.transaction_id) AS total_veces_vendido
FROM products p
LEFT JOIN transaction_product tp ON p.id = tp.product_id
GROUP BY p.id, p.product_name
ORDER BY total_veces_vendido DESC;