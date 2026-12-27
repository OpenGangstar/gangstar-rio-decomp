/* _ZN11DebugCamera6scrollERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE
 * DebugCamera::scroll(std::list<glf::Point<short>*, GameAllocator<glf::Point<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23587
 * Address: 0x00504d8c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23587
 * Status: analysis listing
 */

00504d8c <_ZN11DebugCamera6scrollERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>:
  504d8c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  504d90:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  504d94:	e5913000 	ldr	r3, [r1]
  504d98:	e1a04000 	mov	r4, r0
  504d9c:	e5908064 	ldr	r8, [r0, #100]
  504da0:	e5907068 	ldr	r7, [r0, #104]
  504da4:	e5933008 	ldr	r3, [r3, #8]
  504da8:	e1d360f2 	ldrsh	r6, [r3, #2]
  504dac:	e1d350f0 	ldrsh	r5, [r3]
  504db0:	ebfa3216 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  504db4:	e0667007 	rsb	r7, r6, r7
  504db8:	e0658008 	rsb	r8, r5, r8
  504dbc:	ee090a10 	fmsr	s18, r0
  504dc0:	ebfa321a 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  504dc4:	eeb89ac9 	fsitos	s18, s18
  504dc8:	ee080a10 	fmsr	s16, r0
  504dcc:	ebfff1f4 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  504dd0:	ebfff44c 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  504dd4:	eeb88ac8 	fsitos	s16, s16
  504dd8:	ee078a90 	fmsr	s15, r8
  504ddc:	eef87ae7 	fsitos	s15, s15
  504de0:	ee060a90 	fmsr	s13, r0
  504de4:	ee867a88 	fdivs	s14, s13, s16
  504de8:	ee278a27 	fmuls	s16, s14, s15
  504dec:	ebfff1ec 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  504df0:	ebfff444 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  504df4:	ee077a90 	fmsr	s15, r7
  504df8:	e59f3050 	ldr	r3, [pc, #80]	; 504e50 <_ZN11DebugCamera6scrollERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xc4>
  504dfc:	e79f3003 	ldr	r3, [pc, r3]
  504e00:	e5933000 	ldr	r3, [r3]
  504e04:	e2833e52 	add	r3, r3, #1312	; 0x520
  504e08:	e2833008 	add	r3, r3, #8	; 0x8
  504e0c:	edd38a00 	flds	s17, [r3]
  504e10:	eef87ae7 	fsitos	s15, s15
  504e14:	ee060a90 	fmsr	s13, r0
  504e18:	ee867a89 	fdivs	s14, s13, s18
  504e1c:	e1a00004 	mov	r0, r4
  504e20:	ee677a27 	fmuls	s15, s14, s15
  504e24:	ee277ae8 	fnmuls	s14, s15, s17
  504e28:	ee171a10 	fmrs	r1, s14
  504e2c:	ebfffe72 	bl	5047fc <_ZN11DebugCamera16incVerticalAngleEf>
  504e30:	ee687a28 	fmuls	s15, s16, s17
  504e34:	e1a00004 	mov	r0, r4
  504e38:	ee171a90 	fmrs	r1, s15
  504e3c:	ebfffe73 	bl	504810 <_ZN11DebugCamera18incHorizontalAngleEf>
  504e40:	e5846068 	str	r6, [r4, #104]
  504e44:	e5845064 	str	r5, [r4, #100]
  504e48:	ecbd8b04 	vldmia	sp!, {d8-d9}
  504e4c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  504e50:	00983df0 	.word	0x00983df0
