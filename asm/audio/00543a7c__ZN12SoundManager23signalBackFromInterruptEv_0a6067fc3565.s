/* _ZN12SoundManager23signalBackFromInterruptEv
 * SoundManager::signalBackFromInterrupt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33971
 * Address: 0x00543a7c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 33971
 * Status: analysis listing
 */

00543a7c <_ZN12SoundManager23signalBackFromInterruptEv>:
  543a7c:	e59f301c 	ldr	r3, [pc, #28]	; 543aa0 <_ZN12SoundManager23signalBackFromInterruptEv+0x24>
  543a80:	e3a02001 	mov	r2, #1	; 0x1
  543a84:	e79f3003 	ldr	r3, [pc, r3]
  543a88:	e5c32000 	strb	r2, [r3]
  543a8c:	e3a02000 	mov	r2, #0	; 0x0
  543a90:	e59f300c 	ldr	r3, [pc, #12]	; 543aa4 <_ZN12SoundManager23signalBackFromInterruptEv+0x28>
  543a94:	e79f3003 	ldr	r3, [pc, r3]
  543a98:	e5832000 	str	r2, [r3]
  543a9c:	e12fff1e 	bx	lr
  543aa0:	00945d08 	.word	0x00945d08
  543aa4:	00944e78 	.word	0x00944e78
