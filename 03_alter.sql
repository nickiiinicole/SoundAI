




-- ALTER DE FK -> ON DELETE
ALTER TABLE tracks DROP CONSTRAINT fk_tracks_remixes;
ALTER TABLE tracks ADD CONSTRAINT fk_tracks_remixes FOREIGN KEY (remixed_from_id)
    REFERENCES tracks(track_id)
    ON DELETE SET NULL
    ON UPDATE CASCADE;
-- ALTER TABLE UPDATERESTRICT
ALTER TABLE chat_sessions DROP CONSTRAINT fk_chat_sessions_users;
ALTER TABLE chat_sessions ADD CONSTRAINT fk_chat_sessions_users FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT;
-- ALTER TABLE-> ENUM : PARA SABER DE QUIEN ES EL MENSAJE, SI DEL USUARIO O DEL ASISTENTE....
CREATE TYPE sender_role_type AS ENUM ('user', 'assistant', 'system');
ALTER TABLE chat_messages ALTER COLUMN sender_role TYPE sender_role_type USING sender_role::sender_role_type;

-- ALTER ATRIBUTO MULTIEVALUADO
ALTER TABLE albums 
    ADD COLUMN genres TEXT[] NOT NULL,
    ADD CONSTRAINT chk_albums_genres CHECK (array_length(genres, 1) > 0);

-- ALTER : VALIDACION DE EMAIL
ALTER TABLE users
    ADD CONSTRINT chk_users_emails CHECK (email LIKE '%_@__%.__%');