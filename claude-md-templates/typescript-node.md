# Project: <NAME>
<One sentence: what this does.>

## Commands
- Install: `pnpm install`
- Dev: `pnpm dev`
- Test all: `pnpm test`
- Test one: `pnpm vitest run path/to/file.test.ts -t "<test name>"`
- Lint: `pnpm lint --fix`
- Types: `pnpm tsc --noEmit`

## Layout
- `src/`: code; `src/**/*.test.ts`: tests next to code
- <entry point, config location, anything surprising>

## Conventions
- TypeScript strict mode. No `any` without a comment explaining why.
- ESM only. Named exports, no default exports.
- Validate external input with <zod/valibot> at the boundary.

## Definition of done
`pnpm lint && pnpm tsc --noEmit && pnpm test` all pass.

## Don't
- Don't edit `dist/` or lockfiles by hand.
- Don't add dependencies without asking.
