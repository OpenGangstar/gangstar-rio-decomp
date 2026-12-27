/* _ZNK19CharacterSFXManager11getSoundSetEPKc
 * CharacterSFXManager::getSoundSet(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17030
 * Address: 0x0053d54c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 17030
 * Status: analysis listing
 */

0053d54c <_ZNK19CharacterSFXManager11getSoundSetEPKc>:
  53d54c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  53d550:	e5908000 	ldr	r8, [r0]
  53d554:	e1a05000 	mov	r5, r0
  53d558:	e1a07001 	mov	r7, r1
  53d55c:	e3580000 	cmp	r8, #0	; 0x0
  53d560:	da000017 	ble	53d5c4 <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x78>
  53d564:	e1a00001 	mov	r0, r1
  53d568:	e3a04000 	mov	r4, #0	; 0x0
  53d56c:	ebf8cbfc 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  53d570:	e595a004 	ldr	sl, [r5, #4]
  53d574:	e1a06000 	mov	r6, r0
  53d578:	ea000002 	b	53d588 <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x3c>
  53d57c:	e2844001 	add	r4, r4, #1	; 0x1
  53d580:	e1540008 	cmp	r4, r8
  53d584:	aa00000e 	bge	53d5c4 <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x78>
  53d588:	e79a3104 	ldr	r3, [sl, r4, lsl #2]
  53d58c:	e1a01007 	mov	r1, r7
  53d590:	e5933108 	ldr	r3, [r3, #264]
  53d594:	e1a00003 	mov	r0, r3
  53d598:	e513500c 	ldr	r5, [r3, #-12]
  53d59c:	e1560005 	cmp	r6, r5
  53d5a0:	31a02006 	movcc	r2, r6
  53d5a4:	21a02005 	movcs	r2, r5
  53d5a8:	ebf8cdd9 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  53d5ac:	e3500000 	cmp	r0, #0	; 0x0
  53d5b0:	1afffff1 	bne	53d57c <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x30>
  53d5b4:	e1550006 	cmp	r5, r6
  53d5b8:	1affffef 	bne	53d57c <_ZNK19CharacterSFXManager11getSoundSetEPKc+0x30>
  53d5bc:	e1a00004 	mov	r0, r4
  53d5c0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  53d5c4:	e3e04000 	mvn	r4, #0	; 0x0
  53d5c8:	e1a00004 	mov	r0, r4
  53d5cc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
