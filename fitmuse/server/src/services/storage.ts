import { env } from '../config/env.js';

export function buildPublicUrl(bucket: string, path: string) {
  return `${env.storageBaseUrl}/${bucket}/${path}`;
}
