/* _ZN12SlideControl12processTouchEl
 * SlideControl::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1290
 * Address: 0x00439dac  Size: 0x3c0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1290
 * Status: analysis listing
 */

00439dac <_ZN12SlideControl12processTouchEl>:
  439dac:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  439db0:	ed2d8b02 	vstmdb	sp!, {d8}
  439db4:	e59f5394 	ldr	r5, [pc, #916]	; 43a150 <_ZN12SlideControl12processTouchEl+0x3a4>
  439db8:	eddf7ae3 	flds	s15, [pc, #908]
  439dbc:	e59f3390 	ldr	r3, [pc, #912]	; 43a154 <_ZN12SlideControl12processTouchEl+0x3a8>
  439dc0:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  439dc4:	e08f5005 	add	r5, pc, r5
  439dc8:	e1a04000 	mov	r4, r0
  439dcc:	e1a06001 	mov	r6, r1
  439dd0:	e28d2020 	add	r2, sp, #32	; 0x20
  439dd4:	e7953003 	ldr	r3, [r5, r3]
  439dd8:	e28d1024 	add	r1, sp, #36	; 0x24
  439ddc:	edcd7a08 	fsts	s15, [sp, #32]
  439de0:	edcd7a09 	fsts	s15, [sp, #36]
  439de4:	e5930000 	ldr	r0, [r3]
  439de8:	ebfd7b11 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  439dec:	e5943024 	ldr	r3, [r4, #36]
  439df0:	e3130001 	tst	r3, #1	; 0x1
  439df4:	0a000054 	beq	439f4c <_ZN12SlideControl12processTouchEl+0x1a0>
  439df8:	e59f3358 	ldr	r3, [pc, #856]	; 43a158 <_ZN12SlideControl12processTouchEl+0x3ac>
  439dfc:	e1a01006 	mov	r1, r6
  439e00:	e7953003 	ldr	r3, [r5, r3]
  439e04:	e5937000 	ldr	r7, [r3]
  439e08:	e1a00007 	mov	r0, r7
  439e0c:	e5973000 	ldr	r3, [r7]
  439e10:	e1a0e00f 	mov	lr, pc
  439e14:	e593f03c 	ldr	pc, [r3, #60]
  439e18:	e2508000 	subs	r8, r0, #0	; 0x0
  439e1c:	0a0000a2 	beq	43a0ac <_ZN12SlideControl12processTouchEl+0x300>
  439e20:	e5973000 	ldr	r3, [r7]
  439e24:	e1a00007 	mov	r0, r7
  439e28:	e1a01006 	mov	r1, r6
  439e2c:	e1a0e00f 	mov	lr, pc
  439e30:	e593f044 	ldr	pc, [r3, #68]
  439e34:	e5d43092 	ldrb	r3, [r4, #146]
  439e38:	e3530000 	cmp	r3, #0	; 0x0
  439e3c:	0a00004b 	beq	439f70 <_ZN12SlideControl12processTouchEl+0x1c4>
  439e40:	e1d8c0f2 	ldrsh	ip, [r8, #2]
  439e44:	eddd7a08 	flds	s15, [sp, #32]
  439e48:	e1d820f0 	ldrsh	r2, [r8]
  439e4c:	e1d010f2 	ldrsh	r1, [r0, #2]
  439e50:	e1d030f0 	ldrsh	r3, [r0]
  439e54:	e061100c 	rsb	r1, r1, ip
  439e58:	ee071a10 	fmsr	s14, r1
  439e5c:	e0633002 	rsb	r3, r3, r2
  439e60:	eeb87ac7 	fsitos	s14, s14
  439e64:	ee063a90 	fmsr	s13, r3
  439e68:	eef86ae6 	fsitos	s13, s13
  439e6c:	ee877a27 	fdivs	s14, s14, s15
  439e70:	eddd7a09 	flds	s15, [sp, #36]
  439e74:	eec67aa7 	fdivs	s15, s13, s15
  439e78:	eebd7ac7 	ftosizs	s14, s14
  439e7c:	eefd7ae7 	ftosizs	s15, s15
  439e80:	ee178a10 	fmrs	r8, s14
  439e84:	ee176a90 	fmrs	r6, s15
  439e88:	e5943078 	ldr	r3, [r4, #120]
  439e8c:	e3530000 	cmp	r3, #0	; 0x0
  439e90:	01a08003 	moveq	r8, r3
  439e94:	0a000001 	beq	439ea0 <_ZN12SlideControl12processTouchEl+0xf4>
  439e98:	e3530001 	cmp	r3, #1	; 0x1
  439e9c:	03a06000 	moveq	r6, #0	; 0x0
  439ea0:	e1982006 	orrs	r2, r8, r6
  439ea4:	0a00002e 	beq	439f64 <_ZN12SlideControl12processTouchEl+0x1b8>
  439ea8:	e3530000 	cmp	r3, #0	; 0x0
  439eac:	0a00004b 	beq	439fe0 <_ZN12SlideControl12processTouchEl+0x234>
  439eb0:	e3580000 	cmp	r8, #0	; 0x0
  439eb4:	ba000081 	blt	43a0c0 <_ZN12SlideControl12processTouchEl+0x314>
  439eb8:	e5947074 	ldr	r7, [r4, #116]
  439ebc:	e3a02000 	mov	r2, #0	; 0x0
  439ec0:	e5c42090 	strb	r2, [r4, #144]
  439ec4:	e1580007 	cmp	r8, r7
  439ec8:	de077a10 	fmsrle	s14, r7
  439ecc:	de068a90 	fmsrle	s13, r8
  439ed0:	d1a07008 	movle	r7, r8
  439ed4:	def87ac7 	fsitosle	s15, s14
  439ed8:	deb87ae6 	fsitosle	s14, s13
  439edc:	dec77a27 	fdivsle	s15, s14, s15
  439ee0:	cef77a00 	fconstsgt	s15, #112
  439ee4:	edc47a1f 	fsts	s15, [r4, #124]
  439ee8:	e3530000 	cmp	r3, #0	; 0x0
  439eec:	1a00005c 	bne	43a064 <_ZN12SlideControl12processTouchEl+0x2b8>
  439ef0:	ebfd5aed 	bl	390aac <_ZN12EventManager11getInstanceEv>
  439ef4:	e59f3260 	ldr	r3, [pc, #608]	; 43a15c <_ZN12SlideControl12processTouchEl+0x3b0>
  439ef8:	e5d42091 	ldrb	r2, [r4, #145]
  439efc:	e28d1010 	add	r1, sp, #16	; 0x10
  439f00:	edd47a1f 	flds	s15, [r4, #124]
  439f04:	edcd7a07 	fsts	s15, [sp, #28]
  439f08:	e7953003 	ldr	r3, [r5, r3]
  439f0c:	e5cd2018 	strb	r2, [sp, #24]
  439f10:	e3a02009 	mov	r2, #9	; 0x9
  439f14:	e2833008 	add	r3, r3, #8	; 0x8
  439f18:	e58d2014 	str	r2, [sp, #20]
  439f1c:	e58d3010 	str	r3, [sp, #16]
  439f20:	eb063be4 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  439f24:	e59f3234 	ldr	r3, [pc, #564]	; 43a160 <_ZN12SlideControl12processTouchEl+0x3b4>
  439f28:	e7953003 	ldr	r3, [r5, r3]
  439f2c:	e2833008 	add	r3, r3, #8	; 0x8
  439f30:	e58d3010 	str	r3, [sp, #16]
  439f34:	ee076a90 	fmsr	s15, r6
  439f38:	ee067a90 	fmsr	s13, r7
  439f3c:	eeb87ae7 	fsitos	s14, s15
  439f40:	eef87ae6 	fsitos	s15, s13
  439f44:	ed847a20 	fsts	s14, [r4, #128]
  439f48:	edc47a21 	fsts	s15, [r4, #132]
  439f4c:	e5943000 	ldr	r3, [r4]
  439f50:	e1a00004 	mov	r0, r4
  439f54:	e1a0e00f 	mov	lr, pc
  439f58:	e593f018 	ldr	pc, [r3, #24]
  439f5c:	e3500000 	cmp	r0, #0	; 0x0
  439f60:	1a000015 	bne	439fbc <_ZN12SlideControl12processTouchEl+0x210>
  439f64:	e28dd02c 	add	sp, sp, #44	; 0x2c
  439f68:	ecbd8b02 	vldmia	sp!, {d8}
  439f6c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  439f70:	e1d820f2 	ldrsh	r2, [r8, #2]
  439f74:	ee072a10 	fmsr	s14, r2
  439f78:	e1d880f0 	ldrsh	r8, [r8]
  439f7c:	eeb87ac7 	fsitos	s14, s14
  439f80:	ee078a90 	fmsr	s15, r8
  439f84:	eddd6a09 	flds	s13, [sp, #36]
  439f88:	ed9d6a08 	flds	s12, [sp, #32]
  439f8c:	edd45a22 	flds	s11, [r4, #136]
  439f90:	ed945a23 	flds	s10, [r4, #140]
  439f94:	eef87ae7 	fsitos	s15, s15
  439f98:	ee067a45 	fnmacs	s14, s12, s10
  439f9c:	ee467ae5 	fnmacs	s15, s13, s11
  439fa0:	ee877a06 	fdivs	s14, s14, s12
  439fa4:	eec77aa6 	fdivs	s15, s15, s13
  439fa8:	eebd7ac7 	ftosizs	s14, s14
  439fac:	eefd7ae7 	ftosizs	s15, s15
  439fb0:	ee178a10 	fmrs	r8, s14
  439fb4:	ee176a90 	fmrs	r6, s15
  439fb8:	eaffffb2 	b	439e88 <_ZN12SlideControl12processTouchEl+0xdc>
  439fbc:	e5943000 	ldr	r3, [r4]
  439fc0:	e1a00004 	mov	r0, r4
  439fc4:	e1a0e00f 	mov	lr, pc
  439fc8:	e593f020 	ldr	pc, [r3, #32]
  439fcc:	e3500000 	cmp	r0, #0	; 0x0
  439fd0:	05943024 	ldreq	r3, [r4, #36]
  439fd4:	03833002 	orreq	r3, r3, #2	; 0x2
  439fd8:	05843024 	streq	r3, [r4, #36]
  439fdc:	eaffffe0 	b	439f64 <_ZN12SlideControl12processTouchEl+0x1b8>
  439fe0:	e3560000 	cmp	r6, #0	; 0x0
  439fe4:	ba000044 	blt	43a0fc <_ZN12SlideControl12processTouchEl+0x350>
  439fe8:	e594a06c 	ldr	sl, [r4, #108]
  439fec:	e3a03001 	mov	r3, #1	; 0x1
  439ff0:	e5c43091 	strb	r3, [r4, #145]
  439ff4:	e156000a 	cmp	r6, sl
  439ff8:	ceb78a00 	fconstsgt	s16, #112
  439ffc:	cd848a1f 	fstsgt	s16, [r4, #124]
  43a000:	ca00000a 	bgt	43a030 <_ZN12SlideControl12processTouchEl+0x284>
  43a004:	ee07aa10 	fmsr	s14, sl
  43a008:	ee066a90 	fmsr	s13, r6
  43a00c:	eef87ac7 	fsitos	s15, s14
  43a010:	e1a0a006 	mov	sl, r6
  43a014:	eeb87ae6 	fsitos	s14, s13
  43a018:	ee878a27 	fdivs	s16, s14, s15
  43a01c:	eeb58ac0 	fcmpezs	s16
  43a020:	eef1fa10 	fmstat
  43a024:	deb17a47 	fnegsle	s14, s14
  43a028:	de878a27 	fdivsle	s16, s14, s15
  43a02c:	ed848a1f 	fsts	s16, [r4, #124]
  43a030:	ebfd5a75 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  43a034:	eeb77a00 	fconsts	s14, #112
  43a038:	e5943078 	ldr	r3, [r4, #120]
  43a03c:	e1a07008 	mov	r7, r8
  43a040:	e1a0600a 	mov	r6, sl
  43a044:	edd07a18 	flds	s15, [r0, #96]
  43a048:	ee687a27 	fmuls	s15, s16, s15
  43a04c:	eef47ac7 	fcmpes	s15, s14
  43a050:	edc47a1f 	fsts	s15, [r4, #124]
  43a054:	eef1fa10 	fmstat
  43a058:	cd847a1f 	fstsgt	s14, [r4, #124]
  43a05c:	e3530000 	cmp	r3, #0	; 0x0
  43a060:	0affffa2 	beq	439ef0 <_ZN12SlideControl12processTouchEl+0x144>
  43a064:	ebfd5a90 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43a068:	e59f30f4 	ldr	r3, [pc, #244]	; 43a164 <_ZN12SlideControl12processTouchEl+0x3b8>
  43a06c:	e5d42090 	ldrb	r2, [r4, #144]
  43a070:	e1a0100d 	mov	r1, sp
  43a074:	edd47a1f 	flds	s15, [r4, #124]
  43a078:	edcd7a03 	fsts	s15, [sp, #12]
  43a07c:	e7953003 	ldr	r3, [r5, r3]
  43a080:	e5cd2008 	strb	r2, [sp, #8]
  43a084:	e3a0200b 	mov	r2, #11	; 0xb
  43a088:	e2833008 	add	r3, r3, #8	; 0x8
  43a08c:	e58d2004 	str	r2, [sp, #4]
  43a090:	e58d3000 	str	r3, [sp]
  43a094:	eb063b87 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43a098:	e59f30c0 	ldr	r3, [pc, #192]	; 43a160 <_ZN12SlideControl12processTouchEl+0x3b4>
  43a09c:	e7953003 	ldr	r3, [r5, r3]
  43a0a0:	e2833008 	add	r3, r3, #8	; 0x8
  43a0a4:	e58d3000 	str	r3, [sp]
  43a0a8:	eaffffa1 	b	439f34 <_ZN12SlideControl12processTouchEl+0x188>
  43a0ac:	e59f00b4 	ldr	r0, [pc, #180]	; 43a168 <_ZN12SlideControl12processTouchEl+0x3bc>
  43a0b0:	e1a01006 	mov	r1, r6
  43a0b4:	e08f0000 	add	r0, pc, r0
  43a0b8:	eb132b92 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  43a0bc:	eaffffa8 	b	439f64 <_ZN12SlideControl12processTouchEl+0x1b8>
  43a0c0:	e5942070 	ldr	r2, [r4, #112]
  43a0c4:	e2681000 	rsb	r1, r8, #0	; 0x0
  43a0c8:	e3a00001 	mov	r0, #1	; 0x1
  43a0cc:	e5c40090 	strb	r0, [r4, #144]
  43a0d0:	e1510002 	cmp	r1, r2
  43a0d4:	de071a90 	fmsrle	s15, r1
  43a0d8:	de062a90 	fmsrle	s13, r2
  43a0dc:	c2627000 	rsbgt	r7, r2, #0	; 0x0
  43a0e0:	deb87ae7 	fsitosle	s14, s15
  43a0e4:	d1a07008 	movle	r7, r8
  43a0e8:	def87ae6 	fsitosle	s15, s13
  43a0ec:	dec77a27 	fdivsle	s15, s14, s15
  43a0f0:	cef77a00 	fconstsgt	s15, #112
  43a0f4:	edc47a1f 	fsts	s15, [r4, #124]
  43a0f8:	eaffff7a 	b	439ee8 <_ZN12SlideControl12processTouchEl+0x13c>
  43a0fc:	e594a068 	ldr	sl, [r4, #104]
  43a100:	e2662000 	rsb	r2, r6, #0	; 0x0
  43a104:	e5c43091 	strb	r3, [r4, #145]
  43a108:	e15a0002 	cmp	sl, r2
  43a10c:	b26aa000 	rsblt	sl, sl, #0	; 0x0
  43a110:	beb78a00 	fconstslt	s16, #112
  43a114:	bd848a1f 	fstslt	s16, [r4, #124]
  43a118:	baffffc4 	blt	43a030 <_ZN12SlideControl12processTouchEl+0x284>
  43a11c:	ee06aa90 	fmsr	s13, sl
  43a120:	eef87ae6 	fsitos	s15, s13
  43a124:	ee066a90 	fmsr	s13, r6
  43a128:	e1a0a006 	mov	sl, r6
  43a12c:	eeb87ae6 	fsitos	s14, s13
  43a130:	ee878a27 	fdivs	s16, s14, s15
  43a134:	eeb58ac0 	fcmpezs	s16
  43a138:	eef1fa10 	fmstat
  43a13c:	deb17a47 	fnegsle	s14, s14
  43a140:	de878a27 	fdivsle	s16, s14, s15
  43a144:	ed848a1f 	fsts	s16, [r4, #124]
  43a148:	eaffffb8 	b	43a030 <_ZN12SlideControl12processTouchEl+0x284>
  43a14c:	00000000 	.word	0x00000000
  43a150:	00a4b6e0 	.word	0x00a4b6e0
  43a154:	000047e0 	.word	0x000047e0
  43a158:	00000654 	.word	0x00000654
  43a15c:	00001a98 	.word	0x00001a98
  43a160:	00000b74 	.word	0x00000b74
  43a164:	00003a04 	.word	0x00003a04
  43a168:	008fc648 	.word	0x008fc648
