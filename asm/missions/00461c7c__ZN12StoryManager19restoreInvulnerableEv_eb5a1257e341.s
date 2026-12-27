/* _ZN12StoryManager19restoreInvulnerableEv
 * StoryManager::restoreInvulnerable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28315
 * Address: 0x00461c7c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 28315
 * Status: analysis listing
 */

00461c7c <_ZN12StoryManager19restoreInvulnerableEv>:
  461c7c:	e59f3010 	ldr	r3, [pc, #16]	; 461c94 <_ZN12StoryManager19restoreInvulnerableEv+0x18>
  461c80:	e5d0208d 	ldrb	r2, [r0, #141]
  461c84:	e79f3003 	ldr	r3, [pc, r3]
  461c88:	e5933000 	ldr	r3, [r3]
  461c8c:	e5c329b1 	strb	r2, [r3, #2481]
  461c90:	e12fff1e 	bx	lr
  461c94:	00a26f68 	.word	0x00a26f68
