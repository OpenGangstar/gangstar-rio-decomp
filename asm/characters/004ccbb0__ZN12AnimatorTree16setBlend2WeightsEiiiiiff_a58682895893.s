/* _ZN12AnimatorTree16setBlend2WeightsEiiiiiff
 * AnimatorTree::setBlend2Weights(int, int, int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5755
 * Address: 0x004ccbb0  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 5755
 * Status: analysis listing
 */

004ccbb0 <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff>:
  4ccbb0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4ccbb4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4ccbb8:	eddd7a0c 	flds	s15, [sp, #48]
  4ccbbc:	ed9d9a0d 	flds	s18, [sp, #52]
  4ccbc0:	eeb08ae7 	fabss	s16, s15
  4ccbc4:	e1a04000 	mov	r4, r0
  4ccbc8:	e1a05001 	mov	r5, r1
  4ccbcc:	e59d6028 	ldr	r6, [sp, #40]
  4ccbd0:	e59d702c 	ldr	r7, [sp, #44]
  4ccbd4:	eef08ac9 	fabss	s17, s18
  4ccbd8:	ee387a28 	fadds	s14, s16, s17
  4ccbdc:	eeb57ac0 	fcmpezs	s14
  4ccbe0:	eef1fa10 	fmstat
  4ccbe4:	ca00001c 	bgt	4ccc5c <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff+0xac>
  4ccbe8:	eeb78a00 	fconsts	s16, #112
  4ccbec:	eddf8a34 	flds	s17, [pc, #208]
  4ccbf0:	eef57ac0 	fcmpezs	s15
  4ccbf4:	eef1fa10 	fmstat
  4ccbf8:	ca000025 	bgt	4ccc94 <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff+0xe4>
  4ccbfc:	51a02005 	movpl	r2, r5
  4ccc00:	e1a00004 	mov	r0, r4
  4ccc04:	e3a01000 	mov	r1, #0	; 0x0
  4ccc08:	ebfff921 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccc0c:	eeb59ac0 	fcmpezs	s18
  4ccc10:	eef1fa10 	fmstat
  4ccc14:	ca000025 	bgt	4cccb0 <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff+0x100>
  4ccc18:	41a02006 	movmi	r2, r6
  4ccc1c:	51a02005 	movpl	r2, r5
  4ccc20:	e1a00004 	mov	r0, r4
  4ccc24:	e3a01004 	mov	r1, #4	; 0x4
  4ccc28:	ebfff919 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccc2c:	ee183a10 	fmrs	r3, s16
  4ccc30:	e1a00004 	mov	r0, r4
  4ccc34:	e3a01003 	mov	r1, #3	; 0x3
  4ccc38:	e3a02000 	mov	r2, #0	; 0x0
  4ccc3c:	ebfff96d 	bl	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4ccc40:	e1a00004 	mov	r0, r4
  4ccc44:	ee183a90 	fmrs	r3, s17
  4ccc48:	e3a01003 	mov	r1, #3	; 0x3
  4ccc4c:	e3a02001 	mov	r2, #1	; 0x1
  4ccc50:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4ccc54:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4ccc58:	eafff966 	b	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4ccc5c:	eeb58ac0 	fcmpezs	s16
  4ccc60:	eef1fa10 	fmstat
  4ccc64:	deb78a00 	fconstsle	s16, #112
  4ccc68:	de388a68 	fsubsle	s16, s16, s17
  4ccc6c:	daffffdf 	ble	4ccbf0 <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff+0x40>
  4ccc70:	eef58ac0 	fcmpezs	s17
  4ccc74:	eef1fa10 	fmstat
  4ccc78:	def78a00 	fconstsle	s17, #112
  4ccc7c:	eef57ac0 	fcmpezs	s15
  4ccc80:	cec88a87 	fdivsgt	s17, s17, s14
  4ccc84:	ce888a07 	fdivsgt	s16, s16, s14
  4ccc88:	de788ac8 	fsubsle	s17, s17, s16
  4ccc8c:	eef1fa10 	fmstat
  4ccc90:	daffffd9 	ble	4ccbfc <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff+0x4c>
  4ccc94:	e1a02003 	mov	r2, r3
  4ccc98:	e1a00004 	mov	r0, r4
  4ccc9c:	e3a01000 	mov	r1, #0	; 0x0
  4ccca0:	ebfff8fb 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ccca4:	eeb59ac0 	fcmpezs	s18
  4ccca8:	eef1fa10 	fmstat
  4cccac:	daffffd9 	ble	4ccc18 <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff+0x68>
  4cccb0:	e1a02007 	mov	r2, r7
  4cccb4:	e1a00004 	mov	r0, r4
  4cccb8:	e3a01004 	mov	r1, #4	; 0x4
  4cccbc:	ebfff8f4 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4cccc0:	eaffffd9 	b	4ccc2c <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff+0x7c>
  4cccc4:	00000000 	.word	0x00000000
