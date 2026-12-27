/* _ZN3Map7initMapEPS_
 * Map::initMap(Map*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13952
 * Address: 0x00432de8  Size: 0x2d4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13952
 * Status: analysis listing
 */

00432de8 <_ZN3Map7initMapEPS_>:
  432de8:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  432dec:	ed2d8b02 	vstmdb	sp!, {d8}
  432df0:	e59f4290 	ldr	r4, [pc, #656]	; 433088 <_ZN3Map7initMapEPS_+0x2a0>
  432df4:	e59f6290 	ldr	r6, [pc, #656]	; 43308c <_ZN3Map7initMapEPS_+0x2a4>
  432df8:	e24dd044 	sub	sp, sp, #68	; 0x44
  432dfc:	e59f328c 	ldr	r3, [pc, #652]	; 433090 <_ZN3Map7initMapEPS_+0x2a8>
  432e00:	e08f4004 	add	r4, pc, r4
  432e04:	e28d1038 	add	r1, sp, #56	; 0x38
  432e08:	e28d203c 	add	r2, sp, #60	; 0x3c
  432e0c:	e7945006 	ldr	r5, [r4, r6]
  432e10:	e7943003 	ldr	r3, [r4, r3]
  432e14:	e5850000 	str	r0, [r5]
  432e18:	e5930000 	ldr	r0, [r3]
  432e1c:	ebfd9811 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  432e20:	e59f326c 	ldr	r3, [pc, #620]	; 433094 <_ZN3Map7initMapEPS_+0x2ac>
  432e24:	e5957000 	ldr	r7, [r5]
  432e28:	e59d1038 	ldr	r1, [sp, #56]
  432e2c:	e7943003 	ldr	r3, [r4, r3]
  432e30:	e59da03c 	ldr	sl, [sp, #60]
  432e34:	e8830402 	stm	r3, {r1, sl}
  432e38:	e5978000 	ldr	r8, [r7]
  432e3c:	e3580000 	cmp	r8, #0	; 0x0
  432e40:	11a05007 	movne	r5, r7
  432e44:	0a000081 	beq	433050 <_ZN3Map7initMapEPS_+0x268>
  432e48:	e5980018 	ldr	r0, [r8, #24]
  432e4c:	ebfd39b7 	bl	381530 <__aeabi_idiv>
  432e50:	e1a0100a 	mov	r1, sl
  432e54:	ee060a10 	fmsr	s12, r0
  432e58:	e598001c 	ldr	r0, [r8, #28]
  432e5c:	eeb88ac6 	fsitos	s16, s12
  432e60:	ebfd39b2 	bl	381530 <__aeabi_idiv>
  432e64:	e59f122c 	ldr	r1, [pc, #556]	; 433098 <_ZN3Map7initMapEPS_+0x2b0>
  432e68:	e3a02000 	mov	r2, #0	; 0x0
  432e6c:	e7943006 	ldr	r3, [r4, r6]
  432e70:	e794c001 	ldr	ip, [r4, r1]
  432e74:	e59f1220 	ldr	r1, [pc, #544]	; 43309c <_ZN3Map7initMapEPS_+0x2b4>
  432e78:	e7941001 	ldr	r1, [r4, r1]
  432e7c:	ee060a90 	fmsr	s13, r0
  432e80:	eef87ae6 	fsitos	s15, s13
  432e84:	e28d0024 	add	r0, sp, #36	; 0x24
  432e88:	eeb48ae7 	fcmpes	s16, s15
  432e8c:	eef1fa10 	fmstat
  432e90:	5ef07a48 	fcpyspl	s15, s16
  432e94:	edcc7a00 	fsts	s15, [ip]
  432e98:	eddf7a79 	flds	s15, [pc, #484]
  432e9c:	edc57a01 	fsts	s15, [r5, #4]
  432ea0:	e5933000 	ldr	r3, [r3]
  432ea4:	e583201c 	str	r2, [r3, #28]
  432ea8:	e5832018 	str	r2, [r3, #24]
  432eac:	e5915000 	ldr	r5, [r1]
  432eb0:	e1a01005 	mov	r1, r5
  432eb4:	e5953000 	ldr	r3, [r5]
  432eb8:	e1a0e00f 	mov	lr, pc
  432ebc:	e593f06c 	ldr	pc, [r3, #108]
  432ec0:	e5953000 	ldr	r3, [r5]
  432ec4:	e1a00005 	mov	r0, r5
  432ec8:	e1a0e00f 	mov	lr, pc
  432ecc:	e593f140 	ldr	pc, [r3, #320]
  432ed0:	e2506000 	subs	r6, r0, #0	; 0x0
  432ed4:	0a00005a 	beq	433044 <_ZN3Map7initMapEPS_+0x25c>
  432ed8:	e5963000 	ldr	r3, [r6]
  432edc:	e28d0018 	add	r0, sp, #24	; 0x18
  432ee0:	e1a01006 	mov	r1, r6
  432ee4:	e1a0e00f 	mov	lr, pc
  432ee8:	e593f06c 	ldr	pc, [r3, #108]
  432eec:	ed9d7a06 	flds	s14, [sp, #24]
  432ef0:	eddd7a07 	flds	s15, [sp, #28]
  432ef4:	eddd6a08 	flds	s13, [sp, #32]
  432ef8:	ed8d7a09 	fsts	s14, [sp, #36]
  432efc:	edcd7a0a 	fsts	s15, [sp, #40]
  432f00:	edcd6a0b 	fsts	s13, [sp, #44]
  432f04:	e28d0030 	add	r0, sp, #48	; 0x30
  432f08:	ed8d7a0c 	fsts	s14, [sp, #48]
  432f0c:	edcd7a0d 	fsts	s15, [sp, #52]
  432f10:	eb000069 	bl	4330bc <_ZN3Map19_positionMapOnPointERN6glitch4core8vector2dIfEE>
  432f14:	e1a01005 	mov	r1, r5
  432f18:	e5953000 	ldr	r3, [r5]
  432f1c:	e28d000c 	add	r0, sp, #12	; 0xc
  432f20:	e1a0e00f 	mov	lr, pc
  432f24:	e593f078 	ldr	pc, [r3, #120]
  432f28:	e3560000 	cmp	r6, #0	; 0x0
  432f2c:	0a000040 	beq	433034 <_ZN3Map7initMapEPS_+0x24c>
  432f30:	e1a01006 	mov	r1, r6
  432f34:	e5963000 	ldr	r3, [r6]
  432f38:	e1a0000d 	mov	r0, sp
  432f3c:	e1a0e00f 	mov	lr, pc
  432f40:	e593f078 	ldr	pc, [r3, #120]
  432f44:	ed9d6a00 	flds	s12, [sp]
  432f48:	eddd6a01 	flds	s13, [sp, #4]
  432f4c:	ed9d7a02 	flds	s14, [sp, #8]
  432f50:	ed8d6a03 	fsts	s12, [sp, #12]
  432f54:	edcd6a04 	fsts	s13, [sp, #16]
  432f58:	ed8d7a05 	fsts	s14, [sp, #20]
  432f5c:	ee667aa6 	fmuls	s15, s13, s13
  432f60:	eddf5a47 	flds	s11, [pc, #284]
  432f64:	ee467a06 	fmacs	s15, s12, s12
  432f68:	ee477a07 	fmacs	s15, s14, s14
  432f6c:	ee466a25 	fmacs	s13, s12, s11
  432f70:	eef17ae7 	fsqrts	s15, s15
  432f74:	ee476a25 	fmacs	s13, s14, s11
  432f78:	eec67aa7 	fdivs	s15, s13, s15
  432f7c:	eeb77a00 	fconsts	s14, #112
  432f80:	eef47ac7 	fcmpes	s15, s14
  432f84:	eef1fa10 	fmstat
  432f88:	cef07a47 	fcpysgt	s15, s14
  432f8c:	ca000003 	bgt	432fa0 <_ZN3Map7initMapEPS_+0x1b8>
  432f90:	eebf7a00 	fconsts	s14, #240
  432f94:	eef47a47 	fcmps	s15, s14
  432f98:	eef1fa10 	fmstat
  432f9c:	4ef07a47 	fcpysmi	s15, s14
  432fa0:	eeb76ae7 	fcvtds	d6, s15
  432fa4:	ec510b16 	vmov	r0, r1, d6
  432fa8:	ebfcf7e9 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  432fac:	e59f30ec 	ldr	r3, [pc, #236]	; 4330a0 <_ZN3Map7initMapEPS_+0x2b8>
  432fb0:	eddd7a03 	flds	s15, [sp, #12]
  432fb4:	eef57ac0 	fcmpezs	s15
  432fb8:	e7946003 	ldr	r6, [r4, r3]
  432fbc:	eef1fa10 	fmstat
  432fc0:	e5963000 	ldr	r3, [r6]
  432fc4:	ec410b17 	vmov	d7, r0, r1
  432fc8:	eeb78bc7 	fcvtsd	s16, d7
  432fcc:	deb18a48 	fnegsle	s16, s16
  432fd0:	e3130001 	tst	r3, #1	; 0x1
  432fd4:	0a000005 	beq	432ff0 <_ZN3Map7initMapEPS_+0x208>
  432fd8:	e59f50c4 	ldr	r5, [pc, #196]	; 4330a4 <_ZN3Map7initMapEPS_+0x2bc>
  432fdc:	e7943005 	ldr	r3, [r4, r5]
  432fe0:	ed838a02 	fsts	s16, [r3, #8]
  432fe4:	e28dd044 	add	sp, sp, #68	; 0x44
  432fe8:	ecbd8b02 	vldmia	sp!, {d8}
  432fec:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  432ff0:	e1a00006 	mov	r0, r6
  432ff4:	ebfcf7af 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  432ff8:	e3500000 	cmp	r0, #0	; 0x0
  432ffc:	0afffff5 	beq	432fd8 <_ZN3Map7initMapEPS_+0x1f0>
  433000:	e59f509c 	ldr	r5, [pc, #156]	; 4330a4 <_ZN3Map7initMapEPS_+0x2bc>
  433004:	e7947005 	ldr	r7, [r4, r5]
  433008:	e1a00007 	mov	r0, r7
  43300c:	eb002280 	bl	43ba14 <_ZN12TargetMarkerC1Ev>
  433010:	e1a00006 	mov	r0, r6
  433014:	ebfcf855 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  433018:	e59f3088 	ldr	r3, [pc, #136]	; 4330a8 <_ZN3Map7initMapEPS_+0x2c0>
  43301c:	e1a00007 	mov	r0, r7
  433020:	e7941003 	ldr	r1, [r4, r3]
  433024:	e59f3080 	ldr	r3, [pc, #128]	; 4330ac <_ZN3Map7initMapEPS_+0x2c4>
  433028:	e7942003 	ldr	r2, [r4, r3]
  43302c:	ebfcf67b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  433030:	eaffffe9 	b	432fdc <_ZN3Map7initMapEPS_+0x1f4>
  433034:	ed9d6a03 	flds	s12, [sp, #12]
  433038:	eddd6a04 	flds	s13, [sp, #16]
  43303c:	ed9d7a05 	flds	s14, [sp, #20]
  433040:	eaffffc5 	b	432f5c <_ZN3Map7initMapEPS_+0x174>
  433044:	ed9d7a09 	flds	s14, [sp, #36]
  433048:	eddd7a0a 	flds	s15, [sp, #40]
  43304c:	eaffffac 	b	432f04 <_ZN3Map7initMapEPS_+0x11c>
  433050:	e59f0058 	ldr	r0, [pc, #88]	; 4330b0 <_ZN3Map7initMapEPS_+0x2c8>
  433054:	e3a010a6 	mov	r1, #166	; 0xa6
  433058:	e59f2054 	ldr	r2, [pc, #84]	; 4330b4 <_ZN3Map7initMapEPS_+0x2cc>
  43305c:	e59f3054 	ldr	r3, [pc, #84]	; 4330b8 <_ZN3Map7initMapEPS_+0x2d0>
  433060:	e08f0000 	add	r0, pc, r0
  433064:	e08f2002 	add	r2, pc, r2
  433068:	e08f3003 	add	r3, pc, r3
  43306c:	ebfcf8c3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433070:	e5955000 	ldr	r5, [r5]
  433074:	e5978000 	ldr	r8, [r7]
  433078:	e59d1038 	ldr	r1, [sp, #56]
  43307c:	e59da03c 	ldr	sl, [sp, #60]
  433080:	eaffff70 	b	432e48 <_ZN3Map7initMapEPS_+0x60>
  433084:	00000000 	.word	0x00000000
  433088:	00a526a4 	.word	0x00a526a4
  43308c:	00003544 	.word	0x00003544
  433090:	000047e0 	.word	0x000047e0
  433094:	00002228 	.word	0x00002228
  433098:	000039ac 	.word	0x000039ac
  43309c:	00003748 	.word	0x00003748
  4330a0:	00001f54 	.word	0x00001f54
  4330a4:	00000f74 	.word	0x00000f74
  4330a8:	000021a4 	.word	0x000021a4
  4330ac:	00001838 	.word	0x00001838
  4330b0:	008f6d34 	.word	0x008f6d34
  4330b4:	00904040 	.word	0x00904040
  4330b8:	008f6d68 	.word	0x008f6d68
