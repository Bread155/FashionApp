import winston from 'winston';

const { combine, timestamp, printf, colorize } = winston.format;

const formatter = printf(({ level, message, timestamp: ts, ...meta }) => {
  const metaString = Object.keys(meta).length ? ` ${JSON.stringify(meta)}` : '';
  return `${ts} [${level}] ${message}${metaString}`;
});

export const logger = winston.createLogger({
  level: process.env.NODE_ENV === 'production' ? 'info' : 'debug',
  format: combine(timestamp(), formatter),
  transports: [new winston.transports.Console({ format: combine(colorize(), timestamp(), formatter) })]
});
