/* _ZNK19CharacterSFXManager13randomExcludeERii
 * CharacterSFXManager::randomExclude(int&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29247
 * Address: 0x0053c1a8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 29247
 * Status: analysis listing
 */

0053c1a8 <_ZNK19CharacterSFXManager13randomExcludeERii>:
  53c1a8:	e3520001 	cmp	r2, #1	; 0x1
  53c1ac:	e92d4070 	push	{r4, r5, r6, lr}
  53c1b0:	e1a04001 	mov	r4, r1
  53c1b4:	e24dd008 	sub	sp, sp, #8	; 0x8
  53c1b8:	da000019 	ble	53c224 <_ZNK19CharacterSFXManager13randomExcludeERii+0x7c>
  53c1bc:	e5913000 	ldr	r3, [r1]
  53c1c0:	e3530000 	cmp	r3, #0	; 0x0
  53c1c4:	ba000020 	blt	53c24c <_ZNK19CharacterSFXManager13randomExcludeERii+0xa4>
  53c1c8:	e2426001 	sub	r6, r2, #1	; 0x1
  53c1cc:	e1530006 	cmp	r3, r6
  53c1d0:	0a00000d 	beq	53c20c <_ZNK19CharacterSFXManager13randomExcludeERii+0x64>
  53c1d4:	e3530000 	cmp	r3, #0	; 0x0
  53c1d8:	da000015 	ble	53c234 <_ZNK19CharacterSFXManager13randomExcludeERii+0x8c>
  53c1dc:	ebf8d4c1 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  53c1e0:	e3100001 	tst	r0, #1	; 0x1
  53c1e4:	1a000008 	bne	53c20c <_ZNK19CharacterSFXManager13randomExcludeERii+0x64>
  53c1e8:	ebf8d4be 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  53c1ec:	e5945000 	ldr	r5, [r4]
  53c1f0:	e0651006 	rsb	r1, r5, r6
  53c1f4:	e2855001 	add	r5, r5, #1	; 0x1
  53c1f8:	ebf91503 	bl	38160c <__aeabi_idivmod>
  53c1fc:	e0850001 	add	r0, r5, r1
  53c200:	e5840000 	str	r0, [r4]
  53c204:	e28dd008 	add	sp, sp, #8	; 0x8
  53c208:	e8bd8070 	pop	{r4, r5, r6, pc}
  53c20c:	ebf8d4b5 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  53c210:	e5941000 	ldr	r1, [r4]
  53c214:	ebf914fc 	bl	38160c <__aeabi_idivmod>
  53c218:	e1a00001 	mov	r0, r1
  53c21c:	e5841000 	str	r1, [r4]
  53c220:	eafffff7 	b	53c204 <_ZNK19CharacterSFXManager13randomExcludeERii+0x5c>
  53c224:	03a00000 	moveq	r0, #0	; 0x0
  53c228:	15910000 	ldrne	r0, [r1]
  53c22c:	05810000 	streq	r0, [r1]
  53c230:	eafffff3 	b	53c204 <_ZNK19CharacterSFXManager13randomExcludeERii+0x5c>
  53c234:	ebf8d4ab 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  53c238:	e1a01006 	mov	r1, r6
  53c23c:	ebf914f2 	bl	38160c <__aeabi_idivmod>
  53c240:	e2810001 	add	r0, r1, #1	; 0x1
  53c244:	e5840000 	str	r0, [r4]
  53c248:	eaffffed 	b	53c204 <_ZNK19CharacterSFXManager13randomExcludeERii+0x5c>
  53c24c:	e58d2004 	str	r2, [sp, #4]
  53c250:	ebf8d4a4 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  53c254:	e59d2004 	ldr	r2, [sp, #4]
  53c258:	e1a01002 	mov	r1, r2
  53c25c:	ebf914ea 	bl	38160c <__aeabi_idivmod>
  53c260:	e1a00001 	mov	r0, r1
  53c264:	e5841000 	str	r1, [r4]
  53c268:	eaffffe5 	b	53c204 <_ZNK19CharacterSFXManager13randomExcludeERii+0x5c>
