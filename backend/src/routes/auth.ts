import { Router } from 'express';
import { register, login, getCurrentUser, verifyAuthToken } from '../controllers/authController';
import { authenticate } from '../middleware/auth';

const router = Router();

// Public routes
router.post('/register', register);
router.post('/login', login);

// Protected routes
router.get('/me', authenticate, getCurrentUser);
router.get('/verify', authenticate, verifyAuthToken);

export default router;
