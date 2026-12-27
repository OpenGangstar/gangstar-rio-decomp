/* _ZN7Jetpack18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Jetpack::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25756
 * Address: 0x004efb50  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 25756
 * Status: analysis listing
 */

004efb50 <_ZN7Jetpack18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  4efb50:	e92d4030 	push	{r4, r5, lr}
  4efb54:	ed2d8b02 	vstmdb	sp!, {d8}
  4efb58:	e1a04000 	mov	r4, r0
  4efb5c:	ee082a10 	fmsr	s16, r2
  4efb60:	e24dd014 	sub	sp, sp, #20	; 0x14
  4efb64:	e1a05001 	mov	r5, r1
  4efb68:	e5943000 	ldr	r3, [r4]
  4efb6c:	e28d0004 	add	r0, sp, #4	; 0x4
  4efb70:	e1a01004 	mov	r1, r4
  4efb74:	e1a0e00f 	mov	lr, pc
  4efb78:	e593f078 	ldr	pc, [r3, #120]
  4efb7c:	eeb77a00 	fconsts	s14, #112
  4efb80:	edd57a01 	flds	s15, [r5, #4]
  4efb84:	ed955a00 	flds	s10, [r5]
  4efb88:	edd55a02 	flds	s11, [r5, #8]
  4efb8c:	eddf6a1e 	flds	s13, [pc, #120]
  4efb90:	e59432e0 	ldr	r3, [r4, #736]
  4efb94:	ed936a0c 	flds	s12, [r3, #48]
  4efb98:	ee877a08 	fdivs	s14, s14, s16
  4efb9c:	ee674a87 	fmuls	s9, s15, s14
  4efba0:	eddd7a02 	flds	s15, [sp, #8]
  4efba4:	ee647aa7 	fmuls	s15, s9, s15
  4efba8:	ee654a07 	fmuls	s9, s10, s14
  4efbac:	ed9d5a01 	flds	s10, [sp, #4]
  4efbb0:	ee447a85 	fmacs	s15, s9, s10
  4efbb4:	ee655a87 	fmuls	s11, s11, s14
  4efbb8:	ed9d7a03 	flds	s14, [sp, #12]
  4efbbc:	ee457a87 	fmacs	s15, s11, s14
  4efbc0:	ee277ac8 	fnmuls	s14, s15, s16
  4efbc4:	eef27a0e 	fconsts	s15, #46
  4efbc8:	ee677a27 	fmuls	s15, s14, s15
  4efbcc:	eef47ae6 	fcmpes	s15, s13
  4efbd0:	eef1fa10 	fmstat
  4efbd4:	cef07a66 	fcpysgt	s15, s13
  4efbd8:	ca000003 	bgt	4efbec <_ZN7Jetpack18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x9c>
  4efbdc:	eef57a40 	fcmpzs	s15
  4efbe0:	ed9f7a0a 	flds	s14, [pc, #40]
  4efbe4:	eef1fa10 	fmstat
  4efbe8:	4ef07a47 	fcpysmi	s15, s14
  4efbec:	ee767a27 	fadds	s15, s12, s15
  4efbf0:	e3a02000 	mov	r2, #0	; 0x0
  4efbf4:	edc37a0c 	fsts	s15, [r3, #48]
  4efbf8:	e59432e0 	ldr	r3, [r4, #736]
  4efbfc:	e5c32034 	strb	r2, [r3, #52]
  4efc00:	e28dd014 	add	sp, sp, #20	; 0x14
  4efc04:	ecbd8b02 	vldmia	sp!, {d8}
  4efc08:	e8bd8030 	pop	{r4, r5, pc}
  4efc0c:	442f0000 	.word	0x442f0000
  4efc10:	00000000 	.word	0x00000000
