/* _ZN12AnimatorTree18setBlend2_5WeightsEiff
 * AnimatorTree::setBlend2_5Weights(int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22703
 * Address: 0x004cccc8  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 22703
 * Status: analysis listing
 */

004cccc8 <_ZN12AnimatorTree18setBlend2_5WeightsEiff>:
  4cccc8:	e92d4070 	push	{r4, r5, r6, lr}
  4ccccc:	ed2d8b02 	vstmdb	sp!, {d8}
  4cccd0:	e1a05001 	mov	r5, r1
  4cccd4:	ee082a90 	fmsr	s17, r2
  4cccd8:	e3a01000 	mov	r1, #0	; 0x0
  4cccdc:	e1a02005 	mov	r2, r5
  4ccce0:	ee083a10 	fmsr	s16, r3
  4ccce4:	e1a04000 	mov	r4, r0
  4ccce8:	ebfff8e9 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4cccec:	eeb58ac0 	fcmpezs	s16
  4cccf0:	eef1fa10 	fmstat
  4cccf4:	ca00001a 	bgt	4ccd64 <_ZN12AnimatorTree18setBlend2_5WeightsEiff+0x9c>
  4cccf8:	4a00001e 	bmi	4ccd78 <_ZN12AnimatorTree18setBlend2_5WeightsEiff+0xb0>
  4cccfc:	eef08ae8 	fabss	s17, s17
  4ccd00:	eddf7a21 	flds	s15, [pc, #132]
  4ccd04:	ee888aa7 	fdivs	s16, s17, s15
  4ccd08:	eef77a00 	fconsts	s15, #112
  4ccd0c:	eeb48ae7 	fcmpes	s16, s15
  4ccd10:	eef1fa10 	fmstat
  4ccd14:	ceb08a67 	fcpysgt	s16, s15
  4ccd18:	ca000003 	bgt	4ccd2c <_ZN12AnimatorTree18setBlend2_5WeightsEiff+0x64>
  4ccd1c:	eeb58a40 	fcmpzs	s16
  4ccd20:	eddf7a1a 	flds	s15, [pc, #104]
  4ccd24:	eef1fa10 	fmstat
  4ccd28:	4eb08a67 	fcpysmi	s16, s15
  4ccd2c:	eef77a00 	fconsts	s15, #112
  4ccd30:	e1a00004 	mov	r0, r4
  4ccd34:	e3a01003 	mov	r1, #3	; 0x3
  4ccd38:	e3a02000 	mov	r2, #0	; 0x0
  4ccd3c:	ee777ac8 	fsubs	s15, s15, s16
  4ccd40:	ee173a90 	fmrs	r3, s15
  4ccd44:	ebfff92b 	bl	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4ccd48:	e1a00004 	mov	r0, r4
  4ccd4c:	ee183a10 	fmrs	r3, s16
  4ccd50:	e3a01003 	mov	r1, #3	; 0x3
  4ccd54:	e3a02001 	mov	r2, #1	; 0x1
  4ccd58:	ecbd8b02 	vldmia	sp!, {d8}
  4ccd5c:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ccd60:	eafff924 	b	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4ccd64:	e2852001 	add	r2, r5, #1	; 0x1
  4ccd68:	e1a00004 	mov	r0, r4
  4ccd6c:	e3a01004 	mov	r1, #4	; 0x4
  4ccd70:	ebfff8c7 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccd74:	eaffffe0 	b	4cccfc <_ZN12AnimatorTree18setBlend2_5WeightsEiff+0x34>
  4ccd78:	e2852002 	add	r2, r5, #2	; 0x2
  4ccd7c:	e1a00004 	mov	r0, r4
  4ccd80:	e3a01004 	mov	r1, #4	; 0x4
  4ccd84:	ebfff8c2 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccd88:	eaffffdb 	b	4cccfc <_ZN12AnimatorTree18setBlend2_5WeightsEiff+0x34>
  4ccd8c:	43200000 	.word	0x43200000
  4ccd90:	00000000 	.word	0x00000000
