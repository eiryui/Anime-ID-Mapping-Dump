-- Database dump sample
-- table:     public.anime_segment
-- rows:      20 (ordered by segment_key asc)
-- ids:       10000:126891, 10001:104006, 10001:10954, 10001:125642, 10001:19799, 10001:20798, 10001:20998, 1000:1490, 10001:98141, 1000:2717, 1000:3854, 10005:11017, 10005:14913, 10005:169319, 10005:187990, 10005:19825, 10005:21020, 10005:21635, 10005:5082, 10005:6901
-- generated: 2026-11-30 12:41 UTC

--
-- PostgreSQL database dump
--

\restrict bVaGMGF0bUdVQa73FR0N4TrKxuZiCok9JObUvSJ33NohgCwqQKvVJw6cUagzr0X

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7 (Ubuntu 18.7-1.pgdg26.04+5)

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
-- Name: anime_segment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.anime_segment (
    segment_key text NOT NULL,
    anidb_id integer NOT NULL,
    anilist_id integer NOT NULL,
    relation_type text NOT NULL,
    format text,
    title text,
    start_date text,
    end_date text,
    episode_start integer,
    episode_end integer,
    confidence integer NOT NULL,
    evidence jsonb NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: anime_segment anime_segment_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.anime_segment
    ADD CONSTRAINT anime_segment_pkey PRIMARY KEY (segment_key);


--
-- Name: anime_segment anime_segment_anidb_id_mapping_anidb_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.anime_segment
    ADD CONSTRAINT anime_segment_anidb_id_mapping_anidb_id_fk FOREIGN KEY (anidb_id) REFERENCES public.mapping(anidb_id);


--
-- PostgreSQL database dump complete
--

\unrestrict bVaGMGF0bUdVQa73FR0N4TrKxuZiCok9JObUvSJ33NohgCwqQKvVJw6cUagzr0X


INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Heisei no Cinderella: Kiko-sama Monogatari", "format": "SPECIAL", "anidb_id": 10000, "end_date": "1990-06-29", "evidence": {"kind": "direct-mapping", "anilistId": 126891}, "anilist_id": 126891, "confidence": 100, "start_date": "1990-06-29", "updated_at": "2026-11-23T17:01:10.087+00:00", "episode_end": 1, "segment_key": "10000:126891", "episode_start": 1, "relation_type": "SELF"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Robot Girls NEO", "format": "ONA", "anidb_id": 10001, "end_date": "2018-09-01", "evidence": {"kind": "anilist-relation", "relationType": "OTHER", "sourceAnilistId": 19799, "relationAnilistId": 104006}, "anilist_id": 104006, "confidence": 50, "start_date": "2018-08-18", "updated_at": "2026-11-23T17:01:16.116+00:00", "episode_end": 3, "segment_key": "10001:104006", "episode_start": null, "relation_type": "OTHER"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Toei Robot Girls", "format": "ONA", "anidb_id": 10001, "end_date": "2011-07-02", "evidence": {"kind": "anilist-relation", "relationType": "OTHER", "sourceAnilistId": 19799, "relationAnilistId": 10954}, "anilist_id": 10954, "confidence": 50, "start_date": "2011-07-02", "updated_at": "2026-11-23T17:01:16.116+00:00", "episode_end": 1, "segment_key": "10001:10954", "episode_start": null, "relation_type": "OTHER"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Robot Girls Z Petit Chara Anime", "format": "OVA", "anidb_id": 10001, "end_date": "2018-01-10", "evidence": {"kind": "anilist-relation", "relationType": "SIDE_STORY", "sourceAnilistId": 19799, "relationAnilistId": 125642}, "anilist_id": 125642, "confidence": 50, "start_date": "2018-01-10", "updated_at": "2026-11-23T17:01:16.116+00:00", "episode_end": 1, "segment_key": "10001:125642", "episode_start": null, "relation_type": "SIDE_STORY"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Robot Girls Z", "format": "TV", "anidb_id": 10001, "end_date": "2014-03-02", "evidence": {"kind": "direct-mapping", "anilistId": 19799}, "anilist_id": 19799, "confidence": 100, "start_date": "2014-01-04", "updated_at": "2026-11-23T17:01:16.116+00:00", "episode_end": 3, "segment_key": "10001:19799", "episode_start": 1, "relation_type": "SELF"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Robot Girls Z Specials", "format": "SPECIAL", "anidb_id": 10001, "end_date": "2014-08-08", "evidence": {"kind": "anilist-relation", "relationType": "SIDE_STORY", "sourceAnilistId": 19799, "relationAnilistId": 20798}, "anilist_id": 20798, "confidence": 50, "start_date": "2014-06-13", "updated_at": "2026-11-23T17:01:16.116+00:00", "episode_end": 3, "segment_key": "10001:20798", "episode_start": null, "relation_type": "SIDE_STORY"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Robot Girls Z Plus", "format": "ONA", "anidb_id": 10001, "end_date": "2015-10-20", "evidence": {"kind": "anilist-relation", "relationType": "SEQUEL", "sourceAnilistId": 19799, "relationAnilistId": 20998}, "anilist_id": 20998, "confidence": 60, "start_date": "2015-05-20", "updated_at": "2026-11-23T17:01:16.116+00:00", "episode_end": 6, "segment_key": "10001:20998", "episode_start": null, "relation_type": "SEQUEL"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "The Galaxy Railways", "format": "TV", "anidb_id": 1000, "end_date": "2004-04-04", "evidence": {"kind": "direct-mapping", "anilistId": 1490}, "anilist_id": 1490, "confidence": 100, "start_date": "2003-10-04", "updated_at": "2026-11-22T23:05:33.427+00:00", "episode_end": 26, "segment_key": "1000:1490", "episode_start": 1, "relation_type": "SELF"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Robot Girls Z Episode 0", "format": "ONA", "anidb_id": 10001, "end_date": "2013-07-30", "evidence": {"kind": "anilist-relation", "relationType": "PREQUEL", "sourceAnilistId": 19799, "relationAnilistId": 98141}, "anilist_id": 98141, "confidence": 60, "start_date": "2013-07-30", "updated_at": "2026-11-23T17:01:16.116+00:00", "episode_end": 1, "segment_key": "10001:98141", "episode_start": null, "relation_type": "PREQUEL"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Ginga Tetsudou Monogatari: Eien he no Bunkiten", "format": "TV", "anidb_id": 1000, "end_date": "2007-03-29", "evidence": {"kind": "anilist-relation", "relationType": "SEQUEL", "sourceAnilistId": 1490, "relationAnilistId": 2717}, "anilist_id": 2717, "confidence": 60, "start_date": "2006-10-05", "updated_at": "2026-11-22T23:05:33.427+00:00", "episode_end": 24, "segment_key": "1000:2717", "episode_start": null, "relation_type": "SEQUEL"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "The Galaxy Railways: A Letter from the Abandoned Planet", "format": "OVA", "anidb_id": 1000, "end_date": "2007-03-24", "evidence": {"kind": "anilist-relation", "relationType": "SEQUEL", "sourceAnilistId": 1490, "relationAnilistId": 3854}, "anilist_id": 3854, "confidence": 60, "start_date": "2006-12-30", "updated_at": "2026-11-22T23:05:33.427+00:00", "episode_end": 4, "segment_key": "1000:3854", "episode_start": null, "relation_type": "SEQUEL"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Battle Spirits: Heroes", "format": "TV", "anidb_id": 10005, "end_date": "2012-09-02", "evidence": {"kind": "anilist-relation", "relationType": "ALTERNATIVE", "sourceAnilistId": 19825, "relationAnilistId": 11017}, "anilist_id": 11017, "confidence": 50, "start_date": "2011-09-18", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": 50, "segment_key": "10005:11017", "episode_start": null, "relation_type": "ALTERNATIVE"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Battle Spirits: Sword Eyes", "format": "TV", "anidb_id": 10005, "end_date": "2013-03-31", "evidence": {"kind": "anilist-relation", "relationType": "ALTERNATIVE", "sourceAnilistId": 19825, "relationAnilistId": 14913}, "anilist_id": 14913, "confidence": 50, "start_date": "2012-09-09", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": 29, "segment_key": "10005:14913", "episode_start": null, "relation_type": "ALTERNATIVE"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "15th Anniversary Short Animation: Battle Spirits Shounen Toppa Bashin × Saikyou Ginga Ultimate Zero Battle Spirits", "format": "ONA", "anidb_id": 10005, "end_date": "2023-09-15", "evidence": {"kind": "anilist-relation", "relationType": "SIDE_STORY", "sourceAnilistId": 19825, "relationAnilistId": 169319}, "anilist_id": 169319, "confidence": 50, "start_date": "2023-09-15", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": 1, "segment_key": "10005:169319", "episode_start": null, "relation_type": "SIDE_STORY"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Battle Spirits [Re] Zekkai No Ku", "format": "TV", "anidb_id": 10005, "end_date": null, "evidence": {"kind": "anilist-relation", "relationType": "ALTERNATIVE", "sourceAnilistId": 19825, "relationAnilistId": 187990}, "anilist_id": 187990, "confidence": 50, "start_date": "2026-10-06", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": null, "segment_key": "10005:187990", "episode_start": null, "relation_type": "ALTERNATIVE"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Battle Spirits: Strongest Galaxy Ultimate Zero", "format": "TV", "anidb_id": 10005, "end_date": "2014-09-21", "evidence": {"kind": "direct-mapping", "anilistId": 19825}, "anilist_id": 19825, "confidence": 100, "start_date": "2013-09-22", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": 49, "segment_key": "10005:19825", "episode_start": 1, "relation_type": "SELF"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Battle Spirits: Burning Soul", "format": "TV", "anidb_id": 10005, "end_date": "2016-03-30", "evidence": {"kind": "anilist-relation", "relationType": "ALTERNATIVE", "sourceAnilistId": 19825, "relationAnilistId": 21020}, "anilist_id": 21020, "confidence": 50, "start_date": "2015-04-01", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": 51, "segment_key": "10005:21020", "episode_start": null, "relation_type": "ALTERNATIVE"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Battle Spirits: Double Drive", "format": "TV", "anidb_id": 10005, "end_date": "2017-03-29", "evidence": {"kind": "anilist-relation", "relationType": "ALTERNATIVE", "sourceAnilistId": 19825, "relationAnilistId": 21635}, "anilist_id": 21635, "confidence": 50, "start_date": "2016-04-06", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": 51, "segment_key": "10005:21635", "episode_start": null, "relation_type": "ALTERNATIVE"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Battle Spirits: Shounen Toppa Bashin", "format": "TV", "anidb_id": 10005, "end_date": "2009-09-06", "evidence": {"kind": "anilist-relation", "relationType": "ALTERNATIVE", "sourceAnilistId": 19825, "relationAnilistId": 5082}, "anilist_id": 5082, "confidence": 50, "start_date": "2008-09-07", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": 50, "segment_key": "10005:5082", "episode_start": null, "relation_type": "ALTERNATIVE"}');
INSERT INTO public.anime_segment SELECT * FROM jsonb_populate_record(NULL::public.anime_segment, '{"title": "Battle Spirits: Shounen Gekiha Dan", "format": "TV", "anidb_id": 10005, "end_date": "2010-09-05", "evidence": {"kind": "anilist-relation", "relationType": "ALTERNATIVE", "sourceAnilistId": 19825, "relationAnilistId": 6901}, "anilist_id": 6901, "confidence": 50, "start_date": "2009-09-13", "updated_at": "2026-11-23T17:01:34.439+00:00", "episode_end": 50, "segment_key": "10005:6901", "episode_start": null, "relation_type": "ALTERNATIVE"}');
