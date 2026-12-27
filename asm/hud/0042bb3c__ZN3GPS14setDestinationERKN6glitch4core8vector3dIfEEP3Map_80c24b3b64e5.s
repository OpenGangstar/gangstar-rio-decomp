/* _ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map
 * GPS::setDestination(glitch::core::vector3d<float> const&, Map*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4539
 * Address: 0x0042bb3c  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 4539
 * Status: analysis listing
 */

0042bb3c <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map>:
  42bb3c:	e92d4070 	push	{r4, r5, r6, lr}
  42bb40:	e1a04000 	mov	r4, r0
  42bb44:	e24dd018 	sub	sp, sp, #24	; 0x18
  42bb48:	e1a06002 	mov	r6, r2
  42bb4c:	e1a05001 	mov	r5, r1
  42bb50:	eb00127c 	bl	430548 <_ZN3GPS5cleanEv>
  42bb54:	e5846004 	str	r6, [r4, #4]
  42bb58:	e1a00004 	mov	r0, r4
  42bb5c:	eb001390 	bl	4309a4 <_ZN3GPS23_updatePhysicAttributesEv>
  42bb60:	e5943000 	ldr	r3, [r4]
  42bb64:	e3530000 	cmp	r3, #0	; 0x0
  42bb68:	0a000038 	beq	42bc50 <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map+0x114>
  42bb6c:	e28d0010 	add	r0, sp, #16	; 0x10
  42bb70:	e1a0100d 	mov	r1, sp
  42bb74:	e28d2014 	add	r2, sp, #20	; 0x14
  42bb78:	edd57a00 	flds	s15, [r5]
  42bb7c:	edcd7a00 	fsts	s15, [sp]
  42bb80:	edd57a01 	flds	s15, [r5, #4]
  42bb84:	edcd7a01 	fsts	s15, [sp, #4]
  42bb88:	eddf7a34 	flds	s15, [pc, #208]
  42bb8c:	edcd7a02 	fsts	s15, [sp, #8]
  42bb90:	ebfeb1c6 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  42bb94:	e1dd21b2 	ldrh	r2, [sp, #18]
  42bb98:	e30f3ff8 	movw	r3, #65528	; 0xfff8
  42bb9c:	e3403000 	movt	r3, #0	; 0x0
  42bba0:	e3e00000 	mvn	r0, #0	; 0x0
  42bba4:	e1e01002 	mvn	r1, r2
  42bba8:	e58d000c 	str	r0, [sp, #12]
  42bbac:	e0013003 	and	r3, r1, r3
  42bbb0:	e3530000 	cmp	r3, #0	; 0x0
  42bbb4:	15dd3012 	ldrbne	r3, [sp, #18]
  42bbb8:	0a000017 	beq	42bc1c <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map+0xe0>
  42bbbc:	e59f10a0 	ldr	r1, [pc, #160]	; 42bc64 <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map+0x128>
  42bbc0:	e1a021a2 	lsr	r2, r2, #3
  42bbc4:	e2033007 	and	r3, r3, #7	; 0x7
  42bbc8:	e79f1001 	ldr	r1, [pc, r1]
  42bbcc:	e0822182 	add	r2, r2, r2, lsl #3
  42bbd0:	e591100c 	ldr	r1, [r1, #12]
  42bbd4:	e0812102 	add	r2, r1, r2, lsl #2
  42bbd8:	e5d22006 	ldrb	r2, [r2, #6]
  42bbdc:	e1530002 	cmp	r3, r2
  42bbe0:	0a00001a 	beq	42bc50 <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map+0x114>
  42bbe4:	e3a03001 	mov	r3, #1	; 0x1
  42bbe8:	e5c43039 	strb	r3, [r4, #57]
  42bbec:	edd57a00 	flds	s15, [r5]
  42bbf0:	edc47a02 	fsts	s15, [r4, #8]
  42bbf4:	edd57a01 	flds	s15, [r5, #4]
  42bbf8:	edc47a03 	fsts	s15, [r4, #12]
  42bbfc:	edd57a02 	flds	s15, [r5, #8]
  42bc00:	edc47a04 	fsts	s15, [r4, #16]
  42bc04:	e1a00004 	mov	r0, r4
  42bc08:	e3a01001 	mov	r1, #1	; 0x1
  42bc0c:	eb001081 	bl	42fe18 <_ZN3GPS6updateEb>
  42bc10:	e5d40039 	ldrb	r0, [r4, #57]
  42bc14:	e28dd018 	add	sp, sp, #24	; 0x18
  42bc18:	e8bd8070 	pop	{r4, r5, r6, pc}
  42bc1c:	e5dd100e 	ldrb	r1, [sp, #14]
  42bc20:	e5dd3012 	ldrb	r3, [sp, #18]
  42bc24:	e0211003 	eor	r1, r1, r3
  42bc28:	e3110007 	tst	r1, #7	; 0x7
  42bc2c:	1affffe2 	bne	42bbbc <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map+0x80>
  42bc30:	e1ddc0bc 	ldrh	ip, [sp, #12]
  42bc34:	e30f1ffe 	movw	r1, #65534	; 0xfffe
  42bc38:	e1dd01b0 	ldrh	r0, [sp, #16]
  42bc3c:	e3401000 	movt	r1, #0	; 0x0
  42bc40:	e02c0000 	eor	r0, ip, r0
  42bc44:	e0001001 	and	r1, r0, r1
  42bc48:	e3510000 	cmp	r1, #0	; 0x0
  42bc4c:	1affffda 	bne	42bbbc <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map+0x80>
  42bc50:	e5d40039 	ldrb	r0, [r4, #57]
  42bc54:	e3500000 	cmp	r0, #0	; 0x0
  42bc58:	0affffed 	beq	42bc14 <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map+0xd8>
  42bc5c:	eaffffe8 	b	42bc04 <_ZN3GPS14setDestinationERKN6glitch4core8vector3dIfEEP3Map+0xc8>
  42bc60:	497423f0 	.word	0x497423f0
  42bc64:	00a5df5c 	.word	0x00a5df5c
