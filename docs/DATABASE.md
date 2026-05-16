# 🗄️ Database Schema Documentation

## PostgreSQL Tables

### 1. users
Store user account information

```sql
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
```

### 2. user_profiles
Detailed learning profile and preferences

### 3. lessons
Core lesson content

### 4. lesson_content
Detailed lesson content with pronunciation, examples

### 5. user_lessons
Track user progress on lessons

### 6. user_speaking_recordings
Store voice recording analysis

### 7. user_listening_progress
Track listening comprehension

### 8. user_saved_content
Bookmarked lessons and expressions

### 9. user_achievements
Track badges and achievements

### 10. user_learning_analytics
Daily learning statistics

See `schema.sql` for complete implementation.
