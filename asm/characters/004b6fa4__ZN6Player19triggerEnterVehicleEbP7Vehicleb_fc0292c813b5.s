/* _ZN6Player19triggerEnterVehicleEbP7Vehicleb
 * Player::triggerEnterVehicle(bool, Vehicle*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3236
 * Address: 0x004b6fa4  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 3236
 * Status: analysis listing
 */

004b6fa4 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb>:
  4b6fa4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b6fa8:	e1a05001 	mov	r5, r1
  4b6fac:	e59f1110 	ldr	r1, [pc, #272]	; 4b70c4 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0x120>
  4b6fb0:	e1a06002 	mov	r6, r2
  4b6fb4:	e3a02001 	mov	r2, #1	; 0x1
  4b6fb8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4b6fbc:	e79f7001 	ldr	r7, [pc, r1]
  4b6fc0:	e1a04000 	mov	r4, r0
  4b6fc4:	e5c72000 	strb	r2, [r7]
  4b6fc8:	e5902670 	ldr	r2, [r0, #1648]
  4b6fcc:	e2128002 	ands	r8, r2, #2	; 0x2
  4b6fd0:	1a000033 	bne	4b70a4 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0x100>
  4b6fd4:	e3530000 	cmp	r3, #0	; 0x0
  4b6fd8:	0a000023 	beq	4b706c <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0xc8>
  4b6fdc:	e5902770 	ldr	r2, [r0, #1904]
  4b6fe0:	e3520000 	cmp	r2, #0	; 0x0
  4b6fe4:	0a000020 	beq	4b706c <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0xc8>
  4b6fe8:	e59217d0 	ldr	r1, [r2, #2000]
  4b6fec:	e3510000 	cmp	r1, #0	; 0x0
  4b6ff0:	da000006 	ble	4b7010 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0x6c>
  4b6ff4:	e59227dc 	ldr	r2, [r2, #2012]
  4b6ff8:	e5922000 	ldr	r2, [r2]
  4b6ffc:	e3520000 	cmp	r2, #0	; 0x0
  4b7000:	0a000002 	beq	4b7010 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0x6c>
  4b7004:	e5d2261c 	ldrb	r2, [r2, #1564]
  4b7008:	e3520000 	cmp	r2, #0	; 0x0
  4b700c:	1a000007 	bne	4b7030 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0x8c>
  4b7010:	e30028b8 	movw	r2, #2232	; 0x8b8
  4b7014:	e3a00502 	mov	r0, #8388608	; 0x800000
  4b7018:	e3a01000 	mov	r1, #0	; 0x0
  4b701c:	e18480d2 	ldrd	r8, [r4, r2]
  4b7020:	e188a000 	orr	sl, r8, r0
  4b7024:	e189b001 	orr	fp, r9, r1
  4b7028:	e184a0f2 	strd	sl, [r4, r2]
  4b702c:	ea000010 	b	4b7074 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0xd0>
  4b7030:	e58d3004 	str	r3, [sp, #4]
  4b7034:	ebfb6526 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  4b7038:	e5942770 	ldr	r2, [r4, #1904]
  4b703c:	e59d3004 	ldr	r3, [sp, #4]
  4b7040:	e59418d0 	ldr	r1, [r4, #2256]
  4b7044:	e592c7d0 	ldr	ip, [r2, #2000]
  4b7048:	e35c0000 	cmp	ip, #0	; 0x0
  4b704c:	c59227dc 	ldrgt	r2, [r2, #2012]
  4b7050:	c5928000 	ldrgt	r8, [r2]
  4b7054:	e59828d0 	ldr	r2, [r8, #2256]
  4b7058:	e58d3004 	str	r3, [sp, #4]
  4b705c:	ebff4c2f 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  4b7060:	e59d3004 	ldr	r3, [sp, #4]
  4b7064:	e3500000 	cmp	r0, #0	; 0x0
  4b7068:	0affffe8 	beq	4b7010 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0x6c>
  4b706c:	e30028b8 	movw	r2, #2232	; 0x8b8
  4b7070:	e184a0d2 	ldrd	sl, [r4, r2]
  4b7074:	e30028b8 	movw	r2, #2232	; 0x8b8
  4b7078:	e3a00601 	mov	r0, #1048576	; 0x100000
  4b707c:	e3a01000 	mov	r1, #0	; 0x0
  4b7080:	e18a8000 	orr	r8, sl, r0
  4b7084:	e18b9001 	orr	r9, fp, r1
  4b7088:	e1a00004 	mov	r0, r4
  4b708c:	e18480f2 	strd	r8, [r4, r2]
  4b7090:	e1a01005 	mov	r1, r5
  4b7094:	e1a02006 	mov	r2, r6
  4b7098:	e28dd00c 	add	sp, sp, #12	; 0xc
  4b709c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b70a0:	ea0332ef 	b	583c64 <_ZN9Character19triggerEnterVehicleEbP7Vehicleb>
  4b70a4:	ebfffaeb 	bl	4b5c58 <_ZN6Player16clearGotoVehicleEv>
  4b70a8:	e59f2018 	ldr	r2, [pc, #24]	; 4b70c8 <_ZN6Player19triggerEnterVehicleEbP7Vehicleb+0x124>
  4b70ac:	e3a03000 	mov	r3, #0	; 0x0
  4b70b0:	e5c73000 	strb	r3, [r7]
  4b70b4:	e79f2002 	ldr	r2, [pc, r2]
  4b70b8:	e5c23000 	strb	r3, [r2]
  4b70bc:	e28dd00c 	add	sp, sp, #12	; 0xc
  4b70c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4b70c4:	009cfe44 	.word	0x009cfe44
  4b70c8:	009d1f98 	.word	0x009d1f98
