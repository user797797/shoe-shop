CREATE TABLE IF NOT EXISTS public.order_items
(
    order_item_id serial NOT NULL,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL,
    PRIMARY KEY (order_item_id)
);

CREATE TABLE IF NOT EXISTS public.orders
(
    order_id serial NOT NULL,
    order_date date,
    delivery_date date,
    pickup_point_id integer,
    user_id integer,
    pickup_code integer NOT NULL,
    article character varying(50) NOT NULL,
    status character varying(50) NOT NULL,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT pickup_unique UNIQUE (pickup_code)
);

CREATE TABLE IF NOT EXISTS public.pickup_points
(
    point_id serial NOT NULL,
    point_address character varying(500) NOT NULL,
    CONSTRAINT pickup_points_pkey PRIMARY KEY (point_id),
    CONSTRAINT pickup_points_point_address_key UNIQUE (point_address)
);

CREATE TABLE IF NOT EXISTS public.products
(
    id serial NOT NULL,
    article character varying(50) NOT NULL,
    product_name character varying(255) NOT NULL,
    unit character varying(20) NOT NULL,
    price numeric(10, 2) NOT NULL,
    supplier character varying(50) NOT NULL,
    manufacturer character varying(50) NOT NULL,
    category character varying(50) NOT NULL,
    discount integer NOT NULL DEFAULT 0,
    stock_quantity integer NOT NULL DEFAULT 0,
    description text NOT NULL,
    photo character varying(255),
    CONSTRAINT products_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.users
(
    user_id serial NOT NULL,
    full_name character varying(255) NOT NULL,
    login character varying(255) NOT NULL,
    user_password character varying(255) NOT NULL,
    role character varying(100) NOT NULL,
    CONSTRAINT users_pkey PRIMARY KEY (user_id)
);
