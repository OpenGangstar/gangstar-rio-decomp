/* _ZN7Jetpack16togglePickupModeEb
 * Jetpack::togglePickupMode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30265
 * Address: 0x004f0c84  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 30265
 * Status: analysis listing
 */

004f0c84 <_ZN7Jetpack16togglePickupModeEb>:
  4f0c84:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4f0c88:	ed2d8b02 	vstmdb	sp!, {d8}
  4f0c8c:	e2515000 	subs	r5, r1, #0	; 0x0
  4f0c90:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4f0c94:	e1a04000 	mov	r4, r0
  4f0c98:	0a000035 	beq	4f0d74 <_ZN7Jetpack16togglePickupModeEb+0xf0>
  4f0c9c:	e3a01001 	mov	r1, #1	; 0x1
  4f0ca0:	e28d500c 	add	r5, sp, #12	; 0xc
  4f0ca4:	ebfff15d 	bl	4ed220 <_ZN7Jetpack11setGlowAnimEb>
  4f0ca8:	e3a01000 	mov	r1, #0	; 0x0
  4f0cac:	e5940184 	ldr	r0, [r4, #388]
  4f0cb0:	eb11e5e7 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f0cb4:	e5943000 	ldr	r3, [r4]
  4f0cb8:	e1a00004 	mov	r0, r4
  4f0cbc:	e59472e0 	ldr	r7, [r4, #736]
  4f0cc0:	e594602c 	ldr	r6, [r4, #44]
  4f0cc4:	e1a0e00f 	mov	lr, pc
  4f0cc8:	e593f0bc 	ldr	pc, [r3, #188]
  4f0ccc:	e287700c 	add	r7, r7, #12	; 0xc
  4f0cd0:	e1a01007 	mov	r1, r7
  4f0cd4:	edd07a02 	flds	s15, [r0, #8]
  4f0cd8:	e1a03000 	mov	r3, r0
  4f0cdc:	ed937a05 	flds	s14, [r3, #20]
  4f0ce0:	ee777a67 	fsubs	s15, s14, s15
  4f0ce4:	e3a03000 	mov	r3, #0	; 0x0
  4f0ce8:	e1a00006 	mov	r0, r6
  4f0cec:	ee172a90 	fmrs	r2, s15
  4f0cf0:	eddf7a33 	flds	s15, [pc, #204]
  4f0cf4:	edcd7a00 	fsts	s15, [sp]
  4f0cf8:	ebfb98c8 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4f0cfc:	eddf7a31 	flds	s15, [pc, #196]
  4f0d00:	e5943000 	ldr	r3, [r4]
  4f0d04:	e1a01004 	mov	r1, r4
  4f0d08:	ee080a10 	fmsr	s16, r0
  4f0d0c:	eeb58a40 	fcmpzs	s16
  4f0d10:	e1a00005 	mov	r0, r5
  4f0d14:	eef1fa10 	fmstat
  4f0d18:	4eb08a67 	fcpysmi	s16, s15
  4f0d1c:	e1a0e00f 	mov	lr, pc
  4f0d20:	e593f06c 	ldr	pc, [r3, #108]
  4f0d24:	eddf7a28 	flds	s15, [pc, #160]
  4f0d28:	e5943024 	ldr	r3, [r4, #36]
  4f0d2c:	e5942008 	ldr	r2, [r4, #8]
  4f0d30:	ee388a27 	fadds	s16, s16, s15
  4f0d34:	e3530000 	cmp	r3, #0	; 0x0
  4f0d38:	e3c22044 	bic	r2, r2, #68	; 0x44
  4f0d3c:	e3822902 	orr	r2, r2, #32768	; 0x8000
  4f0d40:	e5842008 	str	r2, [r4, #8]
  4f0d44:	ed8d8a05 	fsts	s16, [sp, #20]
  4f0d48:	0a000013 	beq	4f0d9c <_ZN7Jetpack16togglePickupModeEb+0x118>
  4f0d4c:	e1a00003 	mov	r0, r3
  4f0d50:	e1a01005 	mov	r1, r5
  4f0d54:	e5933000 	ldr	r3, [r3]
  4f0d58:	e1a0e00f 	mov	lr, pc
  4f0d5c:	e593f0a8 	ldr	pc, [r3, #168]
  4f0d60:	e3a03001 	mov	r3, #1	; 0x1
  4f0d64:	e5c4391c 	strb	r3, [r4, #2332]
  4f0d68:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4f0d6c:	ecbd8b02 	vldmia	sp!, {d8}
  4f0d70:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4f0d74:	ebfff129 	bl	4ed220 <_ZN7Jetpack11setGlowAnimEb>
  4f0d78:	e5940184 	ldr	r0, [r4, #388]
  4f0d7c:	e3a01001 	mov	r1, #1	; 0x1
  4f0d80:	eb11e5b3 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f0d84:	e5943008 	ldr	r3, [r4, #8]
  4f0d88:	e5c4591c 	strb	r5, [r4, #2332]
  4f0d8c:	e3833044 	orr	r3, r3, #68	; 0x44
  4f0d90:	e3c33902 	bic	r3, r3, #32768	; 0x8000
  4f0d94:	e5843008 	str	r3, [r4, #8]
  4f0d98:	eafffff2 	b	4f0d68 <_ZN7Jetpack16togglePickupModeEb+0xe4>
  4f0d9c:	e59f002c 	ldr	r0, [pc, #44]	; 4f0dd0 <_ZN7Jetpack16togglePickupModeEb+0x14c>
  4f0da0:	e3a010a6 	mov	r1, #166	; 0xa6
  4f0da4:	e59f2028 	ldr	r2, [pc, #40]	; 4f0dd4 <_ZN7Jetpack16togglePickupModeEb+0x150>
  4f0da8:	e59f3028 	ldr	r3, [pc, #40]	; 4f0dd8 <_ZN7Jetpack16togglePickupModeEb+0x154>
  4f0dac:	e08f0000 	add	r0, pc, r0
  4f0db0:	e08f2002 	add	r2, pc, r2
  4f0db4:	e08f3003 	add	r3, pc, r3
  4f0db8:	ebfa0170 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f0dbc:	e5943024 	ldr	r3, [r4, #36]
  4f0dc0:	eaffffe1 	b	4f0d4c <_ZN7Jetpack16togglePickupModeEb+0xc8>
  4f0dc4:	447a0000 	.word	0x447a0000
  4f0dc8:	00000000 	.word	0x00000000
  4f0dcc:	42960000 	.word	0x42960000
  4f0dd0:	00838fe8 	.word	0x00838fe8
  4f0dd4:	00853cd0 	.word	0x00853cd0
  4f0dd8:	0083901c 	.word	0x0083901c
