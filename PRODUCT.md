# Product

<!-- impeccable:product-schema 1 -->

## Platform

adaptive

## Users

People who manage personal tasks across phones, desktop computers, HarmonyOS devices, and watch-sized screens. Their primary situation is a busy day in which they need to decide quickly what to do next without first navigating a complex productivity system.

## Product Purpose

Every ToDo is a local-first personal task companion. It exists to keep the next actionable task in front of the user, make capturing and completing work fast, and provide enough positive feedback to sustain momentum. Success means the user can repeatedly decide and act on the next task with minimal friction, while task data remains intact and private on the device.

## Positioning

Every ToDo combines a task-first, low-distraction workflow with positive feedback and progressive urgency. Ordinary work stays quiet; urgent tasks can escalate from local reminders to Android full-screen takeover only when the user explicitly marks them urgent. The same product model spans native desktop, mobile, Web, HarmonyOS, and watch-sized devices without requiring an account or server.

## Operating Context

- Used throughout a busy personal day for quick capture, planning, editing, completion, and review.
- Operates across phones, desktop computers, Web, Android, iOS, HarmonyOS, and Wear OS watches.
- Tasks are categorized, prioritized, dated, optionally given a specific local time, annotated, estimated in minutes, and optionally repeating.
- Users search, filter, select multiple tasks, and review today, upcoming, all, and completed views.
- Reminders use system local notifications on mobile and HarmonyOS, and screen-level desktop overlays without system notifications on Windows, macOS, and Linux.
- Settings include theme, language, motion intensity, notification timing, haptics, and urgency permissions.

## Capabilities and Constraints

- Built with Flutter and designed as one adaptive product rather than separate platform codebases.
- No account, authentication, remote application API, or server dependency is required for the core product.
- Todo and settings data are stored locally. Web uses browser-local storage.
- Task data must survive normal edits, recurring-task transitions, failed writes, and app restarts without silent loss or duplication.
- Android urgent reminders may request notification, exact-alarm, full-screen-intent, and accessibility permissions; the accessibility path is limited to emergency takeover behavior.
- High priority is the single urgent state; there is no separate urgent flag in the current task model.
- HarmonyOS uses native local notifications and scheduled reminder Agent behavior.
- Current product terminology includes tasks, estimated duration, urgency, reminders, categories, priorities, recurring tasks, and completion streaks.
- Wear OS uses an optional watch hardware declaration and standalone metadata; dedicated phone and watch build targets are verified at launch, with device-appropriate mismatch dialogs. Watch mode applies 8–12dp round-safe insets, 56dp top actions, 64dp primary controls, and full-screen navigation, editing, and date/time pickers.
- Notification click deep-link behavior on HarmonyOS and native watchOS/HarmonyOS wearable packaging remain open platform work, not confirmed current capabilities.
- The product must remain usable on narrow phone, watch-sized, and wide desktop layouts.

## Brand Commitments

- Product name: Every ToDo.
- Product character: calm, encouraging, task-first, and low-distraction.
- Positive feedback is part of the product promise, not optional decoration.
- Material Design 3 Expressive and official Material motion are binding implementation commitments.
- User-visible language must be available in the 16 supported languages, including right-to-left Arabic support.

## Evidence on Hand

- Product overview and platform matrix: `README.md`.
- Architecture and data-integrity notes: `docs/ARCHITECTURE.md` and `SECURITY.md`.
- Localization and platform behavior: `docs/LOCALIZATION.md`, `docs/NOTIFICATIONS.md`, and `docs/HARMONYOS.md`.
- Existing interface references: `docs/screenshots/desktop.png`, `docs/screenshots/mobile.png`, and `docs/screenshots/desktop-dark.png`.
- Behavioral evidence: the Flutter test suite covers task workflows, persistence failures, localization, responsive layouts, reminders, and urgent takeover states.

## Product Principles

1. Put the next actionable task ahead of product chrome and management overhead.
2. Keep ordinary work quiet; escalate interruption only for explicitly urgent tasks.
3. Use positive feedback to reinforce progress without turning completion into a spectacle.
4. Preserve user ownership and data integrity through local-first operation.
5. Adapt to each platform while keeping the task model, language coverage, and core workflow consistent.

## Accessibility & Inclusion

- Support all 16 product languages and right-to-left Arabic layouts.
- Support narrow phone, watch-sized, and wide desktop layouts without hiding core task actions.
- Keep watch controls at 56–64dp with round-safe margins and clear selected states.
- Respect the system reduced-motion preference and provide a faster-motion mode that preserves feedback.
- Treat Android accessibility permissions as a narrowly scoped urgent-task capability, never a general-purpose data collection mechanism.
- No formal screen-reader certification or external accessibility audit is recorded yet.
