/* _ZNK7Jetpack9isStoppedEv
 * Jetpack::isStopped() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4583
 * Address: 0x004efe3c  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 4583
 * Status: analysis listing
 */

004efe3c <_ZNK7Jetpack9isStoppedEv>:
  4efe3c:	e92d4010 	push	{r4, lr}
  4efe40:	eddf7a23 	flds	s15, [pc, #140]
  4efe44:	ed907a51 	flds	s14, [r0, #324]
  4efe48:	ee776a27 	fadds	s13, s14, s15
  4efe4c:	e1a04000 	mov	r4, r0
  4efe50:	eef56ac0 	fcmpezs	s13
  4efe54:	eef1fa10 	fmstat
  4efe58:	ba000018 	blt	4efec0 <_ZNK7Jetpack9isStoppedEv+0x84>
  4efe5c:	ee377a67 	fsubs	s14, s14, s15
  4efe60:	eeb57ac0 	fcmpezs	s14
  4efe64:	eef1fa10 	fmstat
  4efe68:	8a000014 	bhi	4efec0 <_ZNK7Jetpack9isStoppedEv+0x84>
  4efe6c:	ed907a52 	flds	s14, [r0, #328]
  4efe70:	ee776a27 	fadds	s13, s14, s15
  4efe74:	eef56ac0 	fcmpezs	s13
  4efe78:	eef1fa10 	fmstat
  4efe7c:	ba00000f 	blt	4efec0 <_ZNK7Jetpack9isStoppedEv+0x84>
  4efe80:	ee377a67 	fsubs	s14, s14, s15
  4efe84:	eeb57ac0 	fcmpezs	s14
  4efe88:	eef1fa10 	fmstat
  4efe8c:	8a00000b 	bhi	4efec0 <_ZNK7Jetpack9isStoppedEv+0x84>
  4efe90:	ed907a53 	flds	s14, [r0, #332]
  4efe94:	ee776a27 	fadds	s13, s14, s15
  4efe98:	eef56ac0 	fcmpezs	s13
  4efe9c:	eef1fa10 	fmstat
  4efea0:	ba000006 	blt	4efec0 <_ZNK7Jetpack9isStoppedEv+0x84>
  4efea4:	ee777a67 	fsubs	s15, s14, s15
  4efea8:	eef57ac0 	fcmpezs	s15
  4efeac:	eef1fa10 	fmstat
  4efeb0:	8a000002 	bhi	4efec0 <_ZNK7Jetpack9isStoppedEv+0x84>
  4efeb4:	eb04e4ad 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4efeb8:	e3500000 	cmp	r0, #0	; 0x0
  4efebc:	0a000002 	beq	4efecc <_ZNK7Jetpack9isStoppedEv+0x90>
  4efec0:	e1a00004 	mov	r0, r4
  4efec4:	e8bd4010 	pop	{r4, lr}
  4efec8:	ea04e4e9 	b	629274 <_ZNK7Vehicle9isInWaterEv>
  4efecc:	e3a00001 	mov	r0, #1	; 0x1
  4efed0:	e8bd8010 	pop	{r4, pc}
  4efed4:	358637bd 	.word	0x358637bd
