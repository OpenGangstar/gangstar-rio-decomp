/* _ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Car::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30215
 * Address: 0x004e4ccc  Size: 0x200
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 30215
 * Status: analysis listing
 */

004e4ccc <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  4e4ccc:	e92d4030 	push	{r4, r5, lr}
  4e4cd0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4e4cd4:	e1a04000 	mov	r4, r0
  4e4cd8:	ee092a10 	fmsr	s18, r2
  4e4cdc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4e4ce0:	e1a05001 	mov	r5, r1
  4e4ce4:	e28d000c 	add	r0, sp, #12	; 0xc
  4e4ce8:	e1a01004 	mov	r1, r4
  4e4cec:	e5943000 	ldr	r3, [r4]
  4e4cf0:	e1a0e00f 	mov	lr, pc
  4e4cf4:	e593f078 	ldr	pc, [r3, #120]
  4e4cf8:	eeb76a00 	fconsts	s12, #112
  4e4cfc:	edd56a01 	flds	s13, [r5, #4]
  4e4d00:	ed957a00 	flds	s14, [r5]
  4e4d04:	edd57a02 	flds	s15, [r5, #8]
  4e4d08:	e5943000 	ldr	r3, [r4]
  4e4d0c:	e1a0000d 	mov	r0, sp
  4e4d10:	e1a01004 	mov	r1, r4
  4e4d14:	eec68a09 	fdivs	s17, s12, s18
  4e4d18:	ee266aa8 	fmuls	s12, s13, s17
  4e4d1c:	eddd6a04 	flds	s13, [sp, #16]
  4e4d20:	ee268a26 	fmuls	s16, s12, s13
  4e4d24:	ee676a28 	fmuls	s13, s14, s17
  4e4d28:	ed9d7a03 	flds	s14, [sp, #12]
  4e4d2c:	ee068a87 	fmacs	s16, s13, s14
  4e4d30:	ee277aa8 	fmuls	s14, s15, s17
  4e4d34:	eddd7a05 	flds	s15, [sp, #20]
  4e4d38:	ee078a27 	fmacs	s16, s14, s15
  4e4d3c:	e1a0e00f 	mov	lr, pc
  4e4d40:	e593f074 	ldr	pc, [r3, #116]
  4e4d44:	edd57a01 	flds	s15, [r5, #4]
  4e4d48:	ed956a00 	flds	s12, [r5]
  4e4d4c:	ed957a02 	flds	s14, [r5, #8]
  4e4d50:	eddf6a5b 	flds	s13, [pc, #364]
  4e4d54:	e59432e0 	ldr	r3, [r4, #736]
  4e4d58:	edd35a0c 	flds	s11, [r3, #48]
  4e4d5c:	ee285aa7 	fmuls	s10, s17, s15
  4e4d60:	eddd7a01 	flds	s15, [sp, #4]
  4e4d64:	ee657a27 	fmuls	s15, s10, s15
  4e4d68:	ee285a86 	fmuls	s10, s17, s12
  4e4d6c:	ed9d6a00 	flds	s12, [sp]
  4e4d70:	ee457a06 	fmacs	s15, s10, s12
  4e4d74:	ee286a87 	fmuls	s12, s17, s14
  4e4d78:	ed9d7a02 	flds	s14, [sp, #8]
  4e4d7c:	ee467a07 	fmacs	s15, s12, s14
  4e4d80:	ee377ac8 	fsubs	s14, s15, s16
  4e4d84:	ee276a09 	fmuls	s12, s14, s18
  4e4d88:	eeb27a0e 	fconsts	s14, #46
  4e4d8c:	ee267a07 	fmuls	s14, s12, s14
  4e4d90:	eeb47ae6 	fcmpes	s14, s13
  4e4d94:	eef1fa10 	fmstat
  4e4d98:	ceb07a66 	fcpysgt	s14, s13
  4e4d9c:	ca000003 	bgt	4e4db0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe4>
  4e4da0:	eeb57a40 	fcmpzs	s14
  4e4da4:	eddf6a47 	flds	s13, [pc, #284]
  4e4da8:	eef1fa10 	fmstat
  4e4dac:	4eb07a66 	fcpysmi	s14, s13
  4e4db0:	eef16a48 	fnegs	s13, s16
  4e4db4:	ed9f6a42 	flds	s12, [pc, #264]
  4e4db8:	ee766ae7 	fsubs	s13, s13, s15
  4e4dbc:	ee265a89 	fmuls	s10, s13, s18
  4e4dc0:	eef26a0e 	fconsts	s13, #46
  4e4dc4:	ee656a26 	fmuls	s13, s10, s13
  4e4dc8:	ee357a87 	fadds	s14, s11, s14
  4e4dcc:	eef46ac6 	fcmpes	s13, s12
  4e4dd0:	ed837a0c 	fsts	s14, [r3, #48]
  4e4dd4:	e59432e0 	ldr	r3, [r4, #736]
  4e4dd8:	e2833050 	add	r3, r3, #80	; 0x50
  4e4ddc:	edd35a0c 	flds	s11, [r3, #48]
  4e4de0:	eef1fa10 	fmstat
  4e4de4:	cef06a46 	fcpysgt	s13, s12
  4e4de8:	ca000003 	bgt	4e4dfc <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x130>
  4e4dec:	eef56a40 	fcmpzs	s13
  4e4df0:	ed9f7a34 	flds	s14, [pc, #208]
  4e4df4:	eef1fa10 	fmstat
  4e4df8:	4ef06a47 	fcpysmi	s13, s14
  4e4dfc:	ee387a27 	fadds	s14, s16, s15
  4e4e00:	ed9f6a2f 	flds	s12, [pc, #188]
  4e4e04:	ee275a09 	fmuls	s10, s14, s18
  4e4e08:	eeb27a0e 	fconsts	s14, #46
  4e4e0c:	ee257a07 	fmuls	s14, s10, s14
  4e4e10:	ee756aa6 	fadds	s13, s11, s13
  4e4e14:	eeb47ac6 	fcmpes	s14, s12
  4e4e18:	edc36a0c 	fsts	s13, [r3, #48]
  4e4e1c:	e59432e0 	ldr	r3, [r4, #736]
  4e4e20:	e28330a0 	add	r3, r3, #160	; 0xa0
  4e4e24:	edd35a0c 	flds	s11, [r3, #48]
  4e4e28:	eef1fa10 	fmstat
  4e4e2c:	ceb07a46 	fcpysgt	s14, s12
  4e4e30:	ca000003 	bgt	4e4e44 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x178>
  4e4e34:	eeb57a40 	fcmpzs	s14
  4e4e38:	eddf6a22 	flds	s13, [pc, #136]
  4e4e3c:	eef1fa10 	fmstat
  4e4e40:	4eb07a66 	fcpysmi	s14, s13
  4e4e44:	ee388a67 	fsubs	s16, s16, s15
  4e4e48:	eddf6a1d 	flds	s13, [pc, #116]
  4e4e4c:	ee286a09 	fmuls	s12, s16, s18
  4e4e50:	eef27a0e 	fconsts	s15, #46
  4e4e54:	ee667a27 	fmuls	s15, s12, s15
  4e4e58:	ee357a87 	fadds	s14, s11, s14
  4e4e5c:	eef47ae6 	fcmpes	s15, s13
  4e4e60:	ed837a0c 	fsts	s14, [r3, #48]
  4e4e64:	e59422e0 	ldr	r2, [r4, #736]
  4e4e68:	e28220f0 	add	r2, r2, #240	; 0xf0
  4e4e6c:	ed927a0c 	flds	s14, [r2, #48]
  4e4e70:	eef1fa10 	fmstat
  4e4e74:	cef07a66 	fcpysgt	s15, s13
  4e4e78:	ca000003 	bgt	4e4e8c <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1c0>
  4e4e7c:	eef57a40 	fcmpzs	s15
  4e4e80:	eddf6a10 	flds	s13, [pc, #64]
  4e4e84:	eef1fa10 	fmstat
  4e4e88:	4ef07a66 	fcpysmi	s15, s13
  4e4e8c:	ee777a27 	fadds	s15, s14, s15
  4e4e90:	e3a03000 	mov	r3, #0	; 0x0
  4e4e94:	edc27a0c 	fsts	s15, [r2, #48]
  4e4e98:	e59422e0 	ldr	r2, [r4, #736]
  4e4e9c:	e5c23034 	strb	r3, [r2, #52]
  4e4ea0:	e59422e0 	ldr	r2, [r4, #736]
  4e4ea4:	e5c23084 	strb	r3, [r2, #132]
  4e4ea8:	e59422e0 	ldr	r2, [r4, #736]
  4e4eac:	e5c230d4 	strb	r3, [r2, #212]
  4e4eb0:	e59422e0 	ldr	r2, [r4, #736]
  4e4eb4:	e5c23124 	strb	r3, [r2, #292]
  4e4eb8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4e4ebc:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4e4ec0:	e8bd8030 	pop	{r4, r5, pc}
  4e4ec4:	442f0000 	.word	0x442f0000
  4e4ec8:	00000000 	.word	0x00000000
