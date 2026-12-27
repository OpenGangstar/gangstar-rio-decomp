/* _ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli
 * TouchScreenBase::touchMoved(glf::Point<short> const&, long, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21713
 * Address: 0x0052faac  Size: 0x8b4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21713
 * Status: analysis listing
 */

0052faac <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli>:
  52faac:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  52fab0:	ed2d8b02 	vstmdb	sp!, {d8}
  52fab4:	e59f4784 	ldr	r4, [pc, #1924]	; 530240 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x794>
  52fab8:	e59f5784 	ldr	r5, [pc, #1924]	; 530244 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x798>
  52fabc:	e1a06003 	mov	r6, r3
  52fac0:	e08f4004 	add	r4, pc, r4
  52fac4:	e1a08001 	mov	r8, r1
  52fac8:	e59f1778 	ldr	r1, [pc, #1912]	; 530248 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x79c>
  52facc:	e24dd078 	sub	sp, sp, #120	; 0x78
  52fad0:	e7943005 	ldr	r3, [r4, r5]
  52fad4:	e1a0a002 	mov	sl, r2
  52fad8:	e08f1001 	add	r1, pc, r1
  52fadc:	e1a07000 	mov	r7, r0
  52fae0:	e5933000 	ldr	r3, [r3]
  52fae4:	e58d3074 	str	r3, [sp, #116]
  52fae8:	ebfffea9 	bl	52f594 <_ZNK15TouchScreenBase6_traceEPKc>
  52faec:	e2463001 	sub	r3, r6, #1	; 0x1
  52faf0:	e3530001 	cmp	r3, #1	; 0x1
  52faf4:	9a000030 	bls	52fbbc <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x110>
  52faf8:	e1a0318a 	lsl	r3, sl, #3
  52fafc:	e063630a 	rsb	r6, r3, sl, lsl #6
  52fb00:	e0876006 	add	r6, r7, r6
  52fb04:	e5d62034 	ldrb	r2, [r6, #52]
  52fb08:	e3520000 	cmp	r2, #0	; 0x0
  52fb0c:	0a000022 	beq	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  52fb10:	e06aa003 	rsb	sl, sl, r3
  52fb14:	e1a01008 	mov	r1, r8
  52fb18:	e28aa001 	add	sl, sl, #1	; 0x1
  52fb1c:	e3a02004 	mov	r2, #4	; 0x4
  52fb20:	e1a0a18a 	lsl	sl, sl, #3
  52fb24:	e087800a 	add	r8, r7, sl
  52fb28:	e0880002 	add	r0, r8, r2
  52fb2c:	e5983004 	ldr	r3, [r8, #4]
  52fb30:	e5863018 	str	r3, [r6, #24]
  52fb34:	ebf9051e 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  52fb38:	e3a02f72 	mov	r2, #456	; 0x1c8
  52fb3c:	e0822007 	add	r2, r2, r7
  52fb40:	e2863028 	add	r3, r6, #40	; 0x28
  52fb44:	ed927b00 	vldr	d7, [r2]
  52fb48:	ed867b08 	vstr	d7, [r6, #32]
  52fb4c:	e5932004 	ldr	r2, [r3, #4]
  52fb50:	e2822001 	add	r2, r2, #1	; 0x1
  52fb54:	e5832004 	str	r2, [r3, #4]
  52fb58:	e19700fa 	ldrsh	r0, [r7, sl]
  52fb5c:	e1d810f4 	ldrsh	r1, [r8, #4]
  52fb60:	e1d830f6 	ldrsh	r3, [r8, #6]
  52fb64:	e1d8c0f2 	ldrsh	ip, [r8, #2]
  52fb68:	e0612000 	rsb	r2, r1, r0
  52fb6c:	e063300c 	rsb	r3, r3, ip
  52fb70:	e0020292 	mul	r2, r2, r2
  52fb74:	e0232393 	mla	r3, r3, r3, r2
  52fb78:	e353008f 	cmp	r3, #143	; 0x8f
  52fb7c:	da000006 	ble	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  52fb80:	e5963030 	ldr	r3, [r6, #48]
  52fb84:	e3530000 	cmp	r3, #0	; 0x0
  52fb88:	1a000003 	bne	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  52fb8c:	e1500001 	cmp	r0, r1
  52fb90:	b3a03002 	movlt	r3, #2	; 0x2
  52fb94:	a3a03001 	movge	r3, #1	; 0x1
  52fb98:	e5863030 	str	r3, [r6, #48]
  52fb9c:	e7943005 	ldr	r3, [r4, r5]
  52fba0:	e59d2074 	ldr	r2, [sp, #116]
  52fba4:	e5933000 	ldr	r3, [r3]
  52fba8:	e1520003 	cmp	r2, r3
  52fbac:	1a0001e5 	bne	530348 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x89c>
  52fbb0:	e28dd078 	add	sp, sp, #120	; 0x78
  52fbb4:	ecbd8b02 	vldmia	sp!, {d8}
  52fbb8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  52fbbc:	e3560001 	cmp	r6, #1	; 0x1
  52fbc0:	0a000046 	beq	52fce0 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x234>
  52fbc4:	e59f3680 	ldr	r3, [pc, #1664]	; 53024c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7a0>
  52fbc8:	e7943003 	ldr	r3, [r4, r3]
  52fbcc:	e5930000 	ldr	r0, [r3]
  52fbd0:	ebf98756 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  52fbd4:	e2509000 	subs	r9, r0, #0	; 0x0
  52fbd8:	1a0000a6 	bne	52fe78 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x3cc>
  52fbdc:	e59f766c 	ldr	r7, [pc, #1644]	; 530250 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7a4>
  52fbe0:	e1d8c0f0 	ldrsh	ip, [r8]
  52fbe4:	e59f6668 	ldr	r6, [pc, #1640]	; 530254 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7a8>
  52fbe8:	e7941007 	ldr	r1, [r4, r7]
  52fbec:	e1d820f2 	ldrsh	r2, [r8, #2]
  52fbf0:	e7943006 	ldr	r3, [r4, r6]
  52fbf4:	e5911000 	ldr	r1, [r1]
  52fbf8:	e061100c 	rsb	r1, r1, ip
  52fbfc:	ee071a10 	fmsr	s14, r1
  52fc00:	eeb87ac7 	fsitos	s14, s14
  52fc04:	e5933000 	ldr	r3, [r3]
  52fc08:	e0633002 	rsb	r3, r3, r2
  52fc0c:	ee073a90 	fmsr	s15, r3
  52fc10:	eefd6ac7 	ftosizs	s13, s14
  52fc14:	ee163a90 	fmrs	r3, s13
  52fc18:	e3530000 	cmp	r3, #0	; 0x0
  52fc1c:	b2633000 	rsblt	r3, r3, #0	; 0x0
  52fc20:	e3530001 	cmp	r3, #1	; 0x1
  52fc24:	eef87ae7 	fsitos	s15, s15
  52fc28:	1e377a07 	faddsne	s14, s14, s14
  52fc2c:	1ebd7ac7 	ftosizsne	s14, s14
  52fc30:	1e179a10 	fmrsne	r9, s14
  52fc34:	eebd7ae7 	ftosizs	s14, s15
  52fc38:	ee173a10 	fmrs	r3, s14
  52fc3c:	e3530000 	cmp	r3, #0	; 0x0
  52fc40:	b2633000 	rsblt	r3, r3, #0	; 0x0
  52fc44:	e3530001 	cmp	r3, #1	; 0x1
  52fc48:	03a0a000 	moveq	sl, #0	; 0x0
  52fc4c:	1e777aa7 	faddsne	s15, s15, s15
  52fc50:	1efd7ae7 	ftosizsne	s15, s15
  52fc54:	1e17aa90 	fmrsne	sl, s15
  52fc58:	ebf96ba6 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  52fc5c:	e3a02001 	mov	r2, #1	; 0x1
  52fc60:	e59030bc 	ldr	r3, [r0, #188]
  52fc64:	e5c3206a 	strb	r2, [r3, #106]
  52fc68:	ebff464d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  52fc6c:	e1a01009 	mov	r1, r9
  52fc70:	e1a0200a 	mov	r2, sl
  52fc74:	e590301c 	ldr	r3, [r0, #28]
  52fc78:	e1a00003 	mov	r0, r3
  52fc7c:	e5933000 	ldr	r3, [r3]
  52fc80:	e1a0e00f 	mov	lr, pc
  52fc84:	e593f028 	ldr	pc, [r3, #40]
  52fc88:	e1d810f0 	ldrsh	r1, [r8]
  52fc8c:	e7943007 	ldr	r3, [r4, r7]
  52fc90:	e7942006 	ldr	r2, [r4, r6]
  52fc94:	e5831000 	str	r1, [r3]
  52fc98:	e59f35b8 	ldr	r3, [pc, #1464]	; 530258 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7ac>
  52fc9c:	e1d810f2 	ldrsh	r1, [r8, #2]
  52fca0:	e7943003 	ldr	r3, [r4, r3]
  52fca4:	e5821000 	str	r1, [r2]
  52fca8:	e59f25ac 	ldr	r2, [pc, #1452]	; 53025c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7b0>
  52fcac:	e8931040 	ldm	r3, {r6, ip}
  52fcb0:	e1d800f0 	ldrsh	r0, [r8]
  52fcb4:	e1d810f2 	ldrsh	r1, [r8, #2]
  52fcb8:	e7942002 	ldr	r2, [r4, r2]
  52fcbc:	e0600006 	rsb	r0, r0, r6
  52fcc0:	e061100c 	rsb	r1, r1, ip
  52fcc4:	e1a00100 	lsl	r0, r0, #2
  52fcc8:	e1a01101 	lsl	r1, r1, #2
  52fccc:	e8820003 	stm	r2, {r0, r1}
  52fcd0:	e1d810f0 	ldrsh	r1, [r8]
  52fcd4:	e1d820f2 	ldrsh	r2, [r8, #2]
  52fcd8:	e8830006 	stm	r3, {r1, r2}
  52fcdc:	eaffffae 	b	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  52fce0:	e59f3578 	ldr	r3, [pc, #1400]	; 530260 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7b4>
  52fce4:	e7943003 	ldr	r3, [r4, r3]
  52fce8:	e5d33000 	ldrb	r3, [r3]
  52fcec:	e3530000 	cmp	r3, #0	; 0x0
  52fcf0:	1a000004 	bne	52fd08 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x25c>
  52fcf4:	e59f3568 	ldr	r3, [pc, #1384]	; 530264 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7b8>
  52fcf8:	e7943003 	ldr	r3, [r4, r3]
  52fcfc:	e5d33000 	ldrb	r3, [r3]
  52fd00:	e3530000 	cmp	r3, #0	; 0x0
  52fd04:	0a000020 	beq	52fd8c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x2e0>
  52fd08:	e1d830f2 	ldrsh	r3, [r8, #2]
  52fd0c:	e30f1da2 	movw	r1, #64930	; 0xfda2
  52fd10:	e28d6004 	add	r6, sp, #4	; 0x4
  52fd14:	e34f1fff 	movt	r1, #65535	; 0xffff
  52fd18:	e0631001 	rsb	r1, r3, r1
  52fd1c:	e1a00006 	mov	r0, r6
  52fd20:	ebffc882 	bl	521f30 <_ZN7gameswf7ASValueC1Ei>
  52fd24:	e1d810f0 	ldrsh	r1, [r8]
  52fd28:	e286000c 	add	r0, r6, #12	; 0xc
  52fd2c:	ebffc87f 	bl	521f30 <_ZN7gameswf7ASValueC1Ei>
  52fd30:	ebf98335 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52fd34:	e5903018 	ldr	r3, [r0, #24]
  52fd38:	e3530000 	cmp	r3, #0	; 0x0
  52fd3c:	0a000073 	beq	52ff10 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x464>
  52fd40:	ebf98331 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52fd44:	e28d7050 	add	r7, sp, #80	; 0x50
  52fd48:	e5903018 	ldr	r3, [r0, #24]
  52fd4c:	e1a00007 	mov	r0, r7
  52fd50:	e5931004 	ldr	r1, [r3, #4]
  52fd54:	eb13b9ab 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  52fd58:	e59f1508 	ldr	r1, [pc, #1288]	; 530268 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7bc>
  52fd5c:	e1a00007 	mov	r0, r7
  52fd60:	e1a02006 	mov	r2, r6
  52fd64:	e08f1001 	add	r1, pc, r1
  52fd68:	e3a03002 	mov	r3, #2	; 0x2
  52fd6c:	eb11ab6e 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  52fd70:	e1a00007 	mov	r0, r7
  52fd74:	eb11a71b 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  52fd78:	e286000c 	add	r0, r6, #12	; 0xc
  52fd7c:	eb13a2d1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  52fd80:	e1a00006 	mov	r0, r6
  52fd84:	eb13a2cf 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  52fd88:	eaffff83 	b	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  52fd8c:	e59f74d8 	ldr	r7, [pc, #1240]	; 53026c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7c0>
  52fd90:	e7946007 	ldr	r6, [r4, r7]
  52fd94:	e5963000 	ldr	r3, [r6]
  52fd98:	e1a00003 	mov	r0, r3
  52fd9c:	e5933000 	ldr	r3, [r3]
  52fda0:	e1a0e00f 	mov	lr, pc
  52fda4:	e593f140 	ldr	pc, [r3, #320]
  52fda8:	e3500000 	cmp	r0, #0	; 0x0
  52fdac:	0a00008e 	beq	52ffec <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x540>
  52fdb0:	e5963000 	ldr	r3, [r6]
  52fdb4:	e1a00003 	mov	r0, r3
  52fdb8:	e5933000 	ldr	r3, [r3]
  52fdbc:	e1a0e00f 	mov	lr, pc
  52fdc0:	e593f140 	ldr	pc, [r3, #320]
  52fdc4:	e59f34a4 	ldr	r3, [pc, #1188]	; 530270 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7c4>
  52fdc8:	e7943003 	ldr	r3, [r4, r3]
  52fdcc:	e5933010 	ldr	r3, [r3, #16]
  52fdd0:	e5902050 	ldr	r2, [r0, #80]
  52fdd4:	e1a01302 	lsl	r1, r2, #6
  52fdd8:	e0412182 	sub	r2, r1, r2, lsl #3
  52fddc:	e0833002 	add	r3, r3, r2
  52fde0:	e5933010 	ldr	r3, [r3, #16]
  52fde4:	e3530007 	cmp	r3, #7	; 0x7
  52fde8:	1a00005b 	bne	52ff5c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x4b0>
  52fdec:	e1d820f0 	ldrsh	r2, [r8]
  52fdf0:	e3083e39 	movw	r3, #36409	; 0x8e39
  52fdf4:	e34338e3 	movt	r3, #14563	; 0x38e3
  52fdf8:	e59f1474 	ldr	r1, [pc, #1140]	; 530274 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7c8>
  52fdfc:	e0c30293 	smull	r0, r3, r3, r2
  52fe00:	e1a02fc2 	asr	r2, r2, #31
  52fe04:	e7941001 	ldr	r1, [r4, r1]
  52fe08:	e0623243 	rsb	r3, r2, r3, asr #4
  52fe0c:	e6bf3073 	sxth	r3, r3
  52fe10:	e2433002 	sub	r3, r3, #2	; 0x2
  52fe14:	e5813000 	str	r3, [r1]
  52fe18:	e3530000 	cmp	r3, #0	; 0x0
  52fe1c:	0a0000dd 	beq	530198 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x6ec>
  52fe20:	e1d820f2 	ldrsh	r2, [r8, #2]
  52fe24:	e3083e39 	movw	r3, #36409	; 0x8e39
  52fe28:	e34338e3 	movt	r3, #14563	; 0x38e3
  52fe2c:	e0c31293 	smull	r1, r3, r3, r2
  52fe30:	e1a02fc2 	asr	r2, r2, #31
  52fe34:	e59f143c 	ldr	r1, [pc, #1084]	; 530278 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7cc>
  52fe38:	e7941001 	ldr	r1, [r4, r1]
  52fe3c:	e0623243 	rsb	r3, r2, r3, asr #4
  52fe40:	e6bf3073 	sxth	r3, r3
  52fe44:	e2433002 	sub	r3, r3, #2	; 0x2
  52fe48:	e5813000 	str	r3, [r1]
  52fe4c:	e3530000 	cmp	r3, #0	; 0x0
  52fe50:	1affff51 	bne	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  52fe54:	e7943007 	ldr	r3, [r4, r7]
  52fe58:	e5933000 	ldr	r3, [r3]
  52fe5c:	e1a00003 	mov	r0, r3
  52fe60:	e5933000 	ldr	r3, [r3]
  52fe64:	e1a0e00f 	mov	lr, pc
  52fe68:	e593f140 	ldr	pc, [r3, #320]
  52fe6c:	eddf7aef 	flds	s15, [pc, #956]
  52fe70:	edc07a25 	fsts	s15, [r0, #148]
  52fe74:	eaffff48 	b	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  52fe78:	e59f23d0 	ldr	r2, [pc, #976]	; 530250 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7a4>
  52fe7c:	e3a03000 	mov	r3, #0	; 0x0
  52fe80:	e1d800f0 	ldrsh	r0, [r8]
  52fe84:	ee080a90 	fmsr	s17, r0
  52fe88:	e1d800f2 	ldrsh	r0, [r8, #2]
  52fe8c:	ee080a10 	fmsr	s16, r0
  52fe90:	e7941002 	ldr	r1, [r4, r2]
  52fe94:	eef88ae8 	fsitos	s17, s17
  52fe98:	e59f23b4 	ldr	r2, [pc, #948]	; 530254 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7a8>
  52fe9c:	e5813000 	str	r3, [r1]
  52fea0:	e7942002 	ldr	r2, [r4, r2]
  52fea4:	e5823000 	str	r3, [r2]
  52fea8:	eeb88ac8 	fsitos	s16, s16
  52feac:	ebf96b11 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  52feb0:	e3a02001 	mov	r2, #1	; 0x1
  52feb4:	e59030bc 	ldr	r3, [r0, #188]
  52feb8:	e5c3206a 	strb	r2, [r3, #106]
  52febc:	ebff45b8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  52fec0:	eef37a04 	fconsts	s15, #52
  52fec4:	ee287a27 	fmuls	s14, s16, s15
  52fec8:	ee687aa7 	fmuls	s15, s17, s15
  52fecc:	e590301c 	ldr	r3, [r0, #28]
  52fed0:	eefd7ae7 	ftosizs	s15, s15
  52fed4:	e1a00003 	mov	r0, r3
  52fed8:	e5933000 	ldr	r3, [r3]
  52fedc:	eebd7ac7 	ftosizs	s14, s14
  52fee0:	ee171a90 	fmrs	r1, s15
  52fee4:	ee172a10 	fmrs	r2, s14
  52fee8:	e1a0e00f 	mov	lr, pc
  52feec:	e593f028 	ldr	pc, [r3, #40]
  52fef0:	e59f3360 	ldr	r3, [pc, #864]	; 530258 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7ac>
  52fef4:	e59f2360 	ldr	r2, [pc, #864]	; 53025c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7b0>
  52fef8:	e1d800f0 	ldrsh	r0, [r8]
  52fefc:	e7943003 	ldr	r3, [r4, r3]
  52ff00:	e1d810f2 	ldrsh	r1, [r8, #2]
  52ff04:	e7942002 	ldr	r2, [r4, r2]
  52ff08:	e8931040 	ldm	r3, {r6, ip}
  52ff0c:	eaffff6a 	b	52fcbc <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x210>
  52ff10:	ebf982bd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52ff14:	e5903010 	ldr	r3, [r0, #16]
  52ff18:	e3530000 	cmp	r3, #0	; 0x0
  52ff1c:	0affff95 	beq	52fd78 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x2cc>
  52ff20:	ebf982b9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52ff24:	e28d702c 	add	r7, sp, #44	; 0x2c
  52ff28:	e5903010 	ldr	r3, [r0, #16]
  52ff2c:	e1a00007 	mov	r0, r7
  52ff30:	e5931004 	ldr	r1, [r3, #4]
  52ff34:	eb13b933 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  52ff38:	e59f133c 	ldr	r1, [pc, #828]	; 53027c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7d0>
  52ff3c:	e1a00007 	mov	r0, r7
  52ff40:	e1a02006 	mov	r2, r6
  52ff44:	e08f1001 	add	r1, pc, r1
  52ff48:	e3a03002 	mov	r3, #2	; 0x2
  52ff4c:	eb11aaf6 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  52ff50:	e1a00007 	mov	r0, r7
  52ff54:	eb11a6a3 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  52ff58:	eaffff86 	b	52fd78 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x2cc>
  52ff5c:	e5963000 	ldr	r3, [r6]
  52ff60:	e1a00003 	mov	r0, r3
  52ff64:	e5933000 	ldr	r3, [r3]
  52ff68:	e1a0e00f 	mov	lr, pc
  52ff6c:	e593f140 	ldr	pc, [r3, #320]
  52ff70:	e5900050 	ldr	r0, [r0, #80]
  52ff74:	eb02aa96 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  52ff78:	e3500000 	cmp	r0, #0	; 0x0
  52ff7c:	0a000050 	beq	5300c4 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x618>
  52ff80:	e1d820f0 	ldrsh	r2, [r8]
  52ff84:	e3083e39 	movw	r3, #36409	; 0x8e39
  52ff88:	e34338e3 	movt	r3, #14563	; 0x38e3
  52ff8c:	e59f12e0 	ldr	r1, [pc, #736]	; 530274 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7c8>
  52ff90:	e0c30293 	smull	r0, r3, r3, r2
  52ff94:	e1a02fc2 	asr	r2, r2, #31
  52ff98:	e7941001 	ldr	r1, [r4, r1]
  52ff9c:	e0623243 	rsb	r3, r2, r3, asr #4
  52ffa0:	e6bf3073 	sxth	r3, r3
  52ffa4:	e2433002 	sub	r3, r3, #2	; 0x2
  52ffa8:	e5813000 	str	r3, [r1]
  52ffac:	e3530000 	cmp	r3, #0	; 0x0
  52ffb0:	0a00008b 	beq	5301e4 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x738>
  52ffb4:	e1d820f2 	ldrsh	r2, [r8, #2]
  52ffb8:	e3083e39 	movw	r3, #36409	; 0x8e39
  52ffbc:	e34338e3 	movt	r3, #14563	; 0x38e3
  52ffc0:	e0c31293 	smull	r1, r3, r3, r2
  52ffc4:	e1a02fc2 	asr	r2, r2, #31
  52ffc8:	e59f12a8 	ldr	r1, [pc, #680]	; 530278 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7cc>
  52ffcc:	e7941001 	ldr	r1, [r4, r1]
  52ffd0:	e0623243 	rsb	r3, r2, r3, asr #4
  52ffd4:	e6bf3073 	sxth	r3, r3
  52ffd8:	e2633002 	rsb	r3, r3, #2	; 0x2
  52ffdc:	e5813000 	str	r3, [r1]
  52ffe0:	e3530000 	cmp	r3, #0	; 0x0
  52ffe4:	1afffeec 	bne	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  52ffe8:	eaffff99 	b	52fe54 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x3a8>
  52ffec:	e59f328c 	ldr	r3, [pc, #652]	; 530280 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7d4>
  52fff0:	e7943003 	ldr	r3, [r4, r3]
  52fff4:	e583a000 	str	sl, [r3]
  52fff8:	e1d810f0 	ldrsh	r1, [r8]
  52fffc:	e1d820f2 	ldrsh	r2, [r8, #2]
  530000:	e25100b4 	subs	r0, r1, #180	; 0xb4
  530004:	13a00001 	movne	r0, #1	; 0x1
  530008:	e24130b4 	sub	r3, r1, #180	; 0xb4
  53000c:	e35200b4 	cmp	r2, #180	; 0xb4
  530010:	e24220b4 	sub	r2, r2, #180	; 0xb4
  530014:	13a00000 	movne	r0, #0	; 0x0
  530018:	e3500000 	cmp	r0, #0	; 0x0
  53001c:	0a00003d 	beq	530118 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x66c>
  530020:	e0231fc3 	eor	r1, r3, r3, asr #31
  530024:	e0411fc3 	sub	r1, r1, r3, asr #31
  530028:	ee071a10 	fmsr	s14, r1
  53002c:	eeb87ac7 	fsitos	s14, s14
  530030:	eddf7a96 	flds	s15, [pc, #600]
  530034:	eeb47ae7 	fcmpes	s14, s15
  530038:	eef1fa10 	fmstat
  53003c:	da00005d 	ble	5301b8 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x70c>
  530040:	eeb77a00 	fconsts	s14, #112
  530044:	e59f6240 	ldr	r6, [pc, #576]	; 53028c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7e0>
  530048:	e3530000 	cmp	r3, #0	; 0x0
  53004c:	e7943006 	ldr	r3, [r4, r6]
  530050:	eeff6a00 	fconsts	s13, #240
  530054:	ed837a00 	fsts	s14, [r3]
  530058:	deb07a66 	fcpysle	s14, s13
  53005c:	ee677a27 	fmuls	s15, s14, s15
  530060:	eefd7ae7 	ftosizs	s15, s15
  530064:	ee173a90 	fmrs	r3, s15
  530068:	e3530000 	cmp	r3, #0	; 0x0
  53006c:	eddf7a70 	flds	s15, [pc, #448]
  530070:	ed9f7a70 	flds	s14, [pc, #448]
  530074:	e59f720c 	ldr	r7, [pc, #524]	; 530288 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7dc>
  530078:	cef07a47 	fcpysgt	s15, s14
  53007c:	e7943007 	ldr	r3, [r4, r7]
  530080:	edc37a00 	fsts	s15, [r3]
  530084:	ebf98288 	bl	390aac <_ZN12EventManager11getInstanceEv>
  530088:	e59f31f4 	ldr	r3, [pc, #500]	; 530284 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7d8>
  53008c:	e28d101c 	add	r1, sp, #28	; 0x1c
  530090:	e7942006 	ldr	r2, [r4, r6]
  530094:	e794c007 	ldr	ip, [r4, r7]
  530098:	edd27a00 	flds	s15, [r2]
  53009c:	e7943003 	ldr	r3, [r4, r3]
  5300a0:	ed9c7a00 	flds	s14, [ip]
  5300a4:	e3a02007 	mov	r2, #7	; 0x7
  5300a8:	ed8d7a09 	fsts	s14, [sp, #36]
  5300ac:	e2833008 	add	r3, r3, #8	; 0x8
  5300b0:	edcd7a0a 	fsts	s15, [sp, #40]
  5300b4:	e58d2020 	str	r2, [sp, #32]
  5300b8:	e58d301c 	str	r3, [sp, #28]
  5300bc:	eb02637d 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5300c0:	eafffeb5 	b	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  5300c4:	e1d820f0 	ldrsh	r2, [r8]
  5300c8:	e3083e39 	movw	r3, #36409	; 0x8e39
  5300cc:	e34338e3 	movt	r3, #14563	; 0x38e3
  5300d0:	e59f119c 	ldr	r1, [pc, #412]	; 530274 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7c8>
  5300d4:	e0c30293 	smull	r0, r3, r3, r2
  5300d8:	e1a02fc2 	asr	r2, r2, #31
  5300dc:	e7941001 	ldr	r1, [r4, r1]
  5300e0:	e0623243 	rsb	r3, r2, r3, asr #4
  5300e4:	e6bf3073 	sxth	r3, r3
  5300e8:	e2433002 	sub	r3, r3, #2	; 0x2
  5300ec:	e5813000 	str	r3, [r1]
  5300f0:	e3530000 	cmp	r3, #0	; 0x0
  5300f4:	1afffea8 	bne	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  5300f8:	e5963000 	ldr	r3, [r6]
  5300fc:	e1a00003 	mov	r0, r3
  530100:	e5933000 	ldr	r3, [r3]
  530104:	e1a0e00f 	mov	lr, pc
  530108:	e593f140 	ldr	pc, [r3, #320]
  53010c:	eddf7a47 	flds	s15, [pc, #284]
  530110:	edc07a24 	fsts	s15, [r0, #144]
  530114:	eafffea0 	b	52fb9c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0xf0>
  530118:	e2521000 	subs	r1, r2, #0	; 0x0
  53011c:	13a01001 	movne	r1, #1	; 0x1
  530120:	e3530000 	cmp	r3, #0	; 0x0
  530124:	13a01000 	movne	r1, #0	; 0x0
  530128:	e3510000 	cmp	r1, #0	; 0x0
  53012c:	0a000058 	beq	530294 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7e8>
  530130:	e0220fc2 	eor	r0, r2, r2, asr #31
  530134:	e0400fc2 	sub	r0, r0, r2, asr #31
  530138:	ee070a10 	fmsr	s14, r0
  53013c:	eeb87ac7 	fsitos	s14, s14
  530140:	eddf7a52 	flds	s15, [pc, #328]
  530144:	eeb47ae7 	fcmpes	s14, s15
  530148:	eef1fa10 	fmstat
  53014c:	da00002c 	ble	530204 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x758>
  530150:	eeb77a00 	fconsts	s14, #112
  530154:	e59f6130 	ldr	r6, [pc, #304]	; 53028c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7e0>
  530158:	e3520000 	cmp	r2, #0	; 0x0
  53015c:	e7943006 	ldr	r3, [r4, r6]
  530160:	eeff6a00 	fconsts	s13, #240
  530164:	ed837a00 	fsts	s14, [r3]
  530168:	deb07a66 	fcpysle	s14, s13
  53016c:	ee677a27 	fmuls	s15, s14, s15
  530170:	eefd7ae7 	ftosizs	s15, s15
  530174:	ee172a90 	fmrs	r2, s15
  530178:	e3520000 	cmp	r2, #0	; 0x0
  53017c:	eddf7a2e 	flds	s15, [pc, #184]
  530180:	ed9f7a2a 	flds	s14, [pc, #168]
  530184:	e59f70fc 	ldr	r7, [pc, #252]	; 530288 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7dc>
  530188:	cef07a47 	fcpysgt	s15, s14
  53018c:	e7943007 	ldr	r3, [r4, r7]
  530190:	edc37a00 	fsts	s15, [r3]
  530194:	eaffffba 	b	530084 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x5d8>
  530198:	e5963000 	ldr	r3, [r6]
  53019c:	e1a00003 	mov	r0, r3
  5301a0:	e5933000 	ldr	r3, [r3]
  5301a4:	e1a0e00f 	mov	lr, pc
  5301a8:	e593f140 	ldr	pc, [r3, #320]
  5301ac:	eddf7a1f 	flds	s15, [pc, #124]
  5301b0:	edc07a24 	fsts	s15, [r0, #144]
  5301b4:	eaffff19 	b	52fe20 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x374>
  5301b8:	ee063a10 	fmsr	s12, r3
  5301bc:	eef86ac6 	fsitos	s13, s12
  5301c0:	e59f60c4 	ldr	r6, [pc, #196]	; 53028c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7e0>
  5301c4:	e7942006 	ldr	r2, [r4, r6]
  5301c8:	ee867aa7 	fdivs	s14, s13, s15
  5301cc:	eeb57ac0 	fcmpezs	s14
  5301d0:	eef1fa10 	fmstat
  5301d4:	def16a66 	fnegsle	s13, s13
  5301d8:	de867aa7 	fdivsle	s14, s13, s15
  5301dc:	ed827a00 	fsts	s14, [r2]
  5301e0:	eaffffa0 	b	530068 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x5bc>
  5301e4:	e5963000 	ldr	r3, [r6]
  5301e8:	e1a00003 	mov	r0, r3
  5301ec:	e5933000 	ldr	r3, [r3]
  5301f0:	e1a0e00f 	mov	lr, pc
  5301f4:	e593f140 	ldr	pc, [r3, #320]
  5301f8:	eddf7a0c 	flds	s15, [pc, #48]
  5301fc:	edc07a24 	fsts	s15, [r0, #144]
  530200:	eaffff6b 	b	52ffb4 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x508>
  530204:	ee062a10 	fmsr	s12, r2
  530208:	eef86ac6 	fsitos	s13, s12
  53020c:	e59f6078 	ldr	r6, [pc, #120]	; 53028c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7e0>
  530210:	e7943006 	ldr	r3, [r4, r6]
  530214:	ee867aa7 	fdivs	s14, s13, s15
  530218:	eeb57ac0 	fcmpezs	s14
  53021c:	eef1fa10 	fmstat
  530220:	def16a66 	fnegsle	s13, s13
  530224:	de867aa7 	fdivsle	s14, s13, s15
  530228:	ed837a00 	fsts	s14, [r3]
  53022c:	eaffffd1 	b	530178 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x6cc>
  530230:	00000000 	.word	0x00000000
  530234:	3fc90fdb 	.word	0x3fc90fdb
  530238:	bfc90fdb 	.word	0xbfc90fdb
  53023c:	40490fdb 	.word	0x40490fdb
  530240:	009559e4 	.word	0x009559e4
  530244:	00004038 	.word	0x00004038
  530248:	008166bc 	.word	0x008166bc
  53024c:	000047e0 	.word	0x000047e0
  530250:	0000300c 	.word	0x0000300c
  530254:	000015a0 	.word	0x000015a0
  530258:	0000218c 	.word	0x0000218c
  53025c:	000021c8 	.word	0x000021c8
  530260:	00003ec8 	.word	0x00003ec8
  530264:	0000469c 	.word	0x0000469c
  530268:	0081644c 	.word	0x0081644c
  53026c:	00003748 	.word	0x00003748
  530270:	00003600 	.word	0x00003600
  530274:	00002154 	.word	0x00002154
  530278:	000015e8 	.word	0x000015e8
  53027c:	0081626c 	.word	0x0081626c
  530280:	000018a0 	.word	0x000018a0
  530284:	00004a28 	.word	0x00004a28
  530288:	00002390 	.word	0x00002390
  53028c:	0000271c 	.word	0x0000271c
  530290:	42ca0000 	.word	0x42ca0000
  530294:	ee063a90 	fmsr	s13, r3
  530298:	eeb88ae6 	fsitos	s16, s13
  53029c:	eeb77ac8 	fcvtds	d7, s16
  5302a0:	ee276b07 	fmuld	d6, d7, d7
  5302a4:	ee072a10 	fmsr	s14, r2
  5302a8:	eef88ac7 	fsitos	s17, s14
  5302ac:	eeb77ae8 	fcvtds	d7, s17
  5302b0:	ee076b07 	fmacd	d6, d7, d7
  5302b4:	eeb17bc6 	fsqrtd	d7, d6
  5302b8:	eeb47b47 	fcmpd	d7, d7
  5302bc:	eef1fa10 	fmstat
  5302c0:	0a000002 	beq	5302d0 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x824>
  5302c4:	ec510b16 	vmov	r0, r1, d6
  5302c8:	ebf90186 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  5302cc:	ec410b17 	vmov	d7, r0, r1
  5302d0:	eeb77bc7 	fcvtsd	s14, d7
  5302d4:	ed5f7a13 	flds	s15, [pc, #-76]
  5302d8:	eeb47ae7 	fcmpes	s14, s15
  5302dc:	eef1fa10 	fmstat
  5302e0:	da000019 	ble	53034c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x8a0>
  5302e4:	eec77a87 	fdivs	s15, s15, s14
  5302e8:	e51f6064 	ldr	r6, [pc, #-100]	; 53028c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7e0>
  5302ec:	e7943006 	ldr	r3, [r4, r6]
  5302f0:	ee287a27 	fmuls	s14, s16, s15
  5302f4:	ee687aa7 	fmuls	s15, s17, s15
  5302f8:	eefd7ae7 	ftosizs	s15, s15
  5302fc:	ee172a90 	fmrs	r2, s15
  530300:	eef77a00 	fconsts	s15, #112
  530304:	eebd7ac7 	ftosizs	s14, s14
  530308:	edc37a00 	fsts	s15, [r3]
  53030c:	ee072a90 	fmsr	s15, r2
  530310:	eeb88ac7 	fsitos	s16, s14
  530314:	eef88ae7 	fsitos	s17, s15
  530318:	eeb76ac8 	fcvtds	d6, s16
  53031c:	e51f709c 	ldr	r7, [pc, #-156]	; 530288 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7dc>
  530320:	eeb77ae8 	fcvtds	d7, s17
  530324:	ec510b16 	vmov	r0, r1, d6
  530328:	ec532b17 	vmov	r2, r3, d7
  53032c:	ebf900bc 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  530330:	e7943007 	ldr	r3, [r4, r7]
  530334:	ec410b16 	vmov	d6, r0, r1
  530338:	eef77bc6 	fcvtsd	s15, d6
  53033c:	eef17a67 	fnegs	s15, s15
  530340:	edc37a00 	fsts	s15, [r3]
  530344:	eaffff4e 	b	530084 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x5d8>
  530348:	ebf901b7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  53034c:	eec77a27 	fdivs	s15, s14, s15
  530350:	e51f60cc 	ldr	r6, [pc, #-204]	; 53028c <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x7e0>
  530354:	e7943006 	ldr	r3, [r4, r6]
  530358:	edc37a00 	fsts	s15, [r3]
  53035c:	eaffffed 	b	530318 <_ZN15TouchScreenBase10touchMovedERKN3glf5PointIsEEli+0x86c>
