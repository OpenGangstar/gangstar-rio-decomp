/* _ZN8Airplane18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Airplane::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14220
 * Address: 0x004d4c2c  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 14220
 * Status: analysis listing
 */

004d4c2c <_ZN8Airplane18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  4d4c2c:	e92d4030 	push	{r4, r5, lr}
  4d4c30:	ed2d8b02 	vstmdb	sp!, {d8}
  4d4c34:	e1a04000 	mov	r4, r0
  4d4c38:	ee082a10 	fmsr	s16, r2
  4d4c3c:	e24dd014 	sub	sp, sp, #20	; 0x14
  4d4c40:	e1a05001 	mov	r5, r1
  4d4c44:	e5943000 	ldr	r3, [r4]
  4d4c48:	e28d0004 	add	r0, sp, #4	; 0x4
  4d4c4c:	e1a01004 	mov	r1, r4
  4d4c50:	e1a0e00f 	mov	lr, pc
  4d4c54:	e593f078 	ldr	pc, [r3, #120]
  4d4c58:	eeb77a00 	fconsts	s14, #112
  4d4c5c:	edd57a01 	flds	s15, [r5, #4]
  4d4c60:	ed955a00 	flds	s10, [r5]
  4d4c64:	edd55a02 	flds	s11, [r5, #8]
  4d4c68:	eddf6a4b 	flds	s13, [pc, #300]
  4d4c6c:	e59432e0 	ldr	r3, [r4, #736]
  4d4c70:	ed936a0c 	flds	s12, [r3, #48]
  4d4c74:	ee877a08 	fdivs	s14, s14, s16
  4d4c78:	ee674a87 	fmuls	s9, s15, s14
  4d4c7c:	eddd7a02 	flds	s15, [sp, #8]
  4d4c80:	ee647aa7 	fmuls	s15, s9, s15
  4d4c84:	ee654a07 	fmuls	s9, s10, s14
  4d4c88:	ed9d5a01 	flds	s10, [sp, #4]
  4d4c8c:	ee447a85 	fmacs	s15, s9, s10
  4d4c90:	ee655a87 	fmuls	s11, s11, s14
  4d4c94:	ed9d7a03 	flds	s14, [sp, #12]
  4d4c98:	ee457a87 	fmacs	s15, s11, s14
  4d4c9c:	ee675ac8 	fnmuls	s11, s15, s16
  4d4ca0:	eeb27a0e 	fconsts	s14, #46
  4d4ca4:	ee257a87 	fmuls	s14, s11, s14
  4d4ca8:	eeb47ae6 	fcmpes	s14, s13
  4d4cac:	eef1fa10 	fmstat
  4d4cb0:	ca000003 	bgt	4d4cc4 <_ZN8Airplane18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x98>
  4d4cb4:	eeb57ac0 	fcmpezs	s14
  4d4cb8:	eddf6a38 	flds	s13, [pc, #224]
  4d4cbc:	eef1fa10 	fmstat
  4d4cc0:	5a00002f 	bpl	4d4d84 <_ZN8Airplane18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x158>
  4d4cc4:	ee366a26 	fadds	s12, s12, s13
  4d4cc8:	eeb07a66 	fcpys	s14, s13
  4d4ccc:	ed836a0c 	fsts	s12, [r3, #48]
  4d4cd0:	e59432e0 	ldr	r3, [r4, #736]
  4d4cd4:	e2833050 	add	r3, r3, #80	; 0x50
  4d4cd8:	ed936a0c 	flds	s12, [r3, #48]
  4d4cdc:	ee685a27 	fmuls	s11, s16, s15
  4d4ce0:	eddf6a2d 	flds	s13, [pc, #180]
  4d4ce4:	eef27a0e 	fconsts	s15, #46
  4d4ce8:	ee657aa7 	fmuls	s15, s11, s15
  4d4cec:	ee367a07 	fadds	s14, s12, s14
  4d4cf0:	eef47ae6 	fcmpes	s15, s13
  4d4cf4:	ed837a0c 	fsts	s14, [r3, #48]
  4d4cf8:	e59432e0 	ldr	r3, [r4, #736]
  4d4cfc:	e28330a0 	add	r3, r3, #160	; 0xa0
  4d4d00:	ed937a0c 	flds	s14, [r3, #48]
  4d4d04:	eef1fa10 	fmstat
  4d4d08:	ca000003 	bgt	4d4d1c <_ZN8Airplane18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xf0>
  4d4d0c:	eef57ac0 	fcmpezs	s15
  4d4d10:	eddf6a22 	flds	s13, [pc, #136]
  4d4d14:	eef1fa10 	fmstat
  4d4d18:	5a000013 	bpl	4d4d6c <_ZN8Airplane18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x140>
  4d4d1c:	ee377a26 	fadds	s14, s14, s13
  4d4d20:	eef07a66 	fcpys	s15, s13
  4d4d24:	ed837a0c 	fsts	s14, [r3, #48]
  4d4d28:	e59422e0 	ldr	r2, [r4, #736]
  4d4d2c:	e28220f0 	add	r2, r2, #240	; 0xf0
  4d4d30:	ed927a0c 	flds	s14, [r2, #48]
  4d4d34:	ee777a27 	fadds	s15, s14, s15
  4d4d38:	e3a03000 	mov	r3, #0	; 0x0
  4d4d3c:	edc27a0c 	fsts	s15, [r2, #48]
  4d4d40:	e59422e0 	ldr	r2, [r4, #736]
  4d4d44:	e5c23034 	strb	r3, [r2, #52]
  4d4d48:	e59422e0 	ldr	r2, [r4, #736]
  4d4d4c:	e5c23084 	strb	r3, [r2, #132]
  4d4d50:	e59422e0 	ldr	r2, [r4, #736]
  4d4d54:	e5c230d4 	strb	r3, [r2, #212]
  4d4d58:	e59422e0 	ldr	r2, [r4, #736]
  4d4d5c:	e5c23124 	strb	r3, [r2, #292]
  4d4d60:	e28dd014 	add	sp, sp, #20	; 0x14
  4d4d64:	ecbd8b02 	vldmia	sp!, {d8}
  4d4d68:	e8bd8030 	pop	{r4, r5, pc}
  4d4d6c:	ee377a27 	fadds	s14, s14, s15
  4d4d70:	ed837a0c 	fsts	s14, [r3, #48]
  4d4d74:	e59422e0 	ldr	r2, [r4, #736]
  4d4d78:	e28220f0 	add	r2, r2, #240	; 0xf0
  4d4d7c:	ed927a0c 	flds	s14, [r2, #48]
  4d4d80:	eaffffeb 	b	4d4d34 <_ZN8Airplane18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x108>
  4d4d84:	ee366a07 	fadds	s12, s12, s14
  4d4d88:	ed836a0c 	fsts	s12, [r3, #48]
  4d4d8c:	e59432e0 	ldr	r3, [r4, #736]
  4d4d90:	e2833050 	add	r3, r3, #80	; 0x50
  4d4d94:	ed936a0c 	flds	s12, [r3, #48]
  4d4d98:	eaffffcf 	b	4d4cdc <_ZN8Airplane18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xb0>
  4d4d9c:	442f0000 	.word	0x442f0000
  4d4da0:	00000000 	.word	0x00000000
