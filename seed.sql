-- Seed data for testing
-- Test users (passwords are base64 encoded for demo)
INSERT OR IGNORE INTO users (id, email, username, password_hash, role) VALUES 
  ('user-1', 'admin@cosmicwatch.com', 'admin', 'YWRtaW4xMjM=', 'admin'),
  ('user-2', 'john@example.com', 'johndoe', 'cGFzc3dvcmQxMjM=', 'user'),
  ('user-3', 'jane@example.com', 'janedoe', 'cGFzc3dvcmQxMjM=', 'user');

-- Test watched asteroids
INSERT OR IGNORE INTO watched_asteroids (id, user_id, asteroid_id, asteroid_name, notes) VALUES
  ('watch-1', 'user-2', '2021277', '21277 (1996 TO5)', 'Potentially hazardous, monitoring closely'),
  ('watch-2', 'user-2', '3542519', '(2010 TK54)', 'Close approach scheduled'),
  ('watch-3', 'user-3', '3759353', '(2016 TB57)', 'Large diameter asteroid');

-- Test alert settings
INSERT OR IGNORE INTO alert_settings (id, user_id, min_diameter_km, max_distance_au, hazardous_only, email_alerts, dashboard_alerts) VALUES
  ('alert-1', 'user-2', 0.05, 0.1, 1, 1, 1),
  ('alert-2', 'user-3', 0.1, 0.05, 0, 1, 1);

-- Test notifications
INSERT OR IGNORE INTO notifications (id, user_id, asteroid_id, asteroid_name, message, risk_level, is_read) VALUES
  ('notif-1', 'user-2', '2021277', '21277 (1996 TO5)', 'Asteroid approaching Earth within 5 LD', 'HIGH', 0),
  ('notif-2', 'user-2', '3542519', '(2010 TK54)', 'New potentially hazardous asteroid detected', 'MEDIUM', 0),
  ('notif-3', 'user-3', '3759353', '(2016 TB57)', 'Large asteroid will pass Earth next week', 'LOW', 1);