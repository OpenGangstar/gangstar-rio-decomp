/* _ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration
 * JetpackControlHandler::handleAcceleration(EvAcceleration const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25229
 * Address: 0x00440b8c  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25229
 * Status: analysis listing
 */

00440b8c <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration>:
  440b8c:	e92d4070 	push	{r4, r5, r6, lr}
  440b90:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  440b94:	e1a06000 	mov	r6, r0
  440b98:	e5913000 	ldr	r3, [r1]
  440b9c:	e1a00001 	mov	r0, r1
  440ba0:	e1a05001 	mov	r5, r1
  440ba4:	e1a0e00f 	mov	lr, pc
  440ba8:	e593f008 	ldr	pc, [r3, #8]
  440bac:	ed958a03 	flds	s16, [r5, #12]
  440bb0:	eeb58a40 	fcmpzs	s16
  440bb4:	e59f4218 	ldr	r4, [pc, #536]	; 440dd4 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x248>
  440bb8:	ed959a04 	flds	s18, [r5, #16]
  440bbc:	edd57a02 	flds	s15, [r5, #8]
  440bc0:	ed9f7a7e 	flds	s14, [pc, #504]
  440bc4:	e08f4004 	add	r4, pc, r4
  440bc8:	eef1fa10 	fmstat
  440bcc:	1a000015 	bne	440c28 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x9c>
  440bd0:	eef47a47 	fcmps	s15, s14
  440bd4:	eef1fa10 	fmstat
  440bd8:	1a000012 	bne	440c28 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x9c>
  440bdc:	eeb49a47 	fcmps	s18, s14
  440be0:	eef1fa10 	fmstat
  440be4:	1a00000f 	bne	440c28 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x9c>
  440be8:	e5963004 	ldr	r3, [r6, #4]
  440bec:	ed837a25 	fsts	s14, [r3, #148]
  440bf0:	e5963004 	ldr	r3, [r6, #4]
  440bf4:	e59327d0 	ldr	r2, [r3, #2000]
  440bf8:	e3520000 	cmp	r2, #0	; 0x0
  440bfc:	da000004 	ble	440c14 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x88>
  440c00:	e59337dc 	ldr	r3, [r3, #2012]
  440c04:	e5933000 	ldr	r3, [r3]
  440c08:	e3530000 	cmp	r3, #0	; 0x0
  440c0c:	1e172a10 	fmrsne	r2, s14
  440c10:	15832610 	strne	r2, [r3, #1552]
  440c14:	eb030262 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  440c18:	e3a01000 	mov	r1, #0	; 0x0
  440c1c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  440c20:	e8bd4070 	pop	{r4, r5, r6, lr}
  440c24:	ea0305a3 	b	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  440c28:	eef08ac8 	fabss	s17, s16
  440c2c:	eef58ac0 	fcmpezs	s17
  440c30:	eef1fa10 	fmstat
  440c34:	ca00004d 	bgt	440d70 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x1e4>
  440c38:	eddf8a60 	flds	s17, [pc, #384]
  440c3c:	e59f5194 	ldr	r5, [pc, #404]	; 440dd8 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x24c>
  440c40:	e7943005 	ldr	r3, [r4, r5]
  440c44:	e5930000 	ldr	r0, [r3]
  440c48:	ebfd7bfe 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  440c4c:	eeb58ac0 	fcmpezs	s16
  440c50:	e3500000 	cmp	r0, #0	; 0x0
  440c54:	1ef18a68 	fnegsne	s17, s17
  440c58:	eef1fa10 	fmstat
  440c5c:	ca000001 	bgt	440c68 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0xdc>
  440c60:	5a000052 	bpl	440db0 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x224>
  440c64:	eef18a68 	fnegs	s17, s17
  440c68:	e5963004 	ldr	r3, [r6, #4]
  440c6c:	edc38a24 	fsts	s17, [r3, #144]
  440c70:	e7942005 	ldr	r2, [r4, r5]
  440c74:	e3073ad8 	movw	r3, #31448	; 0x7ad8
  440c78:	e3403001 	movt	r3, #1	; 0x1
  440c7c:	e5922000 	ldr	r2, [r2]
  440c80:	e1a00002 	mov	r0, r2
  440c84:	e7923003 	ldr	r3, [r2, r3]
  440c88:	edd38a12 	flds	s17, [r3, #72]
  440c8c:	ebfd7bed 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  440c90:	e59f3144 	ldr	r3, [pc, #324]	; 440ddc <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x250>
  440c94:	eddf7a4a 	flds	s15, [pc, #296]
  440c98:	e7943003 	ldr	r3, [r4, r3]
  440c9c:	edd36a00 	flds	s13, [r3]
  440ca0:	eef86ae6 	fsitos	s13, s13
  440ca4:	e3500000 	cmp	r0, #0	; 0x0
  440ca8:	1ef18a68 	fnegsne	s17, s17
  440cac:	ee387aa8 	fadds	s14, s17, s17
  440cb0:	ee877a27 	fdivs	s14, s14, s15
  440cb4:	eddf7a43 	flds	s15, [pc, #268]
  440cb8:	eec66aa7 	fdivs	s13, s13, s15
  440cbc:	ee777a66 	fsubs	s15, s14, s13
  440cc0:	eef07ae7 	fabss	s15, s15
  440cc4:	eef57ac0 	fcmpezs	s15
  440cc8:	eef1fa10 	fmstat
  440ccc:	ca000031 	bgt	440d98 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x20c>
  440cd0:	eddf7a3a 	flds	s15, [pc, #232]
  440cd4:	eef46ac7 	fcmpes	s13, s14
  440cd8:	eef1fa10 	fmstat
  440cdc:	5a000029 	bpl	440d88 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x1fc>
  440ce0:	eef17a67 	fnegs	s15, s15
  440ce4:	e5963004 	ldr	r3, [r6, #4]
  440ce8:	edc37a25 	fsts	s15, [r3, #148]
  440cec:	edd67a06 	flds	s15, [r6, #24]
  440cf0:	eddf6a35 	flds	s13, [pc, #212]
  440cf4:	ee677aa6 	fmuls	s15, s15, s13
  440cf8:	ed9f6a34 	flds	s12, [pc, #208]
  440cfc:	ed967a05 	flds	s14, [r6, #20]
  440d00:	edd64a04 	flds	s9, [r6, #16]
  440d04:	ee497a06 	fmacs	s15, s18, s12
  440d08:	ee277a26 	fmuls	s14, s14, s13
  440d0c:	edc67a06 	fsts	s15, [r6, #24]
  440d10:	ee087a86 	fmacs	s14, s17, s12
  440d14:	ee675aa7 	fmuls	s11, s15, s15
  440d18:	ed867a05 	fsts	s14, [r6, #20]
  440d1c:	ee475a07 	fmacs	s11, s14, s14
  440d20:	eeb75ae5 	fcvtds	d5, s11
  440d24:	eeb15bc5 	fsqrtd	d5, d5
  440d28:	ee646aa6 	fmuls	s13, s9, s13
  440d2c:	ee486a06 	fmacs	s13, s16, s12
  440d30:	ee788ac7 	fsubs	s17, s17, s14
  440d34:	edc66a04 	fsts	s13, [r6, #16]
  440d38:	ee160a90 	fmrs	r0, s13
  440d3c:	ee388a66 	fsubs	s16, s16, s13
  440d40:	edc68a08 	fsts	s17, [r6, #32]
  440d44:	ee399a67 	fsubs	s18, s18, s15
  440d48:	ed868a07 	fsts	s16, [r6, #28]
  440d4c:	eef77bc5 	fcvtsd	s15, d5
  440d50:	ed869a09 	fsts	s18, [r6, #36]
  440d54:	ee171a90 	fmrs	r1, s15
  440d58:	ebfcbddd 	bl	3704d4 <_ZN3glf11GlobalsBaseD1Ev-0x1074>
  440d5c:	e7943005 	ldr	r3, [r4, r5]
  440d60:	e5930000 	ldr	r0, [r3]
  440d64:	ecbd8b04 	vldmia	sp!, {d8-d9}
  440d68:	e8bd4070 	pop	{r4, r5, r6, lr}
  440d6c:	eafd7bb5 	b	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  440d70:	ee788aa8 	fadds	s17, s17, s17
  440d74:	eef77a00 	fconsts	s15, #112
  440d78:	eef48a67 	fcmps	s17, s15
  440d7c:	eef1fa10 	fmstat
  440d80:	cef08a67 	fcpysgt	s17, s15
  440d84:	eaffffac 	b	440c3c <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0xb0>
  440d88:	e5963004 	ldr	r3, [r6, #4]
  440d8c:	dddf7a0b 	fldsle	s15, [pc, #44]
  440d90:	edc37a25 	fsts	s15, [r3, #148]
  440d94:	eaffffd4 	b	440cec <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x160>
  440d98:	ee777aa7 	fadds	s15, s15, s15
  440d9c:	eeb76a00 	fconsts	s12, #112
  440da0:	eef47a46 	fcmps	s15, s12
  440da4:	eef1fa10 	fmstat
  440da8:	cef07a46 	fcpysgt	s15, s12
  440dac:	eaffffc8 	b	440cd4 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0x148>
  440db0:	e5963004 	ldr	r3, [r6, #4]
  440db4:	eddf7a01 	flds	s15, [pc, #4]
  440db8:	edc37a24 	fsts	s15, [r3, #144]
  440dbc:	eaffffab 	b	440c70 <_ZN21JetpackControlHandler18handleAccelerationEPK14EvAcceleration+0xe4>
  440dc0:	00000000 	.word	0x00000000
  440dc4:	40490fdb 	.word	0x40490fdb
  440dc8:	42b40000 	.word	0x42b40000
  440dcc:	3f333333 	.word	0x3f333333
  440dd0:	3e99999a 	.word	0x3e99999a
  440dd4:	00a448e0 	.word	0x00a448e0
  440dd8:	000047e0 	.word	0x000047e0
  440ddc:	00003750 	.word	0x00003750
