/* _ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE
 * Character::collisionWithVehicle(Vehicle*, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7965
 * Address: 0x0056fb64  Size: 0x5e0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7965
 * Status: analysis listing
 */

0056fb64 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE>:
  56fb64:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  56fb68:	ed2d8b02 	vstmdb	sp!, {d8}
  56fb6c:	e5d03775 	ldrb	r3, [r0, #1909]
  56fb70:	e59f54a0 	ldr	r5, [pc, #1184]	; 570018 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x4b4>
  56fb74:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  56fb78:	e3530000 	cmp	r3, #0	; 0x0
  56fb7c:	e1a04000 	mov	r4, r0
  56fb80:	e08f5005 	add	r5, pc, r5
  56fb84:	e1a06001 	mov	r6, r1
  56fb88:	e1a0a002 	mov	sl, r2
  56fb8c:	0a00000a 	beq	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fb90:	e30038b8 	movw	r3, #2232	; 0x8b8
  56fb94:	e3a08000 	mov	r8, #0	; 0x0
  56fb98:	e3a09002 	mov	r9, #2	; 0x2
  56fb9c:	e18000d3 	ldrd	r0, [r0, r3]
  56fba0:	e0002008 	and	r2, r0, r8
  56fba4:	e0013009 	and	r3, r1, r9
  56fba8:	e3520000 	cmp	r2, #0	; 0x0
  56fbac:	0a000005 	beq	56fbc8 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x64>
  56fbb0:	e5943888 	ldr	r3, [r4, #2184]
  56fbb4:	e3530000 	cmp	r3, #0	; 0x0
  56fbb8:	0a000007 	beq	56fbdc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x78>
  56fbbc:	e28dd05c 	add	sp, sp, #92	; 0x5c
  56fbc0:	ecbd8b02 	vldmia	sp!, {d8}
  56fbc4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56fbc8:	e3530002 	cmp	r3, #2	; 0x2
  56fbcc:	0afffffa 	beq	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fbd0:	e5943888 	ldr	r3, [r4, #2184]
  56fbd4:	e3530000 	cmp	r3, #0	; 0x0
  56fbd8:	1afffff7 	bne	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fbdc:	e594388c 	ldr	r3, [r4, #2188]
  56fbe0:	e3530000 	cmp	r3, #0	; 0x0
  56fbe4:	1afffff4 	bne	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fbe8:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  56fbec:	e3a09000 	mov	r9, #0	; 0x0
  56fbf0:	e0002008 	and	r2, r0, r8
  56fbf4:	e0013009 	and	r3, r1, r9
  56fbf8:	e3520102 	cmp	r2, #-2147483648	; 0x80000000
  56fbfc:	0a00014d 	beq	570138 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x5d4>
  56fc00:	e3a08000 	mov	r8, #0	; 0x0
  56fc04:	e3a09001 	mov	r9, #1	; 0x1
  56fc08:	e0002008 	and	r2, r0, r8
  56fc0c:	e0013009 	and	r3, r1, r9
  56fc10:	e3520000 	cmp	r2, #0	; 0x0
  56fc14:	1a000001 	bne	56fc20 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0xbc>
  56fc18:	e3530001 	cmp	r3, #1	; 0x1
  56fc1c:	0affffe6 	beq	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fc20:	e5947778 	ldr	r7, [r4, #1912]
  56fc24:	e3570000 	cmp	r7, #0	; 0x0
  56fc28:	1affffe3 	bne	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fc2c:	e5963000 	ldr	r3, [r6]
  56fc30:	e1a00006 	mov	r0, r6
  56fc34:	e1a0e00f 	mov	lr, pc
  56fc38:	e593f0a0 	ldr	pc, [r3, #160]
  56fc3c:	eeb36a02 	fconsts	s12, #50
  56fc40:	ee070a10 	fmsr	s14, r0
  56fc44:	eeb47a46 	fcmps	s14, s12
  56fc48:	eef1fa10 	fmstat
  56fc4c:	daffffda 	ble	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fc50:	edda7a01 	flds	s15, [sl, #4]
  56fc54:	ee677aa7 	fmuls	s15, s15, s15
  56fc58:	edda6a00 	flds	s13, [sl]
  56fc5c:	ed9a7a02 	flds	s14, [sl, #8]
  56fc60:	ee467aa6 	fmacs	s15, s13, s13
  56fc64:	ee477a07 	fmacs	s15, s14, s14
  56fc68:	ed9f7ae6 	flds	s14, [pc, #920]
  56fc6c:	eef17ae7 	fsqrts	s15, s15
  56fc70:	ee877a87 	fdivs	s14, s15, s14
  56fc74:	eddf7ae4 	flds	s15, [pc, #912]
  56fc78:	ee677a27 	fmuls	s15, s14, s15
  56fc7c:	eef47ac6 	fcmpes	s15, s12
  56fc80:	eef1fa10 	fmstat
  56fc84:	daffffcc 	ble	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fc88:	ed9f7ae0 	flds	s14, [pc, #896]
  56fc8c:	eef47ac7 	fcmpes	s15, s14
  56fc90:	eef1fa10 	fmstat
  56fc94:	4a0000c6 	bmi	56ffb4 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x450>
  56fc98:	b1a08007 	movlt	r8, r7
  56fc9c:	aa0000e2 	bge	57002c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x4c8>
  56fca0:	e1a00004 	mov	r0, r4
  56fca4:	ebffe6f6 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  56fca8:	e3500000 	cmp	r0, #0	; 0x0
  56fcac:	0a00003f 	beq	56fdb0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x24c>
  56fcb0:	e5846888 	str	r6, [r4, #2184]
  56fcb4:	e59637d0 	ldr	r3, [r6, #2000]
  56fcb8:	e3530000 	cmp	r3, #0	; 0x0
  56fcbc:	da0000cd 	ble	56fff8 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x494>
  56fcc0:	e59637dc 	ldr	r3, [r6, #2012]
  56fcc4:	e5930000 	ldr	r0, [r3]
  56fcc8:	e3500000 	cmp	r0, #0	; 0x0
  56fccc:	0a000116 	beq	57012c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x5c8>
  56fcd0:	e59f2344 	ldr	r2, [pc, #836]	; 57001c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x4b8>
  56fcd4:	e5963050 	ldr	r3, [r6, #80]
  56fcd8:	e7951002 	ldr	r1, [r5, r2]
  56fcdc:	e1a02303 	lsl	r2, r3, #6
  56fce0:	e5911010 	ldr	r1, [r1, #16]
  56fce4:	e0422183 	sub	r2, r2, r3, lsl #3
  56fce8:	e0812002 	add	r2, r1, r2
  56fcec:	e5922010 	ldr	r2, [r2, #16]
  56fcf0:	e3520005 	cmp	r2, #5	; 0x5
  56fcf4:	0a000029 	beq	56fda0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x23c>
  56fcf8:	e3530005 	cmp	r3, #5	; 0x5
  56fcfc:	0a000027 	beq	56fda0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x23c>
  56fd00:	e3a01007 	mov	r1, #7	; 0x7
  56fd04:	eb00439c 	bl	580b7c <_ZN9Character5shoutEi>
  56fd08:	e59627d0 	ldr	r2, [r6, #2000]
  56fd0c:	e5943000 	ldr	r3, [r4]
  56fd10:	e3520000 	cmp	r2, #0	; 0x0
  56fd14:	e593c0d0 	ldr	ip, [r3, #208]
  56fd18:	d3a03000 	movle	r3, #0	; 0x0
  56fd1c:	c59637dc 	ldrgt	r3, [r6, #2012]
  56fd20:	da000000 	ble	56fd28 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x1c4>
  56fd24:	e5933000 	ldr	r3, [r3]
  56fd28:	e1a01008 	mov	r1, r8
  56fd2c:	e3a0200a 	mov	r2, #10	; 0xa
  56fd30:	e3e00000 	mvn	r0, #0	; 0x0
  56fd34:	e58d0000 	str	r0, [sp]
  56fd38:	e1a00004 	mov	r0, r4
  56fd3c:	e12fff3c 	blx	ip
  56fd40:	e1a00004 	mov	r0, r4
  56fd44:	ebffebee 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56fd48:	e3500000 	cmp	r0, #0	; 0x0
  56fd4c:	1a00000a 	bne	56fd7c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x218>
  56fd50:	e1a00004 	mov	r0, r4
  56fd54:	eb00267b 	bl	579748 <_ZN9Character12stopShootingEv>
  56fd58:	e594389c 	ldr	r3, [r4, #2204]
  56fd5c:	e3530000 	cmp	r3, #0	; 0x0
  56fd60:	da0000d9 	ble	5700cc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x568>
  56fd64:	e1a00004 	mov	r0, r4
  56fd68:	e5943000 	ldr	r3, [r4]
  56fd6c:	e3a01013 	mov	r1, #19	; 0x13
  56fd70:	e1a0e00f 	mov	lr, pc
  56fd74:	e593f0d8 	ldr	pc, [r3, #216]
  56fd78:	eaffff8f 	b	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  56fd7c:	e1a00004 	mov	r0, r4
  56fd80:	ebffe6bf 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  56fd84:	e3500000 	cmp	r0, #0	; 0x0
  56fd88:	1afffff5 	bne	56fd64 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x200>
  56fd8c:	e59f328c 	ldr	r3, [pc, #652]	; 570020 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x4bc>
  56fd90:	e7953003 	ldr	r3, [r5, r3]
  56fd94:	e5930000 	ldr	r0, [r3]
  56fd98:	eb00266a 	bl	579748 <_ZN9Character12stopShootingEv>
  56fd9c:	eafffff0 	b	56fd64 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x200>
  56fda0:	e3a01008 	mov	r1, #8	; 0x8
  56fda4:	eb004374 	bl	580b7c <_ZN9Character5shoutEi>
  56fda8:	e59627d0 	ldr	r2, [r6, #2000]
  56fdac:	eaffffd6 	b	56fd0c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x1a8>
  56fdb0:	e28d004c 	add	r0, sp, #76	; 0x4c
  56fdb4:	e1a01004 	mov	r1, r4
  56fdb8:	e5943000 	ldr	r3, [r4]
  56fdbc:	e1a0e00f 	mov	lr, pc
  56fdc0:	e593f078 	ldr	pc, [r3, #120]
  56fdc4:	e28d0040 	add	r0, sp, #64	; 0x40
  56fdc8:	e1a0100a 	mov	r1, sl
  56fdcc:	ebfe8fe2 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  56fdd0:	eddd7a11 	flds	s15, [sp, #68]
  56fdd4:	ed9d7a14 	flds	s14, [sp, #80]
  56fdd8:	ee278a27 	fmuls	s16, s14, s15
  56fddc:	eddd7a10 	flds	s15, [sp, #64]
  56fde0:	ed9d7a13 	flds	s14, [sp, #76]
  56fde4:	ee078a27 	fmacs	s16, s14, s15
  56fde8:	eddd7a12 	flds	s15, [sp, #72]
  56fdec:	ed9d7a15 	flds	s14, [sp, #84]
  56fdf0:	ee078a27 	fmacs	s16, s14, s15
  56fdf4:	eeb58ac0 	fcmpezs	s16
  56fdf8:	eef1fa10 	fmstat
  56fdfc:	ca0000a6 	bgt	57009c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x538>
  56fe00:	e3a0b021 	mov	fp, #33	; 0x21
  56fe04:	e3a0901f 	mov	r9, #31	; 0x1f
  56fe08:	e3a03020 	mov	r3, #32	; 0x20
  56fe0c:	ed9f8a80 	flds	s16, [pc, #512]
  56fe10:	e58d300c 	str	r3, [sp, #12]
  56fe14:	e28d0034 	add	r0, sp, #52	; 0x34
  56fe18:	e1a01004 	mov	r1, r4
  56fe1c:	e5943000 	ldr	r3, [r4]
  56fe20:	e1a0e00f 	mov	lr, pc
  56fe24:	e593f074 	ldr	pc, [r3, #116]
  56fe28:	e28d0028 	add	r0, sp, #40	; 0x28
  56fe2c:	e1a0100a 	mov	r1, sl
  56fe30:	ebfe8fc9 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  56fe34:	ed9d7a0e 	flds	s14, [sp, #56]
  56fe38:	eddd7a0b 	flds	s15, [sp, #44]
  56fe3c:	ee677a27 	fmuls	s15, s14, s15
  56fe40:	eddd6a0d 	flds	s13, [sp, #52]
  56fe44:	ed9d7a0a 	flds	s14, [sp, #40]
  56fe48:	ee467a87 	fmacs	s15, s13, s14
  56fe4c:	ed9d7a0c 	flds	s14, [sp, #48]
  56fe50:	eddd6a0f 	flds	s13, [sp, #60]
  56fe54:	ee467a87 	fmacs	s15, s13, s14
  56fe58:	eeb48ae7 	fcmpes	s16, s15
  56fe5c:	eef1fa10 	fmstat
  56fe60:	5a000008 	bpl	56fe88 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x324>
  56fe64:	eeb08a67 	fcpys	s16, s15
  56fe68:	e3a0b024 	mov	fp, #36	; 0x24
  56fe6c:	e3a09022 	mov	r9, #34	; 0x22
  56fe70:	e3570000 	cmp	r7, #0	; 0x0
  56fe74:	e3a03023 	mov	r3, #35	; 0x23
  56fe78:	e58d300c 	str	r3, [sp, #12]
  56fe7c:	13a03008 	movne	r3, #8	; 0x8
  56fe80:	03a03007 	moveq	r3, #7	; 0x7
  56fe84:	e5843890 	str	r3, [r4, #2192]
  56fe88:	e5943000 	ldr	r3, [r4]
  56fe8c:	e28d001c 	add	r0, sp, #28	; 0x1c
  56fe90:	e1a01004 	mov	r1, r4
  56fe94:	e1a0e00f 	mov	lr, pc
  56fe98:	e593f078 	ldr	pc, [r3, #120]
  56fe9c:	ed9d7a08 	flds	s14, [sp, #32]
  56fea0:	edda7a01 	flds	s15, [sl, #4]
  56fea4:	ee677a27 	fmuls	s15, s14, s15
  56fea8:	edda6a00 	flds	s13, [sl]
  56feac:	ed9d6a07 	flds	s12, [sp, #28]
  56feb0:	ed9a7a02 	flds	s14, [sl, #8]
  56feb4:	ee467a26 	fmacs	s15, s12, s13
  56feb8:	eddd6a09 	flds	s13, [sp, #36]
  56febc:	ee467a87 	fmacs	s15, s13, s14
  56fec0:	eeb48ae7 	fcmpes	s16, s15
  56fec4:	eef1fa10 	fmstat
  56fec8:	5a000008 	bpl	56fef0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x38c>
  56fecc:	eeb08a67 	fcpys	s16, s15
  56fed0:	e3a0b021 	mov	fp, #33	; 0x21
  56fed4:	e3a0901f 	mov	r9, #31	; 0x1f
  56fed8:	e3570000 	cmp	r7, #0	; 0x0
  56fedc:	e3a03020 	mov	r3, #32	; 0x20
  56fee0:	e58d300c 	str	r3, [sp, #12]
  56fee4:	13a03002 	movne	r3, #2	; 0x2
  56fee8:	03a03001 	moveq	r3, #1	; 0x1
  56feec:	e5843890 	str	r3, [r4, #2192]
  56fef0:	e5943000 	ldr	r3, [r4]
  56fef4:	e28d0010 	add	r0, sp, #16	; 0x10
  56fef8:	e1a01004 	mov	r1, r4
  56fefc:	e1a0e00f 	mov	lr, pc
  56ff00:	e593f074 	ldr	pc, [r3, #116]
  56ff04:	ed9d7a05 	flds	s14, [sp, #20]
  56ff08:	edda7a01 	flds	s15, [sl, #4]
  56ff0c:	ee677a27 	fmuls	s15, s14, s15
  56ff10:	edda6a00 	flds	s13, [sl]
  56ff14:	ed9d6a04 	flds	s12, [sp, #16]
  56ff18:	ed9a7a02 	flds	s14, [sl, #8]
  56ff1c:	ee467a26 	fmacs	s15, s12, s13
  56ff20:	eddd6a06 	flds	s13, [sp, #24]
  56ff24:	ee467a87 	fmacs	s15, s13, s14
  56ff28:	eeb48ae7 	fcmpes	s16, s15
  56ff2c:	eef1fa10 	fmstat
  56ff30:	5a000007 	bpl	56ff54 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x3f0>
  56ff34:	e3a0b027 	mov	fp, #39	; 0x27
  56ff38:	e3a09025 	mov	r9, #37	; 0x25
  56ff3c:	e3570000 	cmp	r7, #0	; 0x0
  56ff40:	e3a03026 	mov	r3, #38	; 0x26
  56ff44:	e58d300c 	str	r3, [sp, #12]
  56ff48:	13a03006 	movne	r3, #6	; 0x6
  56ff4c:	03a03005 	moveq	r3, #5	; 0x5
  56ff50:	e5843890 	str	r3, [r4, #2192]
  56ff54:	e1a02009 	mov	r2, r9
  56ff58:	e3a01046 	mov	r1, #70	; 0x46
  56ff5c:	e1a00004 	mov	r0, r4
  56ff60:	eb001c91 	bl	5771ac <_ZN9Character9setActionEii>
  56ff64:	e1a00004 	mov	r0, r4
  56ff68:	e1a0200b 	mov	r2, fp
  56ff6c:	e3a01041 	mov	r1, #65	; 0x41
  56ff70:	eb001c8d 	bl	5771ac <_ZN9Character9setActionEii>
  56ff74:	e1a00004 	mov	r0, r4
  56ff78:	e59d200c 	ldr	r2, [sp, #12]
  56ff7c:	e3a01043 	mov	r1, #67	; 0x43
  56ff80:	eb001c89 	bl	5771ac <_ZN9Character9setActionEii>
  56ff84:	eeb77a08 	fconsts	s14, #120
  56ff88:	e3570000 	cmp	r7, #0	; 0x0
  56ff8c:	e1a00004 	mov	r0, r4
  56ff90:	eef77a00 	fconsts	s15, #112
  56ff94:	1ef07a47 	fcpysne	s15, s14
  56ff98:	ee173a90 	fmrs	r3, s15
  56ff9c:	e5843468 	str	r3, [r4, #1128]
  56ffa0:	eb0035ac 	bl	57d658 <_ZN9Character8fallDownEv>
  56ffa4:	e3a03000 	mov	r3, #0	; 0x0
  56ffa8:	e5c436ea 	strb	r3, [r4, #1770]
  56ffac:	e58439c0 	str	r3, [r4, #2496]
  56ffb0:	eaffff3e 	b	56fcb0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x14c>
  56ffb4:	e1a00004 	mov	r0, r4
  56ffb8:	ebffeb4b 	bl	56acec <_ZNK9Character8isPlayerEv>
  56ffbc:	e2508000 	subs	r8, r0, #0	; 0x0
  56ffc0:	0a000029 	beq	57006c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x508>
  56ffc4:	e5943000 	ldr	r3, [r4]
  56ffc8:	e1a00004 	mov	r0, r4
  56ffcc:	e1a0e00f 	mov	lr, pc
  56ffd0:	e593f090 	ldr	pc, [r3, #144]
  56ffd4:	ee070a90 	fmsr	s15, r0
  56ffd8:	eeb87ae7 	fsitos	s14, s15
  56ffdc:	eef07a08 	fconsts	s15, #8
  56ffe0:	ee877a27 	fdivs	s14, s14, s15
  56ffe4:	eddf7a0f 	flds	s15, [pc, #60]
  56ffe8:	ee677a27 	fmuls	s15, s14, s15
  56ffec:	eefd7ae7 	ftosizs	s15, s15
  56fff0:	ee178a90 	fmrs	r8, s15
  56fff4:	eaffff29 	b	56fca0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x13c>
  56fff8:	e5942000 	ldr	r2, [r4]
  56fffc:	e3a03000 	mov	r3, #0	; 0x0
  570000:	e592c0d0 	ldr	ip, [r2, #208]
  570004:	eaffff47 	b	56fd28 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x1c4>
  570008:	447a0000 	.word	0x447a0000
  57000c:	45610000 	.word	0x45610000
  570010:	42480000 	.word	0x42480000
  570014:	00000000 	.word	0x00000000
  570018:	00915924 	.word	0x00915924
  57001c:	00003600 	.word	0x00003600
  570020:	00003748 	.word	0x00003748
  570024:	00001670 	.word	0x00001670
  570028:	3e999999 	.word	0x3e999999
  57002c:	e1a00004 	mov	r0, r4
  570030:	ebffeb2d 	bl	56acec <_ZNK9Character8isPlayerEv>
  570034:	e3500000 	cmp	r0, #0	; 0x0
  570038:	0a000031 	beq	570104 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x5a0>
  57003c:	e5943000 	ldr	r3, [r4]
  570040:	e1a00004 	mov	r0, r4
  570044:	e1a0e00f 	mov	lr, pc
  570048:	e593f090 	ldr	pc, [r3, #144]
  57004c:	e3a07001 	mov	r7, #1	; 0x1
  570050:	ee070a90 	fmsr	s15, r0
  570054:	eeb87ae7 	fsitos	s14, s15
  570058:	eef07a08 	fconsts	s15, #8
  57005c:	eec77a27 	fdivs	s15, s14, s15
  570060:	eefd7ae7 	ftosizs	s15, s15
  570064:	ee178a90 	fmrs	r8, s15
  570068:	eaffff0c 	b	56fca0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x13c>
  57006c:	e5943000 	ldr	r3, [r4]
  570070:	e1a00004 	mov	r0, r4
  570074:	e1a0e00f 	mov	lr, pc
  570078:	e593f090 	ldr	pc, [r3, #144]
  57007c:	e1a07008 	mov	r7, r8
  570080:	ee070a90 	fmsr	s15, r0
  570084:	eeb87ae7 	fsitos	s14, s15
  570088:	ed5f7a1a 	flds	s15, [pc, #-104]
  57008c:	ee677a27 	fmuls	s15, s14, s15
  570090:	eefd7ae7 	ftosizs	s15, s15
  570094:	ee178a90 	fmrs	r8, s15
  570098:	eaffff00 	b	56fca0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x13c>
  57009c:	e3570000 	cmp	r7, #0	; 0x0
  5700a0:	03a0301c 	moveq	r3, #28	; 0x1c
  5700a4:	13a0301b 	movne	r3, #27	; 0x1b
  5700a8:	03a0b01e 	moveq	fp, #30	; 0x1e
  5700ac:	13a0b01d 	movne	fp, #29	; 0x1d
  5700b0:	e58d300c 	str	r3, [sp, #12]
  5700b4:	03a0901a 	moveq	r9, #26	; 0x1a
  5700b8:	13a09019 	movne	r9, #25	; 0x19
  5700bc:	03a03003 	moveq	r3, #3	; 0x3
  5700c0:	13a03004 	movne	r3, #4	; 0x4
  5700c4:	e5843890 	str	r3, [r4, #2192]
  5700c8:	eaffff51 	b	56fe14 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2b0>
  5700cc:	e59637d0 	ldr	r3, [r6, #2000]
  5700d0:	e3530000 	cmp	r3, #0	; 0x0
  5700d4:	daffff22 	ble	56fd64 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x200>
  5700d8:	e51f30c0 	ldr	r3, [pc, #-192]	; 570020 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x4bc>
  5700dc:	e59627dc 	ldr	r2, [r6, #2012]
  5700e0:	e7953003 	ldr	r3, [r5, r3]
  5700e4:	e5922000 	ldr	r2, [r2]
  5700e8:	e5933000 	ldr	r3, [r3]
  5700ec:	e1520003 	cmp	r2, r3
  5700f0:	1affff1b 	bne	56fd64 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x200>
  5700f4:	e51f30d8 	ldr	r3, [pc, #-216]	; 570024 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x4c0>
  5700f8:	e7950003 	ldr	r0, [r5, r3]
  5700fc:	ebfbc0bf 	bl	460400 <_ZN18AchievementManager16recordRanOverPedEv>
  570100:	eaffff17 	b	56fd64 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x200>
  570104:	e5943000 	ldr	r3, [r4]
  570108:	e1a00004 	mov	r0, r4
  57010c:	e1a0e00f 	mov	lr, pc
  570110:	e593f090 	ldr	pc, [r3, #144]
  570114:	e3a07001 	mov	r7, #1	; 0x1
  570118:	ee070a10 	fmsr	s14, r0
  57011c:	eef87ac7 	fsitos	s15, s14
  570120:	eefd7ae7 	ftosizs	s15, s15
  570124:	ee178a90 	fmrs	r8, s15
  570128:	eafffedc 	b	56fca0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x13c>
  57012c:	e5942000 	ldr	r2, [r4]
  570130:	e592c0d0 	ldr	ip, [r2, #208]
  570134:	eafffefa 	b	56fd24 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x1c0>
  570138:	e3530000 	cmp	r3, #0	; 0x0
  57013c:	0afffe9e 	beq	56fbbc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x58>
  570140:	eafffeae 	b	56fc00 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x9c>
