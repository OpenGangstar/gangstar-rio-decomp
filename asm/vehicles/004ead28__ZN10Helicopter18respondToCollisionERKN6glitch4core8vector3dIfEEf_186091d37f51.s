/* _ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Helicopter::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5975
 * Address: 0x004ead28  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 5975
 * Status: analysis listing
 */

004ead28 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  4ead28:	e92d4030 	push	{r4, r5, lr}
  4ead2c:	ed2d8b02 	vstmdb	sp!, {d8}
  4ead30:	e1a04000 	mov	r4, r0
  4ead34:	ee082a10 	fmsr	s16, r2
  4ead38:	e24dd014 	sub	sp, sp, #20	; 0x14
  4ead3c:	e1a05001 	mov	r5, r1
  4ead40:	e5943000 	ldr	r3, [r4]
  4ead44:	e28d0004 	add	r0, sp, #4	; 0x4
  4ead48:	e1a01004 	mov	r1, r4
  4ead4c:	e1a0e00f 	mov	lr, pc
  4ead50:	e593f078 	ldr	pc, [r3, #120]
  4ead54:	eeb77a00 	fconsts	s14, #112
  4ead58:	edd57a01 	flds	s15, [r5, #4]
  4ead5c:	ed955a00 	flds	s10, [r5]
  4ead60:	edd55a02 	flds	s11, [r5, #8]
  4ead64:	eddf6a4b 	flds	s13, [pc, #300]
  4ead68:	e59432e0 	ldr	r3, [r4, #736]
  4ead6c:	ed936a0c 	flds	s12, [r3, #48]
  4ead70:	ee877a08 	fdivs	s14, s14, s16
  4ead74:	ee674a87 	fmuls	s9, s15, s14
  4ead78:	eddd7a02 	flds	s15, [sp, #8]
  4ead7c:	ee647aa7 	fmuls	s15, s9, s15
  4ead80:	ee654a07 	fmuls	s9, s10, s14
  4ead84:	ed9d5a01 	flds	s10, [sp, #4]
  4ead88:	ee447a85 	fmacs	s15, s9, s10
  4ead8c:	ee655a87 	fmuls	s11, s11, s14
  4ead90:	ed9d7a03 	flds	s14, [sp, #12]
  4ead94:	ee457a87 	fmacs	s15, s11, s14
  4ead98:	ee675ac8 	fnmuls	s11, s15, s16
  4ead9c:	eeb27a0e 	fconsts	s14, #46
  4eada0:	ee257a87 	fmuls	s14, s11, s14
  4eada4:	eeb47ae6 	fcmpes	s14, s13
  4eada8:	eef1fa10 	fmstat
  4eadac:	ca000003 	bgt	4eadc0 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x98>
  4eadb0:	eeb57ac0 	fcmpezs	s14
  4eadb4:	eddf6a38 	flds	s13, [pc, #224]
  4eadb8:	eef1fa10 	fmstat
  4eadbc:	5a00002f 	bpl	4eae80 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x158>
  4eadc0:	ee366a26 	fadds	s12, s12, s13
  4eadc4:	eeb07a66 	fcpys	s14, s13
  4eadc8:	ed836a0c 	fsts	s12, [r3, #48]
  4eadcc:	e59432e0 	ldr	r3, [r4, #736]
  4eadd0:	e2833050 	add	r3, r3, #80	; 0x50
  4eadd4:	ed936a0c 	flds	s12, [r3, #48]
  4eadd8:	ee685a27 	fmuls	s11, s16, s15
  4eaddc:	eddf6a2d 	flds	s13, [pc, #180]
  4eade0:	eef27a0e 	fconsts	s15, #46
  4eade4:	ee657aa7 	fmuls	s15, s11, s15
  4eade8:	ee367a07 	fadds	s14, s12, s14
  4eadec:	eef47ae6 	fcmpes	s15, s13
  4eadf0:	ed837a0c 	fsts	s14, [r3, #48]
  4eadf4:	e59432e0 	ldr	r3, [r4, #736]
  4eadf8:	e28330a0 	add	r3, r3, #160	; 0xa0
  4eadfc:	ed937a0c 	flds	s14, [r3, #48]
  4eae00:	eef1fa10 	fmstat
  4eae04:	ca000003 	bgt	4eae18 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xf0>
  4eae08:	eef57ac0 	fcmpezs	s15
  4eae0c:	eddf6a22 	flds	s13, [pc, #136]
  4eae10:	eef1fa10 	fmstat
  4eae14:	5a000013 	bpl	4eae68 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x140>
  4eae18:	ee377a26 	fadds	s14, s14, s13
  4eae1c:	eef07a66 	fcpys	s15, s13
  4eae20:	ed837a0c 	fsts	s14, [r3, #48]
  4eae24:	e59422e0 	ldr	r2, [r4, #736]
  4eae28:	e28220f0 	add	r2, r2, #240	; 0xf0
  4eae2c:	ed927a0c 	flds	s14, [r2, #48]
  4eae30:	ee777a27 	fadds	s15, s14, s15
  4eae34:	e3a03000 	mov	r3, #0	; 0x0
  4eae38:	edc27a0c 	fsts	s15, [r2, #48]
  4eae3c:	e59422e0 	ldr	r2, [r4, #736]
  4eae40:	e5c23034 	strb	r3, [r2, #52]
  4eae44:	e59422e0 	ldr	r2, [r4, #736]
  4eae48:	e5c23084 	strb	r3, [r2, #132]
  4eae4c:	e59422e0 	ldr	r2, [r4, #736]
  4eae50:	e5c230d4 	strb	r3, [r2, #212]
  4eae54:	e59422e0 	ldr	r2, [r4, #736]
  4eae58:	e5c23124 	strb	r3, [r2, #292]
  4eae5c:	e28dd014 	add	sp, sp, #20	; 0x14
  4eae60:	ecbd8b02 	vldmia	sp!, {d8}
  4eae64:	e8bd8030 	pop	{r4, r5, pc}
  4eae68:	ee377a27 	fadds	s14, s14, s15
  4eae6c:	ed837a0c 	fsts	s14, [r3, #48]
  4eae70:	e59422e0 	ldr	r2, [r4, #736]
  4eae74:	e28220f0 	add	r2, r2, #240	; 0xf0
  4eae78:	ed927a0c 	flds	s14, [r2, #48]
  4eae7c:	eaffffeb 	b	4eae30 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x108>
  4eae80:	ee366a07 	fadds	s12, s12, s14
  4eae84:	ed836a0c 	fsts	s12, [r3, #48]
  4eae88:	e59432e0 	ldr	r3, [r4, #736]
  4eae8c:	e2833050 	add	r3, r3, #80	; 0x50
  4eae90:	ed936a0c 	flds	s12, [r3, #48]
  4eae94:	eaffffcf 	b	4eadd8 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xb0>
  4eae98:	442f0000 	.word	0x442f0000
  4eae9c:	00000000 	.word	0x00000000
