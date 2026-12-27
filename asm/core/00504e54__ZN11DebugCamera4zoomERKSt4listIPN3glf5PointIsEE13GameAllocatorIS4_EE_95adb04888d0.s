/* _ZN11DebugCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE
 * DebugCamera::zoom(std::list<glf::Point<short>*, GameAllocator<glf::Point<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8026
 * Address: 0x00504e54  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8026
 * Status: analysis listing
 */

00504e54 <_ZN11DebugCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>:
  504e54:	e92d4010 	push	{r4, lr}
  504e58:	e891000c 	ldm	r1, {r2, r3}
  504e5c:	e1a04000 	mov	r4, r0
  504e60:	e5933008 	ldr	r3, [r3, #8]
  504e64:	e5922008 	ldr	r2, [r2, #8]
  504e68:	e1d310f2 	ldrsh	r1, [r3, #2]
  504e6c:	e1d200f2 	ldrsh	r0, [r2, #2]
  504e70:	e1d330f0 	ldrsh	r3, [r3]
  504e74:	e0611000 	rsb	r1, r1, r0
  504e78:	ee061a10 	fmsr	s12, r1
  504e7c:	eeb86bc6 	fsitod	d6, s12
  504e80:	e1d220f0 	ldrsh	r2, [r2]
  504e84:	e0633002 	rsb	r3, r3, r2
  504e88:	ee073a10 	fmsr	s14, r3
  504e8c:	ee266b06 	fmuld	d6, d6, d6
  504e90:	eeb87bc7 	fsitod	d7, s14
  504e94:	ee076b07 	fmacd	d6, d7, d7
  504e98:	eeb17bc6 	fsqrtd	d7, d6
  504e9c:	eeb47b47 	fcmpd	d7, d7
  504ea0:	eef1fa10 	fmstat
  504ea4:	0a000002 	beq	504eb4 <_ZN11DebugCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x60>
  504ea8:	ec510b16 	vmov	r0, r1, d6
  504eac:	ebf9ae8d 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  504eb0:	ec410b17 	vmov	d7, r0, r1
  504eb4:	eefd6bc7 	ftosizd	s13, d7
  504eb8:	e5942060 	ldr	r2, [r4, #96]
  504ebc:	edd47a1b 	flds	s15, [r4, #108]
  504ec0:	ee163a90 	fmrs	r3, s13
  504ec4:	e0621003 	rsb	r1, r2, r3
  504ec8:	e0210fc1 	eor	r0, r1, r1, asr #31
  504ecc:	e0400fc1 	sub	r0, r0, r1, asr #31
  504ed0:	e1530002 	cmp	r3, r2
  504ed4:	eeb07a67 	fcpys	s14, s15
  504ed8:	da000013 	ble	504f2c <_ZN11DebugCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xd8>
  504edc:	ee060a90 	fmsr	s13, r0
  504ee0:	eeb86ae6 	fsitos	s12, s13
  504ee4:	edd46a1c 	flds	s13, [r4, #112]
  504ee8:	ee467a66 	fnmacs	s15, s12, s13
  504eec:	eef16a08 	fconsts	s13, #24
  504ef0:	edc47a1b 	fsts	s15, [r4, #108]
  504ef4:	eef47ae6 	fcmpes	s15, s13
  504ef8:	eef1fa10 	fmstat
  504efc:	4ef07a66 	fcpysmi	s15, s13
  504f00:	4dc46a1b 	fstsmi	s13, [r4, #108]
  504f04:	eef47a47 	fcmps	s15, s14
  504f08:	e5843060 	str	r3, [r4, #96]
  504f0c:	eef1fa10 	fmstat
  504f10:	08bd8010 	popeq	{r4, pc}
  504f14:	e1a00004 	mov	r0, r4
  504f18:	ee171a90 	fmrs	r1, s15
  504f1c:	e5943000 	ldr	r3, [r4]
  504f20:	e1a0e00f 	mov	lr, pc
  504f24:	e593f030 	ldr	pc, [r3, #48]
  504f28:	e8bd8010 	pop	{r4, pc}
  504f2c:	aafffff4 	bge	504f04 <_ZN11DebugCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xb0>
  504f30:	ee060a90 	fmsr	s13, r0
  504f34:	eef85ae6 	fsitos	s11, s13
  504f38:	ed946a1c 	flds	s12, [r4, #112]
  504f3c:	eddf6a06 	flds	s13, [pc, #24]
  504f40:	ee457a86 	fmacs	s15, s11, s12
  504f44:	eef47ae6 	fcmpes	s15, s13
  504f48:	edc47a1b 	fsts	s15, [r4, #108]
  504f4c:	eef1fa10 	fmstat
  504f50:	cdc46a1b 	fstsgt	s13, [r4, #108]
  504f54:	cef07a66 	fcpysgt	s15, s13
  504f58:	eaffffe9 	b	504f04 <_ZN11DebugCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xb0>
  504f5c:	42480000 	.word	0x42480000
