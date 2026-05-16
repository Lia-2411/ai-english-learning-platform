import { Response } from 'express';
import { query } from '../config/database';
import { hashPassword, comparePassword } from '../utils/password';
import { generateToken } from '../utils/jwt';
import { AuthRequest } from '../middleware/auth';
import { AuthResponse, ApiResponse } from '../types';

// Register
export const register = async (req: AuthRequest, res: Response) => {
  try {
    const { email, password, username } = req.body;

    // Validation
    if (!email || !password) {
      return res.status(400).json({ error: 'Email and password are required' });
    }

    if (password.length < 8) {
      return res.status(400).json({ error: 'Password must be at least 8 characters' });
    }

    // Check if user exists
    const existingUser = await query('SELECT id FROM users WHERE email = $1', [email]);
    if (existingUser.rows.length > 0) {
      return res.status(409).json({ error: 'Email already registered' });
    }

    // Hash password
    const passwordHash = await hashPassword(password);

    // Create user
    const result = await query(
      `INSERT INTO users (email, password_hash, username, language_preference, timezone)
       VALUES ($1, $2, $3, $4, $5)
       RETURNING id, email, username, profile_avatar_url, language_preference, timezone, is_active, is_verified, created_at, updated_at`,
      [email, passwordHash, username || email.split('@')[0], 'en', 'UTC']
    );

    const user = result.rows[0];

    // Create user profile
    await query(
      `INSERT INTO user_profiles (user_id, learning_level)
       VALUES ($1, $2)`,
      [user.id, 'beginner']
    );

    // Generate token
    const token = generateToken(user.id, user.email);

    const response: ApiResponse<AuthResponse> = {
      success: true,
      data: {
        user: {
          id: user.id,
          email: user.email,
          username: user.username,
          profile_avatar_url: user.profile_avatar_url,
          language_preference: user.language_preference,
          timezone: user.timezone,
          is_active: user.is_active,
          is_verified: user.is_verified,
          created_at: user.created_at,
          updated_at: user.updated_at,
        },
        token,
      },
    };

    res.status(201).json(response);
  } catch (error: any) {
    console.error('Register error:', error);
    res.status(500).json({ error: 'Registration failed' });
  }
};

// Login
export const login = async (req: AuthRequest, res: Response) => {
  try {
    const { email, password } = req.body;

    if (!email || !password) {
      return res.status(400).json({ error: 'Email and password are required' });
    }

    const result = await query(
      `SELECT id, email, username, password_hash, profile_avatar_url, language_preference, 
              timezone, is_active, is_verified, created_at, updated_at
       FROM users WHERE email = $1`,
      [email]
    );

    if (result.rows.length === 0) {
      return res.status(401).json({ error: 'Invalid email or password' });
    }

    const user = result.rows[0];

    if (!user.is_active) {
      return res.status(403).json({ error: 'Account is inactive' });
    }

    const isPasswordValid = await comparePassword(password, user.password_hash);

    if (!isPasswordValid) {
      return res.status(401).json({ error: 'Invalid email or password' });
    }

    const token = generateToken(user.id, user.email);

    const response: ApiResponse<AuthResponse> = {
      success: true,
      data: {
        user: {
          id: user.id,
          email: user.email,
          username: user.username,
          profile_avatar_url: user.profile_avatar_url,
          language_preference: user.language_preference,
          timezone: user.timezone,
          is_active: user.is_active,
          is_verified: user.is_verified,
          created_at: user.created_at,
          updated_at: user.updated_at,
        },
        token,
      },
    };

    res.json(response);
  } catch (error: any) {
    console.error('Login error:', error);
    res.status(500).json({ error: 'Login failed' });
  }
};

// Get Current User
export const getCurrentUser = async (req: AuthRequest, res: Response) => {
  try {
    if (!req.user) {
      return res.status(401).json({ error: 'Unauthorized' });
    }

    const result = await query(
      `SELECT id, email, username, profile_avatar_url, language_preference, 
              timezone, is_active, is_verified, created_at, updated_at
       FROM users WHERE id = $1`,
      [req.user.userId]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'User not found' });
    }

    const user = result.rows[0];

    const response: ApiResponse<any> = {
      success: true,
      data: user,
    };

    res.json(response);
  } catch (error: any) {
    console.error('Get current user error:', error);
    res.status(500).json({ error: 'Failed to fetch user' });
  }
};

// Verify Token
export const verifyAuthToken = (req: AuthRequest, res: Response) => {
  try {
    if (!req.user) {
      return res.status(401).json({ success: false });
    }

    res.json({ success: true, user: req.user });
  } catch (error) {
    res.status(500).json({ success: false });
  }
};
