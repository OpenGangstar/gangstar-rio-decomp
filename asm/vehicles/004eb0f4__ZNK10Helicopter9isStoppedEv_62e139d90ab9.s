/* _ZNK10Helicopter9isStoppedEv
 * Helicopter::isStopped() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9050
 * Address: 0x004eb0f4  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 9050
 * Status: analysis listing
 */

004eb0f4 <_ZNK10Helicopter9isStoppedEv>:
  4eb0f4:	e92d4010 	push	{r4, lr}
  4eb0f8:	eddf7a23 	flds	s15, [pc, #140]
  4eb0fc:	ed907a51 	flds	s14, [r0, #324]
  4eb100:	ee776a27 	fadds	s13, s14, s15
  4eb104:	e1a04000 	mov	r4, r0
  4eb108:	eef56ac0 	fcmpezs	s13
  4eb10c:	eef1fa10 	fmstat
  4eb110:	ba000018 	blt	4eb178 <_ZNK10Helicopter9isStoppedEv+0x84>
  4eb114:	ee377a67 	fsubs	s14, s14, s15
  4eb118:	eeb57ac0 	fcmpezs	s14
  4eb11c:	eef1fa10 	fmstat
  4eb120:	8a000014 	bhi	4eb178 <_ZNK10Helicopter9isStoppedEv+0x84>
  4eb124:	ed907a52 	flds	s14, [r0, #328]
  4eb128:	ee776a27 	fadds	s13, s14, s15
  4eb12c:	eef56ac0 	fcmpezs	s13
  4eb130:	eef1fa10 	fmstat
  4eb134:	ba00000f 	blt	4eb178 <_ZNK10Helicopter9isStoppedEv+0x84>
  4eb138:	ee377a67 	fsubs	s14, s14, s15
  4eb13c:	eeb57ac0 	fcmpezs	s14
  4eb140:	eef1fa10 	fmstat
  4eb144:	8a00000b 	bhi	4eb178 <_ZNK10Helicopter9isStoppedEv+0x84>
  4eb148:	ed907a53 	flds	s14, [r0, #332]
  4eb14c:	ee776a27 	fadds	s13, s14, s15
  4eb150:	eef56ac0 	fcmpezs	s13
  4eb154:	eef1fa10 	fmstat
  4eb158:	ba000006 	blt	4eb178 <_ZNK10Helicopter9isStoppedEv+0x84>
  4eb15c:	ee777a67 	fsubs	s15, s14, s15
  4eb160:	eef57ac0 	fcmpezs	s15
  4eb164:	eef1fa10 	fmstat
  4eb168:	8a000002 	bhi	4eb178 <_ZNK10Helicopter9isStoppedEv+0x84>
  4eb16c:	eb04f7ff 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4eb170:	e3500000 	cmp	r0, #0	; 0x0
  4eb174:	0a000002 	beq	4eb184 <_ZNK10Helicopter9isStoppedEv+0x90>
  4eb178:	e1a00004 	mov	r0, r4
  4eb17c:	e8bd4010 	pop	{r4, lr}
  4eb180:	ea04f83b 	b	629274 <_ZNK7Vehicle9isInWaterEv>
  4eb184:	e3a00001 	mov	r0, #1	; 0x1
  4eb188:	e8bd8010 	pop	{r4, pc}
  4eb18c:	358637bd 	.word	0x358637bd
