/* _ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Boat::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25994
 * Address: 0x004dc9fc  Size: 0x200
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 25994
 * Status: analysis listing
 */

004dc9fc <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  4dc9fc:	e92d4030 	push	{r4, r5, lr}
  4dca00:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4dca04:	e1a04000 	mov	r4, r0
  4dca08:	ee092a10 	fmsr	s18, r2
  4dca0c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4dca10:	e1a05001 	mov	r5, r1
  4dca14:	e28d000c 	add	r0, sp, #12	; 0xc
  4dca18:	e1a01004 	mov	r1, r4
  4dca1c:	e5943000 	ldr	r3, [r4]
  4dca20:	e1a0e00f 	mov	lr, pc
  4dca24:	e593f078 	ldr	pc, [r3, #120]
  4dca28:	eeb76a00 	fconsts	s12, #112
  4dca2c:	edd56a01 	flds	s13, [r5, #4]
  4dca30:	ed957a00 	flds	s14, [r5]
  4dca34:	edd57a02 	flds	s15, [r5, #8]
  4dca38:	e5943000 	ldr	r3, [r4]
  4dca3c:	e1a0000d 	mov	r0, sp
  4dca40:	e1a01004 	mov	r1, r4
  4dca44:	eec68a09 	fdivs	s17, s12, s18
  4dca48:	ee266aa8 	fmuls	s12, s13, s17
  4dca4c:	eddd6a04 	flds	s13, [sp, #16]
  4dca50:	ee268a26 	fmuls	s16, s12, s13
  4dca54:	ee676a28 	fmuls	s13, s14, s17
  4dca58:	ed9d7a03 	flds	s14, [sp, #12]
  4dca5c:	ee068a87 	fmacs	s16, s13, s14
  4dca60:	ee277aa8 	fmuls	s14, s15, s17
  4dca64:	eddd7a05 	flds	s15, [sp, #20]
  4dca68:	ee078a27 	fmacs	s16, s14, s15
  4dca6c:	e1a0e00f 	mov	lr, pc
  4dca70:	e593f074 	ldr	pc, [r3, #116]
  4dca74:	edd57a01 	flds	s15, [r5, #4]
  4dca78:	ed956a00 	flds	s12, [r5]
  4dca7c:	ed957a02 	flds	s14, [r5, #8]
  4dca80:	eddf6a5b 	flds	s13, [pc, #364]
  4dca84:	e59432e0 	ldr	r3, [r4, #736]
  4dca88:	edd35a0c 	flds	s11, [r3, #48]
  4dca8c:	ee285aa7 	fmuls	s10, s17, s15
  4dca90:	eddd7a01 	flds	s15, [sp, #4]
  4dca94:	ee657a27 	fmuls	s15, s10, s15
  4dca98:	ee285a86 	fmuls	s10, s17, s12
  4dca9c:	ed9d6a00 	flds	s12, [sp]
  4dcaa0:	ee457a06 	fmacs	s15, s10, s12
  4dcaa4:	ee286a87 	fmuls	s12, s17, s14
  4dcaa8:	ed9d7a02 	flds	s14, [sp, #8]
  4dcaac:	ee467a07 	fmacs	s15, s12, s14
  4dcab0:	ee377ac8 	fsubs	s14, s15, s16
  4dcab4:	ee276a09 	fmuls	s12, s14, s18
  4dcab8:	eeb27a0e 	fconsts	s14, #46
  4dcabc:	ee267a07 	fmuls	s14, s12, s14
  4dcac0:	eeb47ae6 	fcmpes	s14, s13
  4dcac4:	eef1fa10 	fmstat
  4dcac8:	ceb07a66 	fcpysgt	s14, s13
  4dcacc:	ca000003 	bgt	4dcae0 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe4>
  4dcad0:	eeb57a40 	fcmpzs	s14
  4dcad4:	eddf6a47 	flds	s13, [pc, #284]
  4dcad8:	eef1fa10 	fmstat
  4dcadc:	4eb07a66 	fcpysmi	s14, s13
  4dcae0:	eef16a48 	fnegs	s13, s16
  4dcae4:	ed9f6a42 	flds	s12, [pc, #264]
  4dcae8:	ee766ae7 	fsubs	s13, s13, s15
  4dcaec:	ee265a89 	fmuls	s10, s13, s18
  4dcaf0:	eef26a0e 	fconsts	s13, #46
  4dcaf4:	ee656a26 	fmuls	s13, s10, s13
  4dcaf8:	ee357a87 	fadds	s14, s11, s14
  4dcafc:	eef46ac6 	fcmpes	s13, s12
  4dcb00:	ed837a0c 	fsts	s14, [r3, #48]
  4dcb04:	e59432e0 	ldr	r3, [r4, #736]
  4dcb08:	e2833050 	add	r3, r3, #80	; 0x50
  4dcb0c:	edd35a0c 	flds	s11, [r3, #48]
  4dcb10:	eef1fa10 	fmstat
  4dcb14:	cef06a46 	fcpysgt	s13, s12
  4dcb18:	ca000003 	bgt	4dcb2c <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x130>
  4dcb1c:	eef56a40 	fcmpzs	s13
  4dcb20:	ed9f7a34 	flds	s14, [pc, #208]
  4dcb24:	eef1fa10 	fmstat
  4dcb28:	4ef06a47 	fcpysmi	s13, s14
  4dcb2c:	ee387a27 	fadds	s14, s16, s15
  4dcb30:	ed9f6a2f 	flds	s12, [pc, #188]
  4dcb34:	ee275a09 	fmuls	s10, s14, s18
  4dcb38:	eeb27a0e 	fconsts	s14, #46
  4dcb3c:	ee257a07 	fmuls	s14, s10, s14
  4dcb40:	ee756aa6 	fadds	s13, s11, s13
  4dcb44:	eeb47ac6 	fcmpes	s14, s12
  4dcb48:	edc36a0c 	fsts	s13, [r3, #48]
  4dcb4c:	e59432e0 	ldr	r3, [r4, #736]
  4dcb50:	e28330a0 	add	r3, r3, #160	; 0xa0
  4dcb54:	edd35a0c 	flds	s11, [r3, #48]
  4dcb58:	eef1fa10 	fmstat
  4dcb5c:	ceb07a46 	fcpysgt	s14, s12
  4dcb60:	ca000003 	bgt	4dcb74 <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x178>
  4dcb64:	eeb57a40 	fcmpzs	s14
  4dcb68:	eddf6a22 	flds	s13, [pc, #136]
  4dcb6c:	eef1fa10 	fmstat
  4dcb70:	4eb07a66 	fcpysmi	s14, s13
  4dcb74:	ee388a67 	fsubs	s16, s16, s15
  4dcb78:	eddf6a1d 	flds	s13, [pc, #116]
  4dcb7c:	ee286a09 	fmuls	s12, s16, s18
  4dcb80:	eef27a0e 	fconsts	s15, #46
  4dcb84:	ee667a27 	fmuls	s15, s12, s15
  4dcb88:	ee357a87 	fadds	s14, s11, s14
  4dcb8c:	eef47ae6 	fcmpes	s15, s13
  4dcb90:	ed837a0c 	fsts	s14, [r3, #48]
  4dcb94:	e59422e0 	ldr	r2, [r4, #736]
  4dcb98:	e28220f0 	add	r2, r2, #240	; 0xf0
  4dcb9c:	ed927a0c 	flds	s14, [r2, #48]
  4dcba0:	eef1fa10 	fmstat
  4dcba4:	cef07a66 	fcpysgt	s15, s13
  4dcba8:	ca000003 	bgt	4dcbbc <_ZN4Boat18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1c0>
  4dcbac:	eef57a40 	fcmpzs	s15
  4dcbb0:	eddf6a10 	flds	s13, [pc, #64]
  4dcbb4:	eef1fa10 	fmstat
  4dcbb8:	4ef07a66 	fcpysmi	s15, s13
  4dcbbc:	ee777a27 	fadds	s15, s14, s15
  4dcbc0:	e3a03000 	mov	r3, #0	; 0x0
  4dcbc4:	edc27a0c 	fsts	s15, [r2, #48]
  4dcbc8:	e59422e0 	ldr	r2, [r4, #736]
  4dcbcc:	e5c23034 	strb	r3, [r2, #52]
  4dcbd0:	e59422e0 	ldr	r2, [r4, #736]
  4dcbd4:	e5c23084 	strb	r3, [r2, #132]
  4dcbd8:	e59422e0 	ldr	r2, [r4, #736]
  4dcbdc:	e5c230d4 	strb	r3, [r2, #212]
  4dcbe0:	e59422e0 	ldr	r2, [r4, #736]
  4dcbe4:	e5c23124 	strb	r3, [r2, #292]
  4dcbe8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4dcbec:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4dcbf0:	e8bd8030 	pop	{r4, r5, pc}
  4dcbf4:	442f0000 	.word	0x442f0000
  4dcbf8:	00000000 	.word	0x00000000
