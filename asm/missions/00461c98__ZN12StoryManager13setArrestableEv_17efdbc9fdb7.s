/* _ZN12StoryManager13setArrestableEv
 * StoryManager::setArrestable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27538
 * Address: 0x00461c98  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 27538
 * Status: analysis listing
 */

00461c98 <_ZN12StoryManager13setArrestableEv>:
  461c98:	e59f301c 	ldr	r3, [pc, #28]	; 461cbc <_ZN12StoryManager13setArrestableEv+0x24>
  461c9c:	e79f3003 	ldr	r3, [pc, r3]
  461ca0:	e5932000 	ldr	r2, [r3]
  461ca4:	e5d228fa 	ldrb	r2, [r2, #2298]
  461ca8:	e5c0208e 	strb	r2, [r0, #142]
  461cac:	e3a02000 	mov	r2, #0	; 0x0
  461cb0:	e5933000 	ldr	r3, [r3]
  461cb4:	e5c32af1 	strb	r2, [r3, #2801]
  461cb8:	e12fff1e 	bx	lr
  461cbc:	00a26f50 	.word	0x00a26f50
