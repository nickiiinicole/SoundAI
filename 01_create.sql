CREATE TABLE users (
    user_id SERIAL, 
    email VARCHAR(100) NOT NULL, 
	username VARCHAR(100) NOT NULL,

	CONSTRAINT pk_users PRIMARY KEY(user_id), 
	CONSTRAINT uq_emails UNIQUE(email), 
	CONSTRAINT uq_usernames UNIQUE(username)
);


CREATE TABLE premium_users (
	user_id INT NOT NULL, 
	renewal_date DATE NOT NULL, 
	payment_method VARCHAR(50) NOT NULL,

	CONSTRAINT pk_premium_users PRIMARY KEY(user_id), 
	CONSTRAINT fk_premium_users FOREIGN KEY(user_id)
		REFERENCES users(user_id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE
);

CREATE TABLE free_users(

	user_id INT NOT NULL,
	ads_streamed INT NOT NULL DEFAULT 0, 
	skip_limit INT NOT NULL DEFAULT 6,

	CONSTRAINT pk_free_users PRIMARY KEY(user_id), 
	CONSTRAINT chk_ads_streamed CHECK(ads_streamed>=0),
	CONSTRAINT chk_skip_limit CHECK(skip_limit>=0),
	CONSTRAINT fk_free_users FOREIGN KEY(user_id)
		REFERENCES users(user_id) 
		ON DELETE RESTRICT
		ON UPDATE CASCADE
);

CREATE TABLE artist(
	artist_id SERIAL,
	stage_name VARCHAR(50) NOT NULL, 
	country VARCHAR(30) NOT NULL, 

	CONSTRAINT pk_artist PRIMARY KEY(artist_id)
); 


CREATE TABLE solo_artist(
	artist_id INT NOT NULL, 
	real_name VARCHAR(100) NOT NULL, 
	birth_date DATE, 

	CONSTRAINT pk_solo_artist PRIMARY KEY(artist_id),
	CONSTRAINT fk_solo_artist FOREIGN KEY(artist_id)
		REFERENCES artist(artist_id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE
); 

CREATE TABLE bands(

	artist_id INT NOT NULL, 
	formation_year INT NOT NULL, 
	name VARCHAR(50) NOT NULL, 

	CONSTRAINT pk_bands PRIMARY KEY(artist_id),
	CONSTRAINT chk_formation_year CHECK(formation_year>=1960),
	CONSTRAINT fk_artist_bands FOREIGN KEY(artist_id)
		REFERENCES artist(artist_id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE	
);

CREATE TABLE albums(

	album_id SERIAL, 
	artist_id INT NOT NULL, 
	title VARCHAR(100) NOT NULL, 
	release_year INT NOT NULL, 

	CONSTRAINT pk_albums PRIMARY KEY(album_id),
	CONSTRAINT chk_release_year CHECK(release_year>=1960),
	CONSTRAINT fk_albums_sartists_ FOREIGN KEY(artist_id)
		REFERENCES artist
		ON DELETE RESTRICT 
		ON UPDATE CASCADE 
); 

CREATE TABLE tracks(

	track_id SERIAL, 
	album_id INT NOT NULL, 
	title VARCHAR(50) NOT NULL,
	remixed_from_id INT , 
	track_name VARCHAR(50) NOT NULL, 
	duration_seconds INT NOT NULL,

	CONSTRAINT pk_tracks PRIMARY KEY(track_id), 
	CONSTRAINT chk_duration CHECK(duration_seconds>=30),
	CONSTRAINT chk_tracks_duration CHECK (duration_seconds >= 30),
    CONSTRAINT fk_tracks_remixes FOREIGN KEY (remixed_from_id)
        REFERENCES tracks(track_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_tracks_albums FOREIGN KEY (album_id)
        REFERENCES albums(album_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


CREATE TABLE tracks_credit(

	track_credit_id SERIAL, 
	track_id INT NOT NULL, 
	artist_id INT,
	role VARCHAR(50) NOT NULL,
	credited_name VARCHAR(50) NOT NULL, 
	is_featured BOOLEAN,

	CONSTRAINT pk_tracks_credits PRIMARY KEY(track_credit_id),
    CONSTRAINT uq_tracks_credit UNIQUE (track_id, artist_id, role),
	CONSTRAINT fk_track FOREIGN KEY(track_id)
		REFERENCES tracks(track_id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE,

	CONSTRAINT fk_artist FOREIGN KEY(artist_id)
		REFERENCES artist(artist_id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE

);


CREATE TABLE playlist(

	playlist_id SERIAL, 
	user_id INT NOT NULL,  
	playlist_name VARCHAR(50) NOT NULL, 
	creation_date DATE NOT NULL, 
	is_favorite BOOLEAN NOT NULL DEFAULT FALSE, 
	
	CONSTRAINT pk_playlist PRIMARY KEY(playlist_id), 
	CONSTRAINT fk_playlists_users FOREIGN KEY(user_id)
		REFERENCES users(user_id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE

);

CREATE TABLE playlist_items(

	playlist_id INT NOT NULL, 
	order_position INT NOT NULL, 
	track_id INT, 
	added_at DATE NOT NULL DEFAULT CURRENT_DATE, 
	comment TEXT, 

	CONSTRAINT pk_playlist_items PRIMARY KEY(playlist_id, order_position), 
	CONSTRAINT chk_order_positions CHECK(order_position>0), 
	CONSTRAINT fk_playlists_items FOREIGN KEY(playlist_id)
	CONSTRAINT fk_playlist_items_tracks FOREIGN KEY(track_id)
		REFERENCES playlist(playlist_id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE
		REFERENCES tracks(track_id)
    	ON DELETE RESTRICT
   		ON UPDATE CASCADE
    
);

CREATE TABLE chat_sessions(

	session_id SERIAL, 
	user_id INT NOT NULL,  
	session_title VARCHAR(50), 
	started_at DATE NOT NULL,

	CONSTRAINT pk_chats_session PRIMARY KEY(session_id), 
	CONSTRAINT fk_chat_sessions_users FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE

); 

CREATE TABLE chat_messages (
    session_id INT NOT NULL, 
    message_number INT NOT NULL,
    sender_role VARCHAR(50) NOT NULL, 
    text_content TEXT NOT NULL,

    CONSTRAINT pk_chat_messages PRIMARY KEY (session_id, message_number),
    CONSTRAINT chk_chat_messages_number CHECK (message_number > 0),
    CONSTRAINT fk_chat_messages_sessions FOREIGN KEY (session_id)
        REFERENCES chat_sessions(session_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
); 

CREATE TABLE chat_recommends (
    session_id INT NOT NULL, 
    message_number INT NOT NULL,
    track_id INT NOT NULL, 

    CONSTRAINT pk_chat_recommends PRIMARY KEY (session_id, message_number, track_id), 
    CONSTRAINT fk_chat_recommends_messages FOREIGN KEY (session_id, message_number)
        REFERENCES chat_messages(session_id, message_number)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_chat_recommends_tracks FOREIGN KEY (track_id)
        REFERENCES tracks(track_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

		
	
	


