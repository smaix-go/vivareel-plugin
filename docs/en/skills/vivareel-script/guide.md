# VivaReel Scriptwriting

[简体中文](../../../../skills/vivareel-script/SKILL.md) · English

Use the language the user requests and switch when they ask. For a new script, default to the language of the current request. For a rewrite or continuation, default to the source draft's language.

Write or adapt the requested script using the user's premise, runtime, episode count, aspect ratio, language, audience, style, required elements, and production constraints. Deliver scripts, revisions, storyboards, and prompts as text. For an explicit request to actually generate images or video, hand off to the installed `vivareel-canvas` skill and use its existing workflow.

## Choose the workflow

- **New draft.** Identify the character's immediate goal, obstacle, turning point, and ending, then write the requested piece. With only a premise, default to a roughly 60-second standalone short in the user's language and note the runtime assumption. Follow any stated or apparent format and runtime. Draft directly when you have enough information.
- **Change the style.** Preserve the characters, main events, ending, and any lines the user wants to keep. Change the order of reveals, scene pacing, dialogue, or sound. Alter the plot within the scope the user gives you.
- **Alternate versions.** Keep the premise, runtime, and production constraints consistent. Deliver complete versions with distinct approaches to conflict, pacing, dialogue, or the ending. Preserve all locked events and outcomes in each version.
- **Local revision or continuation.** Read the relevant source and adjacent scenes first. For a local edit, provide replacement text. For a continuation, carry forward relationships, what each character knows, prop states, and unresolved setups. For series development, provide an episode outline when requested and a complete script when the user specifies an episode to write.

Ask one focused question when an ambiguity would substantially change the draft. For other details, make reasonable assumptions and mention only those that materially affect the result.

## Apply the style

- Read the [style presets](references/style-presets.md) when the user chooses a preset or wants to browse the options. Use the relevant advice on story progression, performance, and the emotional payoff.
- Translate custom descriptions into concrete choices about what drives the story, when information is revealed, how dialogue and audiovisual cues work, and how the ending feels. Give each style a function or portion of the runtime when blending styles. For a suspenseful opening and warm ending, an early clue might reveal a character's motive and resolve both the mystery and the relationship.
- Treat requests such as mockumentary, first person, flashback, and no dialogue as storytelling constraints. A dialogue-free script can use repeated actions, changes to props, and reactions to explain cause and effect. Interpret broad terms such as “cinematic” through specific choices that suit the story, and briefly explain the choices in the handoff.
- Prioritize explicit requirements and locked facts from the draft, then custom style instructions, then preset defaults.

## Deliver and review

Use the [delivery formats](references/deliverables.md) to organize the script. Deliver Markdown in the conversation by default. When the user asks for a file, use their requested path or follow the project's convention. For production preparation, derive storyboards or shot prompts from the script.

Before delivery, check the requested language, runtime, constraints, and locked content. Estimate time for spoken lines, action, and pauses. Check what changes in each scene, why characters act, what the audience learns, and whether continuity holds. Express key audience information through something they can see or hear. Review each alternate version individually and briefly identify its approach.
