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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('user_1767949700650', 2, 79);
INSERT INTO public.users VALUES ('user_1767949700651', 5, 46);
INSERT INTO public.users VALUES ('user_1767950136547', 2, 899);
INSERT INTO public.users VALUES ('user_1767950136548', 5, 342);
INSERT INTO public.users VALUES ('user_1767949712392', 2, 323);
INSERT INTO public.users VALUES ('user_1767949712393', 5, 101);
INSERT INTO public.users VALUES ('user_1767949884502', 2, 705);
INSERT INTO public.users VALUES ('user_1767950215871', 2, 652);
INSERT INTO public.users VALUES ('user_1767949884503', 5, 196);
INSERT INTO public.users VALUES ('user_1767950215872', 5, 221);
INSERT INTO public.users VALUES ('user_1767949922263', 2, 561);
INSERT INTO public.users VALUES ('user_1767949922264', 5, 13);
INSERT INTO public.users VALUES ('user_1767950236895', 2, 254);
INSERT INTO public.users VALUES ('user_1767949976654', 2, 106);
INSERT INTO public.users VALUES ('user_1767949976655', 5, 244);
INSERT INTO public.users VALUES ('user_1767950236896', 5, 159);
INSERT INTO public.users VALUES ('user_1767949998202', 2, 487);
INSERT INTO public.users VALUES ('user_1767949998203', 5, 365);
INSERT INTO public.users VALUES ('user_1767950307250', 2, 525);
INSERT INTO public.users VALUES ('user_1767950006913', 2, 303);
INSERT INTO public.users VALUES ('user_1767950307251', 5, 364);
INSERT INTO public.users VALUES ('user_1767950006914', 5, 88);
INSERT INTO public.users VALUES ('user_1767950075520', 2, 64);
INSERT INTO public.users VALUES ('user_1767950316342', 2, 259);
INSERT INTO public.users VALUES ('user_1767950075521', 5, 79);
INSERT INTO public.users VALUES ('player_null', 2, NULL);
INSERT INTO public.users VALUES ('user_1767950316343', 5, 122);
INSERT INTO public.users VALUES ('user_1767950096158', 2, 153);
INSERT INTO public.users VALUES ('user_1767950096159', 5, 424);
INSERT INTO public.users VALUES ('user_1767950122351', 2, 201);
INSERT INTO public.users VALUES ('user_1767950325331', 2, 548);
INSERT INTO public.users VALUES ('user_1767950122352', 5, 35);
INSERT INTO public.users VALUES ('user_1767950325332', 5, 45);
INSERT INTO public.users VALUES ('player1', 6, 1);
INSERT INTO public.users VALUES ('user_1767950344422', 2, 96);
INSERT INTO public.users VALUES ('user_1767950344423', 5, 59);
INSERT INTO public.users VALUES ('user_1767950361739', 2, 458);
INSERT INTO public.users VALUES ('user_1767950361740', 5, 370);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (username);


--
-- PostgreSQL database dump complete
--

