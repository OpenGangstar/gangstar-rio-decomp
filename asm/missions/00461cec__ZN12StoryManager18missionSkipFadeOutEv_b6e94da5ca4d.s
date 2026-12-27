/* _ZN12StoryManager18missionSkipFadeOutEv
 * StoryManager::missionSkipFadeOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19332
 * Address: 0x00461cec  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 19332
 * Status: analysis listing
 */

00461cec <_ZN12StoryManager18missionSkipFadeOutEv>:
  461cec:	e5900004 	ldr	r0, [r0, #4]
  461cf0:	e3500000 	cmp	r0, #0	; 0x0
  461cf4:	012fff1e 	bxeq	lr
  461cf8:	ea05ac6c 	b	5cceb0 <_ZN7Mission11skipFadeOutEv>
