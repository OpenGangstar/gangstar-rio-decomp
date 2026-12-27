/* _ZN12StoryManager17restoreArrestableEv
 * StoryManager::restoreArrestable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1480
 * Address: 0x00461cc0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 1480
 * Status: analysis listing
 */

00461cc0 <_ZN12StoryManager17restoreArrestableEv>:
  461cc0:	e59f3010 	ldr	r3, [pc, #16]	; 461cd8 <_ZN12StoryManager17restoreArrestableEv+0x18>
  461cc4:	e5d0208e 	ldrb	r2, [r0, #142]
  461cc8:	e79f3003 	ldr	r3, [pc, r3]
  461ccc:	e5933000 	ldr	r3, [r3]
  461cd0:	e5c32af1 	strb	r2, [r3, #2801]
  461cd4:	e12fff1e 	bx	lr
  461cd8:	00a26f24 	.word	0x00a26f24
