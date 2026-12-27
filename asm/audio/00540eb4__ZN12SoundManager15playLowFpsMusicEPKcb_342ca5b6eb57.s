/* _ZN12SoundManager15playLowFpsMusicEPKcb
 * SoundManager::playLowFpsMusic(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13556
 * Address: 0x00540eb4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 13556
 * Status: analysis listing
 */

00540eb4 <_ZN12SoundManager15playLowFpsMusicEPKcb>:
  540eb4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  540eb8:	e24dd034 	sub	sp, sp, #52	; 0x34
  540ebc:	e1a04000 	mov	r4, r0
  540ec0:	e1a07001 	mov	r7, r1
  540ec4:	e1a06002 	mov	r6, r2
  540ec8:	eb000602 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  540ecc:	e3500000 	cmp	r0, #0	; 0x0
  540ed0:	1a00000c 	bne	540f08 <_ZN12SoundManager15playLowFpsMusicEPKcb+0x54>
  540ed4:	e28d5008 	add	r5, sp, #8	; 0x8
  540ed8:	e1a02007 	mov	r2, r7
  540edc:	e1a03006 	mov	r3, r6
  540ee0:	e1a00005 	mov	r0, r5
  540ee4:	e1a01004 	mov	r1, r4
  540ee8:	eddf7a08 	flds	s15, [pc, #32]
  540eec:	edcd7a00 	fsts	s15, [sp]
  540ef0:	eb0035ad 	bl	54e5ac <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x210>
  540ef4:	e2840070 	add	r0, r4, #112	; 0x70
  540ef8:	e1a01005 	mov	r1, r5
  540efc:	eb0f5ea0 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  540f00:	e1a00005 	mov	r0, r5
  540f04:	eb0f5e3b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  540f08:	e28dd034 	add	sp, sp, #52	; 0x34
  540f0c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  540f10:	00000000 	.word	0x00000000
