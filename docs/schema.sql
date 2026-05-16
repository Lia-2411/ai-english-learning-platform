-- PostgreSQL Database Schema for AI English Learning Platform

-- Create UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. Users table
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  username VARCHAR(100) UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  profile_avatar_url VARCHAR(255),
  language_preference VARCHAR(10) DEFAULT 'en',
  timezone VARCHAR(50) DEFAULT 'UTC',
  is_active BOOLEAN DEFAULT true,
  is_verified BOOLEAN DEFAULT false
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);

-- 2. User profiles
CREATE TABLE user_profiles (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  learning_goal VARCHAR(255)[],
  preferred_accent VARCHAR(50),
  english_style VARCHAR(50),
  biggest_struggle VARCHAR(255),
  learning_style VARCHAR(255)[],
  favorite_topics VARCHAR(255)[],
  fluency_score INTEGER DEFAULT 0,
  learning_level VARCHAR(50) DEFAULT 'beginner',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id)
);

-- 3. Lessons
CREATE TABLE lessons (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  category VARCHAR(100) NOT NULL,
  subcategory VARCHAR(100),
  lesson_title VARCHAR(255) NOT NULL,
  lesson_slug VARCHAR(255) UNIQUE NOT NULL,
  difficulty_level VARCHAR(50) DEFAULT 'beginner',
  duration_minutes INTEGER DEFAULT 5,
  content_type VARCHAR(50),
  thumbnail_url VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_by VARCHAR(100),
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_published BOOLEAN DEFAULT false
);

CREATE INDEX idx_lessons_category ON lessons(category);
CREATE INDEX idx_lessons_difficulty ON lessons(difficulty_level);
CREATE INDEX idx_lessons_slug ON lessons(lesson_slug);

-- 4. Lesson content
CREATE TABLE lesson_content (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  lesson_id UUID NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  meaning TEXT NOT NULL,
  vietnamese_explanation TEXT,
  origin_history TEXT,
  modern_usage_status VARCHAR(255)[],
  emotional_tone TEXT,
  emotional_tone_vibe_score FLOAT DEFAULT 0.5,
  native_context_usage TEXT,
  real_examples JSONB,
  cultural_notes TEXT,
  related_expressions VARCHAR(255)[],
  pronunciation_ipa VARCHAR(255),
  pronunciation_audio_url VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(lesson_id)
);

-- 5. User lessons (progress tracking)
CREATE TABLE user_lessons (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  lesson_id UUID NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  status VARCHAR(50) DEFAULT 'not_started',
  completion_percentage FLOAT DEFAULT 0,
  saved_as_favorite BOOLEAN DEFAULT false,
  replay_count INTEGER DEFAULT 0,
  first_viewed_at TIMESTAMP,
  last_viewed_at TIMESTAMP,
  completed_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, lesson_id)
);

CREATE INDEX idx_user_lessons_user ON user_lessons(user_id, status);
CREATE INDEX idx_user_lessons_lesson ON user_lessons(lesson_id, status);

-- 6. User speaking recordings
CREATE TABLE user_speaking_recordings (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  lesson_id UUID NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  audio_url VARCHAR(255) NOT NULL,
  audio_duration_seconds FLOAT,
  pronunciation_score FLOAT DEFAULT 0,
  fluency_score FLOAT DEFAULT 0,
  confidence_level FLOAT DEFAULT 0,
  phoneme_accuracy JSONB,
  feedback_text TEXT,
  recorded_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_recordings_user ON user_speaking_recordings(user_id, recorded_at);
CREATE INDEX idx_recordings_lesson ON user_speaking_recordings(lesson_id);

-- 7. User listening progress
CREATE TABLE user_listening_progress (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  lesson_id UUID NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  listening_score FLOAT DEFAULT 0,
  questions_correct INTEGER DEFAULT 0,
  questions_total INTEGER DEFAULT 0,
  comprehension_level VARCHAR(50),
  attempted_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_listening_user ON user_listening_progress(user_id);
CREATE INDEX idx_listening_lesson ON user_listening_progress(lesson_id);

-- 8. User saved content
CREATE TABLE user_saved_content (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  lesson_id UUID NOT NULL REFERENCES lessons(id) ON DELETE CASCADE,
  content_type VARCHAR(100),
  saved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  notes TEXT,
  review_count INTEGER DEFAULT 0,
  UNIQUE(user_id, lesson_id)
);

CREATE INDEX idx_saved_user ON user_saved_content(user_id, saved_at);

-- 9. User achievements
CREATE TABLE user_achievements (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  achievement_type VARCHAR(100) NOT NULL,
  achievement_title VARCHAR(255),
  achievement_icon VARCHAR(255),
  earned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_achievements_user ON user_achievements(user_id);
CREATE INDEX idx_achievements_type ON user_achievements(achievement_type);

-- 10. User learning analytics
CREATE TABLE user_learning_analytics (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  lessons_completed INTEGER DEFAULT 0,
  total_minutes_studied FLOAT DEFAULT 0,
  speaking_sessions INTEGER DEFAULT 0,
  listening_sessions INTEGER DEFAULT 0,
  average_pronunciation_score FLOAT DEFAULT 0,
  average_fluency_score FLOAT DEFAULT 0,
  weak_areas VARCHAR(255)[],
  strong_areas VARCHAR(255)[],
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, date)
);

CREATE INDEX idx_analytics_user ON user_learning_analytics(user_id, date);
