// User Types
export interface User {
  id: string;
  email: string;
  username?: string;
  password_hash: string;
  profile_avatar_url?: string;
  language_preference: string;
  timezone: string;
  is_active: boolean;
  is_verified: boolean;
  created_at: Date;
  updated_at: Date;
}

export interface UserProfile {
  id: string;
  user_id: string;
  learning_goal: string[];
  preferred_accent?: string;
  english_style?: string;
  biggest_struggle?: string;
  learning_style: string[];
  favorite_topics: string[];
  fluency_score: number;
  learning_level: string;
  created_at: Date;
  updated_at: Date;
}

// Auth Types
export interface AuthRequest {
  email: string;
  password: string;
}

export interface AuthResponse {
  user: Omit<User, 'password_hash'>;
  token: string;
  refreshToken?: string;
}

export interface JWTPayload {
  userId: string;
  email: string;
  iat: number;
  exp: number;
}

// Lesson Types
export interface Lesson {
  id: string;
  category: string;
  subcategory?: string;
  lesson_title: string;
  lesson_slug: string;
  difficulty_level: string;
  duration_minutes: number;
  content_type: string;
  thumbnail_url?: string;
  is_published: boolean;
  created_at: Date;
  created_by?: string;
  updated_at: Date;
}

export interface LessonContent {
  id: string;
  lesson_id: string;
  meaning: string;
  vietnamese_explanation?: string;
  origin_history?: string;
  modern_usage_status: string[];
  emotional_tone?: string;
  emotional_tone_vibe_score: number;
  native_context_usage?: string;
  real_examples: any[];
  cultural_notes?: string;
  related_expressions: string[];
  pronunciation_ipa?: string;
  pronunciation_audio_url?: string;
  created_at: Date;
  updated_at: Date;
}

// Progress Types
export interface UserLesson {
  id: string;
  user_id: string;
  lesson_id: string;
  status: 'not_started' | 'in_progress' | 'completed';
  completion_percentage: number;
  saved_as_favorite: boolean;
  replay_count: number;
  first_viewed_at?: Date;
  last_viewed_at?: Date;
  completed_at?: Date;
  created_at: Date;
  updated_at: Date;
}

// Speaking Practice Types
export interface SpeakingRecording {
  id: string;
  user_id: string;
  lesson_id: string;
  audio_url: string;
  audio_duration_seconds: number;
  pronunciation_score: number;
  fluency_score: number;
  confidence_level: number;
  phoneme_accuracy?: any;
  feedback_text?: string;
  recorded_at: Date;
  created_at: Date;
}

// API Response Types
export interface ApiResponse<T> {
  success: boolean;
  data?: T;
  error?: string;
  message?: string;
}

export interface PaginatedResponse<T> {
  success: boolean;
  data: T[];
  pagination: {
    total: number;
    page: number;
    limit: number;
    pages: number;
  };
}
