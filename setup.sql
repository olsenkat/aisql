create table person (
    person_id integer primary key,
    first_name varchar(25) not null,
    last_name varchar(25) not null,
    email varchar(50) not null,
    phone_number char(10) not null
);

create table artist (
    artist_id integer primary key,
    alias varchar(25) not null UNIQUE,
    artist_statement text,
    commission_rate decimal(5,2) not null default 100.00,
    foreign key (artist_id) references person (person_id)
);

create table medium (
    medium_id integer primary key,
    medium_name varchar(25) not null UNIQUE
);

create table dimension (
    dimension_id integer primary key,
    len decimal(5,2) not null,
    width decimal(5,2) not null default 1,
    height decimal(5,2) not null,
    UNIQUE(len, width, height)
);

create table status_art (
    status_id integer primary key,
    status_name varchar(25) not null UNIQUE
);

create table artwork (
    art_id integer primary key,
    artist_id integer not null,
    title varchar(50) not null,
    description text,
    medium_id integer not null,
    dimension_id integer not null,
    status_id integer not null,
    date_created date not null,
    foreign key (artist_id) references artist (artist_id),
    foreign key (medium_id) references medium (medium_id),
    foreign key (dimension_id) references dimension (dimension_id),
    foreign key (status_id) references status_art (status_id)
);

create table artwork_financials (
    art_id integer primary key,
    listed_price decimal(8,2) not null,
    cost_of_materials decimal(8,2) not null,
    foreign key (art_id) references artwork (art_id)
);

create table address (
    address_id integer primary key,
    street varchar(50) not null,
    city varchar(50) not null,
    us_state char(2) not null,
    zip char(5) not null
);

create table card_type (
    card_type_id integer primary key,
    type_name varchar(25) not null UNIQUE
);

create table card (
    card_id integer primary key,
    is_credit boolean not null default true,
    card_type_id integer not null,
    listed_name varchar(25) not null,
    encrypted_card_number varchar(25) not null,
    encrypted_code varchar(25) not null,
    expiration_date date not null,
    foreign key (card_type_id) references card_type (card_type_id)
);

create table client (
    client_id integer primary key,
    card_id integer not null,
    address_id integer not null,
    foreign key (client_id) references person (person_id),
    foreign key (card_id) references card (card_id),
    foreign key (address_id) references address (address_id)

);

create table art_sale (
    sale_id integer primary key,
    art_id integer not null,
    client_id integer not null,
    price_sold decimal(8,2) not null,
    sale_date date not null,
    foreign key (art_id) references artwork (art_id),
    foreign key (client_id) references client (client_id),
    UNIQUE(art_id, client_id)
);

