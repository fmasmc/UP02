--
-- PostgreSQL database dump
--

\restrict rGppUUP5COns1sqcaVfUNO9AxNUZgnCPgHY00jbQpP0RHjKoYSwavPyUMVsh5pe

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-11-30 22:43:49

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 1228575)
-- Name: cityes; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.cityes (
    id_city integer NOT NULL,
    name text
);


ALTER TABLE public.cityes OWNER TO up02_user;

--
-- TOC entry 219 (class 1259 OID 1228574)
-- Name: cityes_id_city_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.cityes_id_city_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cityes_id_city_seq OWNER TO up02_user;

--
-- TOC entry 3583 (class 0 OID 0)
-- Dependencies: 219
-- Name: cityes_id_city_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.cityes_id_city_seq OWNED BY public.cityes.id_city;


--
-- TOC entry 222 (class 1259 OID 1228583)
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.manufacturers (
    name text,
    id_manufacturer integer NOT NULL
);


ALTER TABLE public.manufacturers OWNER TO up02_user;

--
-- TOC entry 221 (class 1259 OID 1228582)
-- Name: manufacturers_id_manufacturer_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.manufacturers_id_manufacturer_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.manufacturers_id_manufacturer_seq OWNER TO up02_user;

--
-- TOC entry 3584 (class 0 OID 0)
-- Dependencies: 221
-- Name: manufacturers_id_manufacturer_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.manufacturers_id_manufacturer_seq OWNED BY public.manufacturers.id_manufacturer;


--
-- TOC entry 224 (class 1259 OID 1228591)
-- Name: measurement_units; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.measurement_units (
    name text,
    id_unit integer NOT NULL
);


ALTER TABLE public.measurement_units OWNER TO up02_user;

--
-- TOC entry 223 (class 1259 OID 1228590)
-- Name: measurement_units_id_unit_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.measurement_units_id_unit_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.measurement_units_id_unit_seq OWNER TO up02_user;

--
-- TOC entry 3585 (class 0 OID 0)
-- Dependencies: 223
-- Name: measurement_units_id_unit_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.measurement_units_id_unit_seq OWNED BY public.measurement_units.id_unit;


--
-- TOC entry 226 (class 1259 OID 1228599)
-- Name: order_statuses; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.order_statuses (
    status text,
    id_status integer NOT NULL
);


ALTER TABLE public.order_statuses OWNER TO up02_user;

--
-- TOC entry 225 (class 1259 OID 1228598)
-- Name: order_statuses_id_status_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.order_statuses_id_status_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_statuses_id_status_seq OWNER TO up02_user;

--
-- TOC entry 3586 (class 0 OID 0)
-- Dependencies: 225
-- Name: order_statuses_id_status_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.order_statuses_id_status_seq OWNED BY public.order_statuses.id_status;


--
-- TOC entry 228 (class 1259 OID 1228607)
-- Name: orders; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.orders (
    id_order integer NOT NULL,
    order_date date,
    order_delivery_date date,
    id_order_point_adress integer,
    id_user integer,
    retrieval_code integer,
    id_status integer
);


ALTER TABLE public.orders OWNER TO up02_user;

--
-- TOC entry 227 (class 1259 OID 1228606)
-- Name: orders_id_order_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.orders_id_order_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_order_seq OWNER TO up02_user;

--
-- TOC entry 3587 (class 0 OID 0)
-- Dependencies: 227
-- Name: orders_id_order_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.orders_id_order_seq OWNED BY public.orders.id_order;


--
-- TOC entry 230 (class 1259 OID 1228613)
-- Name: orders_point_adresses; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.orders_point_adresses (
    post_index integer,
    id_street integer,
    home_number integer,
    id_point integer NOT NULL
);


ALTER TABLE public.orders_point_adresses OWNER TO up02_user;

--
-- TOC entry 229 (class 1259 OID 1228612)
-- Name: orders_point_adresses_id_point_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.orders_point_adresses_id_point_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_point_adresses_id_point_seq OWNER TO up02_user;

--
-- TOC entry 3588 (class 0 OID 0)
-- Dependencies: 229
-- Name: orders_point_adresses_id_point_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.orders_point_adresses_id_point_seq OWNED BY public.orders_point_adresses.id_point;


--
-- TOC entry 232 (class 1259 OID 1228619)
-- Name: product_categories; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.product_categories (
    category_name text,
    id_category integer NOT NULL
);


ALTER TABLE public.product_categories OWNER TO up02_user;

--
-- TOC entry 231 (class 1259 OID 1228618)
-- Name: product_categories_id_category_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.product_categories_id_category_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_categories_id_category_seq OWNER TO up02_user;

--
-- TOC entry 3589 (class 0 OID 0)
-- Dependencies: 231
-- Name: product_categories_id_category_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.product_categories_id_category_seq OWNED BY public.product_categories.id_category;


--
-- TOC entry 234 (class 1259 OID 1228627)
-- Name: products; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.products (
    article text,
    product_name text,
    id_measurement_unit integer,
    price money,
    id_manufacturer integer,
    id_category integer,
    discount integer,
    stock integer,
    description text,
    picture_name text,
    id_product integer NOT NULL
);


ALTER TABLE public.products OWNER TO up02_user;

--
-- TOC entry 233 (class 1259 OID 1228626)
-- Name: products_id_product_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.products_id_product_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_product_seq OWNER TO up02_user;

--
-- TOC entry 3590 (class 0 OID 0)
-- Dependencies: 233
-- Name: products_id_product_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.products_id_product_seq OWNED BY public.products.id_product;


--
-- TOC entry 235 (class 1259 OID 1228634)
-- Name: products_in_orders; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.products_in_orders (
    id_order integer NOT NULL,
    id_product integer NOT NULL,
    count integer
);


ALTER TABLE public.products_in_orders OWNER TO up02_user;

--
-- TOC entry 237 (class 1259 OID 1228638)
-- Name: streets; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.streets (
    id_city integer,
    street_name text,
    id_street integer NOT NULL
);


ALTER TABLE public.streets OWNER TO up02_user;

--
-- TOC entry 236 (class 1259 OID 1228637)
-- Name: streets_id_street_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.streets_id_street_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.streets_id_street_seq OWNER TO up02_user;

--
-- TOC entry 3591 (class 0 OID 0)
-- Dependencies: 236
-- Name: streets_id_street_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.streets_id_street_seq OWNED BY public.streets.id_street;


--
-- TOC entry 239 (class 1259 OID 1228646)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.suppliers (
    name text,
    id_supplier integer NOT NULL
);


ALTER TABLE public.suppliers OWNER TO up02_user;

--
-- TOC entry 238 (class 1259 OID 1228645)
-- Name: suppliers_id_supplier_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.suppliers_id_supplier_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_id_supplier_seq OWNER TO up02_user;

--
-- TOC entry 3592 (class 0 OID 0)
-- Dependencies: 238
-- Name: suppliers_id_supplier_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.suppliers_id_supplier_seq OWNED BY public.suppliers.id_supplier;


--
-- TOC entry 240 (class 1259 OID 1228653)
-- Name: suppliers_in_product; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.suppliers_in_product (
    id_product integer NOT NULL,
    id_supplier integer NOT NULL
);


ALTER TABLE public.suppliers_in_product OWNER TO up02_user;

--
-- TOC entry 242 (class 1259 OID 1228657)
-- Name: user_roles; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.user_roles (
    role_name text,
    id_role integer NOT NULL
);


ALTER TABLE public.user_roles OWNER TO up02_user;

--
-- TOC entry 241 (class 1259 OID 1228656)
-- Name: user_roles_id_role_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.user_roles_id_role_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_roles_id_role_seq OWNER TO up02_user;

--
-- TOC entry 3593 (class 0 OID 0)
-- Dependencies: 241
-- Name: user_roles_id_role_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.user_roles_id_role_seq OWNED BY public.user_roles.id_role;


--
-- TOC entry 244 (class 1259 OID 1228665)
-- Name: users; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.users (
    id_user_role integer,
    user_surname text,
    user_name text,
    user_patronymic text,
    login text,
    password text,
    id_user integer NOT NULL
);


ALTER TABLE public.users OWNER TO up02_user;

--
-- TOC entry 243 (class 1259 OID 1228664)
-- Name: users_id_user_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.users_id_user_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_user_seq OWNER TO up02_user;

--
-- TOC entry 3594 (class 0 OID 0)
-- Dependencies: 243
-- Name: users_id_user_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.users_id_user_seq OWNED BY public.users.id_user;


--
-- TOC entry 3352 (class 2604 OID 1228578)
-- Name: cityes id_city; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.cityes ALTER COLUMN id_city SET DEFAULT nextval('public.cityes_id_city_seq'::regclass);


--
-- TOC entry 3353 (class 2604 OID 1228586)
-- Name: manufacturers id_manufacturer; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.manufacturers ALTER COLUMN id_manufacturer SET DEFAULT nextval('public.manufacturers_id_manufacturer_seq'::regclass);


--
-- TOC entry 3354 (class 2604 OID 1228594)
-- Name: measurement_units id_unit; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.measurement_units ALTER COLUMN id_unit SET DEFAULT nextval('public.measurement_units_id_unit_seq'::regclass);


--
-- TOC entry 3355 (class 2604 OID 1228602)
-- Name: order_statuses id_status; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.order_statuses ALTER COLUMN id_status SET DEFAULT nextval('public.order_statuses_id_status_seq'::regclass);


--
-- TOC entry 3356 (class 2604 OID 1228610)
-- Name: orders id_order; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.orders ALTER COLUMN id_order SET DEFAULT nextval('public.orders_id_order_seq'::regclass);


--
-- TOC entry 3357 (class 2604 OID 1228616)
-- Name: orders_point_adresses id_point; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.orders_point_adresses ALTER COLUMN id_point SET DEFAULT nextval('public.orders_point_adresses_id_point_seq'::regclass);


--
-- TOC entry 3358 (class 2604 OID 1228622)
-- Name: product_categories id_category; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.product_categories ALTER COLUMN id_category SET DEFAULT nextval('public.product_categories_id_category_seq'::regclass);


--
-- TOC entry 3359 (class 2604 OID 1228630)
-- Name: products id_product; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.products ALTER COLUMN id_product SET DEFAULT nextval('public.products_id_product_seq'::regclass);


--
-- TOC entry 3360 (class 2604 OID 1228641)
-- Name: streets id_street; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.streets ALTER COLUMN id_street SET DEFAULT nextval('public.streets_id_street_seq'::regclass);


--
-- TOC entry 3361 (class 2604 OID 1228649)
-- Name: suppliers id_supplier; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id_supplier SET DEFAULT nextval('public.suppliers_id_supplier_seq'::regclass);


--
-- TOC entry 3362 (class 2604 OID 1228660)
-- Name: user_roles id_role; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.user_roles ALTER COLUMN id_role SET DEFAULT nextval('public.user_roles_id_role_seq'::regclass);


--
-- TOC entry 3363 (class 2604 OID 1228668)
-- Name: users id_user; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.users ALTER COLUMN id_user SET DEFAULT nextval('public.users_id_user_seq'::regclass);


--
-- TOC entry 3553 (class 0 OID 1228575)
-- Dependencies: 220
-- Data for Name: cityes; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.cityes (id_city, name) VALUES (1, 'г. Лесной');


--
-- TOC entry 3555 (class 0 OID 1228583)
-- Dependencies: 222
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Яуза', 1);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Т8 Издательские технологии', 2);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Прогресс книга', 3);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Время', 4);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Лениздат', 5);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Неолит', 6);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Амрита-Русь', 7);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Златоуст', 8);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('Аспект Пресс', 9);
INSERT INTO public.manufacturers (name, id_manufacturer) VALUES ('ВКН', 10);


--
-- TOC entry 3557 (class 0 OID 1228591)
-- Dependencies: 224
-- Data for Name: measurement_units; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.measurement_units (name, id_unit) VALUES ('шт. ', 1);


--
-- TOC entry 3559 (class 0 OID 1228599)
-- Dependencies: 226
-- Data for Name: order_statuses; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.order_statuses (status, id_status) VALUES ('Завершен', 1);
INSERT INTO public.order_statuses (status, id_status) VALUES ('Новый ', 2);


--
-- TOC entry 3561 (class 0 OID 1228607)
-- Dependencies: 228
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (1, '2024-02-27', '2024-04-20', 1, 10, 901, 1);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (2, '2023-09-28', '2024-04-21', 11, 7, 902, 1);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (3, '2024-03-21', '2024-04-22', 2, 8, 903, 1);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (5, '2024-03-17', '2024-04-24', 2, 10, 905, 1);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (6, '2024-03-01', '2024-04-25', 15, 7, 906, 1);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (7, '2024-02-28', '2024-04-26', 3, 8, 907, 1);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (8, '2024-03-31', '2024-04-27', 19, 9, 908, 2);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (9, '2024-04-02', '2024-04-28', 5, 10, 909, 2);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (10, '2024-04-03', '2024-04-29', 19, 10, 910, 2);
INSERT INTO public.orders (id_order, order_date, order_delivery_date, id_order_point_adress, id_user, retrieval_code, id_status) VALUES (13, '2026-11-13', '2026-11-27', 15, 1, 911, 1);


--
-- TOC entry 3563 (class 0 OID 1228613)
-- Dependencies: 230
-- Data for Name: orders_point_adresses; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (420151, 1, 32, 1);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (125061, 2, 8, 2);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (630370, 3, 24, 3);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (400562, 4, 32, 4);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (614510, 5, 47, 5);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (410542, 6, 46, 6);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (620839, 7, 8, 7);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (443890, 8, 1, 8);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (603379, 9, 46, 9);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (603721, 10, 41, 10);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (410172, 11, 13, 11);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (614611, 12, 50, 12);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (454311, 13, 19, 13);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (660007, 14, 19, 14);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (603036, 15, 4, 15);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (394060, 16, 43, 16);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (410661, 17, 50, 17);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (625590, 8, 20, 18);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (625683, 18, NULL, 19);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (450983, 19, 26, 20);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (394782, 20, 3, 21);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (603002, 21, 28, 22);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (450558, 22, 30, 23);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (344288, 20, 1, 24);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (614164, 23, 30, 25);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (394242, 8, 43, 26);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (660540, 24, 25, 27);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (125837, 3, 40, 28);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (125703, 25, 49, 29);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (625283, 26, 46, 30);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (614753, 27, 35, 31);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (426030, 5, 44, 32);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (450375, 28, 44, 33);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (625560, 29, 12, 34);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (630201, 19, 17, 35);
INSERT INTO public.orders_point_adresses (post_index, id_street, home_number, id_point) VALUES (190949, 30, 26, 36);


--
-- TOC entry 3565 (class 0 OID 1228619)
-- Dependencies: 232
-- Data for Name: product_categories; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.product_categories (category_name, id_category) VALUES ('Художественная литература', 1);
INSERT INTO public.product_categories (category_name, id_category) VALUES ('Учебник для вузов', 2);
INSERT INTO public.product_categories (category_name, id_category) VALUES ('Хрестоматия', 3);
INSERT INTO public.product_categories (category_name, id_category) VALUES ('Учебное пособие', 4);


--
-- TOC entry 3567 (class 0 OID 1228627)
-- Dependencies: 234
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('А112Т4', 'Прокляты и убиты', 1, '$585.00', 1, 1, 25, 6, 'Роман-эпопею "Прокляты и убиты" Виктора Астафьева по праву считают одним из самых сильных и пронзительных произведений отечественной военной прозы.', '1.jpg', 1);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('G843H5', 'Тайны и загадки отца БраунаТайны и загадки отца Брауна', 1, '$193.00', 1, 1, 30, 9, 'Гилберт Кит Честертон — признанный классик английской литературы, один из самых ярких писателей первой половины XX века. Классикой стали его романы и многочисленные эссе, однако любовь массового читателя принесли ему рассказы об отце Брауне, тихом, застенчивом священнике, мастерски раскрывающем наиболее запутанные загадки и преступления. ', '2.jpg', 2);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('D325D4', 'Девайс', 1, '$1,599.00', 2, 1, 5, 12, 'Молодой фрилансер Захар Скаро устраивается на очередную подработку. Задача, казалось бы, тривиальная: тестирование нового устройства. Вот только вопрос в том, тестированием какой реальности занимается этот новый Девайс?', '3.jpg', 3);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('S432T5', 'Необыкновенное обыкновенное чудо. Школьные истории', 1, '$549.00', 2, 1, 15, 15, NULL, '4.jpg', 4);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('F325D4', 'Чук и Гек', 1, '$209.00', 2, 1, 18, 3, 'В книгу вошли повести и рассказы Аркадия Петровича Гайдара: "Чук и Гек", "Горячий камень" и "Сказка о военной тайне, о Мальчише-Кибальчише и его твердом слове"', '5.jpg', 5);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('G432G6', 'Информационная безопасность. Национальные стандарты Российской Федерации. 3-е издание. Учебное пособие', 1, '$3,899.00', 3, 2, 22, 3, 'В учебном пособии рассмотрено более 300 действующих открытых документов национальной системы стандартизации Российской Федерации, включая международные и межгосударственные стандарты в области информационной безопасности по состоянию на начало 2023 года.', '6.jpg', 6);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('H542F5', 'Linux. Командная строка. Лучшие практики', 1, '$1,799.00', 3, 2, 4, 5, 'Перейдите на новый уровень работы в Linux! Если вы системный администратор, разработчик программного обеспечения, SRE-инженер или пользователь Linux, книга поможет вам работать быстрее, элегантнее и эффективнее. ', '7.jpg', 7);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('C346F5', 'Квантовые миры и возникновение пространства-времени', 1, '$1,349.00', 3, 2, 5, 4, 'Шон Кэрролл — физик-теоретик и один из самых известных в мире популяризаторов науки — заставляет нас по-новому взглянуть на физику. Столкновение с главной загадкой квантовой механики полностью поменяет наши представления о пространстве и времени.', '8.jpg', 8);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('F256G6', 'Вселенная. Происхождение жизни, смысл нашего существования и огромный космос', 1, '$1,799.00', 3, 2, 6, 2, 'Знаменитый физик Шон Кэрролл в свойственной ему увлекательной манере объясняет принципы, которые лежат в основах научных революций от Дарвина до Эйнштейна, и показывает как невероятные научные открытия последнего столетия изменили наш мир.', NULL, 9);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('J532V5', 'Пушкин. Бродский. Империя и судьба. В 2-х томах (комплект из 2-х книг)', 1, '$529.00', 4, 3, 8, 6, 'Первая книга двухтомника «Пушкин. Бродский. Империя и судьба» пронизана пушкинской темой. Пушкин — «певец империи и свободы» — присутствует даже там, где он впрямую не упоминается, ибо его судьба, как и судьба других героев книги, органично связана с трагедией великой империи.', '10.jpg', 10);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('G643F4', 'Иосиф Бродский. Избранные эссе (комплект из 6-ти книг)', 1, '$4,925.00', 5, 3, 2, 24, 'Шесть сборников избранных эссе Иосифа Бродского (1940-1996), великого поэта, драматурга, мыслителя, лауреата Нобелевской премии по литературе (1987): «Будущее или далекое прошлое», «Верь своей боли», «Как читать книгу», «О русской литературе», «О тирании», «Путеводитель по переименованному городу». Все тексты представлены на английском языке и в переводе на русский и открывают автора не только как поэта, но как историка, критика, и глубокого и ироничного мыслителя.', '11.jpg', 11);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('J326V5', 'Тысячелетие императорской керамикиv', 1, '$2,599.00', 5, 3, 5, 4, 'Фарфор стал величайшим символом китайской культуры. Это одно из выдающихся изобретений, внесших неоценимый вклад в мировую цивилизацию. ', '12.jpg', 12);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('J632F6', 'Вечные спутники: Портреты из всемирной литературы', 1, '$1,599.00', 5, 3, 0, 6, 'Книга "Вечные спутники" - это цикл критических очерков о культуре и великих литераторах, сопровождавших жизнь и творчество русского писателя, поэта, литературного критика и общественного деятеля Дмитрия Мережковского (1865–1941). ', '13.jpg', 13);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('G632H6', 'Формирование литературной репутации Н.Г.Чернышевского в ХIX-XXI веках', 1, '$1,349.00', 6, 3, 2, 8, 'Монография Д. А. Щербакова - новаторская. Поэтапно рассмотрены не только многочисленные суждения известных отечественных и зарубежных критиков, литературоведов, философов и политиков, различным образом характеризовавших Н. Г. Чернышевского в связи и вне связи со знаменитым романом "Что делать? ', '14.jpg', 14);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('M642E5', 'Теория искусства. Краткий путеводитель', 1, '$879.00', 6, 3, 3, 2, NULL, '15.jpg', 15);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('G543F5', 'Религиозные верования с древнейших времен до наших дней', 1, '$879.00', 7, 3, 4, 6, 'Настоящее издание представляет собой сборник переводов лекций по истории дохристианских и нехристианских религий, прочитанных в Лондоне в период с 1888 по 1891 гг. авторитетными исследователями данного раздела религиоведения. ', '16.jpg', 16);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('B653G6', 'Русский язык: Первые шаги. Часть 3. Учебное пособие', 1, '$2,699.00', 8, 4, 8, 9, 'Пособие является завершающей частью учебного комплекса. Третья часть содержит 10 уроков (21-30, последний-повторительный). Усвоение лексико-грамматического материала рассчитано примерно на 200-240 часов аудиторных занятий. ', '17.jpg', 17);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('J735J7', 'Синтетический образ индивидуального психического мира', 1, '$1,099.00', 8, 3, 9, 4, 'Психика подобна определенным объектам, это фиксируют сами люди в языке и искусстве. В данном исследовании рассматриваются в этом плане образы сосуда, воронки, дерева и крепости.', '18.jpg', 18);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('H436H7', 'Английский язык в спорте: Учебное пособие', 1, '$1,999.00', 9, 4, 2, 0, 'Учебное пособие подготовлено для слушателей, изу чающих английский язык как язык специальности', '19.jpg', 19);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('H475R5', 'Лексика и грамматика современного китайского языка (к тому II учебника «Новый практический курс китайского языка» под редакцией Лю Сюня): учебное пособие', 1, '$608.00', 10, 4, 25, 12, 'Пособие выступает дополнением ко второму тому учебника «Новый практический курс китайского языка» (под редакцией Лю Сюня). ', '20.jpg', 20);
INSERT INTO public.products (article, product_name, id_measurement_unit, price, id_manufacturer, id_category, discount, stock, description, picture_name, id_product) VALUES ('test', 'test', 1, '$8,999.00', 7, 4, 12, 3, 'test', '79279c59-a7fd-4bdf-acaa-92cd544c6161.jpg', 22);


--
-- TOC entry 3568 (class 0 OID 1228634)
-- Dependencies: 235
-- Data for Name: products_in_orders; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (1, 1, 2);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (1, 2, 2);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (2, 2, 1);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (2, 1, 1);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (3, 3, 10);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (3, 4, 10);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (5, 6, 20);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (5, 7, 20);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (6, 1, 2);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (6, 2, 2);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (7, 8, 3);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (7, 9, 3);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (8, 5, 1);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (8, 6, 1);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (9, 10, 5);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (9, 9, 1);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (10, 9, 5);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (10, 10, 5);
INSERT INTO public.products_in_orders (id_order, id_product, count) VALUES (13, 22, 1);


--
-- TOC entry 3570 (class 0 OID 1228638)
-- Dependencies: 237
-- Data for Name: streets; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Вишневая', 1);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Подгорная', 2);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Шоссейная', 3);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Зеленая', 4);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Маяковского', 5);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Светлая', 6);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Цветочная', 7);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Коммунистическая', 8);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Спортивная', 9);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Гоголя', 10);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Северная', 11);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Молодежная', 12);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Новая', 13);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Октябрьская', 14);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Садовая', 15);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Фрунзе', 16);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Школьная', 17);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. 8 Марта', 18);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Комсомольская', 19);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Чехова', 20);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Дзержинского', 21);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Набережная', 22);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, '  ул. Степная', 23);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Солнечная', 24);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Партизанская', 25);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Победы', 26);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Полевая', 27);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, 'ул. Клубная', 28);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Некрасова', 29);
INSERT INTO public.streets (id_city, street_name, id_street) VALUES (1, ' ул. Мичурина', 30);


--
-- TOC entry 3572 (class 0 OID 1228646)
-- Dependencies: 239
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.suppliers (name, id_supplier) VALUES ('Виктор Астафьев', 1);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Гилберт Кит Честертон', 2);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Кирилл Каланджи', 3);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Людмила Улицкая', 4);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Аркадий Гайдар', 5);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Юрий Родичев', 6);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Дэниел Джей Барретт', 7);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Шон Кэрролл', 8);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Яков Гордин', 9);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Иосиф Бродский', 10);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Янь Чуннянь', 11);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Дмитрий Мережковский', 12);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Дмитрий Щербаков', 13);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Роджер Осборн', 14);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Любовь Беликова', 15);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Сергей Моргачев', 16);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Екатерина Габарта', 17);
INSERT INTO public.suppliers (name, id_supplier) VALUES ('Татьяна Лопаткина', 18);
INSERT INTO public.suppliers (name, id_supplier) VALUES (' Дэн Стерджис', 19);
INSERT INTO public.suppliers (name, id_supplier) VALUES (' Инна Ерофеева', 20);
INSERT INTO public.suppliers (name, id_supplier) VALUES (' Татьяна Шутова', 21);
INSERT INTO public.suppliers (name, id_supplier) VALUES (' Ирина Игнатьева', 22);
INSERT INTO public.suppliers (name, id_supplier) VALUES (' Софья Маннапова', 23);


--
-- TOC entry 3573 (class 0 OID 1228653)
-- Dependencies: 240
-- Data for Name: suppliers_in_product; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (1, 1);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (2, 2);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (3, 3);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (4, 4);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (5, 5);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (6, 6);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (7, 7);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (8, 8);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (9, 8);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (10, 9);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (11, 10);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (12, 11);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (13, 12);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (14, 13);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (15, 14);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (15, 19);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (16, 13);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (17, 15);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (17, 20);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (17, 21);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (18, 16);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (19, 17);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (19, 22);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (20, 18);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (20, 23);
INSERT INTO public.suppliers_in_product (id_product, id_supplier) VALUES (22, 20);


--
-- TOC entry 3575 (class 0 OID 1228657)
-- Dependencies: 242
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.user_roles (role_name, id_role) VALUES ('Администратор', 1);
INSERT INTO public.user_roles (role_name, id_role) VALUES ('Менеджер', 2);
INSERT INTO public.user_roles (role_name, id_role) VALUES ('Авторизированный клиент', 3);


--
-- TOC entry 3577 (class 0 OID 1228665)
-- Dependencies: 244
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (1, 'Никифорова', 'Анна', 'Семеновна', '94d5ous@gmail.com', 'uzWC67', 1);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (1, 'Стелина', 'Евгения', 'Петровна', 'uth4iz@mail.com', '2L6KZG', 2);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (1, 'Михайлюк', 'Анна', 'Вячеславовна', '5d4zbu@tutanota.com', 'rwVDh9', 3);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (2, 'Ситдикова', 'Елена', 'Анатольевна', 'ptec8ym@yahoo.com', 'LdNyos', 4);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (2, 'Ворсин', 'Петр', 'Евгеньевич', '1qz4kw@mail.com', 'gynQMT', 5);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (2, 'Старикова', 'Елена', 'Павловна', '4np6se@mail.com', 'AtnDjr', 6);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (3, 'Никифорова', 'Весения', 'Николаевна', 'yzls62@outlook.com', 'JlFRCZ', 7);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (3, 'Сазонов', 'Руслан', 'Германович', '1diph5e@tutanota.com', '8ntwUp', 8);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (3, 'Одинцов', 'Серафим', 'Артёмович', 'tjde7c@yahoo.com', 'YOyhfR', 9);
INSERT INTO public.users (id_user_role, user_surname, user_name, user_patronymic, login, password, id_user) VALUES (3, 'Степанов', 'Михаил', 'Артёмович', 'wpmrc3do@tutanota.com', 'RSbvHv', 10);


--
-- TOC entry 3595 (class 0 OID 0)
-- Dependencies: 219
-- Name: cityes_id_city_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.cityes_id_city_seq', 1, false);


--
-- TOC entry 3596 (class 0 OID 0)
-- Dependencies: 221
-- Name: manufacturers_id_manufacturer_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.manufacturers_id_manufacturer_seq', 1, false);


--
-- TOC entry 3597 (class 0 OID 0)
-- Dependencies: 223
-- Name: measurement_units_id_unit_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.measurement_units_id_unit_seq', 1, false);


--
-- TOC entry 3598 (class 0 OID 0)
-- Dependencies: 225
-- Name: order_statuses_id_status_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.order_statuses_id_status_seq', 1, false);


--
-- TOC entry 3599 (class 0 OID 0)
-- Dependencies: 227
-- Name: orders_id_order_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.orders_id_order_seq', 13, true);


--
-- TOC entry 3600 (class 0 OID 0)
-- Dependencies: 229
-- Name: orders_point_adresses_id_point_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.orders_point_adresses_id_point_seq', 1, false);


--
-- TOC entry 3601 (class 0 OID 0)
-- Dependencies: 231
-- Name: product_categories_id_category_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.product_categories_id_category_seq', 1, false);


--
-- TOC entry 3602 (class 0 OID 0)
-- Dependencies: 233
-- Name: products_id_product_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.products_id_product_seq', 22, true);


--
-- TOC entry 3603 (class 0 OID 0)
-- Dependencies: 236
-- Name: streets_id_street_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.streets_id_street_seq', 1, false);


--
-- TOC entry 3604 (class 0 OID 0)
-- Dependencies: 238
-- Name: suppliers_id_supplier_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.suppliers_id_supplier_seq', 1, false);


--
-- TOC entry 3605 (class 0 OID 0)
-- Dependencies: 241
-- Name: user_roles_id_role_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.user_roles_id_role_seq', 1, false);


--
-- TOC entry 3606 (class 0 OID 0)
-- Dependencies: 243
-- Name: users_id_user_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.users_id_user_seq', 1, false);


--
-- TOC entry 3365 (class 2606 OID 1228692)
-- Name: cityes cityes_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.cityes
    ADD CONSTRAINT cityes_pk PRIMARY KEY (id_city);


--
-- TOC entry 3367 (class 2606 OID 1228694)
-- Name: manufacturers manufacturers_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pk PRIMARY KEY (id_manufacturer);


--
-- TOC entry 3369 (class 2606 OID 1228696)
-- Name: measurement_units measurement_units_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.measurement_units
    ADD CONSTRAINT measurement_units_pk PRIMARY KEY (id_unit);


--
-- TOC entry 3371 (class 2606 OID 1228699)
-- Name: order_statuses order_statuses_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.order_statuses
    ADD CONSTRAINT order_statuses_pk PRIMARY KEY (id_status);


--
-- TOC entry 3373 (class 2606 OID 1228734)
-- Name: orders orders_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pk PRIMARY KEY (id_order);


--
-- TOC entry 3375 (class 2606 OID 1228701)
-- Name: orders_point_adresses orders_point_adresses_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.orders_point_adresses
    ADD CONSTRAINT orders_point_adresses_pk PRIMARY KEY (id_point);


--
-- TOC entry 3377 (class 2606 OID 1228703)
-- Name: product_categories product_categories_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.product_categories
    ADD CONSTRAINT product_categories_pk PRIMARY KEY (id_category);


--
-- TOC entry 3381 (class 2606 OID 1228710)
-- Name: products_in_orders products_in_orders_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.products_in_orders
    ADD CONSTRAINT products_in_orders_pk PRIMARY KEY (id_product, id_order);


--
-- TOC entry 3379 (class 2606 OID 1228736)
-- Name: products products_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pk PRIMARY KEY (id_product);


--
-- TOC entry 3383 (class 2606 OID 1228712)
-- Name: streets streets_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.streets
    ADD CONSTRAINT streets_pk PRIMARY KEY (id_street);


--
-- TOC entry 3387 (class 2606 OID 1228723)
-- Name: suppliers_in_product suppliers_in_product_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.suppliers_in_product
    ADD CONSTRAINT suppliers_in_product_pk PRIMARY KEY (id_supplier, id_product);


--
-- TOC entry 3385 (class 2606 OID 1228719)
-- Name: suppliers suppliers_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pk PRIMARY KEY (id_supplier);


--
-- TOC entry 3389 (class 2606 OID 1228725)
-- Name: user_roles user_roles_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pk PRIMARY KEY (id_role);


--
-- TOC entry 3391 (class 2606 OID 1228727)
-- Name: users users_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pk PRIMARY KEY (id_user);


--
-- TOC entry 3392 (class 2606 OID 1228755)
-- Name: orders orders_order_statuses_id_status_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_order_statuses_id_status_fk FOREIGN KEY (id_status) REFERENCES public.order_statuses(id_status);


--
-- TOC entry 3393 (class 2606 OID 1228745)
-- Name: orders orders_orders_point_adresses_id_point_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_orders_point_adresses_id_point_fk FOREIGN KEY (id_order_point_adress) REFERENCES public.orders_point_adresses(id_point);


--
-- TOC entry 3395 (class 2606 OID 1228737)
-- Name: orders_point_adresses orders_point_adresses_streets_id_street_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.orders_point_adresses
    ADD CONSTRAINT orders_point_adresses_streets_id_street_fk FOREIGN KEY (id_street) REFERENCES public.streets(id_street);


--
-- TOC entry 3394 (class 2606 OID 1228750)
-- Name: orders orders_users_id_user_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_users_id_user_fk FOREIGN KEY (id_user) REFERENCES public.users(id_user);


--
-- TOC entry 3399 (class 2606 OID 1228787)
-- Name: products_in_orders products_in_orders_orders_id_order_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.products_in_orders
    ADD CONSTRAINT products_in_orders_orders_id_order_fk FOREIGN KEY (id_order) REFERENCES public.orders(id_order);


--
-- TOC entry 3400 (class 2606 OID 1228792)
-- Name: products_in_orders products_in_orders_products_id_product_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.products_in_orders
    ADD CONSTRAINT products_in_orders_products_id_product_fk FOREIGN KEY (id_product) REFERENCES public.products(id_product);


--
-- TOC entry 3396 (class 2606 OID 1228760)
-- Name: products products_manufacturers_id_manufacturer_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_manufacturers_id_manufacturer_fk FOREIGN KEY (id_manufacturer) REFERENCES public.manufacturers(id_manufacturer);


--
-- TOC entry 3397 (class 2606 OID 1228765)
-- Name: products products_measurement_units_id_unit_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_measurement_units_id_unit_fk FOREIGN KEY (id_measurement_unit) REFERENCES public.measurement_units(id_unit);


--
-- TOC entry 3398 (class 2606 OID 1228770)
-- Name: products products_product_categories_id_category_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_product_categories_id_category_fk FOREIGN KEY (id_category) REFERENCES public.product_categories(id_category);


--
-- TOC entry 3401 (class 2606 OID 1228713)
-- Name: streets streets_cityes_id_city_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.streets
    ADD CONSTRAINT streets_cityes_id_city_fk FOREIGN KEY (id_city) REFERENCES public.cityes(id_city);


--
-- TOC entry 3402 (class 2606 OID 1228777)
-- Name: suppliers_in_product suppliers_in_product_products_id_product_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.suppliers_in_product
    ADD CONSTRAINT suppliers_in_product_products_id_product_fk FOREIGN KEY (id_product) REFERENCES public.products(id_product);


--
-- TOC entry 3403 (class 2606 OID 1228782)
-- Name: suppliers_in_product suppliers_in_product_suppliers_id_supplier_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.suppliers_in_product
    ADD CONSTRAINT suppliers_in_product_suppliers_id_supplier_fk FOREIGN KEY (id_supplier) REFERENCES public.suppliers(id_supplier);


--
-- TOC entry 3404 (class 2606 OID 1228728)
-- Name: users users_user_roles_id_role_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_user_roles_id_role_fk FOREIGN KEY (id_user_role) REFERENCES public.user_roles(id_role);


-- Completed on 2026-11-30 22:43:50

--
-- PostgreSQL database dump complete
--

\unrestrict rGppUUP5COns1sqcaVfUNO9AxNUZgnCPgHY00jbQpP0RHjKoYSwavPyUMVsh5pe

