/* _ZN12SoundManager5clearEv
 * SoundManager::clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15056
 * Address: 0x00540a70  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 15056
 * Status: analysis listing
 */

00540a70 <_ZN12SoundManager5clearEv>:
  540a70:	e2503000 	subs	r3, r0, #0	; 0x0
  540a74:	e92d4010 	push	{r4, lr}
  540a78:	0a000002 	beq	540a88 <_ZN12SoundManager5clearEv+0x18>
  540a7c:	e5933000 	ldr	r3, [r3]
  540a80:	e1a0e00f 	mov	lr, pc
  540a84:	e593f004 	ldr	pc, [r3, #4]
  540a88:	e59f300c 	ldr	r3, [pc, #12]	; 540a9c <_ZN12SoundManager5clearEv+0x2c>
  540a8c:	e3a02000 	mov	r2, #0	; 0x0
  540a90:	e79f3003 	ldr	r3, [pc, r3]
  540a94:	e5832000 	str	r2, [r3]
  540a98:	e8bd8010 	pop	{r4, pc}
  540a9c:	009464e8 	.word	0x009464e8
