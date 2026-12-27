/* _ZN9FPSCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE
 * FPSCamera::zoom(std::list<glf::Point<short>*, GameAllocator<glf::Point<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2720
 * Address: 0x00507d60  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2720
 * Status: analysis listing
 */

00507d60 <_ZN9FPSCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>:
  507d60:	e92d4010 	push	{r4, lr}
  507d64:	e891000c 	ldm	r1, {r2, r3}
  507d68:	e1a04000 	mov	r4, r0
  507d6c:	e5933008 	ldr	r3, [r3, #8]
  507d70:	e5922008 	ldr	r2, [r2, #8]
  507d74:	e1d310f2 	ldrsh	r1, [r3, #2]
  507d78:	e1d200f2 	ldrsh	r0, [r2, #2]
  507d7c:	e1d330f0 	ldrsh	r3, [r3]
  507d80:	e0611000 	rsb	r1, r1, r0
  507d84:	ee061a10 	fmsr	s12, r1
  507d88:	eeb86bc6 	fsitod	d6, s12
  507d8c:	e1d220f0 	ldrsh	r2, [r2]
  507d90:	e0633002 	rsb	r3, r3, r2
  507d94:	ee073a10 	fmsr	s14, r3
  507d98:	ee266b06 	fmuld	d6, d6, d6
  507d9c:	eeb87bc7 	fsitod	d7, s14
  507da0:	ee076b07 	fmacd	d6, d7, d7
  507da4:	eeb17bc6 	fsqrtd	d7, d6
  507da8:	eeb47b47 	fcmpd	d7, d7
  507dac:	eef1fa10 	fmstat
  507db0:	0a000002 	beq	507dc0 <_ZN9FPSCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x60>
  507db4:	ec510b16 	vmov	r0, r1, d6
  507db8:	ebf9a2ca 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  507dbc:	ec410b17 	vmov	d7, r0, r1
  507dc0:	eefd6bc7 	ftosizd	s13, d7
  507dc4:	e5942050 	ldr	r2, [r4, #80]
  507dc8:	edd47a1d 	flds	s15, [r4, #116]
  507dcc:	ee163a90 	fmrs	r3, s13
  507dd0:	e0621003 	rsb	r1, r2, r3
  507dd4:	e0210fc1 	eor	r0, r1, r1, asr #31
  507dd8:	e0400fc1 	sub	r0, r0, r1, asr #31
  507ddc:	e1530002 	cmp	r3, r2
  507de0:	eeb07a67 	fcpys	s14, s15
  507de4:	da000013 	ble	507e38 <_ZN9FPSCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xd8>
  507de8:	ee060a90 	fmsr	s13, r0
  507dec:	eeb86ae6 	fsitos	s12, s13
  507df0:	edd46a1e 	flds	s13, [r4, #120]
  507df4:	ee467a66 	fnmacs	s15, s12, s13
  507df8:	eef16a08 	fconsts	s13, #24
  507dfc:	edc47a1d 	fsts	s15, [r4, #116]
  507e00:	eef47ae6 	fcmpes	s15, s13
  507e04:	eef1fa10 	fmstat
  507e08:	4ef07a66 	fcpysmi	s15, s13
  507e0c:	4dc46a1d 	fstsmi	s13, [r4, #116]
  507e10:	eef47a47 	fcmps	s15, s14
  507e14:	e5843050 	str	r3, [r4, #80]
  507e18:	eef1fa10 	fmstat
  507e1c:	08bd8010 	popeq	{r4, pc}
  507e20:	e1a00004 	mov	r0, r4
  507e24:	ee171a90 	fmrs	r1, s15
  507e28:	e5943000 	ldr	r3, [r4]
  507e2c:	e1a0e00f 	mov	lr, pc
  507e30:	e593f030 	ldr	pc, [r3, #48]
  507e34:	e8bd8010 	pop	{r4, pc}
  507e38:	aafffff4 	bge	507e10 <_ZN9FPSCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xb0>
  507e3c:	ee060a90 	fmsr	s13, r0
  507e40:	eef85ae6 	fsitos	s11, s13
  507e44:	ed946a1e 	flds	s12, [r4, #120]
  507e48:	eddf6a06 	flds	s13, [pc, #24]
  507e4c:	ee457a86 	fmacs	s15, s11, s12
  507e50:	eef47ae6 	fcmpes	s15, s13
  507e54:	edc47a1d 	fsts	s15, [r4, #116]
  507e58:	eef1fa10 	fmstat
  507e5c:	cdc46a1d 	fstsgt	s13, [r4, #116]
  507e60:	cef07a66 	fcpysgt	s15, s13
  507e64:	eaffffe9 	b	507e10 <_ZN9FPSCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xb0>
  507e68:	42480000 	.word	0x42480000
