/* _ZN4Boat18_handleDestructionEi
 * Boat::_handleDestruction(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9980
 * Address: 0x004dcda8  Size: 0x7c0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 9980
 * Status: analysis listing
 */

004dcda8 <_ZN4Boat18_handleDestructionEi>:
  4dcda8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4dcdac:	e59031ec 	ldr	r3, [r0, #492]
  4dcdb0:	e59f53a8 	ldr	r5, [pc, #936]	; 4dd160 <_ZN4Boat18_handleDestructionEi+0x3b8>
  4dcdb4:	e24dd074 	sub	sp, sp, #116	; 0x74
  4dcdb8:	e3530000 	cmp	r3, #0	; 0x0
  4dcdbc:	e1a04000 	mov	r4, r0
  4dcdc0:	e08f5005 	add	r5, pc, r5
  4dcdc4:	e1a06001 	mov	r6, r1
  4dcdc8:	0a00004b 	beq	4dcefc <_ZN4Boat18_handleDestructionEi+0x154>
  4dcdcc:	e5903000 	ldr	r3, [r0]
  4dcdd0:	e1a0e00f 	mov	lr, pc
  4dcdd4:	e593f098 	ldr	pc, [r3, #152]
  4dcdd8:	e2507000 	subs	r7, r0, #0	; 0x0
  4dcddc:	1a000078 	bne	4dcfc4 <_ZN4Boat18_handleDestructionEi+0x21c>
  4dcde0:	e59431ec 	ldr	r3, [r4, #492]
  4dcde4:	e3530000 	cmp	r3, #0	; 0x0
  4dcde8:	0a000043 	beq	4dcefc <_ZN4Boat18_handleDestructionEi+0x154>
  4dcdec:	e59435dc 	ldr	r3, [r4, #1500]
  4dcdf0:	ee073a10 	fmsr	s14, r3
  4dcdf4:	e59435d8 	ldr	r3, [r4, #1496]
  4dcdf8:	eeb87ac7 	fsitos	s14, s14
  4dcdfc:	ee073a90 	fmsr	s15, r3
  4dce00:	ed9f6bd4 	vldr	d6, [pc, #848]	; 4dd158 <_ZN4Boat18_handleDestructionEi+0x3b0>
  4dce04:	eef87ae7 	fsitos	s15, s15
  4dce08:	eec77a27 	fdivs	s15, s14, s15
  4dce0c:	eeb75ae7 	fcvtds	d5, s15
  4dce10:	eeb45bc6 	fcmped	d5, d6
  4dce14:	eef1fa10 	fmstat
  4dce18:	5a000002 	bpl	4dce28 <_ZN4Boat18_handleDestructionEi+0x80>
  4dce1c:	eef57ac0 	fcmpezs	s15
  4dce20:	eef1fa10 	fmstat
  4dce24:	ca00010f 	bgt	4dd268 <_ZN4Boat18_handleDestructionEi+0x4c0>
  4dce28:	e3a01001 	mov	r1, #1	; 0x1
  4dce2c:	e1a00004 	mov	r0, r4
  4dce30:	eb04fef6 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  4dce34:	eb06ee14 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4dce38:	e5905000 	ldr	r5, [r0]
  4dce3c:	e5953008 	ldr	r3, [r5, #8]
  4dce40:	e3530000 	cmp	r3, #0	; 0x0
  4dce44:	0a0001a4 	beq	4dd4dc <_ZN4Boat18_handleDestructionEi+0x734>
  4dce48:	e1a00003 	mov	r0, r3
  4dce4c:	e5933000 	ldr	r3, [r3]
  4dce50:	e1a0e00f 	mov	lr, pc
  4dce54:	e593f044 	ldr	pc, [r3, #68]
  4dce58:	e5905000 	ldr	r5, [r0]
  4dce5c:	e3550000 	cmp	r5, #0	; 0x0
  4dce60:	0a000009 	beq	4dce8c <_ZN4Boat18_handleDestructionEi+0xe4>
  4dce64:	e1a00005 	mov	r0, r5
  4dce68:	e5951010 	ldr	r1, [r5, #16]
  4dce6c:	e5953000 	ldr	r3, [r5]
  4dce70:	e1a0e00f 	mov	lr, pc
  4dce74:	e593f010 	ldr	pc, [r3, #16]
  4dce78:	e1a00005 	mov	r0, r5
  4dce7c:	e5953000 	ldr	r3, [r5]
  4dce80:	e3a01000 	mov	r1, #0	; 0x0
  4dce84:	e1a0e00f 	mov	lr, pc
  4dce88:	e593f04c 	ldr	pc, [r3, #76]
  4dce8c:	e3a01001 	mov	r1, #1	; 0x1
  4dce90:	e1a00004 	mov	r0, r4
  4dce94:	eb04ff2d 	bl	61cb50 <_ZN7Vehicle11getFireNodeEb>
  4dce98:	eb06edfb 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4dce9c:	e5905000 	ldr	r5, [r0]
  4dcea0:	e5953008 	ldr	r3, [r5, #8]
  4dcea4:	e3530000 	cmp	r3, #0	; 0x0
  4dcea8:	0a000195 	beq	4dd504 <_ZN4Boat18_handleDestructionEi+0x75c>
  4dceac:	e1a00003 	mov	r0, r3
  4dceb0:	e5933000 	ldr	r3, [r3]
  4dceb4:	e1a0e00f 	mov	lr, pc
  4dceb8:	e593f044 	ldr	pc, [r3, #68]
  4dcebc:	e5905000 	ldr	r5, [r0]
  4dcec0:	e3550000 	cmp	r5, #0	; 0x0
  4dcec4:	0a000009 	beq	4dcef0 <_ZN4Boat18_handleDestructionEi+0x148>
  4dcec8:	e1a00005 	mov	r0, r5
  4dcecc:	e5951010 	ldr	r1, [r5, #16]
  4dced0:	e5953000 	ldr	r3, [r5]
  4dced4:	e1a0e00f 	mov	lr, pc
  4dced8:	e593f010 	ldr	pc, [r3, #16]
  4dcedc:	e1a00005 	mov	r0, r5
  4dcee0:	e5953000 	ldr	r3, [r5]
  4dcee4:	e3a01000 	mov	r1, #0	; 0x0
  4dcee8:	e1a0e00f 	mov	lr, pc
  4dceec:	e593f04c 	ldr	pc, [r3, #76]
  4dcef0:	e5d431e8 	ldrb	r3, [r4, #488]
  4dcef4:	e3530000 	cmp	r3, #0	; 0x0
  4dcef8:	1a0000f3 	bne	4dd2cc <_ZN4Boat18_handleDestructionEi+0x524>
  4dcefc:	e5d4256c 	ldrb	r2, [r4, #1388]
  4dcf00:	e3520000 	cmp	r2, #0	; 0x0
  4dcf04:	1a00002c 	bne	4dcfbc <_ZN4Boat18_handleDestructionEi+0x214>
  4dcf08:	e59435dc 	ldr	r3, [r4, #1500]
  4dcf0c:	ee073a10 	fmsr	s14, r3
  4dcf10:	e59435d8 	ldr	r3, [r4, #1496]
  4dcf14:	eeb87ac7 	fsitos	s14, s14
  4dcf18:	ee073a90 	fmsr	s15, r3
  4dcf1c:	eef87ae7 	fsitos	s15, s15
  4dcf20:	ee876a27 	fdivs	s12, s14, s15
  4dcf24:	ed9f7b8b 	vldr	d7, [pc, #556]	; 4dd158 <_ZN4Boat18_handleDestructionEi+0x3b0>
  4dcf28:	eeb76ac6 	fcvtds	d6, s12
  4dcf2c:	eeb46bc7 	fcmped	d6, d7
  4dcf30:	eef1fa10 	fmstat
  4dcf34:	5a000020 	bpl	4dcfbc <_ZN4Boat18_handleDestructionEi+0x214>
  4dcf38:	e5940568 	ldr	r0, [r4, #1384]
  4dcf3c:	e58d206c 	str	r2, [sp, #108]
  4dcf40:	e3500000 	cmp	r0, #0	; 0x0
  4dcf44:	0a000103 	beq	4dd358 <_ZN4Boat18_handleDestructionEi+0x5b0>
  4dcf48:	e28d5068 	add	r5, sp, #104	; 0x68
  4dcf4c:	e1a01000 	mov	r1, r0
  4dcf50:	e5903000 	ldr	r3, [r0]
  4dcf54:	e1a00005 	mov	r0, r5
  4dcf58:	e1a0e00f 	mov	lr, pc
  4dcf5c:	e593f08c 	ldr	pc, [r3, #140]
  4dcf60:	e59d0068 	ldr	r0, [sp, #104]
  4dcf64:	e3500000 	cmp	r0, #0	; 0x0
  4dcf68:	e58d0060 	str	r0, [sp, #96]
  4dcf6c:	01a02000 	moveq	r2, r0
  4dcf70:	0a000002 	beq	4dcf80 <_ZN4Boat18_handleDestructionEi+0x1d8>
  4dcf74:	e3a01001 	mov	r1, #1	; 0x1
  4dcf78:	ebfaa730 	bl	386c40 <__aeabi_uwrite8+0x610>
  4dcf7c:	e59d2060 	ldr	r2, [sp, #96]
  4dcf80:	e59d306c 	ldr	r3, [sp, #108]
  4dcf84:	e28d0060 	add	r0, sp, #96	; 0x60
  4dcf88:	e58d206c 	str	r2, [sp, #108]
  4dcf8c:	e28d606c 	add	r6, sp, #108	; 0x6c
  4dcf90:	e58d3060 	str	r3, [sp, #96]
  4dcf94:	ebfc5ea2 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4dcf98:	e1a00005 	mov	r0, r5
  4dcf9c:	ebfc5ea0 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4dcfa0:	e1a00006 	mov	r0, r6
  4dcfa4:	e5941564 	ldr	r1, [r4, #1380]
  4dcfa8:	ebfb300e 	bl	3a8fe8 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE>
  4dcfac:	e3a03001 	mov	r3, #1	; 0x1
  4dcfb0:	e1a00006 	mov	r0, r6
  4dcfb4:	e5c4356c 	strb	r3, [r4, #1388]
  4dcfb8:	ebfc5e99 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4dcfbc:	e28dd074 	add	sp, sp, #116	; 0x74
  4dcfc0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4dcfc4:	e5d431e8 	ldrb	r3, [r4, #488]
  4dcfc8:	e3530000 	cmp	r3, #0	; 0x0
  4dcfcc:	1a000053 	bne	4dd120 <_ZN4Boat18_handleDestructionEi+0x378>
  4dcfd0:	e5d4356d 	ldrb	r3, [r4, #1389]
  4dcfd4:	e3530000 	cmp	r3, #0	; 0x0
  4dcfd8:	0a00007a 	beq	4dd1c8 <_ZN4Boat18_handleDestructionEi+0x420>
  4dcfdc:	e59435ec 	ldr	r3, [r4, #1516]
  4dcfe0:	e0836006 	add	r6, r3, r6
  4dcfe4:	e301376f 	movw	r3, #5999	; 0x176f
  4dcfe8:	e1560003 	cmp	r6, r3
  4dcfec:	e58465ec 	str	r6, [r4, #1516]
  4dcff0:	ca0000c1 	bgt	4dd2fc <_ZN4Boat18_handleDestructionEi+0x554>
  4dcff4:	e3a01001 	mov	r1, #1	; 0x1
  4dcff8:	e1a00004 	mov	r0, r4
  4dcffc:	eb04fed3 	bl	61cb50 <_ZN7Vehicle11getFireNodeEb>
  4dd000:	e3a01001 	mov	r1, #1	; 0x1
  4dd004:	e5903000 	ldr	r3, [r0]
  4dd008:	e1a0e00f 	mov	lr, pc
  4dd00c:	e593f054 	ldr	pc, [r3, #84]
  4dd010:	e3a01000 	mov	r1, #0	; 0x0
  4dd014:	e1a00004 	mov	r0, r4
  4dd018:	eb04fecc 	bl	61cb50 <_ZN7Vehicle11getFireNodeEb>
  4dd01c:	eb06ed9a 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4dd020:	e5905000 	ldr	r5, [r0]
  4dd024:	e5953008 	ldr	r3, [r5, #8]
  4dd028:	e3530000 	cmp	r3, #0	; 0x0
  4dd02c:	0a0000e2 	beq	4dd3bc <_ZN4Boat18_handleDestructionEi+0x614>
  4dd030:	e1a00003 	mov	r0, r3
  4dd034:	e5933000 	ldr	r3, [r3]
  4dd038:	e1a0e00f 	mov	lr, pc
  4dd03c:	e593f044 	ldr	pc, [r3, #68]
  4dd040:	e5905000 	ldr	r5, [r0]
  4dd044:	e3550000 	cmp	r5, #0	; 0x0
  4dd048:	0a00000e 	beq	4dd088 <_ZN4Boat18_handleDestructionEi+0x2e0>
  4dd04c:	edd57a05 	flds	s15, [r5, #20]
  4dd050:	ed957a04 	flds	s14, [r5, #16]
  4dd054:	ee377a27 	fadds	s14, s14, s15
  4dd058:	e1a00005 	mov	r0, r5
  4dd05c:	e5953000 	ldr	r3, [r5]
  4dd060:	eef67a00 	fconsts	s15, #96
  4dd064:	ee676a27 	fmuls	s13, s14, s15
  4dd068:	ee161a90 	fmrs	r1, s13
  4dd06c:	e1a0e00f 	mov	lr, pc
  4dd070:	e593f010 	ldr	pc, [r3, #16]
  4dd074:	e1a00005 	mov	r0, r5
  4dd078:	e5953000 	ldr	r3, [r5]
  4dd07c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4dd080:	e1a0e00f 	mov	lr, pc
  4dd084:	e593f04c 	ldr	pc, [r3, #76]
  4dd088:	e3a01001 	mov	r1, #1	; 0x1
  4dd08c:	e1a00004 	mov	r0, r4
  4dd090:	eb04fe5e 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  4dd094:	e3a01001 	mov	r1, #1	; 0x1
  4dd098:	e5903000 	ldr	r3, [r0]
  4dd09c:	e1a0e00f 	mov	lr, pc
  4dd0a0:	e593f054 	ldr	pc, [r3, #84]
  4dd0a4:	e3a01000 	mov	r1, #0	; 0x0
  4dd0a8:	e1a00004 	mov	r0, r4
  4dd0ac:	eb04fe57 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  4dd0b0:	eb06ed75 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4dd0b4:	e5905000 	ldr	r5, [r0]
  4dd0b8:	e5953008 	ldr	r3, [r5, #8]
  4dd0bc:	e3530000 	cmp	r3, #0	; 0x0
  4dd0c0:	0a0000b3 	beq	4dd394 <_ZN4Boat18_handleDestructionEi+0x5ec>
  4dd0c4:	e1a00003 	mov	r0, r3
  4dd0c8:	e5933000 	ldr	r3, [r3]
  4dd0cc:	e1a0e00f 	mov	lr, pc
  4dd0d0:	e593f044 	ldr	pc, [r3, #68]
  4dd0d4:	e5905000 	ldr	r5, [r0]
  4dd0d8:	e3550000 	cmp	r5, #0	; 0x0
  4dd0dc:	0affff86 	beq	4dcefc <_ZN4Boat18_handleDestructionEi+0x154>
  4dd0e0:	edd57a05 	flds	s15, [r5, #20]
  4dd0e4:	ed957a04 	flds	s14, [r5, #16]
  4dd0e8:	ee377a27 	fadds	s14, s14, s15
  4dd0ec:	e1a00005 	mov	r0, r5
  4dd0f0:	e5953000 	ldr	r3, [r5]
  4dd0f4:	eef67a00 	fconsts	s15, #96
  4dd0f8:	ee676a27 	fmuls	s13, s14, s15
  4dd0fc:	ee161a90 	fmrs	r1, s13
  4dd100:	e1a0e00f 	mov	lr, pc
  4dd104:	e593f010 	ldr	pc, [r3, #16]
  4dd108:	e1a00005 	mov	r0, r5
  4dd10c:	e5953000 	ldr	r3, [r5]
  4dd110:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4dd114:	e1a0e00f 	mov	lr, pc
  4dd118:	e593f04c 	ldr	pc, [r3, #76]
  4dd11c:	eaffff76 	b	4dcefc <_ZN4Boat18_handleDestructionEi+0x154>
  4dd120:	ebfacf02 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4dd124:	e28d7048 	add	r7, sp, #72	; 0x48
  4dd128:	e1a01004 	mov	r1, r4
  4dd12c:	e5943000 	ldr	r3, [r4]
  4dd130:	e1a08000 	mov	r8, r0
  4dd134:	e1a00007 	mov	r0, r7
  4dd138:	e1a0e00f 	mov	lr, pc
  4dd13c:	e593f06c 	ldr	pc, [r3, #108]
  4dd140:	e1a00008 	mov	r0, r8
  4dd144:	e1a02007 	mov	r2, r7
  4dd148:	e2841d07 	add	r1, r4, #448	; 0x1c0
  4dd14c:	eb0195ab 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4dd150:	eaffffa1 	b	4dcfdc <_ZN4Boat18_handleDestructionEi+0x234>
  4dd154:	e320f000 	nop	{0}
  4dd158:	33333333 	.word	0x33333333
  4dd15c:	3fd33333 	.word	0x3fd33333
  4dd160:	009a86e4 	.word	0x009a86e4
  4dd164:	008665c8 	.word	0x008665c8
  4dd168:	0084cae0 	.word	0x0084cae0
  4dd16c:	008679c8 	.word	0x008679c8
  4dd170:	0084cb14 	.word	0x0084cb14
  4dd174:	0084c9f0 	.word	0x0084c9f0
  4dd178:	008678d8 	.word	0x008678d8
  4dd17c:	0084ca24 	.word	0x0084ca24
  4dd180:	0084c9c8 	.word	0x0084c9c8
  4dd184:	008678b0 	.word	0x008678b0
  4dd188:	0084c9fc 	.word	0x0084c9fc
  4dd18c:	0084c984 	.word	0x0084c984
  4dd190:	00866138 	.word	0x00866138
  4dd194:	00867758 	.word	0x00867758
  4dd198:	000019f8 	.word	0x000019f8
  4dd19c:	0084c9a0 	.word	0x0084c9a0
  4dd1a0:	0084c8a8 	.word	0x0084c8a8
  4dd1a4:	00867790 	.word	0x00867790
  4dd1a8:	0084c8dc 	.word	0x0084c8dc
  4dd1ac:	0084c880 	.word	0x0084c880
  4dd1b0:	00867768 	.word	0x00867768
  4dd1b4:	0084c8b4 	.word	0x0084c8b4
  4dd1b8:	0084c858 	.word	0x0084c858
  4dd1bc:	008676e4 	.word	0x008676e4
  4dd1c0:	0084c88c 	.word	0x0084c88c
  4dd1c4:	00000000 	.word	0x00000000
  4dd1c8:	e5d43790 	ldrb	r3, [r4, #1936]
  4dd1cc:	e3530000 	cmp	r3, #0	; 0x0
  4dd1d0:	1affff81 	bne	4dcfdc <_ZN4Boat18_handleDestructionEi+0x234>
  4dd1d4:	e59435ec 	ldr	r3, [r4, #1516]
  4dd1d8:	e3530000 	cmp	r3, #0	; 0x0
  4dd1dc:	1affff7f 	bne	4dcfe0 <_ZN4Boat18_handleDestructionEi+0x238>
  4dd1e0:	ebfaced2 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4dd1e4:	e28da054 	add	sl, sp, #84	; 0x54
  4dd1e8:	e1a01004 	mov	r1, r4
  4dd1ec:	e5943000 	ldr	r3, [r4]
  4dd1f0:	e28d7020 	add	r7, sp, #32	; 0x20
  4dd1f4:	e1a08000 	mov	r8, r0
  4dd1f8:	e1a0000a 	mov	r0, sl
  4dd1fc:	e1a0e00f 	mov	lr, pc
  4dd200:	e593f06c 	ldr	pc, [r3, #108]
  4dd204:	e51f20a8 	ldr	r2, [pc, #-168]	; 4dd164 <_ZN4Boat18_handleDestructionEi+0x3bc>
  4dd208:	e1a0300a 	mov	r3, sl
  4dd20c:	e1a01008 	mov	r1, r8
  4dd210:	e08f2002 	add	r2, pc, r2
  4dd214:	e284ad07 	add	sl, r4, #448	; 0x1c0
  4dd218:	e1a00007 	mov	r0, r7
  4dd21c:	ed5f7a18 	flds	s15, [pc, #-96]
  4dd220:	e3a08001 	mov	r8, #1	; 0x1
  4dd224:	edcd7a02 	fsts	s15, [sp, #8]
  4dd228:	e58d8000 	str	r8, [sp]
  4dd22c:	e58d8004 	str	r8, [sp, #4]
  4dd230:	eb01000c 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4dd234:	e1a01007 	mov	r1, r7
  4dd238:	e1a0000a 	mov	r0, sl
  4dd23c:	eb10edd0 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4dd240:	e1a00007 	mov	r0, r7
  4dd244:	eb10ed6b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4dd248:	ebfaceb8 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4dd24c:	e1a0100a 	mov	r1, sl
  4dd250:	eb019462 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4dd254:	e3500000 	cmp	r0, #0	; 0x0
  4dd258:	0affff5f 	beq	4dcfdc <_ZN4Boat18_handleDestructionEi+0x234>
  4dd25c:	e5c481e8 	strb	r8, [r4, #488]
  4dd260:	e59435ec 	ldr	r3, [r4, #1516]
  4dd264:	eaffff5d 	b	4dcfe0 <_ZN4Boat18_handleDestructionEi+0x238>
  4dd268:	e3a01001 	mov	r1, #1	; 0x1
  4dd26c:	e1a00004 	mov	r0, r4
  4dd270:	eb04fde6 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  4dd274:	e3a01001 	mov	r1, #1	; 0x1
  4dd278:	e5903000 	ldr	r3, [r0]
  4dd27c:	e1a0e00f 	mov	lr, pc
  4dd280:	e593f054 	ldr	pc, [r3, #84]
  4dd284:	e1a01007 	mov	r1, r7
  4dd288:	e1a00004 	mov	r0, r4
  4dd28c:	eb04fddf 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  4dd290:	eb06ecfd 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4dd294:	e5905000 	ldr	r5, [r0]
  4dd298:	e5953008 	ldr	r3, [r5, #8]
  4dd29c:	e3530000 	cmp	r3, #0	; 0x0
  4dd2a0:	1affff87 	bne	4dd0c4 <_ZN4Boat18_handleDestructionEi+0x31c>
  4dd2a4:	e51f0144 	ldr	r0, [pc, #-324]	; 4dd168 <_ZN4Boat18_handleDestructionEi+0x3c0>
  4dd2a8:	e3a010a6 	mov	r1, #166	; 0xa6
  4dd2ac:	e51f2148 	ldr	r2, [pc, #-328]	; 4dd16c <_ZN4Boat18_handleDestructionEi+0x3c4>
  4dd2b0:	e51f3148 	ldr	r3, [pc, #-328]	; 4dd170 <_ZN4Boat18_handleDestructionEi+0x3c8>
  4dd2b4:	e08f0000 	add	r0, pc, r0
  4dd2b8:	e08f2002 	add	r2, pc, r2
  4dd2bc:	e08f3003 	add	r3, pc, r3
  4dd2c0:	ebfa502e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dd2c4:	e5953008 	ldr	r3, [r5, #8]
  4dd2c8:	eaffff7d 	b	4dd0c4 <_ZN4Boat18_handleDestructionEi+0x31c>
  4dd2cc:	ebface97 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4dd2d0:	e2845d07 	add	r5, r4, #448	; 0x1c0
  4dd2d4:	e3a02000 	mov	r2, #0	; 0x0
  4dd2d8:	e1a01005 	mov	r1, r5
  4dd2dc:	e1a06000 	mov	r6, r0
  4dd2e0:	eb019077 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4dd2e4:	e1a00006 	mov	r0, r6
  4dd2e8:	e1a01005 	mov	r1, r5
  4dd2ec:	eb018fd7 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4dd2f0:	e3a03000 	mov	r3, #0	; 0x0
  4dd2f4:	e5c431e8 	strb	r3, [r4, #488]
  4dd2f8:	eafffeff 	b	4dcefc <_ZN4Boat18_handleDestructionEi+0x154>
  4dd2fc:	e3a06000 	mov	r6, #0	; 0x0
  4dd300:	e58465ec 	str	r6, [r4, #1516]
  4dd304:	ebff1ef5 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  4dd308:	e5903004 	ldr	r3, [r0, #4]
  4dd30c:	e1540003 	cmp	r4, r3
  4dd310:	0a00008f 	beq	4dd554 <_ZN4Boat18_handleDestructionEi+0x7ac>
  4dd314:	e1a00004 	mov	r0, r4
  4dd318:	ebfbb9bf 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4dd31c:	e2507000 	subs	r7, r0, #0	; 0x0
  4dd320:	0a00002f 	beq	4dd3e4 <_ZN4Boat18_handleDestructionEi+0x63c>
  4dd324:	e5943820 	ldr	r3, [r4, #2080]
  4dd328:	e3a01000 	mov	r1, #0	; 0x0
  4dd32c:	e1a00003 	mov	r0, r3
  4dd330:	e5933000 	ldr	r3, [r3]
  4dd334:	e1a0e00f 	mov	lr, pc
  4dd338:	e593f054 	ldr	pc, [r3, #84]
  4dd33c:	e3a01001 	mov	r1, #1	; 0x1
  4dd340:	e5943000 	ldr	r3, [r4]
  4dd344:	e1a00004 	mov	r0, r4
  4dd348:	e1a02001 	mov	r2, r1
  4dd34c:	e1a0e00f 	mov	lr, pc
  4dd350:	e593f190 	ldr	pc, [r3, #400]
  4dd354:	eaffff26 	b	4dcff4 <_ZN4Boat18_handleDestructionEi+0x24c>
  4dd358:	e59430dc 	ldr	r3, [r4, #220]
  4dd35c:	e28d5064 	add	r5, sp, #100	; 0x64
  4dd360:	e1a02000 	mov	r2, r0
  4dd364:	e28d606c 	add	r6, sp, #108	; 0x6c
  4dd368:	e1a00005 	mov	r0, r5
  4dd36c:	e1a01003 	mov	r1, r3
  4dd370:	e5933000 	ldr	r3, [r3]
  4dd374:	e1a0e00f 	mov	lr, pc
  4dd378:	e593f08c 	ldr	pc, [r3, #140]
  4dd37c:	e1a00006 	mov	r0, r6
  4dd380:	e1a01005 	mov	r1, r5
  4dd384:	ebfc5e04 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  4dd388:	e1a00005 	mov	r0, r5
  4dd38c:	ebfc5da4 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4dd390:	eaffff02 	b	4dcfa0 <_ZN4Boat18_handleDestructionEi+0x1f8>
  4dd394:	e51f0228 	ldr	r0, [pc, #-552]	; 4dd174 <_ZN4Boat18_handleDestructionEi+0x3cc>
  4dd398:	e3a010a6 	mov	r1, #166	; 0xa6
  4dd39c:	e51f222c 	ldr	r2, [pc, #-556]	; 4dd178 <_ZN4Boat18_handleDestructionEi+0x3d0>
  4dd3a0:	e51f322c 	ldr	r3, [pc, #-556]	; 4dd17c <_ZN4Boat18_handleDestructionEi+0x3d4>
  4dd3a4:	e08f0000 	add	r0, pc, r0
  4dd3a8:	e08f2002 	add	r2, pc, r2
  4dd3ac:	e08f3003 	add	r3, pc, r3
  4dd3b0:	ebfa4ff2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dd3b4:	e5953008 	ldr	r3, [r5, #8]
  4dd3b8:	eaffff41 	b	4dd0c4 <_ZN4Boat18_handleDestructionEi+0x31c>
  4dd3bc:	e51f0244 	ldr	r0, [pc, #-580]	; 4dd180 <_ZN4Boat18_handleDestructionEi+0x3d8>
  4dd3c0:	e3a010a6 	mov	r1, #166	; 0xa6
  4dd3c4:	e51f2248 	ldr	r2, [pc, #-584]	; 4dd184 <_ZN4Boat18_handleDestructionEi+0x3dc>
  4dd3c8:	e51f3248 	ldr	r3, [pc, #-584]	; 4dd188 <_ZN4Boat18_handleDestructionEi+0x3e0>
  4dd3cc:	e08f0000 	add	r0, pc, r0
  4dd3d0:	e08f2002 	add	r2, pc, r2
  4dd3d4:	e08f3003 	add	r3, pc, r3
  4dd3d8:	ebfa4fe8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dd3dc:	e5953008 	ldr	r3, [r5, #8]
  4dd3e0:	eaffff12 	b	4dd030 <_ZN4Boat18_handleDestructionEi+0x288>
  4dd3e4:	e59430dc 	ldr	r3, [r4, #220]
  4dd3e8:	e1a00003 	mov	r0, r3
  4dd3ec:	e5933000 	ldr	r3, [r3]
  4dd3f0:	e1a0e00f 	mov	lr, pc
  4dd3f4:	e593f090 	ldr	pc, [r3, #144]
  4dd3f8:	e250a000 	subs	sl, r0, #0	; 0x0
  4dd3fc:	daffffc8 	ble	4dd324 <_ZN4Boat18_handleDestructionEi+0x57c>
  4dd400:	e51f327c 	ldr	r3, [pc, #-636]	; 4dd18c <_ZN4Boat18_handleDestructionEi+0x3e4>
  4dd404:	e28d606c 	add	r6, sp, #108	; 0x6c
  4dd408:	e51f9280 	ldr	r9, [pc, #-640]	; 4dd190 <_ZN4Boat18_handleDestructionEi+0x3e8>
  4dd40c:	e1a08005 	mov	r8, r5
  4dd410:	e08f3003 	add	r3, pc, r3
  4dd414:	e58d3014 	str	r3, [sp, #20]
  4dd418:	e51f328c 	ldr	r3, [pc, #-652]	; 4dd194 <_ZN4Boat18_handleDestructionEi+0x3ec>
  4dd41c:	e08f9009 	add	r9, pc, r9
  4dd420:	e51fb290 	ldr	fp, [pc, #-656]	; 4dd198 <_ZN4Boat18_handleDestructionEi+0x3f0>
  4dd424:	e08f3003 	add	r3, pc, r3
  4dd428:	e58d3018 	str	r3, [sp, #24]
  4dd42c:	e51f3298 	ldr	r3, [pc, #-664]	; 4dd19c <_ZN4Boat18_handleDestructionEi+0x3f4>
  4dd430:	e08f3003 	add	r3, pc, r3
  4dd434:	e58d301c 	str	r3, [sp, #28]
  4dd438:	e59430dc 	ldr	r3, [r4, #220]
  4dd43c:	e1a02007 	mov	r2, r7
  4dd440:	e1a00006 	mov	r0, r6
  4dd444:	e2877001 	add	r7, r7, #1	; 0x1
  4dd448:	e1a01003 	mov	r1, r3
  4dd44c:	e5933000 	ldr	r3, [r3]
  4dd450:	e1a0e00f 	mov	lr, pc
  4dd454:	e593f08c 	ldr	pc, [r3, #140]
  4dd458:	e59d506c 	ldr	r5, [sp, #108]
  4dd45c:	e3550000 	cmp	r5, #0	; 0x0
  4dd460:	0a000011 	beq	4dd4ac <_ZN4Boat18_handleDestructionEi+0x704>
  4dd464:	e5950004 	ldr	r0, [r5, #4]
  4dd468:	e3500000 	cmp	r0, #0	; 0x0
  4dd46c:	0a00002e 	beq	4dd52c <_ZN4Boat18_handleDestructionEi+0x784>
  4dd470:	e1a01009 	mov	r1, r9
  4dd474:	eb09c314 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4dd478:	e35000ff 	cmp	r0, #255	; 0xff
  4dd47c:	e1a05000 	mov	r5, r0
  4dd480:	0a000009 	beq	4dd4ac <_ZN4Boat18_handleDestructionEi+0x704>
  4dd484:	e798200b 	ldr	r2, [r8, fp]
  4dd488:	e2801006 	add	r1, r0, #6	; 0x6
  4dd48c:	e59d306c 	ldr	r3, [sp, #108]
  4dd490:	e5922000 	ldr	r2, [r2]
  4dd494:	e5d22109 	ldrb	r2, [r2, #265]
  4dd498:	e3520000 	cmp	r2, #0	; 0x0
  4dd49c:	06ef5071 	uxtbeq	r5, r1
  4dd4a0:	e3530000 	cmp	r3, #0	; 0x0
  4dd4a4:	0a000005 	beq	4dd4c0 <_ZN4Boat18_handleDestructionEi+0x718>
  4dd4a8:	e5c35008 	strb	r5, [r3, #8]
  4dd4ac:	e1a00006 	mov	r0, r6
  4dd4b0:	ebfc5d5b 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4dd4b4:	e15a0007 	cmp	sl, r7
  4dd4b8:	1affffde 	bne	4dd438 <_ZN4Boat18_handleDestructionEi+0x690>
  4dd4bc:	eaffff98 	b	4dd324 <_ZN4Boat18_handleDestructionEi+0x57c>
  4dd4c0:	e59d301c 	ldr	r3, [sp, #28]
  4dd4c4:	e3a010a6 	mov	r1, #166	; 0xa6
  4dd4c8:	e59d0014 	ldr	r0, [sp, #20]
  4dd4cc:	e59d2018 	ldr	r2, [sp, #24]
  4dd4d0:	ebfa4faa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dd4d4:	e59d306c 	ldr	r3, [sp, #108]
  4dd4d8:	eafffff2 	b	4dd4a8 <_ZN4Boat18_handleDestructionEi+0x700>
  4dd4dc:	e51f0344 	ldr	r0, [pc, #-836]	; 4dd1a0 <_ZN4Boat18_handleDestructionEi+0x3f8>
  4dd4e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4dd4e4:	e51f2348 	ldr	r2, [pc, #-840]	; 4dd1a4 <_ZN4Boat18_handleDestructionEi+0x3fc>
  4dd4e8:	e51f3348 	ldr	r3, [pc, #-840]	; 4dd1a8 <_ZN4Boat18_handleDestructionEi+0x400>
  4dd4ec:	e08f0000 	add	r0, pc, r0
  4dd4f0:	e08f2002 	add	r2, pc, r2
  4dd4f4:	e08f3003 	add	r3, pc, r3
  4dd4f8:	ebfa4fa0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dd4fc:	e5953008 	ldr	r3, [r5, #8]
  4dd500:	eafffe50 	b	4dce48 <_ZN4Boat18_handleDestructionEi+0xa0>
  4dd504:	e51f0360 	ldr	r0, [pc, #-864]	; 4dd1ac <_ZN4Boat18_handleDestructionEi+0x404>
  4dd508:	e3a010a6 	mov	r1, #166	; 0xa6
  4dd50c:	e51f2364 	ldr	r2, [pc, #-868]	; 4dd1b0 <_ZN4Boat18_handleDestructionEi+0x408>
  4dd510:	e51f3364 	ldr	r3, [pc, #-868]	; 4dd1b4 <_ZN4Boat18_handleDestructionEi+0x40c>
  4dd514:	e08f0000 	add	r0, pc, r0
  4dd518:	e08f2002 	add	r2, pc, r2
  4dd51c:	e08f3003 	add	r3, pc, r3
  4dd520:	ebfa4f96 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dd524:	e5953008 	ldr	r3, [r5, #8]
  4dd528:	eafffe5f 	b	4dceac <_ZN4Boat18_handleDestructionEi+0x104>
  4dd52c:	e51f037c 	ldr	r0, [pc, #-892]	; 4dd1b8 <_ZN4Boat18_handleDestructionEi+0x410>
  4dd530:	e3a010a6 	mov	r1, #166	; 0xa6
  4dd534:	e51f2380 	ldr	r2, [pc, #-896]	; 4dd1bc <_ZN4Boat18_handleDestructionEi+0x414>
  4dd538:	e51f3380 	ldr	r3, [pc, #-896]	; 4dd1c0 <_ZN4Boat18_handleDestructionEi+0x418>
  4dd53c:	e08f0000 	add	r0, pc, r0
  4dd540:	e08f2002 	add	r2, pc, r2
  4dd544:	e08f3003 	add	r3, pc, r3
  4dd548:	ebfa4f8c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4dd54c:	e5950004 	ldr	r0, [r5, #4]
  4dd550:	eaffffc6 	b	4dd470 <_ZN4Boat18_handleDestructionEi+0x6c8>
  4dd554:	ebff1e61 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  4dd558:	e1a01006 	mov	r1, r6
  4dd55c:	e3a02001 	mov	r2, #1	; 0x1
  4dd560:	ebff2250 	bl	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  4dd564:	eaffff6a 	b	4dd314 <_ZN4Boat18_handleDestructionEi+0x56c>
