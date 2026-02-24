USE youtube_lite;

INSERT INTO Users (email, password, username, birthdate, gender, country, zip_code) VALUES
('alice@example.com', 'hash_pass_1', 'AliceDev', '1995-05-15', 'Female', 'Spain', '08001'),
('bob@example.com', 'hash_pass_2', 'BobVlogs', '1990-10-20', 'Male', 'USA', '90210'),
('charlie@example.com', 'hash_pass_3', 'CharlieTech', '2000-01-01', 'Other', 'UK', 'SW1A');

INSERT INTO Channels (user_id, name, description) VALUES
(1, 'Alice Code Tips', 'Daily programming tutorials and CSS tricks.'),
(2, 'Bobs World', 'Vlogging my life across the globe.'),
(3, 'Tech Reviews', 'Unboxing the latest gadgets.');

INSERT INTO Tags (tag_name) VALUES ('Programming'), ('Travel'), ('Tech'), ('Tutorial');

INSERT INTO Videos (user_id, title, description, size_mb, filename, duration_sec, thumbnail_url, status) VALUES
(1, 'React Hooks Tutorial', 'Learn useMemo and useCallback.', 150.5, 'hooks_final.mp4', 600, 'thumb1.jpg', 'public'),
(2, 'My Trip to Tokyo', 'Best street food in Japan!', 1200.0, 'tokyo_vlog.mp4', 1200, 'thumb2.jpg', 'public'),
(1, 'Private Draft', 'Testing internal API.', 50.0, 'test.mp4', 120, 'thumb3.jpg', 'private');

INSERT INTO Video_Tags (video_id, tag_id) VALUES (1, 1), (1, 4), (2, 2);

INSERT INTO Subscriptions (user_id, channel_id) VALUES (2, 1), (3, 1), (1, 2);

INSERT INTO Video_Interactions (user_id, video_id, type, created_at) VALUES
(2, 1, 'like', '2023-10-27 10:00:00'),
(3, 1, 'like', '2023-10-27 10:05:00'),
(1, 2, 'dislike', '2023-10-27 11:30:00');

INSERT INTO Playlists (user_id, name, status) VALUES (2, 'Learning to Code', 'public');

INSERT INTO Playlist_Videos (playlist_id, video_id) VALUES (1, 1);

INSERT INTO Comments (user_id, video_id, text) VALUES
(2, 1, 'Great explanation, Alice!'),
(3, 1, 'Can you make a video about Redux?');

INSERT INTO Comment_Interactions (user_id, comment_id, type, created_at) VALUES
(1, 1, 'like', '2023-10-27 12:00:00'),
(3, 1, 'like', '2023-10-27 12:15:00');