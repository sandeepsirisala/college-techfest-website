-- College TechFest Website database
-- Target: MySQL 8.0+
-- Import: mysql -u root -p < database.sql

CREATE DATABASE IF NOT EXISTS college_techfest
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE college_techfest;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS contact_messages;
DROP TABLE IF EXISTS announcements;
DROP TABLE IF EXISTS sponsor_events;
DROP TABLE IF EXISTS sponsors;
DROP TABLE IF EXISTS volunteer_assignments;
DROP TABLE IF EXISTS volunteers;
DROP TABLE IF EXISTS registration_members;
DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS participants;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS venues;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE users (
  user_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('admin','organizer','volunteer') NOT NULL DEFAULT 'volunteer',
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE venues (
  venue_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  venue_name VARCHAR(120) NOT NULL,
  building VARCHAR(120),
  capacity INT UNSIGNED,
  directions TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE events (
  event_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  venue_id BIGINT UNSIGNED NULL,
  event_name VARCHAR(160) NOT NULL,
  category ENUM('technical','non_technical','workshop','cultural','other') NOT NULL DEFAULT 'technical',
  description TEXT NOT NULL,
  rules TEXT,
  team_min_size TINYINT UNSIGNED NOT NULL DEFAULT 1,
  team_max_size TINYINT UNSIGNED NOT NULL DEFAULT 1,
  registration_fee DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  prize_details TEXT,
  registration_open_at DATETIME NULL,
  registration_close_at DATETIME NULL,
  event_start_at DATETIME NULL,
  event_end_at DATETIME NULL,
  status ENUM('draft','published','cancelled','completed') NOT NULL DEFAULT 'draft',
  created_by BIGINT UNSIGNED NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_events_venue FOREIGN KEY (venue_id) REFERENCES venues(venue_id) ON DELETE SET NULL,
  CONSTRAINT fk_events_creator FOREIGN KEY (created_by) REFERENCES users(user_id) ON DELETE SET NULL,
  CONSTRAINT chk_event_team_size CHECK (team_min_size >= 1 AND team_max_size >= team_min_size),
  CONSTRAINT chk_event_fee CHECK (registration_fee >= 0),
  INDEX idx_events_status_date (status, event_start_at),
  INDEX idx_events_category (category)
) ENGINE=InnoDB;

CREATE TABLE participants (
  participant_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  phone VARCHAR(25),
  college_name VARCHAR(180) NOT NULL,
  course VARCHAR(100),
  year_of_study TINYINT UNSIGNED,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE teams (
  team_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  team_name VARCHAR(120) NOT NULL,
  team_leader_id BIGINT UNSIGNED NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_teams_leader FOREIGN KEY (team_leader_id)
    REFERENCES participants(participant_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE team_members (
  team_id BIGINT UNSIGNED NOT NULL,
  participant_id BIGINT UNSIGNED NOT NULL,
  member_role ENUM('leader','member') NOT NULL DEFAULT 'member',
  joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (team_id, participant_id),
  CONSTRAINT fk_team_members_team FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE CASCADE,
  CONSTRAINT fk_team_members_participant FOREIGN KEY (participant_id) REFERENCES participants(participant_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE registrations (
  registration_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  event_id BIGINT UNSIGNED NOT NULL,
  participant_id BIGINT UNSIGNED NULL,
  team_id BIGINT UNSIGNED NULL,
  registration_code VARCHAR(32) NOT NULL UNIQUE,
  registration_status ENUM('pending','confirmed','cancelled','waitlisted') NOT NULL DEFAULT 'pending',
  payment_status ENUM('not_required','pending','paid','failed','refunded') NOT NULL DEFAULT 'not_required',
  amount_paid DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_reg_event FOREIGN KEY (event_id) REFERENCES events(event_id) ON DELETE RESTRICT,
  CONSTRAINT fk_reg_participant FOREIGN KEY (participant_id) REFERENCES participants(participant_id) ON DELETE RESTRICT,
  CONSTRAINT fk_reg_team FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE RESTRICT,
  CONSTRAINT chk_registration_owner CHECK (
    (participant_id IS NOT NULL AND team_id IS NULL) OR
    (participant_id IS NULL AND team_id IS NOT NULL)
  ),
  CONSTRAINT chk_amount_paid CHECK (amount_paid >= 0),
  UNIQUE KEY uq_event_participant (event_id, participant_id),
  UNIQUE KEY uq_event_team (event_id, team_id),
  INDEX idx_reg_event_status (event_id, registration_status)
) ENGINE=InnoDB;

CREATE TABLE registration_members (
  registration_id BIGINT UNSIGNED NOT NULL,
  participant_id BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (registration_id, participant_id),
  CONSTRAINT fk_reg_members_registration FOREIGN KEY (registration_id)
    REFERENCES registrations(registration_id) ON DELETE CASCADE,
  CONSTRAINT fk_reg_members_participant FOREIGN KEY (participant_id)
    REFERENCES participants(participant_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE volunteers (
  volunteer_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  participant_id BIGINT UNSIGNED NOT NULL UNIQUE,
  availability_notes TEXT,
  CONSTRAINT fk_volunteers_participant FOREIGN KEY (participant_id)
    REFERENCES participants(participant_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE volunteer_assignments (
  assignment_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  volunteer_id BIGINT UNSIGNED NOT NULL,
  event_id BIGINT UNSIGNED NOT NULL,
  duty VARCHAR(120) NOT NULL,
  shift_start DATETIME NULL,
  shift_end DATETIME NULL,
  assignment_status ENUM('assigned','completed','cancelled') NOT NULL DEFAULT 'assigned',
  CONSTRAINT fk_assignment_volunteer FOREIGN KEY (volunteer_id)
    REFERENCES volunteers(volunteer_id) ON DELETE CASCADE,
  CONSTRAINT fk_assignment_event FOREIGN KEY (event_id)
    REFERENCES events(event_id) ON DELETE CASCADE,
  INDEX idx_assignments_event (event_id)
) ENGINE=InnoDB;

CREATE TABLE sponsors (
  sponsor_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  sponsor_name VARCHAR(160) NOT NULL,
  sponsor_level ENUM('title','gold','silver','bronze','partner','other') NOT NULL DEFAULT 'other',
  logo_url VARCHAR(500),
  website_url VARCHAR(500),
  contact_email VARCHAR(190),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE sponsor_events (
  sponsor_id BIGINT UNSIGNED NOT NULL,
  event_id BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (sponsor_id, event_id),
  CONSTRAINT fk_sponsor_events_sponsor FOREIGN KEY (sponsor_id)
    REFERENCES sponsors(sponsor_id) ON DELETE CASCADE,
  CONSTRAINT fk_sponsor_events_event FOREIGN KEY (event_id)
    REFERENCES events(event_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE announcements (
  announcement_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(180) NOT NULL,
  message TEXT NOT NULL,
  published BOOLEAN NOT NULL DEFAULT FALSE,
  publish_at DATETIME NULL,
  created_by BIGINT UNSIGNED NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_announcement_creator FOREIGN KEY (created_by)
    REFERENCES users(user_id) ON DELETE SET NULL,
  INDEX idx_announcements_publish (published, publish_at)
) ENGINE=InnoDB;

CREATE TABLE contact_messages (
  message_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  sender_name VARCHAR(120) NOT NULL,
  sender_email VARCHAR(190) NOT NULL,
  subject VARCHAR(180) NOT NULL,
  message TEXT NOT NULL,
  message_status ENUM('new','read','replied','closed') NOT NULL DEFAULT 'new',
  received_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_contact_status (message_status, received_at)
) ENGINE=InnoDB;

-- Starter venues (edit these for your campus).
INSERT INTO venues (venue_name, building, capacity, directions) VALUES
('Main Auditorium', 'Main Block', 500, 'Update with campus directions'),
('Computer Lab 1', 'Technology Block', 60, 'Update with campus directions'),
('Seminar Hall', 'Academic Block', 120, 'Update with campus directions');

-- Sample events. Replace descriptions and dates with official fest information.
INSERT INTO events
(venue_id, event_name, category, description, rules, team_min_size, team_max_size,
 registration_fee, prize_details, status)
VALUES
(2, 'Code Sprint', 'technical', 'A timed programming challenge.', 'Bring your own laptop if required by organizers.', 1, 2, 0.00, 'Add prize details', 'draft'),
(3, 'Tech Quiz', 'technical', 'A quiz covering technology and computing.', 'Teams must follow the quizmaster instructions.', 1, 3, 0.00, 'Add prize details', 'draft'),
(1, 'Project Expo', 'technical', 'Showcase student projects and prototypes.', 'Submit project details before the deadline.', 1, 4, 0.00, 'Add prize details', 'draft');

-- Create the first administrator through your backend's secure registration/setup process.
-- Do not insert a plaintext password or commit real credentials.
