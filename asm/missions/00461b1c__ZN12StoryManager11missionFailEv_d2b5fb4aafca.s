/* _ZN12StoryManager11missionFailEv
 * StoryManager::missionFail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12887
 * Address: 0x00461b1c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 12887
 * Status: analysis listing
 */

00461b1c <_ZN12StoryManager11missionFailEv>:
  461b1c:	e5900004 	ldr	r0, [r0, #4]
  461b20:	e3500000 	cmp	r0, #0	; 0x0
  461b24:	012fff1e 	bxeq	lr
  461b28:	ea05a9b7 	b	5cc20c <_ZN7Mission4failEv>
