INSERT INTO person (person_id, first_name, last_name, email, phone_number) VALUES
(1, 'Sadie', 'Farnsworth', 'sfarnsworth@gmail.com', '1234567892'),
(2, 'Annika', 'Dean', 'adean@gmail.com', '8789623456'),
(3, 'Taylor', 'Bair', 'tbair@gmail.com', '0987654321'),
(4, 'Afton', 'Daniels', 'adaniels@gmail.com', '0897654321'),
(5, 'Denisse', 'Sanchez', 'dsanchez@gmail.com', '1859236492'),
(6, 'Brooklyn', 'Larsen', 'blarsen@gmail.com', '9369765142'),
(7, 'Annette', 'Chapa', 'achapa@gmail.com', '0798543222'),
(8, 'Audrey', 'Iverson', 'aiverson@gmail.com', '8886665554'),
(9, 'Kaitlyn', 'Stout', 'kstout@gmail.com', '7774443332'),
(10, 'Maya', 'Davidson', 'mdavidson@gmail.com', '9996665553'),
(11, 'Michael', 'Wilson', 'mwilson@gmail.com', '2223334445');

INSERT INTO artist (artist_id, alias, commission_rate) VALUES
(1, 'sfarnsworth', 80.00),
(2, 'adean', 75.00),
(3, 'tbair', 40.00),
(4, 'adaniels', 90.00),
(8, 'aiverson', 100.00),
(10, 'mdavidson', 45.00);

INSERT INTO medium (medium_id, medium_name) VALUES
(1, 'Acrylic'),
(2, 'Watercolor'),
(3, 'Oil'),
(4, 'Wood'),
(5, 'Clay'),
(6, 'Metal');

INSERT INTO dimension (dimension_id, len, width, height) VALUES
(1, 16, 2, 30),
(2, 30, 1, 36),
(3, 16, 5, 20),
(4, 4, 2, 6),
(5, 11.5, 1, 8);

INSERT INTO status_art (status_id, status_name) VALUES
(1, 'Available'),
(2, 'Unavailable'),
(3, 'Sold'),
(4, 'Gifted'),
(5, 'Destroyed');

INSERT INTO artwork (art_id, artist_id, title, medium_id, 
                   dimension_id, status_id, date_created) VALUES
(1, 1, 'Moonlight Wolves', 4, 1, 1, '2022-01-05'),
(2, 2, 'Midnight Battles', 1, 2, 3, '2022-02-22'),
(3, 3, 'Robotic Vision', 6, 3, 4, '2024-03-06'),
(4, 2, 'Waterfall', 2, 4, 5, '2024-04-05'),
(5, 1, 'Dawn of the Owls', 2, 1, 4, '2020-05-05'),
(6, 3, 'Dominican Faceless Doll', 5, 4, 3, '2020-06-05'),
(7, 10, 'Sunset on the Beach', 1, 3, 1, '2022-01-29'),
(8, 10, 'Lilac Dreams', 4, 4, 4, '2022-08-30'),
(9, 4, 'The Eve of a Hero', 6, 2, 5, '2022-09-13'),
(10, 1, 'Passing of a Butterfly', 1, 2, 1, '2022-10-10'),
(11, 1, 'Prancing Ponies', 2, 3, 1, '2021-02-08'),
(12, 10, 'Frequent Fliers', 5, 4, 3, '2022-01-05');

INSERT INTO artwork_financials (art_id, listed_price, cost_of_materials) VALUES
(1, 100.45, 25.4),
(2, 25.00, 50.00),
(3, 987.99, 50.00),
(4, 123.00, 10.00),
(5, 500.00, 100.00),
(6, 10.00, 20.00),
(7, 1500.00, 200.00),
(8, 500.00, 100.00),
(9, 123.45, 15.00),
(10, 80.00, 12.00),
(11, 82.99, 5.00),
(12, 100.99, 25.00);

INSERT INTO address (address_id, street, city, us_state, zip) VALUES
(1, '78 N 6789 W', 'Denver', 'CO', '80123'),
(2, '687 E Robin St', 'Boston', 'MA', '02108'),
(3, '7654 N Autumn Lane', 'Boston', 'MA', '02111'),
(4, '6677 S Forest Rd', 'Salt Lake City', 'UT', '84044'),
(5, '1255 W Bowles Ct', 'Olympia', 'WA', '98501'),
(6, '789 S 9876 E', 'New Haven', 'CT', '06501'),
(7, '3467 E Summer St', 'Houston', 'TX', '77002'),
(8, '976 W Park Ct', 'Fort Collins', 'CO', '80521');

INSERT INTO card_type (card_type_id, type_name) VALUES
(1, 'Discover'),
(2, 'MasterCard'),
(3, 'Visa'),
(4, 'American Express');

INSERT INTO card (card_id, is_credit, card_type_id, listed_name,
                  encrypted_card_number, encrypted_code, 
                  expiration_date) VALUES
(1, 1, 1, 'Annika T Dean', 'AJDFJLSKDFLKSDFJLSDKJFLKJDKS',
         '123123jk123', '2028-01-01'),
(2, 0, 1, 'Taylor Bair', 'SLDKFLSIUDFLDSFKJLSDKFJSDFJSL',
        '9dflaksdfjlskd', '2028-01-01'),
(3, 1, 2, 'Afton Daniels','LSDKFLNMFNLISDLFSKD<SDJFKJSDL',
        '8i3j4kjwwf', '2028-08-01'),
(4, 1, 2, 'Denisse G Sanchez','SIELKSDFLSDKFJLSDJKSLDFJK',
        '123jkjdflsk', '2027-05-01'),
(5, 0, 3, 'Brooklyn Larsen', 'SDLFKLSJFKDSJFLSDFJKSDJLD',
        '123kjdhfsf', '2022-10-01'),
(6, 1, 3, 'Kaitlyn B Stout','SDFJSDFHJSDFKSDHIUIENSMEFJJ',
        '0sudfhsljkd3', '2026-09-01'),
(7, 1, 3, 'Michael Wilson','POWKENRUISDFNKJYUERKEJJEHRJE',
        '3783434hkh', '2026-09-01'),
(8, 1, 2, 'Andrew McDonald','QJKJDFSODIFSDLKFJSDKFJKLSDK',
    '23489327jdfhsjkf', '2030-02-01');

INSERT INTO client (client_id, card_id, address_id) VALUES
(2, 1, 8),
(3, 2, 7),
(4, 3, 6),
(5, 4, 5),
(6, 5, 4),
(9, 6, 3),
(11, 7, 2);

INSERT INTO art_sale (sale_id, art_id, client_id, price_sold, 
                      sale_date) VALUES
(1, 1, 2, 100.45, '2025-02-01'),
(2, 2, 4, 25.00, '2025-02-01'),
(3, 3, 11, 1000.00, '2030-04-21'),
(4, 4, 6, 100.00, '2025-02-26'),
(5, 5, 9, 75.00, '2025-12-31'),
(6, 6, 5, 35.00, '2024-02-01'),
(7, 7, 3, 1500.00, '2024-02-05'),
(8, 8, 4, 500.00, '2024-06-01'),
(9, 9, 2, 150.00, '2023-11-29'),
(10, 10, 2, 150.00, '2025-08-22'),
(11, 11, 2, 82.99, '2024-06-02');