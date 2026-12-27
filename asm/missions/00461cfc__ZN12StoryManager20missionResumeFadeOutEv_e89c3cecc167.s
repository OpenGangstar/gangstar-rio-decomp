/* _ZN12StoryManager20missionResumeFadeOutEv
 * StoryManager::missionResumeFadeOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28383
 * Address: 0x00461cfc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 28383
 * Status: analysis listing
 */

00461cfc <_ZN12StoryManager20missionResumeFadeOutEv>:
  461cfc:	e5900004 	ldr	r0, [r0, #4]
  461d00:	e3500000 	cmp	r0, #0	; 0x0
  461d04:	012fff1e 	bxeq	lr
  461d08:	ea05ac6b 	b	5ccebc <_ZN7Mission13resumeFadeOutEv>
