/* _ZNK9Character15hasNextWaypointEv
 * Character::hasNextWaypoint() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16308
 * Address: 0x00569d38  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16308
 * Status: analysis listing
 */

00569d38 <_ZNK9Character15hasNextWaypointEv>:
  569d38:	e92d4070 	push	{r4, r5, r6, lr}
  569d3c:	eddf7a37 	flds	s15, [pc, #220]
  569d40:	e24dd010 	sub	sp, sp, #16	; 0x10
  569d44:	edcd7a03 	fsts	s15, [sp, #12]
  569d48:	e5903914 	ldr	r3, [r0, #2324]
  569d4c:	e1a06000 	mov	r6, r0
  569d50:	edcd7a01 	fsts	s15, [sp, #4]
  569d54:	edcd7a02 	fsts	s15, [sp, #8]
  569d58:	e3530000 	cmp	r3, #0	; 0x0
  569d5c:	0a000028 	beq	569e04 <_ZNK9Character15hasNextWaypointEv+0xcc>
  569d60:	e5d0291f 	ldrb	r2, [r0, #2335]
  569d64:	e5904924 	ldr	r4, [r0, #2340]
  569d68:	e3520000 	cmp	r2, #0	; 0x0
  569d6c:	0a00000b 	beq	569da0 <_ZNK9Character15hasNextWaypointEv+0x68>
  569d70:	e2545001 	subs	r5, r4, #1	; 0x1
  569d74:	4a00001b 	bmi	569de8 <_ZNK9Character15hasNextWaypointEv+0xb0>
  569d78:	e1a00003 	mov	r0, r3
  569d7c:	e1a01005 	mov	r1, r5
  569d80:	e28d2004 	add	r2, sp, #4	; 0x4
  569d84:	ebfd1448 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  569d88:	e3500000 	cmp	r0, #0	; 0x0
  569d8c:	0a00001c 	beq	569e04 <_ZNK9Character15hasNextWaypointEv+0xcc>
  569d90:	e0550004 	subs	r0, r5, r4
  569d94:	13a00001 	movne	r0, #1	; 0x1
  569d98:	e28dd010 	add	sp, sp, #16	; 0x10
  569d9c:	e8bd8070 	pop	{r4, r5, r6, pc}
  569da0:	e59310a8 	ldr	r1, [r3, #168]
  569da4:	e2845001 	add	r5, r4, #1	; 0x1
  569da8:	e59320a4 	ldr	r2, [r3, #164]
  569dac:	e0622001 	rsb	r2, r2, r1
  569db0:	e1a02142 	asr	r2, r2, #2
  569db4:	e0821102 	add	r1, r2, r2, lsl #2
  569db8:	e0811201 	add	r1, r1, r1, lsl #4
  569dbc:	e0811401 	add	r1, r1, r1, lsl #8
  569dc0:	e0811801 	add	r1, r1, r1, lsl #16
  569dc4:	e0822081 	add	r2, r2, r1, lsl #1
  569dc8:	e1550002 	cmp	r5, r2
  569dcc:	baffffe9 	blt	569d78 <_ZNK9Character15hasNextWaypointEv+0x40>
  569dd0:	e5d0291c 	ldrb	r2, [r0, #2332]
  569dd4:	e3520000 	cmp	r2, #0	; 0x0
  569dd8:	0a00000b 	beq	569e0c <_ZNK9Character15hasNextWaypointEv+0xd4>
  569ddc:	e5d0591d 	ldrb	r5, [r0, #2333]
  569de0:	e3550000 	cmp	r5, #0	; 0x0
  569de4:	0affffe3 	beq	569d78 <_ZNK9Character15hasNextWaypointEv+0x40>
  569de8:	e1a05004 	mov	r5, r4
  569dec:	e1a00003 	mov	r0, r3
  569df0:	e1a01005 	mov	r1, r5
  569df4:	e28d2004 	add	r2, sp, #4	; 0x4
  569df8:	ebfd142b 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  569dfc:	e3500000 	cmp	r0, #0	; 0x0
  569e00:	1affffe2 	bne	569d90 <_ZNK9Character15hasNextWaypointEv+0x58>
  569e04:	e3a00000 	mov	r0, #0	; 0x0
  569e08:	eaffffe2 	b	569d98 <_ZNK9Character15hasNextWaypointEv+0x60>
  569e0c:	e28300a4 	add	r0, r3, #164	; 0xa4
  569e10:	ebfea82d 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  569e14:	e5963914 	ldr	r3, [r6, #2324]
  569e18:	e2405001 	sub	r5, r0, #1	; 0x1
  569e1c:	eaffffd5 	b	569d78 <_ZNK9Character15hasNextWaypointEv+0x40>
  569e20:	00000000 	.word	0x00000000
