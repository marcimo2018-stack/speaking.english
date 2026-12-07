import { deflateSync } from 'node:zlib';
import { writeFileSync, mkdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const publicDir = join(here, '..', 'public');
mkdirSync(publicDir, { recursive: true });

function crc32(buf) {
  if (!crc32.table) {
    crc32.table = new Int32Array(256);
    for (let n = 0; n < 256; n += 1) {
      let c = n;
      for (let k = 0; k < 8; k += 1) {
        c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1;
      }
      crc32.table[n] = c;
    }
  }

  let crc = -1;
  for (let i = 0; i < buf.length; i += 1) {
    crc = (crc >>> 8) ^ crc32.table[(crc ^ buf[i]) & 0xff];
  }

  return (crc ^ -1) >>> 0;
}

function chunk(type, data) {
  const len = Buffer.alloc(4);
  len.writeUInt32BE(data.length);

  const typeBuf = Buffer.from(type, 'ascii');

  const crcBuf = Buffer.alloc(4);
  crcBuf.writeUInt32BE(crc32(Buffer.concat([typeBuf, data])));

  return Buffer.concat([len, typeBuf, data, crcBuf]);
}

function createPng(size, pixelAt) {
  const raw = Buffer.alloc(size * (size * 4 + 1));
  let offset = 0;

  for (let y = 0; y < size; y += 1) {
    raw[offset] = 0;
    offset += 1;

    for (let x = 0; x < size; x += 1) {
      const pixel = pixelAt(x, y);
      raw[offset] = pixel[0];
      raw[offset + 1] = pixel[1];
      raw[offset + 2] = pixel[2];
      raw[offset + 3] = pixel[3];
      offset += 4;
    }
  }

  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(size, 0);
  ihdr.writeUInt32BE(size, 4);
  ihdr[8] = 8;
  ihdr[9] = 6;

  return Buffer.concat([
    Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]),
    chunk('IHDR', ihdr),
    chunk('IDAT', deflateSync(raw, { level: 9 })),
    chunk('IEND', Buffer.alloc(0))
  ]);
}

const FONT_E = [
  '11111',
  '10000',
  '10000',
  '11110',
  '10000',
  '10000',
  '11111'
];

const FONT_N = [
  '10001',
  '11001',
  '10101',
  '10011',
  '10001',
  '10001',
  '10001'
];

const GRID = FONT_E.map((row, index) => row + '0' + FONT_N[index]);

function makePixelFn(size, ratio) {
  const cols = 11;
  const rows = 7;
  const scale = Math.max(2, Math.floor((size * ratio) / cols));
  const width = cols * scale;
  const height = rows * scale;
  const offsetX = Math.floor((size - width) / 2);
  const offsetY = Math.floor((size - height) / 2);

  return (x, y) => {
    const t = (x + y) / (2 * size);
    const r = Math.round(37 + (124 - 37) * t);
    const g = Math.round(99 + (58 - 99) * t);
    const b = Math.round(235 + (237 - 235) * t);

    if (x >= offsetX && x < offsetX + width && y >= offsetY && y < offsetY + height) {
      const cx = Math.floor((x - offsetX) / scale);
      const cy = Math.floor((y - offsetY) / scale);

      if (GRID[cy].charAt(cx) === '1') {
        return [255, 255, 255, 255];
      }
    }

    return [r, g, b, 255];
  };
}

const targets = [
  { file: 'icon-192.png', size: 192, ratio: 0.52 },
  { file: 'icon-512.png', size: 512, ratio: 0.52 },
  { file: 'apple-touch-icon.png', size: 180, ratio: 0.55 },
  { file: 'icon-maskable-512.png', size: 512, ratio: 0.4 }
];

for (const target of targets) {
  const png = createPng(target.size, makePixelFn(target.size, target.ratio));
  writeFileSync(join(publicDir, target.file), png);
  console.log('Gerado: public/' + target.file);
}
