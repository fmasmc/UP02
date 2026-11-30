--
-- PostgreSQL database dump
--

\restrict yXWvJisaEteTe1MKWmF3bWGpEFcHviLaUuWGmchMSK7Aj1FNaVAlBMhZn0m2Wuy

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-11-30 23:46:26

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
-- TOC entry 220 (class 1259 OID 1229837)
-- Name: Adress; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Adress" (
    post_index integer,
    id_street integer,
    home_number integer,
    id integer NOT NULL
);


ALTER TABLE public."Adress" OWNER TO up02_user;

--
-- TOC entry 219 (class 1259 OID 1229836)
-- Name: Adress_id_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Adress_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Adress_id_seq" OWNER TO up02_user;

--
-- TOC entry 3575 (class 0 OID 0)
-- Dependencies: 219
-- Name: Adress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Adress_id_seq" OWNED BY public."Adress".id;


--
-- TOC entry 222 (class 1259 OID 1229843)
-- Name: Cities; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Cities" (
    id_city integer NOT NULL,
    name text
);


ALTER TABLE public."Cities" OWNER TO up02_user;

--
-- TOC entry 221 (class 1259 OID 1229842)
-- Name: Cities_id_city_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Cities_id_city_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Cities_id_city_seq" OWNER TO up02_user;

--
-- TOC entry 3576 (class 0 OID 0)
-- Dependencies: 221
-- Name: Cities_id_city_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Cities_id_city_seq" OWNED BY public."Cities".id_city;


--
-- TOC entry 224 (class 1259 OID 1229851)
-- Name: Manufacturer; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Manufacturer" (
    name text,
    id_supplier integer NOT NULL
);


ALTER TABLE public."Manufacturer" OWNER TO up02_user;

--
-- TOC entry 223 (class 1259 OID 1229850)
-- Name: Manufacturer_id_supplier_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Manufacturer_id_supplier_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Manufacturer_id_supplier_seq" OWNER TO up02_user;

--
-- TOC entry 3577 (class 0 OID 0)
-- Dependencies: 223
-- Name: Manufacturer_id_supplier_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Manufacturer_id_supplier_seq" OWNED BY public."Manufacturer".id_supplier;


--
-- TOC entry 226 (class 1259 OID 1229859)
-- Name: Order; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Order" (
    article text,
    order_date date,
    delivery_date date,
    adress integer,
    "user" integer,
    obtaining_code integer,
    order_state integer,
    id_order integer NOT NULL
);


ALTER TABLE public."Order" OWNER TO up02_user;

--
-- TOC entry 225 (class 1259 OID 1229858)
-- Name: Order_id_order_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Order_id_order_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Order_id_order_seq" OWNER TO up02_user;

--
-- TOC entry 3578 (class 0 OID 0)
-- Dependencies: 225
-- Name: Order_id_order_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Order_id_order_seq" OWNED BY public."Order".id_order;


--
-- TOC entry 241 (class 1259 OID 1229922)
-- Name: Order_products; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Order_products" (
    product_id integer NOT NULL,
    order_id integer NOT NULL,
    avaible_quantity integer
);


ALTER TABLE public."Order_products" OWNER TO up02_user;

--
-- TOC entry 228 (class 1259 OID 1229867)
-- Name: Order_status; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Order_status" (
    name text,
    id_status integer NOT NULL
);


ALTER TABLE public."Order_status" OWNER TO up02_user;

--
-- TOC entry 227 (class 1259 OID 1229866)
-- Name: Order_status_id_status_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Order_status_id_status_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Order_status_id_status_seq" OWNER TO up02_user;

--
-- TOC entry 3579 (class 0 OID 0)
-- Dependencies: 227
-- Name: Order_status_id_status_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Order_status_id_status_seq" OWNED BY public."Order_status".id_status;


--
-- TOC entry 230 (class 1259 OID 1229875)
-- Name: Products; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Products" (
    article text,
    name text,
    unit integer,
    price integer,
    supplier integer,
    manufacturer integer,
    category integer,
    discount integer,
    avaible_quantity integer,
    description text,
    image text,
    id_product integer NOT NULL
);


ALTER TABLE public."Products" OWNER TO up02_user;

--
-- TOC entry 229 (class 1259 OID 1229874)
-- Name: Products_id_product_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Products_id_product_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Products_id_product_seq" OWNER TO up02_user;

--
-- TOC entry 3580 (class 0 OID 0)
-- Dependencies: 229
-- Name: Products_id_product_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Products_id_product_seq" OWNED BY public."Products".id_product;


--
-- TOC entry 232 (class 1259 OID 1229883)
-- Name: Role; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Role" (
    name text,
    id_role integer NOT NULL
);


ALTER TABLE public."Role" OWNER TO up02_user;

--
-- TOC entry 231 (class 1259 OID 1229882)
-- Name: Role_id_role_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Role_id_role_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Role_id_role_seq" OWNER TO up02_user;

--
-- TOC entry 3581 (class 0 OID 0)
-- Dependencies: 231
-- Name: Role_id_role_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Role_id_role_seq" OWNED BY public."Role".id_role;


--
-- TOC entry 234 (class 1259 OID 1229891)
-- Name: Streets; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Streets" (
    street_name text,
    id_city integer,
    id_street integer NOT NULL
);


ALTER TABLE public."Streets" OWNER TO up02_user;

--
-- TOC entry 233 (class 1259 OID 1229890)
-- Name: Streets_id_street_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Streets_id_street_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Streets_id_street_seq" OWNER TO up02_user;

--
-- TOC entry 3582 (class 0 OID 0)
-- Dependencies: 233
-- Name: Streets_id_street_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Streets_id_street_seq" OWNED BY public."Streets".id_street;


--
-- TOC entry 236 (class 1259 OID 1229899)
-- Name: Supplier; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Supplier" (
    name text,
    id_supplier integer NOT NULL
);


ALTER TABLE public."Supplier" OWNER TO up02_user;

--
-- TOC entry 235 (class 1259 OID 1229898)
-- Name: Supplier_id_supplier_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Supplier_id_supplier_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Supplier_id_supplier_seq" OWNER TO up02_user;

--
-- TOC entry 3583 (class 0 OID 0)
-- Dependencies: 235
-- Name: Supplier_id_supplier_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Supplier_id_supplier_seq" OWNED BY public."Supplier".id_supplier;


--
-- TOC entry 238 (class 1259 OID 1229907)
-- Name: Unit; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."Unit" (
    name text,
    id_unit integer NOT NULL
);


ALTER TABLE public."Unit" OWNER TO up02_user;

--
-- TOC entry 237 (class 1259 OID 1229906)
-- Name: Unit_id_unit_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."Unit_id_unit_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Unit_id_unit_seq" OWNER TO up02_user;

--
-- TOC entry 3584 (class 0 OID 0)
-- Dependencies: 237
-- Name: Unit_id_unit_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."Unit_id_unit_seq" OWNED BY public."Unit".id_unit;


--
-- TOC entry 240 (class 1259 OID 1229915)
-- Name: User; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public."User" (
    role integer,
    second_name text,
    first_name text,
    last_name text,
    login text,
    password text,
    id_user integer NOT NULL
);


ALTER TABLE public."User" OWNER TO up02_user;

--
-- TOC entry 239 (class 1259 OID 1229914)
-- Name: User_id_user_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public."User_id_user_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."User_id_user_seq" OWNER TO up02_user;

--
-- TOC entry 3585 (class 0 OID 0)
-- Dependencies: 239
-- Name: User_id_user_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public."User_id_user_seq" OWNED BY public."User".id_user;


--
-- TOC entry 243 (class 1259 OID 1229937)
-- Name: category; Type: TABLE; Schema: public; Owner: up02_user
--

CREATE TABLE public.category (
    name text,
    id_category integer NOT NULL
);


ALTER TABLE public.category OWNER TO up02_user;

--
-- TOC entry 242 (class 1259 OID 1229936)
-- Name: category_id_category_seq; Type: SEQUENCE; Schema: public; Owner: up02_user
--

CREATE SEQUENCE public.category_id_category_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.category_id_category_seq OWNER TO up02_user;

--
-- TOC entry 3586 (class 0 OID 0)
-- Dependencies: 242
-- Name: category_id_category_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: up02_user
--

ALTER SEQUENCE public.category_id_category_seq OWNED BY public.category.id_category;


--
-- TOC entry 3348 (class 2604 OID 1229840)
-- Name: Adress id; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Adress" ALTER COLUMN id SET DEFAULT nextval('public."Adress_id_seq"'::regclass);


--
-- TOC entry 3349 (class 2604 OID 1229846)
-- Name: Cities id_city; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Cities" ALTER COLUMN id_city SET DEFAULT nextval('public."Cities_id_city_seq"'::regclass);


--
-- TOC entry 3350 (class 2604 OID 1229854)
-- Name: Manufacturer id_supplier; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Manufacturer" ALTER COLUMN id_supplier SET DEFAULT nextval('public."Manufacturer_id_supplier_seq"'::regclass);


--
-- TOC entry 3351 (class 2604 OID 1229862)
-- Name: Order id_order; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order" ALTER COLUMN id_order SET DEFAULT nextval('public."Order_id_order_seq"'::regclass);


--
-- TOC entry 3352 (class 2604 OID 1229870)
-- Name: Order_status id_status; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order_status" ALTER COLUMN id_status SET DEFAULT nextval('public."Order_status_id_status_seq"'::regclass);


--
-- TOC entry 3353 (class 2604 OID 1229878)
-- Name: Products id_product; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Products" ALTER COLUMN id_product SET DEFAULT nextval('public."Products_id_product_seq"'::regclass);


--
-- TOC entry 3354 (class 2604 OID 1229886)
-- Name: Role id_role; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Role" ALTER COLUMN id_role SET DEFAULT nextval('public."Role_id_role_seq"'::regclass);


--
-- TOC entry 3355 (class 2604 OID 1229894)
-- Name: Streets id_street; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Streets" ALTER COLUMN id_street SET DEFAULT nextval('public."Streets_id_street_seq"'::regclass);


--
-- TOC entry 3356 (class 2604 OID 1229902)
-- Name: Supplier id_supplier; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Supplier" ALTER COLUMN id_supplier SET DEFAULT nextval('public."Supplier_id_supplier_seq"'::regclass);


--
-- TOC entry 3357 (class 2604 OID 1229910)
-- Name: Unit id_unit; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Unit" ALTER COLUMN id_unit SET DEFAULT nextval('public."Unit_id_unit_seq"'::regclass);


--
-- TOC entry 3358 (class 2604 OID 1229918)
-- Name: User id_user; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."User" ALTER COLUMN id_user SET DEFAULT nextval('public."User_id_user_seq"'::regclass);


--
-- TOC entry 3359 (class 2604 OID 1229940)
-- Name: category id_category; Type: DEFAULT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.category ALTER COLUMN id_category SET DEFAULT nextval('public.category_id_category_seq'::regclass);


--
-- TOC entry 3546 (class 0 OID 1229837)
-- Dependencies: 220
-- Data for Name: Adress; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (420151, 1, 32, 1);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (125061, 2, 8, 2);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (630370, 3, 24, 3);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (400562, 4, 32, 4);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (614510, 5, 47, 5);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (410542, 6, 46, 6);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (620839, 7, 8, 7);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (443890, 8, 1, 8);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (603379, 9, 46, 9);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (603721, 10, 41, 10);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (410172, 11, 13, 11);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (614611, 12, 50, 12);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (454311, 13, 19, 13);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (660007, 14, 19, 14);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (603036, 15, 4, 15);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (394060, 16, 43, 16);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (410661, 17, 50, 17);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (625590, 8, 20, 18);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (625683, 18, NULL, 19);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (450983, 19, 26, 20);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (394782, 20, 3, 21);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (603002, 21, 28, 22);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (450558, 22, 30, 23);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (344288, 20, 1, 24);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (614164, 23, 30, 25);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (394242, 8, 43, 26);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (660540, 24, 25, 27);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (125837, 3, 40, 28);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (125703, 25, 49, 29);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (625283, 26, 46, 30);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (614753, 27, 35, 31);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (426030, 5, 44, 32);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (450375, 28, 44, 33);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (625560, 29, 12, 34);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (630201, 19, 17, 35);
INSERT INTO public."Adress" (post_index, id_street, home_number, id) VALUES (190949, 30, 26, 36);


--
-- TOC entry 3548 (class 0 OID 1229843)
-- Dependencies: 222
-- Data for Name: Cities; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Cities" (id_city, name) VALUES (1, ' г. Лесной');


--
-- TOC entry 3550 (class 0 OID 1229851)
-- Dependencies: 224
-- Data for Name: Manufacturer; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('М500', 1);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Изостронг', 2);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Knauf', 4);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('MixMaster', 5);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('ЛСР', 6);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('ВОЛМА', 7);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Vinylon', 8);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Павловский завод ', 11);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Weber', 13);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Hesler', 18);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Armero', 19);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Wenzo Roma', 22);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('KILIMGRIN', 24);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Исток', 25);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('RUIZ', 26);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Husqvarna', 28);
INSERT INTO public."Manufacturer" (name, id_supplier) VALUES ('Delta', 29);


--
-- TOC entry 3552 (class 0 OID 1229859)
-- Dependencies: 226
-- Data for Name: Order; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('PMEZMH, 2, BPV4MM, 2', '2025-02-27', '2025-04-20', 1, 7, 901, 1, 1);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('JVL42J, 1, F895RB, 1', '2024-09-28', '2025-04-21', 11, 8, 902, 1, 2);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('3XBOTN, 10, 3L7RCZ, 10', '2025-03-21', '2025-04-22', 2, 9, 903, 1, 3);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('S72AM3, 5, 2G3280, 4', '2025-02-20', '2025-04-23', 11, 10, 904, 1, 4);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('MIO8YV, 2, UER2QD, 2', '2025-03-17', '2025-04-24', 2, 7, 905, 1, 5);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('ZR70B4, 1, LPDDM4, 1', '2025-03-01', '2025-04-25', 15, 8, 906, 1, 6);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('LQ48MW, 10, O43COU8, 10', '2025-02-28', '2025-04-26', 3, 9, 907, 1, 7);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('M26EXW, 5, K0YACK, 4', '2025-03-31', '2025-04-27', 19, 10, 908, 2, 8);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('ASPXSG, 5, ZKQ5FF, 1', '2025-04-02', '2025-04-28', 5, 9, 909, 2, 9);
INSERT INTO public."Order" (article, order_date, delivery_date, adress, "user", obtaining_code, order_state, id_order) VALUES ('4WZEOT, 5, 4JR1HN, 5', '2025-04-03', '2025-04-29', 19, 10, 910, 2, 10);


--
-- TOC entry 3567 (class 0 OID 1229922)
-- Dependencies: 241
-- Data for Name: Order_products; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (1, 2, 34);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (3, 1, 34);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (5, 10, 21);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (7, 5, 35);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (9, 2, 31);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (11, 1, 0);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (13, 10, 33);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (15, 5, 0);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (17, 5, 20);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (19, 5, 17);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (2, 2, 2);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (4, 1, 7);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (6, 10, 20);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (8, 4, 20);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (10, 2, 27);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (12, 1, 38);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (14, 10, 16);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (16, 4, 19);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (18, 1, 6);
INSERT INTO public."Order_products" (product_id, order_id, avaible_quantity) VALUES (20, 5, 7);


--
-- TOC entry 3554 (class 0 OID 1229867)
-- Dependencies: 228
-- Data for Name: Order_status; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Order_status" (name, id_status) VALUES ('Завершен', 1);
INSERT INTO public."Order_status" (name, id_status) VALUES ('Новый ', 2);


--
-- TOC entry 3556 (class 0 OID 1229875)
-- Dependencies: 230
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('PMEZMH', 'Цемент', 1, 440, 1, 1, 1, 8, 34, 'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг', 'PMEZMH.jpg', 1);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('BPV4MM', 'Пленка техническая', 1, 8, 2, 2, 1, 8, 2, 'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м', 'BPV4MM.jpg', 2);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('JVL42J', 'Пленка техническая', 1, 13, 2, 2, 1, 4, 34, 'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м', 'JVL42J.jpg', 3);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('F895RB', 'Песок строительный', 1, 102, 4, 4, 1, 6, 7, 'Песок строительный 50 кг', 'F895RB.jpg', 4);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('3XBOTN', 'Керамзит фракция', 1, 110, 5, 5, 1, 5, 21, 'Керамзит фракция 10-20 мм 0,05 куб.м', '3XBOTN.jpg', 5);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('3L7RCZ', 'Газобетон', 1, 7400, 6, 6, 2, 2, 20, 'Газобетон ЛСР 100х250х625 мм D400', '3L7RCZ.jpg', 6);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('S72AM3', 'Пазогребневая плита ', 1, 500, 7, 7, 2, 5, 35, 'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая', 'S72AM3.jpg', 7);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('2G3280', 'Угол наружный', 1, 795, 8, 8, 2, 9, 20, 'Угол наружный Vinylon 3050 мм серо-голубой', '2G3280.jpg', 8);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('MIO8YV', 'Кирпич', 1, 30, 7, 7, 2, 9, 31, 'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF', 'MIO8YV.jpg', 9);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('UER2QD', 'Скоба для пазогребневой плиты', 1, 25, 4, 4, 2, 8, 27, 'Скоба для пазогребневой плиты Knauf С1 120х100 мм', 'UER2QD.jpg', 10);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('ZR70B4', 'Кирпич', 1, 16, 11, 11, 2, 3, 0, 'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF', NULL, 11);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('LPDDM4', 'Штукатурка гипсовая', 1, 500, 4, 4, 3, 6, 38, 'Штукатурка гипсовая Knauf Ротбанд 30 кг', NULL, 12);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('LQ48MW', 'Штукатурка гипсовая', 1, 462, 13, 13, 3, 6, 33, 'Штукатурка гипсовая Knauf МП-75 машинная 30 кг', NULL, 13);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('O43COU', 'Шпаклевка', 1, 750, 7, 7, 3, 1, 16, 'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг', NULL, 14);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('M26EXW', 'Клей для плитки, керамогранита и камня', 1, 340, 4, 4, 3, 8, 0, 'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг', NULL, 15);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('K0YACK', 'Смесь цементно-песчаная', 1, 160, 5, 5, 3, 8, 19, 'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг', NULL, 16);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('ASPXSG', 'Ровнитель', 1, 711, 13, 13, 3, 10, 20, 'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг', NULL, 17);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('ZKQ5FF', 'Лезвие для ножа ', 1, 65, 18, 18, 4, 6, 6, 'Лезвие для ножа Hesler 18 мм прямое (10 шт.)', NULL, 18);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('4WZEOT', 'Лезвие для ножа ', 1, 110, 19, 19, 4, 6, 17, 'Лезвие для ножа Armero 18 мм прямое (10 шт.)', NULL, 19);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('4JR1HN', 'Шпатель', 1, 26, 18, 18, 4, 6, 7, 'Шпатель малярный 100 мм с пластиковой ручкой', NULL, 20);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('Z3XFSP', 'Нож строительный ', 1, 63, 18, 18, 4, 8, 5, 'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус', NULL, 21);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('I6MH89', 'Валик', 1, 326, 22, 22, 4, 12, 3, 'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой', NULL, 22);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('83M5ME', 'Кисть', 1, 122, 19, 19, 4, 9, 26, 'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе', NULL, 23);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('61PGH3', 'Очки защитные', 1, 184, 24, 24, 5, 6, 25, 'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами', NULL, 24);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('GN6ICZ', 'Каска защитная ', 1, 154, 25, 25, 5, 15, 8, 'Каска защитная Исток (КАС001О) оранжевая', NULL, 25);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('Z3LO0U', 'Очки защитные ', 1, 228, 26, 26, 5, 9, 11, 'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами', NULL, 26);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('QHNOKR', 'Маска защитная', 1, 251, 25, 25, 5, 2, 22, 'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая', NULL, 27);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('EQ6RKO', 'Подшлемник', 1, 36, 28, 28, 5, 17, 22, 'Подшлемник для каски одноразовый', NULL, 28);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('81F1WG', 'Каска защитная', 1, 1500, 29, 29, 5, 2, 13, 'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая', NULL, 29);
INSERT INTO public."Products" (article, name, unit, price, supplier, manufacturer, category, discount, avaible_quantity, description, image, id_product) VALUES ('0YGHZ7', 'Очки защитные ', 1, 700, 28, 28, 5, 9, 36, 'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами', NULL, 30);


--
-- TOC entry 3558 (class 0 OID 1229883)
-- Dependencies: 232
-- Data for Name: Role; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Role" (name, id_role) VALUES ('Администратор', 1);
INSERT INTO public."Role" (name, id_role) VALUES ('Менеджер', 2);
INSERT INTO public."Role" (name, id_role) VALUES ('Авторизированный клиент', 3);


--
-- TOC entry 3560 (class 0 OID 1229891)
-- Dependencies: 234
-- Data for Name: Streets; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Вишневая', 1, 1);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Шоссейная', 1, 3);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Зеленая', 1, 4);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Маяковского', 1, 5);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Светлая', 1, 6);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Цветочная', 1, 7);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Коммунистическая', 1, 8);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Спортивная', 1, 9);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Гоголя', 1, 10);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Северная', 1, 11);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Молодежная', 1, 12);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Новая', 1, 13);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Октябрьская', 1, 14);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Садовая', 1, 15);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Фрунзе', 1, 16);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Школьная', 1, 17);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. 8 Марта', 1, 18);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Комсомольская', 1, 19);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Чехова', 1, 20);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Дзержинского', 1, 21);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Набережная', 1, 22);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES ('  ул. Степная', 1, 23);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Солнечная', 1, 24);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Партизанская', 1, 25);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Победы', 1, 26);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Полевая', 1, 27);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES ('ул. Клубная', 1, 28);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Некрасова', 1, 29);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Мичурина', 1, 30);
INSERT INTO public."Streets" (street_name, id_city, id_street) VALUES (' ул. Подгорная', 1, 2);


--
-- TOC entry 3562 (class 0 OID 1229899)
-- Dependencies: 236
-- Data for Name: Supplier; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Supplier" (name, id_supplier) VALUES ('М500', 1);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Изостронг', 2);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Knauf', 4);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('MixMaster', 5);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('ЛСР', 6);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('ВОЛМА', 7);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Vinylon', 8);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Павловский завод ', 11);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Weber', 13);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Hesler', 18);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Armero', 19);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Wenzo Roma', 22);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('KILIMGRIN', 24);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Исток', 25);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('RUIZ', 26);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Husqvarna', 28);
INSERT INTO public."Supplier" (name, id_supplier) VALUES ('Delta', 29);


--
-- TOC entry 3564 (class 0 OID 1229907)
-- Dependencies: 238
-- Data for Name: Unit; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."Unit" (name, id_unit) VALUES ('шт.', 1);


--
-- TOC entry 3566 (class 0 OID 1229915)
-- Dependencies: 240
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (1, 'Ворсин', 'Петр', 'Евгеньевич', '94d5ous@gmail.com', 'uzWC67', 1);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (1, 'Старикова', 'Елена', 'Павловна', 'uth4iz@mail.com', '2L6KZG', 2);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (1, 'Одинцов', 'Серафим', 'Артёмович', 'yzls62@outlook.com', 'JlFRCZ', 3);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (2, 'Степанов', 'Михаил', 'Артёмович', '1diph5e@tutanota.com', '8ntwUp', 4);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (2, 'Ворсин', 'Петр', 'Евгеньевич', 'tjde7c@yahoo.com', 'YOyhfR', 5);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (2, 'Старикова', 'Елена', 'Павловна', 'wpmrc3do@tutanota.com', 'RSbvHv', 6);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (3, 'Михайлюк', 'Анна', 'Вячеславовна', '5d4zbu@tutanota.com', 'rwVDh9', 7);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (3, 'Ситдикова', 'Елена', 'Анатольевна', 'ptec8ym@yahoo.com', 'LdNyos', 8);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (3, 'Никифорова', 'Весения', 'Николаевна', '1qz4kw@mail.com', 'gynQMT', 9);
INSERT INTO public."User" (role, second_name, first_name, last_name, login, password, id_user) VALUES (3, 'Сазонов', 'Руслан', 'Германович', '4np6se@mail.com', 'AtnDjr', 10);


--
-- TOC entry 3569 (class 0 OID 1229937)
-- Dependencies: 243
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: up02_user
--

INSERT INTO public.category (name, id_category) VALUES ('Общестроительные материалы', 1);
INSERT INTO public.category (name, id_category) VALUES ('Стеновые и фасадные материалы', 2);
INSERT INTO public.category (name, id_category) VALUES ('Сухие строительные смеси и гидроизоляция', 3);
INSERT INTO public.category (name, id_category) VALUES ('Ручной инструмент', 4);
INSERT INTO public.category (name, id_category) VALUES ('Защита лица, глаз, головы', 5);


--
-- TOC entry 3587 (class 0 OID 0)
-- Dependencies: 219
-- Name: Adress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Adress_id_seq"', 1, false);


--
-- TOC entry 3588 (class 0 OID 0)
-- Dependencies: 221
-- Name: Cities_id_city_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Cities_id_city_seq"', 1, false);


--
-- TOC entry 3589 (class 0 OID 0)
-- Dependencies: 223
-- Name: Manufacturer_id_supplier_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Manufacturer_id_supplier_seq"', 1, false);


--
-- TOC entry 3590 (class 0 OID 0)
-- Dependencies: 225
-- Name: Order_id_order_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Order_id_order_seq"', 1, false);


--
-- TOC entry 3591 (class 0 OID 0)
-- Dependencies: 227
-- Name: Order_status_id_status_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Order_status_id_status_seq"', 1, false);


--
-- TOC entry 3592 (class 0 OID 0)
-- Dependencies: 229
-- Name: Products_id_product_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Products_id_product_seq"', 1, false);


--
-- TOC entry 3593 (class 0 OID 0)
-- Dependencies: 231
-- Name: Role_id_role_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Role_id_role_seq"', 1, false);


--
-- TOC entry 3594 (class 0 OID 0)
-- Dependencies: 233
-- Name: Streets_id_street_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Streets_id_street_seq"', 1, false);


--
-- TOC entry 3595 (class 0 OID 0)
-- Dependencies: 235
-- Name: Supplier_id_supplier_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Supplier_id_supplier_seq"', 1, false);


--
-- TOC entry 3596 (class 0 OID 0)
-- Dependencies: 237
-- Name: Unit_id_unit_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."Unit_id_unit_seq"', 1, false);


--
-- TOC entry 3597 (class 0 OID 0)
-- Dependencies: 239
-- Name: User_id_user_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public."User_id_user_seq"', 1, false);


--
-- TOC entry 3598 (class 0 OID 0)
-- Dependencies: 242
-- Name: category_id_category_seq; Type: SEQUENCE SET; Schema: public; Owner: up02_user
--

SELECT pg_catalog.setval('public.category_id_category_seq', 1, false);


--
-- TOC entry 3361 (class 2606 OID 1229949)
-- Name: Adress adress_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Adress"
    ADD CONSTRAINT adress_pk PRIMARY KEY (id);


--
-- TOC entry 3385 (class 2606 OID 1229967)
-- Name: category category_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pk PRIMARY KEY (id_category);


--
-- TOC entry 3363 (class 2606 OID 1229965)
-- Name: Cities cities_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Cities"
    ADD CONSTRAINT cities_pk PRIMARY KEY (id_city);


--
-- TOC entry 3365 (class 2606 OID 1229963)
-- Name: Manufacturer manufacturer_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Manufacturer"
    ADD CONSTRAINT manufacturer_pk PRIMARY KEY (id_supplier);


--
-- TOC entry 3367 (class 2606 OID 1229969)
-- Name: Order order_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT order_pk PRIMARY KEY (id_order);


--
-- TOC entry 3383 (class 2606 OID 1230021)
-- Name: Order_products order_products_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order_products"
    ADD CONSTRAINT order_products_pk PRIMARY KEY (product_id, order_id);


--
-- TOC entry 3369 (class 2606 OID 1229971)
-- Name: Order_status order_status_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order_status"
    ADD CONSTRAINT order_status_pk PRIMARY KEY (id_status);


--
-- TOC entry 3371 (class 2606 OID 1229958)
-- Name: Products products_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT products_pk PRIMARY KEY (id_product);


--
-- TOC entry 3373 (class 2606 OID 1229973)
-- Name: Role role_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Role"
    ADD CONSTRAINT role_pk PRIMARY KEY (id_role);


--
-- TOC entry 3375 (class 2606 OID 1229947)
-- Name: Streets streets_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Streets"
    ADD CONSTRAINT streets_pk PRIMARY KEY (id_street);


--
-- TOC entry 3377 (class 2606 OID 1229975)
-- Name: Supplier supplier_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Supplier"
    ADD CONSTRAINT supplier_pk PRIMARY KEY (id_supplier);


--
-- TOC entry 3379 (class 2606 OID 1229977)
-- Name: Unit unit_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Unit"
    ADD CONSTRAINT unit_pk PRIMARY KEY (id_unit);


--
-- TOC entry 3381 (class 2606 OID 1229956)
-- Name: User user_pk; Type: CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT user_pk PRIMARY KEY (id_user);


--
-- TOC entry 3386 (class 2606 OID 1229950)
-- Name: Adress adress_streets_id_street_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Adress"
    ADD CONSTRAINT adress_streets_id_street_fk FOREIGN KEY (id_street) REFERENCES public."Streets"(id_street);


--
-- TOC entry 3387 (class 2606 OID 1230032)
-- Name: Order order_adress_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT order_adress_id_fk FOREIGN KEY (adress) REFERENCES public."Adress"(id);


--
-- TOC entry 3388 (class 2606 OID 1230003)
-- Name: Order order_order_status_id_status_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT order_order_status_id_status_fk FOREIGN KEY (order_state) REFERENCES public."Order_status"(id_status);


--
-- TOC entry 3396 (class 2606 OID 1230022)
-- Name: Order_products order_products_order_id_order_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order_products"
    ADD CONSTRAINT order_products_order_id_order_fk FOREIGN KEY (order_id) REFERENCES public."Order"(id_order);


--
-- TOC entry 3397 (class 2606 OID 1230027)
-- Name: Order_products order_products_products_id_product_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order_products"
    ADD CONSTRAINT order_products_products_id_product_fk FOREIGN KEY (product_id) REFERENCES public."Products"(id_product);


--
-- TOC entry 3389 (class 2606 OID 1230037)
-- Name: Order order_user_id_user_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT order_user_id_user_fk FOREIGN KEY ("user") REFERENCES public."User"(id_user);


--
-- TOC entry 3390 (class 2606 OID 1229993)
-- Name: Products products_category_id_category_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT products_category_id_category_fk FOREIGN KEY (category) REFERENCES public.category(id_category);


--
-- TOC entry 3391 (class 2606 OID 1229978)
-- Name: Products products_manufacturer_id_supplier_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT products_manufacturer_id_supplier_fk FOREIGN KEY (manufacturer) REFERENCES public."Manufacturer"(id_supplier);


--
-- TOC entry 3392 (class 2606 OID 1229983)
-- Name: Products products_supplier_id_supplier_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT products_supplier_id_supplier_fk FOREIGN KEY (supplier) REFERENCES public."Supplier"(id_supplier);


--
-- TOC entry 3393 (class 2606 OID 1229988)
-- Name: Products products_unit_id_unit_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT products_unit_id_unit_fk FOREIGN KEY (unit) REFERENCES public."Unit"(id_unit);


--
-- TOC entry 3394 (class 2606 OID 1230047)
-- Name: Streets streets_cities_id_city_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."Streets"
    ADD CONSTRAINT streets_cities_id_city_fk FOREIGN KEY (id_city) REFERENCES public."Cities"(id_city);


--
-- TOC entry 3395 (class 2606 OID 1229998)
-- Name: User user_role_id_role_fk; Type: FK CONSTRAINT; Schema: public; Owner: up02_user
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT user_role_id_role_fk FOREIGN KEY (role) REFERENCES public."Role"(id_role);


-- Completed on 2026-11-30 23:46:26

--
-- PostgreSQL database dump complete
--

\unrestrict yXWvJisaEteTe1MKWmF3bWGpEFcHviLaUuWGmchMSK7Aj1FNaVAlBMhZn0m2Wuy

