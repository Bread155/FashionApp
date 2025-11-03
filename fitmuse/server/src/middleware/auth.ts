import { createRemoteJWKSet, jwtVerify } from 'jose';
import type { Request, Response, NextFunction } from 'express';

import { env } from '../config/env.js';
import { logger } from '../lib/logger.js';

type SupabaseUser = {
  sub: string;
  email?: string;
};

const jwks = env.jwtJwksUrl ? createRemoteJWKSet(new URL(env.jwtJwksUrl)) : null;

export interface AuthenticatedRequest extends Request {
  user?: { id: string; email?: string };
}

export async function authMiddleware(req: AuthenticatedRequest, res: Response, next: NextFunction) {
  const authHeader = req.headers.authorization;
  if (!authHeader) {
    return res.status(401).json({ code: 'unauthorized', message: 'Missing Authorization header' });
  }

  const token = authHeader.replace('Bearer ', '');
  try {
    if (env.supabaseJwtSecret) {
      const { payload } = await jwtVerify(token, new TextEncoder().encode(env.supabaseJwtSecret));
      const user = payload as SupabaseUser;
      req.user = { id: user.sub, email: user.email };
    } else if (jwks) {
      const { payload } = await jwtVerify(token, jwks, { algorithms: ['RS256'] });
      const user = payload as SupabaseUser;
      req.user = { id: user.sub, email: user.email };
    } else {
      throw new Error('No JWT verification strategy configured');
    }

    return next();
  } catch (err) {
    logger.warn('JWT verification failed', { err });
    return res.status(401).json({ code: 'unauthorized', message: 'Invalid token' });
  }
}
