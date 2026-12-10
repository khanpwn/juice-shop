import crypto from 'node:crypto'

// ruleid: weak-password-hash
export const hashA = (data: string) => crypto.createHash('md5').update(data).digest('hex')

// ruleid: weak-password-hash
export const hashB = (data: string) => crypto.createHash('sha1').update(data).digest('hex')

// BLANK T1: sha256 is fine for this test. Mark this line as "should NOT be flagged".
// Hint: 2-letter word.
// ok: weak-password-hash
export const hashC = (data: string) => crypto.createHash('sha256').update(data).digest('hex')
