
INSERT INTO users (email, username) VALUES
('elena.gomez@soundai.com', 'elenag_music'),
('marcos.silva@soundai.com', 'marcos_beats'),
('lucia.fernandez@soundai.com', 'lucia_indie'),
('david.lopez@soundai.com', 'david_rock99'),
('sofia.martinez@soundai.com', 'sofia_synth'),
('carlos.ruiz@soundai.com', 'carlos_free'),
('ana.torres@soundai.com', 'ana_pop'),
('javier.moreno@soundai.com', 'javi_jazz'),
('paula.navarro@soundai.com', 'paula_chill'),
('diego.castro@soundai.com', 'diego_lofi');

INSERT INTO premium_users (user_id, renewal_date, payment_method) VALUES
(1, '2026-12-30', 'Credit Card'),
(2, '2027-01-15', 'PayPal'),
(3, '2027-02-01', 'Apple Pay'),
(4, '2027-01-20', 'Credit Card'),
(5, '2027-03-10', 'Google Pay');

INSERT INTO free_users (user_id, ads_streamed, skip_limit) VALUES
(6, 12, 6),
(7, 4, 6),
(8, 25, 6),
(9, 0, 6),
(10, 18, 6);

INSERT INTO artists (stage_name, country) VALUES
('Rosalía', 'Spain'),
('The Weeknd', 'Canada'),
('Billie Eilish', 'USA'),
('Bad Bunny', 'Puerto Rico'),
('Dua Lipa', 'United Kingdom'),
('Daft Punk', 'France'),
('Arctic Monkeys', 'United Kingdom'),
('Coldplay', 'United Kingdom'),
('Tame Impala', 'Australia'),
('Radiohead', 'United Kingdom');

INSERT INTO solo_artists (artist_id, real_name, birth_date) VALUES
(1, 'Rosalía Vila Tobella', '1992-09-25'),
(2, 'Abel Makkonen Tesfaye', '1990-02-16'),
(3, 'Billie Eilish Pirate Baird O''Connell', '2001-12-18'),
(4, 'Benito Antonio Martínez Ocasio', '1994-03-10'),
(5, 'Dua Lipa', '1995-08-22');

INSERT INTO bands (artist_id, formation_year, name) VALUES
(6, 1993, 'Daft Punk'),
(7, 2002, 'Arctic Monkeys'),
(8, 1997, 'Coldplay'),
(9, 2007, 'Tame Impala'),
(10, 1985, 'Radiohead');

INSERT INTO albums (artist_id, title, release_year) VALUES
(1, 'Motomami', 2022),
(2, 'After Hours', 2020),
(5, 'Future Nostalgia', 2020),
(6, 'Random Access Memories', 2013),
(7, 'AM', 2013);

INSERT INTO tracks (album_id, remixed_from_id, track_name, duration_seconds) VALUES
(1, NULL, 'Saoko', 137),
(2, NULL, 'Blinding Lights', 200),
(3, NULL, 'Levitating', 203),
(4, NULL, 'Get Lucky', 369),
(5, NULL, 'Do I Wanna Know?', 272),
(3, NULL, 'Physical', 193),
(3, 6, 'Physical (Club Remix)', 245);

INSERT INTO tracks_credit (track_id, artist_id, role, credited_name, is_featured) VALUES
(1, 1, 'Lead Vocals', 'Rosalía', FALSE),
(2, 2, 'Lead Vocals', 'The Weeknd', FALSE),
(3, 5, 'Lead Vocals', 'Dua Lipa', FALSE),
(4, 6, 'Producer', 'Daft Punk', FALSE),
(5, 7, 'Band', 'Arctic Monkeys', FALSE);

INSERT INTO playlists (user_id, playlist_name, creation_date, favorite) VALUES
(1, 'Coding Focus', '2026-09-10', TRUE),
(2, 'Gym Synthwave', '2026-09-15', FALSE),
(3, 'Indie Night', '2026-10-01', TRUE),
(6, 'Weekend Hits', '2026-10-12', FALSE),
(7, 'Chill Vibes', '2026-11-05', TRUE);

INSERT INTO playlist_items (playlist_id, order_position, track_id, added_at, comment) VALUES
(1, 1, 4, '2026-09-10', 'Perfect groove for studying'),
(1, 2, 2, '2026-09-11', 'High energy'),
(2, 1, 2, '2026-09-15', 'Cardio starter'),
(3, 1, 5, '2026-10-01', 'Classic indie track'),
(4, 1, 1, '2026-10-12', 'Party opener');

INSERT INTO chat_sessions (user_id, session_title, started_at) VALUES
(1, 'Electronic study beats', '2026-11-01'),
(2, '80s synth recommendations', '2026-11-02'),
(3, 'Alternative rock discovery', '2026-11-03'),
(6, 'Upbeat pop for workout', '2026-11-04'),
(7, 'Relaxing late night tracks', '2026-11-05');

INSERT INTO chat_messages (session_id, message_number, sender_role, text_content) VALUES
(1, 1, 'system', 'SoundAI assistant initialized.'),
(1, 2, 'user', 'Recommend me an upbeat electronic song.'),
(1, 3, 'assistant', 'Try Get Lucky by Daft Punk!'),
(2, 1, 'assistant', 'For 80s synth vibes, listen to Blinding Lights.'),
(3, 1, 'assistant', 'Do I Wanna Know? by Arctic Monkeys fits your mood.'),
(4, 1, 'assistant', 'Levitating and Saoko are great for high energy!');

INSERT INTO chat_recommends (session_id, message_number, track_id) VALUES
(1, 3, 4),
(2, 1, 2),
(3, 1, 5),
(4, 1, 3),
(4, 1, 1);