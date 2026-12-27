/* _ZN12ExplosiveCar18_handleDestructionEi
 * ExplosiveCar::_handleDestruction(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18549
 * Address: 0x004fe9a8  Size: 0x58c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18549
 * Status: analysis listing
 */

004fe9a8 <_ZN12ExplosiveCar18_handleDestructionEi>:
  4fe9a8:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4fe9ac:	ed2d8b02 	vstmdb	sp!, {d8}
  4fe9b0:	e24dd054 	sub	sp, sp, #84	; 0x54
  4fe9b4:	e5903000 	ldr	r3, [r0]
  4fe9b8:	e1a04000 	mov	r4, r0
  4fe9bc:	e1a0e00f 	mov	lr, pc
  4fe9c0:	e593f118 	ldr	pc, [r3, #280]
  4fe9c4:	ee070a10 	fmsr	s14, r0
  4fe9c8:	eeb57a40 	fcmpzs	s14
  4fe9cc:	eef1fa10 	fmstat
  4fe9d0:	0a00007d 	beq	4febcc <_ZN12ExplosiveCar18_handleDestructionEi+0x224>
  4fe9d4:	eeb68a00 	fconsts	s16, #96
  4fe9d8:	e59f7514 	ldr	r7, [pc, #1300]	; 4feef4 <_ZN12ExplosiveCar18_handleDestructionEi+0x54c>
  4fe9dc:	e59f8514 	ldr	r8, [pc, #1300]	; 4feef8 <_ZN12ExplosiveCar18_handleDestructionEi+0x550>
  4fe9e0:	e59fa514 	ldr	sl, [pc, #1300]	; 4feefc <_ZN12ExplosiveCar18_handleDestructionEi+0x554>
  4fe9e4:	e08f7007 	add	r7, pc, r7
  4fe9e8:	e594519c 	ldr	r5, [r4, #412]
  4fe9ec:	e08f8008 	add	r8, pc, r8
  4fe9f0:	e08fa00a 	add	sl, pc, sl
  4fe9f4:	e59431a0 	ldr	r3, [r4, #416]
  4fe9f8:	e3a01001 	mov	r1, #1	; 0x1
  4fe9fc:	e1530005 	cmp	r3, r5
  4fea00:	0a000022 	beq	4fea90 <_ZN12ExplosiveCar18_handleDestructionEi+0xe8>
  4fea04:	e5953000 	ldr	r3, [r5]
  4fea08:	e1a00003 	mov	r0, r3
  4fea0c:	e5933000 	ldr	r3, [r3]
  4fea10:	e1a0e00f 	mov	lr, pc
  4fea14:	e593f054 	ldr	pc, [r3, #84]
  4fea18:	e4950004 	ldr	r0, [r5], #4
  4fea1c:	eb06671a 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4fea20:	e5906000 	ldr	r6, [r0]
  4fea24:	e5963008 	ldr	r3, [r6, #8]
  4fea28:	e3530000 	cmp	r3, #0	; 0x0
  4fea2c:	0a00005f 	beq	4febb0 <_ZN12ExplosiveCar18_handleDestructionEi+0x208>
  4fea30:	e1a00003 	mov	r0, r3
  4fea34:	e5933000 	ldr	r3, [r3]
  4fea38:	e1a0e00f 	mov	lr, pc
  4fea3c:	e593f044 	ldr	pc, [r3, #68]
  4fea40:	e5906000 	ldr	r6, [r0]
  4fea44:	e2560000 	subs	r0, r6, #0	; 0x0
  4fea48:	0affffe9 	beq	4fe9f4 <_ZN12ExplosiveCar18_handleDestructionEi+0x4c>
  4fea4c:	ed967a04 	flds	s14, [r6, #16]
  4fea50:	edd67a05 	flds	s15, [r6, #20]
  4fea54:	ee777a27 	fadds	s15, s14, s15
  4fea58:	e5963000 	ldr	r3, [r6]
  4fea5c:	ee277a88 	fmuls	s14, s15, s16
  4fea60:	ee171a10 	fmrs	r1, s14
  4fea64:	e1a0e00f 	mov	lr, pc
  4fea68:	e593f010 	ldr	pc, [r3, #16]
  4fea6c:	e5963000 	ldr	r3, [r6]
  4fea70:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4fea74:	e1a00006 	mov	r0, r6
  4fea78:	e1a0e00f 	mov	lr, pc
  4fea7c:	e593f04c 	ldr	pc, [r3, #76]
  4fea80:	e59431a0 	ldr	r3, [r4, #416]
  4fea84:	e3a01001 	mov	r1, #1	; 0x1
  4fea88:	e1530005 	cmp	r3, r5
  4fea8c:	1affffdc 	bne	4fea04 <_ZN12ExplosiveCar18_handleDestructionEi+0x5c>
  4fea90:	eeb68a00 	fconsts	s16, #96
  4fea94:	e59f7464 	ldr	r7, [pc, #1124]	; 4fef00 <_ZN12ExplosiveCar18_handleDestructionEi+0x558>
  4fea98:	e59f8464 	ldr	r8, [pc, #1124]	; 4fef04 <_ZN12ExplosiveCar18_handleDestructionEi+0x55c>
  4fea9c:	e59fa464 	ldr	sl, [pc, #1124]	; 4fef08 <_ZN12ExplosiveCar18_handleDestructionEi+0x560>
  4feaa0:	e08f7007 	add	r7, pc, r7
  4feaa4:	e5945190 	ldr	r5, [r4, #400]
  4feaa8:	e08f8008 	add	r8, pc, r8
  4feaac:	e08fa00a 	add	sl, pc, sl
  4feab0:	e5943194 	ldr	r3, [r4, #404]
  4feab4:	e3a01001 	mov	r1, #1	; 0x1
  4feab8:	e1530005 	cmp	r3, r5
  4feabc:	0a000022 	beq	4feb4c <_ZN12ExplosiveCar18_handleDestructionEi+0x1a4>
  4feac0:	e5953000 	ldr	r3, [r5]
  4feac4:	e1a00003 	mov	r0, r3
  4feac8:	e5933000 	ldr	r3, [r3]
  4feacc:	e1a0e00f 	mov	lr, pc
  4fead0:	e593f054 	ldr	pc, [r3, #84]
  4fead4:	e4950004 	ldr	r0, [r5], #4
  4fead8:	eb0666eb 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4feadc:	e5906000 	ldr	r6, [r0]
  4feae0:	e5963008 	ldr	r3, [r6, #8]
  4feae4:	e3530000 	cmp	r3, #0	; 0x0
  4feae8:	0a000029 	beq	4feb94 <_ZN12ExplosiveCar18_handleDestructionEi+0x1ec>
  4feaec:	e1a00003 	mov	r0, r3
  4feaf0:	e5933000 	ldr	r3, [r3]
  4feaf4:	e1a0e00f 	mov	lr, pc
  4feaf8:	e593f044 	ldr	pc, [r3, #68]
  4feafc:	e5906000 	ldr	r6, [r0]
  4feb00:	e2560000 	subs	r0, r6, #0	; 0x0
  4feb04:	0affffe9 	beq	4feab0 <_ZN12ExplosiveCar18_handleDestructionEi+0x108>
  4feb08:	ed967a04 	flds	s14, [r6, #16]
  4feb0c:	edd67a05 	flds	s15, [r6, #20]
  4feb10:	ee777a27 	fadds	s15, s14, s15
  4feb14:	e5963000 	ldr	r3, [r6]
  4feb18:	ee277a88 	fmuls	s14, s15, s16
  4feb1c:	ee171a10 	fmrs	r1, s14
  4feb20:	e1a0e00f 	mov	lr, pc
  4feb24:	e593f010 	ldr	pc, [r3, #16]
  4feb28:	e5963000 	ldr	r3, [r6]
  4feb2c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4feb30:	e1a00006 	mov	r0, r6
  4feb34:	e1a0e00f 	mov	lr, pc
  4feb38:	e593f04c 	ldr	pc, [r3, #76]
  4feb3c:	e5943194 	ldr	r3, [r4, #404]
  4feb40:	e3a01001 	mov	r1, #1	; 0x1
  4feb44:	e1530005 	cmp	r3, r5
  4feb48:	1affffdc 	bne	4feac0 <_ZN12ExplosiveCar18_handleDestructionEi+0x118>
  4feb4c:	e5d43188 	ldrb	r3, [r4, #392]
  4feb50:	e3530000 	cmp	r3, #0	; 0x0
  4feb54:	0a0000bc 	beq	4fee4c <_ZN12ExplosiveCar18_handleDestructionEi+0x4a4>
  4feb58:	ebfa4874 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4feb5c:	e28d5038 	add	r5, sp, #56	; 0x38
  4feb60:	e1a01004 	mov	r1, r4
  4feb64:	e5943000 	ldr	r3, [r4]
  4feb68:	e1a06000 	mov	r6, r0
  4feb6c:	e1a00005 	mov	r0, r5
  4feb70:	e1a0e00f 	mov	lr, pc
  4feb74:	e593f06c 	ldr	pc, [r3, #108]
  4feb78:	e1a00006 	mov	r0, r6
  4feb7c:	e2841e16 	add	r1, r4, #352	; 0x160
  4feb80:	e1a02005 	mov	r2, r5
  4feb84:	eb010f1d 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4feb88:	e28dd054 	add	sp, sp, #84	; 0x54
  4feb8c:	ecbd8b02 	vldmia	sp!, {d8}
  4feb90:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4feb94:	e1a0300a 	mov	r3, sl
  4feb98:	e1a02008 	mov	r2, r8
  4feb9c:	e3a010a6 	mov	r1, #166	; 0xa6
  4feba0:	e1a00007 	mov	r0, r7
  4feba4:	ebf9c9f5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4feba8:	e5963008 	ldr	r3, [r6, #8]
  4febac:	eaffffce 	b	4feaec <_ZN12ExplosiveCar18_handleDestructionEi+0x144>
  4febb0:	e1a0300a 	mov	r3, sl
  4febb4:	e1a02008 	mov	r2, r8
  4febb8:	e3a010a6 	mov	r1, #166	; 0xa6
  4febbc:	e1a00007 	mov	r0, r7
  4febc0:	ebf9c9ee 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4febc4:	e5963008 	ldr	r3, [r6, #8]
  4febc8:	eaffff98 	b	4fea30 <_ZN12ExplosiveCar18_handleDestructionEi+0x88>
  4febcc:	ed947a2e 	flds	s14, [r4, #184]
  4febd0:	edd47a30 	flds	s15, [r4, #192]
  4febd4:	eeb87ac7 	fsitos	s14, s14
  4febd8:	ed9f6bc2 	vldr	d6, [pc, #776]	; 4feee8 <_ZN12ExplosiveCar18_handleDestructionEi+0x540>
  4febdc:	eef87ae7 	fsitos	s15, s15
  4febe0:	eec77a27 	fdivs	s15, s14, s15
  4febe4:	eeb75ae7 	fcvtds	d5, s15
  4febe8:	eeb45bc6 	fcmped	d5, d6
  4febec:	eef1fa10 	fmstat
  4febf0:	4a000054 	bmi	4fed48 <_ZN12ExplosiveCar18_handleDestructionEi+0x3a0>
  4febf4:	e59f7310 	ldr	r7, [pc, #784]	; 4fef0c <_ZN12ExplosiveCar18_handleDestructionEi+0x564>
  4febf8:	e59f8310 	ldr	r8, [pc, #784]	; 4fef10 <_ZN12ExplosiveCar18_handleDestructionEi+0x568>
  4febfc:	e59fa310 	ldr	sl, [pc, #784]	; 4fef14 <_ZN12ExplosiveCar18_handleDestructionEi+0x56c>
  4fec00:	e08f7007 	add	r7, pc, r7
  4fec04:	e5945190 	ldr	r5, [r4, #400]
  4fec08:	e08f8008 	add	r8, pc, r8
  4fec0c:	e08fa00a 	add	sl, pc, sl
  4fec10:	e5943194 	ldr	r3, [r4, #404]
  4fec14:	e1530005 	cmp	r3, r5
  4fec18:	0a000018 	beq	4fec80 <_ZN12ExplosiveCar18_handleDestructionEi+0x2d8>
  4fec1c:	e4950004 	ldr	r0, [r5], #4
  4fec20:	eb066699 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4fec24:	e5906000 	ldr	r6, [r0]
  4fec28:	e5963008 	ldr	r3, [r6, #8]
  4fec2c:	e3530000 	cmp	r3, #0	; 0x0
  4fec30:	0a00007e 	beq	4fee30 <_ZN12ExplosiveCar18_handleDestructionEi+0x488>
  4fec34:	e1a00003 	mov	r0, r3
  4fec38:	e5933000 	ldr	r3, [r3]
  4fec3c:	e1a0e00f 	mov	lr, pc
  4fec40:	e593f044 	ldr	pc, [r3, #68]
  4fec44:	e5906000 	ldr	r6, [r0]
  4fec48:	e2560000 	subs	r0, r6, #0	; 0x0
  4fec4c:	0affffef 	beq	4fec10 <_ZN12ExplosiveCar18_handleDestructionEi+0x268>
  4fec50:	e5961010 	ldr	r1, [r6, #16]
  4fec54:	e5963000 	ldr	r3, [r6]
  4fec58:	e1a0e00f 	mov	lr, pc
  4fec5c:	e593f010 	ldr	pc, [r3, #16]
  4fec60:	e5963000 	ldr	r3, [r6]
  4fec64:	e1a00006 	mov	r0, r6
  4fec68:	e3a01000 	mov	r1, #0	; 0x0
  4fec6c:	e1a0e00f 	mov	lr, pc
  4fec70:	e593f04c 	ldr	pc, [r3, #76]
  4fec74:	e5943194 	ldr	r3, [r4, #404]
  4fec78:	e1530005 	cmp	r3, r5
  4fec7c:	1affffe6 	bne	4fec1c <_ZN12ExplosiveCar18_handleDestructionEi+0x274>
  4fec80:	e59f7290 	ldr	r7, [pc, #656]	; 4fef18 <_ZN12ExplosiveCar18_handleDestructionEi+0x570>
  4fec84:	e59f8290 	ldr	r8, [pc, #656]	; 4fef1c <_ZN12ExplosiveCar18_handleDestructionEi+0x574>
  4fec88:	e59fa290 	ldr	sl, [pc, #656]	; 4fef20 <_ZN12ExplosiveCar18_handleDestructionEi+0x578>
  4fec8c:	e08f7007 	add	r7, pc, r7
  4fec90:	e594519c 	ldr	r5, [r4, #412]
  4fec94:	e08f8008 	add	r8, pc, r8
  4fec98:	e08fa00a 	add	sl, pc, sl
  4fec9c:	e59431a0 	ldr	r3, [r4, #416]
  4feca0:	e1530005 	cmp	r3, r5
  4feca4:	0a000018 	beq	4fed0c <_ZN12ExplosiveCar18_handleDestructionEi+0x364>
  4feca8:	e4950004 	ldr	r0, [r5], #4
  4fecac:	eb066676 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4fecb0:	e5906000 	ldr	r6, [r0]
  4fecb4:	e5963008 	ldr	r3, [r6, #8]
  4fecb8:	e3530000 	cmp	r3, #0	; 0x0
  4fecbc:	0a000054 	beq	4fee14 <_ZN12ExplosiveCar18_handleDestructionEi+0x46c>
  4fecc0:	e1a00003 	mov	r0, r3
  4fecc4:	e5933000 	ldr	r3, [r3]
  4fecc8:	e1a0e00f 	mov	lr, pc
  4feccc:	e593f044 	ldr	pc, [r3, #68]
  4fecd0:	e5906000 	ldr	r6, [r0]
  4fecd4:	e2560000 	subs	r0, r6, #0	; 0x0
  4fecd8:	0affffef 	beq	4fec9c <_ZN12ExplosiveCar18_handleDestructionEi+0x2f4>
  4fecdc:	e5961010 	ldr	r1, [r6, #16]
  4fece0:	e5963000 	ldr	r3, [r6]
  4fece4:	e1a0e00f 	mov	lr, pc
  4fece8:	e593f010 	ldr	pc, [r3, #16]
  4fecec:	e5963000 	ldr	r3, [r6]
  4fecf0:	e1a00006 	mov	r0, r6
  4fecf4:	e3a01000 	mov	r1, #0	; 0x0
  4fecf8:	e1a0e00f 	mov	lr, pc
  4fecfc:	e593f04c 	ldr	pc, [r3, #76]
  4fed00:	e59431a0 	ldr	r3, [r4, #416]
  4fed04:	e1530005 	cmp	r3, r5
  4fed08:	1affffe6 	bne	4feca8 <_ZN12ExplosiveCar18_handleDestructionEi+0x300>
  4fed0c:	e5d43188 	ldrb	r3, [r4, #392]
  4fed10:	e3530000 	cmp	r3, #0	; 0x0
  4fed14:	0affff9b 	beq	4feb88 <_ZN12ExplosiveCar18_handleDestructionEi+0x1e0>
  4fed18:	ebfa4804 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4fed1c:	e2845e16 	add	r5, r4, #352	; 0x160
  4fed20:	e3a02000 	mov	r2, #0	; 0x0
  4fed24:	e1a01005 	mov	r1, r5
  4fed28:	e1a06000 	mov	r6, r0
  4fed2c:	eb0109e4 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4fed30:	e1a00006 	mov	r0, r6
  4fed34:	e1a01005 	mov	r1, r5
  4fed38:	eb010944 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4fed3c:	e3a03000 	mov	r3, #0	; 0x0
  4fed40:	e5c43188 	strb	r3, [r4, #392]
  4fed44:	eaffff8f 	b	4feb88 <_ZN12ExplosiveCar18_handleDestructionEi+0x1e0>
  4fed48:	eef57ac0 	fcmpezs	s15
  4fed4c:	eef1fa10 	fmstat
  4fed50:	daffffa7 	ble	4febf4 <_ZN12ExplosiveCar18_handleDestructionEi+0x24c>
  4fed54:	eeb68a00 	fconsts	s16, #96
  4fed58:	e59f71c4 	ldr	r7, [pc, #452]	; 4fef24 <_ZN12ExplosiveCar18_handleDestructionEi+0x57c>
  4fed5c:	e59f81c4 	ldr	r8, [pc, #452]	; 4fef28 <_ZN12ExplosiveCar18_handleDestructionEi+0x580>
  4fed60:	e59fa1c4 	ldr	sl, [pc, #452]	; 4fef2c <_ZN12ExplosiveCar18_handleDestructionEi+0x584>
  4fed64:	e08f7007 	add	r7, pc, r7
  4fed68:	e5945190 	ldr	r5, [r4, #400]
  4fed6c:	e08f8008 	add	r8, pc, r8
  4fed70:	e08fa00a 	add	sl, pc, sl
  4fed74:	e5943194 	ldr	r3, [r4, #404]
  4fed78:	e3a01001 	mov	r1, #1	; 0x1
  4fed7c:	e1530005 	cmp	r3, r5
  4fed80:	0affff80 	beq	4feb88 <_ZN12ExplosiveCar18_handleDestructionEi+0x1e0>
  4fed84:	e5953000 	ldr	r3, [r5]
  4fed88:	e1a00003 	mov	r0, r3
  4fed8c:	e5933000 	ldr	r3, [r3]
  4fed90:	e1a0e00f 	mov	lr, pc
  4fed94:	e593f054 	ldr	pc, [r3, #84]
  4fed98:	e4950004 	ldr	r0, [r5], #4
  4fed9c:	eb06663a 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4feda0:	e5906000 	ldr	r6, [r0]
  4feda4:	e5963008 	ldr	r3, [r6, #8]
  4feda8:	e3530000 	cmp	r3, #0	; 0x0
  4fedac:	0a000046 	beq	4feecc <_ZN12ExplosiveCar18_handleDestructionEi+0x524>
  4fedb0:	e1a00003 	mov	r0, r3
  4fedb4:	e5933000 	ldr	r3, [r3]
  4fedb8:	e1a0e00f 	mov	lr, pc
  4fedbc:	e593f044 	ldr	pc, [r3, #68]
  4fedc0:	e5906000 	ldr	r6, [r0]
  4fedc4:	e2560000 	subs	r0, r6, #0	; 0x0
  4fedc8:	0affffe9 	beq	4fed74 <_ZN12ExplosiveCar18_handleDestructionEi+0x3cc>
  4fedcc:	ed967a04 	flds	s14, [r6, #16]
  4fedd0:	edd67a05 	flds	s15, [r6, #20]
  4fedd4:	ee777a27 	fadds	s15, s14, s15
  4fedd8:	e5963000 	ldr	r3, [r6]
  4feddc:	ee277a88 	fmuls	s14, s15, s16
  4fede0:	ee171a10 	fmrs	r1, s14
  4fede4:	e1a0e00f 	mov	lr, pc
  4fede8:	e593f010 	ldr	pc, [r3, #16]
  4fedec:	e5963000 	ldr	r3, [r6]
  4fedf0:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4fedf4:	e1a00006 	mov	r0, r6
  4fedf8:	e1a0e00f 	mov	lr, pc
  4fedfc:	e593f04c 	ldr	pc, [r3, #76]
  4fee00:	e5943194 	ldr	r3, [r4, #404]
  4fee04:	e3a01001 	mov	r1, #1	; 0x1
  4fee08:	e1530005 	cmp	r3, r5
  4fee0c:	1affffdc 	bne	4fed84 <_ZN12ExplosiveCar18_handleDestructionEi+0x3dc>
  4fee10:	eaffff5c 	b	4feb88 <_ZN12ExplosiveCar18_handleDestructionEi+0x1e0>
  4fee14:	e1a0300a 	mov	r3, sl
  4fee18:	e1a02008 	mov	r2, r8
  4fee1c:	e3a010a6 	mov	r1, #166	; 0xa6
  4fee20:	e1a00007 	mov	r0, r7
  4fee24:	ebf9c955 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fee28:	e5963008 	ldr	r3, [r6, #8]
  4fee2c:	eaffffa3 	b	4fecc0 <_ZN12ExplosiveCar18_handleDestructionEi+0x318>
  4fee30:	e1a0300a 	mov	r3, sl
  4fee34:	e1a02008 	mov	r2, r8
  4fee38:	e3a010a6 	mov	r1, #166	; 0xa6
  4fee3c:	e1a00007 	mov	r0, r7
  4fee40:	ebf9c94e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fee44:	e5963008 	ldr	r3, [r6, #8]
  4fee48:	eaffff79 	b	4fec34 <_ZN12ExplosiveCar18_handleDestructionEi+0x28c>
  4fee4c:	ebfa47b7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4fee50:	e28d7044 	add	r7, sp, #68	; 0x44
  4fee54:	e1a01004 	mov	r1, r4
  4fee58:	e5943000 	ldr	r3, [r4]
  4fee5c:	e28d5010 	add	r5, sp, #16	; 0x10
  4fee60:	e1a06000 	mov	r6, r0
  4fee64:	e1a00007 	mov	r0, r7
  4fee68:	e1a0e00f 	mov	lr, pc
  4fee6c:	e593f06c 	ldr	pc, [r3, #108]
  4fee70:	e59f20b8 	ldr	r2, [pc, #184]	; 4fef30 <_ZN12ExplosiveCar18_handleDestructionEi+0x588>
  4fee74:	e1a03007 	mov	r3, r7
  4fee78:	e1a01006 	mov	r1, r6
  4fee7c:	e08f2002 	add	r2, pc, r2
  4fee80:	e2847e16 	add	r7, r4, #352	; 0x160
  4fee84:	e1a00005 	mov	r0, r5
  4fee88:	eddf7a18 	flds	s15, [pc, #96]
  4fee8c:	e3a06001 	mov	r6, #1	; 0x1
  4fee90:	edcd7a02 	fsts	s15, [sp, #8]
  4fee94:	e58d6000 	str	r6, [sp]
  4fee98:	e58d6004 	str	r6, [sp, #4]
  4fee9c:	eb0078f1 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4feea0:	e1a01005 	mov	r1, r5
  4feea4:	e1a00007 	mov	r0, r7
  4feea8:	eb1066b5 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4feeac:	e1a00005 	mov	r0, r5
  4feeb0:	eb106650 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4feeb4:	ebfa479d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4feeb8:	e1a01007 	mov	r1, r7
  4feebc:	eb010d47 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4feec0:	e3500000 	cmp	r0, #0	; 0x0
  4feec4:	15c46188 	strbne	r6, [r4, #392]
  4feec8:	eaffff2e 	b	4feb88 <_ZN12ExplosiveCar18_handleDestructionEi+0x1e0>
  4feecc:	e1a0300a 	mov	r3, sl
  4feed0:	e1a02008 	mov	r2, r8
  4feed4:	e3a010a6 	mov	r1, #166	; 0xa6
  4feed8:	e1a00007 	mov	r0, r7
  4feedc:	ebf9c927 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4feee0:	e5963008 	ldr	r3, [r6, #8]
  4feee4:	eaffffb1 	b	4fedb0 <_ZN12ExplosiveCar18_handleDestructionEi+0x408>
  4feee8:	33333333 	.word	0x33333333
  4feeec:	3fd33333 	.word	0x3fd33333
  4feef0:	00000000 	.word	0x00000000
  4feef4:	0082b3b0 	.word	0x0082b3b0
  4feef8:	00846294 	.word	0x00846294
  4feefc:	0082b3e0 	.word	0x0082b3e0
  4fef00:	0082b2f4 	.word	0x0082b2f4
  4fef04:	008461d8 	.word	0x008461d8
  4fef08:	0082b324 	.word	0x0082b324
  4fef0c:	0082b194 	.word	0x0082b194
  4fef10:	00846078 	.word	0x00846078
  4fef14:	0082b1c4 	.word	0x0082b1c4
  4fef18:	0082b108 	.word	0x0082b108
  4fef1c:	00845fec 	.word	0x00845fec
  4fef20:	0082b138 	.word	0x0082b138
  4fef24:	0082b030 	.word	0x0082b030
  4fef28:	00845f14 	.word	0x00845f14
  4fef2c:	0082b060 	.word	0x0082b060
  4fef30:	0084495c 	.word	0x0084495c
