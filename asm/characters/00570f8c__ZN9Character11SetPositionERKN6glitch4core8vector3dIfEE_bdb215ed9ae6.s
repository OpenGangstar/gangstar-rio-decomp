/* _ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE
 * Character::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29521
 * Address: 0x00570f8c  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29521
 * Status: analysis listing
 */

00570f8c <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE>:
  570f8c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  570f90:	ed2d8b02 	vstmdb	sp!, {d8}
  570f94:	e1a04000 	mov	r4, r0
  570f98:	e24dd024 	sub	sp, sp, #36	; 0x24
  570f9c:	ebf971b9 	bl	3cd688 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  570fa0:	e5943880 	ldr	r3, [r4, #2176]
  570fa4:	e3530000 	cmp	r3, #0	; 0x0
  570fa8:	0a000030 	beq	571070 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0xe4>
  570fac:	e594302c 	ldr	r3, [r4, #44]
  570fb0:	e3530000 	cmp	r3, #0	; 0x0
  570fb4:	0a000005 	beq	570fd0 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x44>
  570fb8:	e5933094 	ldr	r3, [r3, #148]
  570fbc:	eddf7a3f 	flds	s15, [pc, #252]
  570fc0:	edc37a0f 	fsts	s15, [r3, #60]
  570fc4:	edc37a0e 	fsts	s15, [r3, #56]
  570fc8:	eddf7a3d 	flds	s15, [pc, #244]
  570fcc:	edc37a10 	fsts	s15, [r3, #64]
  570fd0:	e3a03001 	mov	r3, #1	; 0x1
  570fd4:	e28d000c 	add	r0, sp, #12	; 0xc
  570fd8:	e5c43669 	strb	r3, [r4, #1641]
  570fdc:	e1a01004 	mov	r1, r4
  570fe0:	e5943000 	ldr	r3, [r4]
  570fe4:	e1a0e00f 	mov	lr, pc
  570fe8:	e593f06c 	ldr	pc, [r3, #108]
  570fec:	e5943024 	ldr	r3, [r4, #36]
  570ff0:	eddf7a34 	flds	s15, [pc, #208]
  570ff4:	ed9d7a05 	flds	s14, [sp, #20]
  570ff8:	e3530000 	cmp	r3, #0	; 0x0
  570ffc:	e5945880 	ldr	r5, [r4, #2176]
  571000:	ee878a27 	fdivs	s16, s14, s15
  571004:	0a000023 	beq	571098 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x10c>
  571008:	e1a00003 	mov	r0, r3
  57100c:	e5933000 	ldr	r3, [r3]
  571010:	e1a0e00f 	mov	lr, pc
  571014:	e593f050 	ldr	pc, [r3, #80]
  571018:	ee181a10 	fmrs	r1, s16
  57101c:	e1a0200d 	mov	r2, sp
  571020:	e1a03000 	mov	r3, r0
  571024:	e1a00005 	mov	r0, r5
  571028:	edd36a08 	flds	s13, [r3, #32]
  57102c:	ed937a09 	flds	s14, [r3, #36]
  571030:	edd37a0a 	flds	s15, [r3, #40]
  571034:	edcd6a00 	fsts	s13, [sp]
  571038:	ed8d7a01 	fsts	s14, [sp, #4]
  57103c:	edcd7a02 	fsts	s15, [sp, #8]
  571040:	eb0fe3a8 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  571044:	eddf7a1f 	flds	s15, [pc, #124]
  571048:	ed9d7a04 	flds	s14, [sp, #16]
  57104c:	eddd6a03 	flds	s13, [sp, #12]
  571050:	ee877a27 	fdivs	s14, s14, s15
  571054:	e5940880 	ldr	r0, [r4, #2176]
  571058:	e28d1018 	add	r1, sp, #24	; 0x18
  57105c:	eec67aa7 	fdivs	s15, s13, s15
  571060:	ed8d7a07 	fsts	s14, [sp, #28]
  571064:	edcd7a06 	fsts	s15, [sp, #24]
  571068:	e5902050 	ldr	r2, [r0, #80]
  57106c:	eb0fe3fb 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  571070:	e30038b8 	movw	r3, #2232	; 0x8b8
  571074:	e3e06010 	mvn	r6, #16	; 0x10
  571078:	e3e07000 	mvn	r7, #0	; 0x0
  57107c:	e18480d3 	ldrd	r8, [r4, r3]
  571080:	e0080006 	and	r0, r8, r6
  571084:	e0091007 	and	r1, r9, r7
  571088:	e18400f3 	strd	r0, [r4, r3]
  57108c:	e28dd024 	add	sp, sp, #36	; 0x24
  571090:	ecbd8b02 	vldmia	sp!, {d8}
  571094:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  571098:	e59f002c 	ldr	r0, [pc, #44]	; 5710cc <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x140>
  57109c:	e3a010a6 	mov	r1, #166	; 0xa6
  5710a0:	e59f2028 	ldr	r2, [pc, #40]	; 5710d0 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x144>
  5710a4:	e59f3028 	ldr	r3, [pc, #40]	; 5710d4 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x148>
  5710a8:	e08f0000 	add	r0, pc, r0
  5710ac:	e08f2002 	add	r2, pc, r2
  5710b0:	e08f3003 	add	r3, pc, r3
  5710b4:	ebf800b1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5710b8:	e5943024 	ldr	r3, [r4, #36]
  5710bc:	eaffffd1 	b	571008 <_ZN9Character11SetPositionERKN6glitch4core8vector3dIfEE+0x7c>
  5710c0:	00000000 	.word	0x00000000
  5710c4:	497423f0 	.word	0x497423f0
  5710c8:	42c80000 	.word	0x42c80000
  5710cc:	007b8cec 	.word	0x007b8cec
  5710d0:	007de8d4 	.word	0x007de8d4
  5710d4:	007b8d20 	.word	0x007b8d20
