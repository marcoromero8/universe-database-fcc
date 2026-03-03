--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(40) NOT NULL,
    size_in_km integer NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40),
    age_in_millions_of_years integer NOT NULL,
    type text,
    currently_active boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40),
    age_in_ga integer,
    moon_type text NOT NULL,
    size_in_km numeric(10,3),
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40),
    composition text NOT NULL,
    planet_type text,
    size_in_km numeric(10,3),
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40),
    type character varying(40) NOT NULL,
    galaxy_where_it_belongs character varying(40),
    it_has_planets_orbiting_it boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 939);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 512);
INSERT INTO public.asteroid VALUES (4, 'Hygiea', 431);
INSERT INTO public.asteroid VALUES (5, 'Interamnia', 326);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Láctea', 13000, 'Espiral', true);
INSERT INTO public.galaxy VALUES (2, 'Andrómeda', 13000, 'Espiral', true);
INSERT INTO public.galaxy VALUES (3, 'Del Remolino', 10000, 'Espiral', true);
INSERT INTO public.galaxy VALUES (4, 'Del Sombrero', 10000, 'Espiral/lenticular', false);
INSERT INTO public.galaxy VALUES (5, 'Del Triángulo', 13000, 'Espiral', true);
INSERT INTO public.galaxy VALUES (6, 'Del Cigarro', 10000, 'Espiral barrada', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 5, 'Rocosa (silicatos y hierro', 3.475, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 5, 'Rocosa irruglar (carbonácea)', 22.000, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 5, 'Rocosa irregular (carbonacea)', 12.000, 4);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Volcánica rocosa', 3.643, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Helada con océano subterráneo (superficie de hielo)', 3.122, 5);
INSERT INTO public.moon VALUES (6, 'Ganimedes', 5, 'Helada rocosa', 5.268, 5);
INSERT INTO public.moon VALUES (7, 'Calisto', 5, 'Helada rocosa', 4.821, 5);
INSERT INTO public.moon VALUES (8, 'Almatea', 5, 'Rocosa irrugular', 167.000, 5);
INSERT INTO public.moon VALUES (9, 'Titan', 5, 'Helada con atmósfer densa', 5.150, 6);
INSERT INTO public.moon VALUES (10, 'Rea', 5, 'Helada rocosa', 1.528, 6);
INSERT INTO public.moon VALUES (11, 'Jápeto', 5, 'Helada rocosa', 1.471, 6);
INSERT INTO public.moon VALUES (12, 'Dione', 5, 'Helada', 1.123, 6);
INSERT INTO public.moon VALUES (13, 'Tetis', 5, 'Helada', 1.062, 6);
INSERT INTO public.moon VALUES (14, 'Encélado', 5, 'Helada con géiseres (océano subterráneo)', 504.000, 6);
INSERT INTO public.moon VALUES (15, 'Mimas', 5, 'Helada', 396.000, 6);
INSERT INTO public.moon VALUES (16, 'Titania', 5, 'Helada rocosa', 1.578, 7);
INSERT INTO public.moon VALUES (17, 'Oberón', 5, 'Helada rocosa', 1.523, 7);
INSERT INTO public.moon VALUES (19, 'Ariel', 5, 'Helada', 1.158, 7);
INSERT INTO public.moon VALUES (20, 'Tritón', 5, 'Helada criovolcánica (geológicamente activa)', 2.705, 8);
INSERT INTO public.moon VALUES (18, 'Umbriel', 5, 'Helada oscura', 1.169, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 'Rocosa (hielo y silicatos)', 'Terrestre', 5.000, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Rocosa (silicatos con atmósfera densa de CO2)', 'Terrestre', 12.000, 1);
INSERT INTO public.planet VALUES (3, 'Tierra', 'Rocosa (hierro, silicatos y agua)', 'Terrestre', 13.000, 1);
INSERT INTO public.planet VALUES (4, 'Marte', 'Rocosa (hierro y silicatos)', 'Terrestre', 7.000, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas (hidrógeno y helio)', 'Gigante gaseoso', 143.000, 1);
INSERT INTO public.planet VALUES (6, 'Saturno', 'Gas (hidrógeno y helio)', 'Gigante gaseoso', 121.000, 1);
INSERT INTO public.planet VALUES (7, 'Urano', 'Hielo, hidrógeno y helio', 'Gigante de hielo', 51.000, 1);
INSERT INTO public.planet VALUES (8, 'Neptuno', 'Hielo, hidrógeno y helio', 'Gigante de hielo', 50.000, 1);
INSERT INTO public.planet VALUES (9, 'Próxima Centauri b', 'Rocosa (hierro y silicatos)', 'Super-Tierra', 13.000, 1);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1 e', 'Rocosa', 'Terrestre', 12.000, 1);
INSERT INTO public.planet VALUES (11, 'Kepler-452 b', 'Rocosa', 'Super-Tierra', 21.000, 1);
INSERT INTO public.planet VALUES (12, 'HD 189733 b', 'Gas (hidrógeno y helio)', 'Gigante gaseoso', 163.000, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 'Enana amarilla', 'Vía Láctea', true, 1);
INSERT INTO public.star VALUES (2, 'Sirio', 'Estrella blanca', 'Vía Láctea', false, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Supergigante roja', 'Vía Láctea', false, 1);
INSERT INTO public.star VALUES (4, 'Stephenson 2-18', 'Hipergigante roja', 'Vía Láctea', false, 1);
INSERT INTO public.star VALUES (5, 'Polaris', 'Supergigante amarilla', 'Vía Láctea', true, 1);
INSERT INTO public.star VALUES (6, 'Próxima Centauri', 'Enana roja', 'Vía Láctea', true, 1);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon unique_moon; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon UNIQUE (name);


--
-- Name: galaxy unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_name UNIQUE (name);


--
-- Name: planet unique_planet; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet UNIQUE (name);


--
-- Name: star unique_star; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star UNIQUE (name);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

