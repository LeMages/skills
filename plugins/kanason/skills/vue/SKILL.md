---
name: vue
description: My frontend rules for Vue 3, TypeScript and Tailwind - components, backend calls, forms, responsive layout, wireframes and tests. Use before writing, changing or reviewing a frontend, a page, a component, a form or a style, and before creating a Vue project.
---

# Vue

An existing project keeps its language, style system and structure unless I ask to change them.

## Wireframe

If the project contains a `wireframe.html`, read it before any interface work. The result must be identical to it:

- Reproduce its layout, spacing, sizes, colors, fonts, texts, icons and states exactly. Never improve or simplify it on your own.
- Write real components. Do not paste its markup or its inline styles.
- Compare screenshots of the wireframe and of the result at the same width, and fix every difference.
- If it does not cover a case, such as a small screen, an error or an empty list, ask me.
- If it contradicts a rule below, follow the wireframe and tell me.

## Tools

- Use Vue 3, Vite, TypeScript in strict mode and Tailwind for a new project.
- Use the Composition API with `<script setup lang="ts">`. Never use the Options API.
- Never use `any`.
- Enable the `recommended` rules of `eslint-plugin-vue`, which check the official style guide, and format with Prettier.
- Check the documentation of the installed version before using an API you are not sure about. Never use a deprecated one.

Run the project's lint, type check (`vue-tsc`), test and build commands after the last edit. All must pass with no error.

## Structure

| Folder | Content |
|---|---|
| `views/` | Pages |
| `components/` | Components |
| `composables/` | Reusable logic, named `useXxx` |
| `api/` | Backend calls and their types |
| `stores/` | State shared between pages |

- Give each component one role. Split it at around 250 lines.
- Name components in `PascalCase` with at least two words: `UserCard`.

## Components

- Before creating a component, look for an existing one that does the same thing.
- When two elements do the same thing, make one component. When they only look alike but have different roles, keep them separate.
- Do not create a component for a single simple use, and do not add options to one until it serves unrelated cases.
- Pass data down with props and up with events. Never modify a prop.
- Declare props and events with their types. Make each prop required or give it a default value.
- Use `computed` for derived values, and `watch` only for an effect such as a call or a save.
- Keep state local. Use Pinia only when several pages share it.
- Give lists a stable and unique `:key`, never the index. Never put `v-if` and `v-for` on the same element.

## Role of the frontend

- Keep calculations and business rules in the backend. The frontend displays, formats and handles interactions.
- Put a calculation in the frontend only when it is indispensable: instant feedback or offline use. Write the reason in a comment.
- Put every `fetch` and every Tauri `invoke` in `api/`, never in a component.
- Read backend responses and errors as defined in the `api` skill.
- Never put a secret in the frontend. Never use `v-html` with content we do not control.

## Forms

- Validate every field before sending: required, format, length, limits. An invalid email never leaves the form.
- When a field is invalid, block the sending, show a clear message under the field and move the focus to the first error.
- Show the errors when the user leaves a field or submits, not at the first key press.
- Disable the submit button while sending, to prevent a double submission.
- The backend validates the same rules again. Show the errors it returns under the matching fields.

## Screens

- Give every screen that loads data four states: loading, error, empty and filled.
- Show an understandable message for every error, with a way to retry when it makes sense. Never swallow an error.
- Style with Tailwind. Define colors, spacing and fonts once in the theme, and never hardcode a color in a component.
- Put texts in translation files when the application has several languages.
- Use real buttons, links and labels. Everything works with the keyboard, with a visible focus and a readable contrast (WCAG AA).

## Responsive

This is mandatory for every screen, including in desktop applications.

- Write the small screen first, then add the Tailwind breakpoints.
- Use fluid sizes, grid and flex. Never set a fixed width that can overflow.
- After every visual change, take screenshots at 360, 768, 1280 and 1920 pixels, look at them and fix the problems:
  - no horizontal scrolling, nothing cut or overlapping;
  - readable texts, and touch targets of at least 44 pixels on a small screen;
  - menus, tables, forms and dialogs usable at every width;
  - space used well on a large screen, without stretched lines or a tiny column.
- Test with long texts and with many items.
- If you cannot take screenshots, say so. Never claim that the result was checked.

## Tests

- Use Vitest for composables, validation and real logic. Do not test components that only display data.
- Start a fix of this logic with a test that fails.
