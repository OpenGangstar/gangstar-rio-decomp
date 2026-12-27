/* _ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Moto::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16168
 * Address: 0x004f6038  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 16168
 * Status: analysis listing
 */

004f6038 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  4f6038:	e92d4030 	push	{r4, r5, lr}
  4f603c:	ed2d8b02 	vstmdb	sp!, {d8}
  4f6040:	e1a04000 	mov	r4, r0
  4f6044:	ee082a10 	fmsr	s16, r2
  4f6048:	e24dd014 	sub	sp, sp, #20	; 0x14
  4f604c:	e1a05001 	mov	r5, r1
  4f6050:	e5943000 	ldr	r3, [r4]
  4f6054:	e28d0004 	add	r0, sp, #4	; 0x4
  4f6058:	e1a01004 	mov	r1, r4
  4f605c:	e1a0e00f 	mov	lr, pc
  4f6060:	e593f078 	ldr	pc, [r3, #120]
  4f6064:	eef76a00 	fconsts	s13, #112
  4f6068:	edd57a01 	flds	s15, [r5, #4]
  4f606c:	ed955a00 	flds	s10, [r5]
  4f6070:	ed957a02 	flds	s14, [r5, #8]
  4f6074:	ed9f6a31 	flds	s12, [pc, #196]
  4f6078:	e59432e0 	ldr	r3, [r4, #736]
  4f607c:	edd35a0c 	flds	s11, [r3, #48]
  4f6080:	eec66a88 	fdivs	s13, s13, s16
  4f6084:	ee674aa6 	fmuls	s9, s15, s13
  4f6088:	eddd7a02 	flds	s15, [sp, #8]
  4f608c:	ee647aa7 	fmuls	s15, s9, s15
  4f6090:	ee654a26 	fmuls	s9, s10, s13
  4f6094:	ed9d5a01 	flds	s10, [sp, #4]
  4f6098:	ee447a85 	fmacs	s15, s9, s10
  4f609c:	ee676a26 	fmuls	s13, s14, s13
  4f60a0:	ed9d7a03 	flds	s14, [sp, #12]
  4f60a4:	ee467a87 	fmacs	s15, s13, s14
  4f60a8:	ee676ac8 	fnmuls	s13, s15, s16
  4f60ac:	eeb27a0e 	fconsts	s14, #46
  4f60b0:	ee267a87 	fmuls	s14, s13, s14
  4f60b4:	eeb47ac6 	fcmpes	s14, s12
  4f60b8:	eef1fa10 	fmstat
  4f60bc:	ceb07a46 	fcpysgt	s14, s12
  4f60c0:	ca000003 	bgt	4f60d4 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x9c>
  4f60c4:	eeb57a40 	fcmpzs	s14
  4f60c8:	eddf6a1d 	flds	s13, [pc, #116]
  4f60cc:	eef1fa10 	fmstat
  4f60d0:	4eb07a66 	fcpysmi	s14, s13
  4f60d4:	ee286a27 	fmuls	s12, s16, s15
  4f60d8:	eddf6a18 	flds	s13, [pc, #96]
  4f60dc:	eef27a0e 	fconsts	s15, #46
  4f60e0:	ee667a27 	fmuls	s15, s12, s15
  4f60e4:	ee357a87 	fadds	s14, s11, s14
  4f60e8:	eef47ae6 	fcmpes	s15, s13
  4f60ec:	ed837a0c 	fsts	s14, [r3, #48]
  4f60f0:	e59422e0 	ldr	r2, [r4, #736]
  4f60f4:	e2822050 	add	r2, r2, #80	; 0x50
  4f60f8:	ed927a0c 	flds	s14, [r2, #48]
  4f60fc:	eef1fa10 	fmstat
  4f6100:	cef07a66 	fcpysgt	s15, s13
  4f6104:	ca000003 	bgt	4f6118 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe0>
  4f6108:	eef57a40 	fcmpzs	s15
  4f610c:	eddf6a0c 	flds	s13, [pc, #48]
  4f6110:	eef1fa10 	fmstat
  4f6114:	4ef07a66 	fcpysmi	s15, s13
  4f6118:	ee777a27 	fadds	s15, s14, s15
  4f611c:	e3a03000 	mov	r3, #0	; 0x0
  4f6120:	edc27a0c 	fsts	s15, [r2, #48]
  4f6124:	e59422e0 	ldr	r2, [r4, #736]
  4f6128:	e5c23034 	strb	r3, [r2, #52]
  4f612c:	e59422e0 	ldr	r2, [r4, #736]
  4f6130:	e5c23084 	strb	r3, [r2, #132]
  4f6134:	e28dd014 	add	sp, sp, #20	; 0x14
  4f6138:	ecbd8b02 	vldmia	sp!, {d8}
  4f613c:	e8bd8030 	pop	{r4, r5, pc}
  4f6140:	43fa0000 	.word	0x43fa0000
  4f6144:	00000000 	.word	0x00000000
