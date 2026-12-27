/* _ZN12SoundManager8iPodPlayEv
 * SoundManager::iPodPlay()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24970
 * Address: 0x00543a50  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 24970
 * Status: analysis listing
 */

00543a50 <_ZN12SoundManager8iPodPlayEv>:
  543a50:	e59f301c 	ldr	r3, [pc, #28]	; 543a74 <_ZN12SoundManager8iPodPlayEv+0x24>
  543a54:	e3a02000 	mov	r2, #0	; 0x0
  543a58:	e79f3003 	ldr	r3, [pc, r3]
  543a5c:	e5832000 	str	r2, [r3]
  543a60:	e3a02001 	mov	r2, #1	; 0x1
  543a64:	e59f300c 	ldr	r3, [pc, #12]	; 543a78 <_ZN12SoundManager8iPodPlayEv+0x28>
  543a68:	e79f3003 	ldr	r3, [pc, r3]
  543a6c:	e5c32000 	strb	r2, [r3]
  543a70:	e12fff1e 	bx	lr
  543a74:	00944194 	.word	0x00944194
  543a78:	009430ec 	.word	0x009430ec
