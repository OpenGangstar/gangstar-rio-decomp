/* _ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE
 * Vehicle::getNearestDoorDummy(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 174
 * Address: 0x00628c6c  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 174
 * Status: analysis listing
 */

00628c6c <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE>:
  628c6c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  628c70:	ed2d8b02 	vstmdb	sp!, {d8}
  628c74:	ed9f8a2f 	flds	s16, [pc, #188]
  628c78:	ed818a02 	fsts	s16, [r1, #8]
  628c7c:	e59027d4 	ldr	r2, [r0, #2004]
  628c80:	e24dd014 	sub	sp, sp, #20	; 0x14
  628c84:	e1a06000 	mov	r6, r0
  628c88:	e1a07001 	mov	r7, r1
  628c8c:	e3520000 	cmp	r2, #0	; 0x0
  628c90:	d3a08000 	movle	r8, #0	; 0x0
  628c94:	da000023 	ble	628d28 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0xbc>
  628c98:	e3a04000 	mov	r4, #0	; 0x0
  628c9c:	e28da004 	add	sl, sp, #4	; 0x4
  628ca0:	e1a05004 	mov	r5, r4
  628ca4:	e1a08004 	mov	r8, r4
  628ca8:	e59637e8 	ldr	r3, [r6, #2024]
  628cac:	e1a0000a 	mov	r0, sl
  628cb0:	e0833004 	add	r3, r3, r4
  628cb4:	e593301c 	ldr	r3, [r3, #28]
  628cb8:	e2531000 	subs	r1, r3, #0	; 0x0
  628cbc:	0a000015 	beq	628d18 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0xac>
  628cc0:	eb01bf06 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  628cc4:	ed977a01 	flds	s14, [r7, #4]
  628cc8:	eddd7a02 	flds	s15, [sp, #8]
  628ccc:	ee777a67 	fsubs	s15, s14, s15
  628cd0:	ed976a00 	flds	s12, [r7]
  628cd4:	eddd6a01 	flds	s13, [sp, #4]
  628cd8:	e3580000 	cmp	r8, #0	; 0x0
  628cdc:	ed977a02 	flds	s14, [r7, #8]
  628ce0:	ee677aa7 	fmuls	s15, s15, s15
  628ce4:	ee766a66 	fsubs	s13, s12, s13
  628ce8:	ee467aa6 	fmacs	s15, s13, s13
  628cec:	ee477a07 	fmacs	s15, s14, s14
  628cf0:	0a000003 	beq	628d04 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0x98>
  628cf4:	eeb48ae7 	fcmpes	s16, s15
  628cf8:	eef1fa10 	fmstat
  628cfc:	d59627d4 	ldrle	r2, [r6, #2004]
  628d00:	da000004 	ble	628d18 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0xac>
  628d04:	e59637e8 	ldr	r3, [r6, #2024]
  628d08:	eeb08a67 	fcpys	s16, s15
  628d0c:	e59627d4 	ldr	r2, [r6, #2004]
  628d10:	e0833004 	add	r3, r3, r4
  628d14:	e593801c 	ldr	r8, [r3, #28]
  628d18:	e2855001 	add	r5, r5, #1	; 0x1
  628d1c:	e284402c 	add	r4, r4, #44	; 0x2c
  628d20:	e1550002 	cmp	r5, r2
  628d24:	baffffdf 	blt	628ca8 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0x3c>
  628d28:	e1a00008 	mov	r0, r8
  628d2c:	e28dd014 	add	sp, sp, #20	; 0x14
  628d30:	ecbd8b02 	vldmia	sp!, {d8}
  628d34:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  628d38:	00000000 	.word	0x00000000
