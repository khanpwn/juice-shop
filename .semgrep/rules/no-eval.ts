export function fromUser (username: string) {
  // BLANK T2: mark the next line as "MUST be flagged by this rule".
  // Hint: look at the other test file for the word.
  // ruleid: no-eval
  return eval(username)
}

export function parseNumber (input: string) {
  // ok: no-eval
  return JSON.parse(input)
}
