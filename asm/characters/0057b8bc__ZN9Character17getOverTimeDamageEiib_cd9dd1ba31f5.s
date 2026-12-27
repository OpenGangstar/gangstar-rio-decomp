/* _ZN9Character17getOverTimeDamageEiib
 * Character::getOverTimeDamage(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21194
 * Address: 0x0057b8bc  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 21194
 * Status: analysis listing
 */

0057b8bc <_ZN9Character17getOverTimeDamageEiib>:
  57b8bc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57b8c0:	e1a07003 	mov	r7, r3
  57b8c4:	e59f3098 	ldr	r3, [pc, #152]	; 57b964 <_ZN9Character17getOverTimeDamageEiib+0xa8>
  57b8c8:	e307cabc 	movw	ip, #31420	; 0x7abc
  57b8cc:	e340c001 	movt	ip, #1	; 0x1
  57b8d0:	e1a04000 	mov	r4, r0
  57b8d4:	e79f3003 	ldr	r3, [pc, r3]
  57b8d8:	e1a05001 	mov	r5, r1
  57b8dc:	e1a08002 	mov	r8, r2
  57b8e0:	e5933000 	ldr	r3, [r3]
  57b8e4:	e793300c 	ldr	r3, [r3, ip]
  57b8e8:	e593301c 	ldr	r3, [r3, #28]
  57b8ec:	e1a00003 	mov	r0, r3
  57b8f0:	e5933000 	ldr	r3, [r3]
  57b8f4:	e1a0e00f 	mov	lr, pc
  57b8f8:	e593f010 	ldr	pc, [r3, #16]
  57b8fc:	e59438b4 	ldr	r3, [r4, #2228]
  57b900:	e0855003 	add	r5, r5, r3
  57b904:	e1550000 	cmp	r5, r0
  57b908:	e1a06000 	mov	r6, r0
  57b90c:	83a05000 	movhi	r5, #0	; 0x0
  57b910:	9a000001 	bls	57b91c <_ZN9Character17getOverTimeDamageEiib+0x60>
  57b914:	e1a00005 	mov	r0, r5
  57b918:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  57b91c:	e1a01008 	mov	r1, r8
  57b920:	e5943000 	ldr	r3, [r4]
  57b924:	e1a00004 	mov	r0, r4
  57b928:	e1a0e00f 	mov	lr, pc
  57b92c:	e593f170 	ldr	pc, [r3, #368]
  57b930:	e3570000 	cmp	r7, #0	; 0x0
  57b934:	e1a05000 	mov	r5, r0
  57b938:	1a000002 	bne	57b948 <_ZN9Character17getOverTimeDamageEiib+0x8c>
  57b93c:	e58468b4 	str	r6, [r4, #2228]
  57b940:	e1a00005 	mov	r0, r5
  57b944:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  57b948:	e5943000 	ldr	r3, [r4]
  57b94c:	e1a00004 	mov	r0, r4
  57b950:	e1a01005 	mov	r1, r5
  57b954:	e1a0e00f 	mov	lr, pc
  57b958:	e593f16c 	ldr	pc, [r3, #364]
  57b95c:	e58468b4 	str	r6, [r4, #2228]
  57b960:	eafffff6 	b	57b940 <_ZN9Character17getOverTimeDamageEiib+0x84>
  57b964:	0090e3b0 	.word	0x0090e3b0
