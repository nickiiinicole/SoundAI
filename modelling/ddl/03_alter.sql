
-- ALTER DE FK -> PERMITIR BORRAR UNA CANCION ORIGINAL SIN BORRAR SUS REMIXES
ALTER TABLE tracks DROP CONSTRAINT fk_tracks_remixes;
ALTER TABLE tracks ADD CONSTRAINT fk_tracks_remixes FOREIGN KEY (remixed_from_id)
    REFERENCES tracks(track_id)
    ON DELETE SET NULL
    ON UPDATE CASCADE;
-- ALTER TABLE : PROTEGER HISTORIAL FRENTE A CAMBIOS DE USER_ID
ALTER TABLE chat_sessions DROP CONSTRAINT fk_chat_sessions_users;
ALTER TABLE chat_sessions ADD CONSTRAINT fk_chat_sessions_users FOREIGN KEY (user_id)
    REFERENCES users(user_id)
    ON DELETE RESTRICT
    ON UPDATE RESTRICT;
-- ALTER TABLE-> ENUM : RESTRINGIR VALORES DE ROLES EN EL CHAT
CREATE TYPE sender_role_type AS ENUM ('user', 'assistant', 'system');
ALTER TABLE chat_messages ALTER COLUMN sender_role TYPE sender_role_type USING sender_role::sender_role_type;

-- ALTER ATRIBUTO MULTIEVALUADO
ALTER TABLE albums 
    ADD COLUMN genres TEXT[] NOT NULL DEFAULT ARRAY['Pop'],
    ADD CONSTRAINT chk_albums_genres CHECK (cardinality(genres) > 0);

-- ALTER : VALIDACION DE EMAIL
ALTER TABLE users
    ADD CONSTRAINT chk_users_emails CHECK (email LIKE '%_@__%.__%');