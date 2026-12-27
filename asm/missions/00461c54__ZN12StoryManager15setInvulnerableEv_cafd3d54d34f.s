/* _ZN12StoryManager15setInvulnerableEv
 * StoryManager::setInvulnerable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10354
 * Address: 0x00461c54  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 10354
 * Status: analysis listing
 */

00461c54 <_ZN12StoryManager15setInvulnerableEv>:
  461c54:	e59f301c 	ldr	r3, [pc, #28]	; 461c78 <_ZN12StoryManager15setInvulnerableEv+0x24>
  461c58:	e79f3003 	ldr	r3, [pc, r3]
  461c5c:	e5932000 	ldr	r2, [r3]
  461c60:	e5d229b1 	ldrb	r2, [r2, #2481]
  461c64:	e5c0208d 	strb	r2, [r0, #141]
  461c68:	e3a02001 	mov	r2, #1	; 0x1
  461c6c:	e5933000 	ldr	r3, [r3]
  461c70:	e5c329b1 	strb	r2, [r3, #2481]
  461c74:	e12fff1e 	bx	lr
  461c78:	00a26f94 	.word	0x00a26f94
