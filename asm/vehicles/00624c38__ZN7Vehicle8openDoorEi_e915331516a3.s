/* _ZN7Vehicle8openDoorEi
 * Vehicle::openDoor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9143
 * Address: 0x00624c38  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 9143
 * Status: analysis listing
 */

00624c38 <_ZN7Vehicle8openDoorEi>:
  624c38:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  624c3c:	e2515000 	subs	r5, r1, #0	; 0x0
  624c40:	e24dd044 	sub	sp, sp, #68	; 0x44
  624c44:	e1a04000 	mov	r4, r0
  624c48:	ba000005 	blt	624c64 <_ZN7Vehicle8openDoorEi+0x2c>
  624c4c:	e59037d4 	ldr	r3, [r0, #2004]
  624c50:	e1550003 	cmp	r5, r3
  624c54:	aa000002 	bge	624c64 <_ZN7Vehicle8openDoorEi+0x2c>
  624c58:	e5d037d8 	ldrb	r3, [r0, #2008]
  624c5c:	e3530000 	cmp	r3, #0	; 0x0
  624c60:	1a000001 	bne	624c6c <_ZN7Vehicle8openDoorEi+0x34>
  624c64:	e28dd044 	add	sp, sp, #68	; 0x44
  624c68:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  624c6c:	ebffff66 	bl	624a0c <_ZNK7Vehicle12isDoorOpenedEi>
  624c70:	e3500000 	cmp	r0, #0	; 0x0
  624c74:	1afffffa 	bne	624c64 <_ZN7Vehicle8openDoorEi+0x2c>
  624c78:	e1a00004 	mov	r0, r4
  624c7c:	e1a01005 	mov	r1, r5
  624c80:	ebffff78 	bl	624a68 <_ZNK7Vehicle13isDoorOpeningEi>
  624c84:	e3500000 	cmp	r0, #0	; 0x0
  624c88:	1afffff5 	bne	624c64 <_ZN7Vehicle8openDoorEi+0x2c>
  624c8c:	e1a00004 	mov	r0, r4
  624c90:	ebffff98 	bl	624af8 <_ZNK7Vehicle14areDoorsClosedEv>
  624c94:	e3500000 	cmp	r0, #0	; 0x0
  624c98:	0a000005 	beq	624cb4 <_ZN7Vehicle8openDoorEi+0x7c>
  624c9c:	e3a01001 	mov	r1, #1	; 0x1
  624ca0:	e1a00004 	mov	r0, r4
  624ca4:	ebfffdd7 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  624ca8:	e1a00004 	mov	r0, r4
  624cac:	e3a01001 	mov	r1, #1	; 0x1
  624cb0:	eb000144 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  624cb4:	e3a0202c 	mov	r2, #44	; 0x2c
  624cb8:	e594c7e8 	ldr	ip, [r4, #2024]
  624cbc:	e3a0e001 	mov	lr, #1	; 0x1
  624cc0:	e59f309c 	ldr	r3, [pc, #156]	; 624d64 <_ZN7Vehicle8openDoorEi+0x12c>
  624cc4:	e0020592 	mul	r2, r2, r5
  624cc8:	e79f3003 	ldr	r3, [pc, r3]
  624ccc:	e1a01005 	mov	r1, r5
  624cd0:	e1a00004 	mov	r0, r4
  624cd4:	e08cc002 	add	ip, ip, r2
  624cd8:	e58ce008 	str	lr, [ip, #8]
  624cdc:	e594c7e8 	ldr	ip, [r4, #2024]
  624ce0:	e08c2002 	add	r2, ip, r2
  624ce4:	e592200c 	ldr	r2, [r2, #12]
  624ce8:	eb00001e 	bl	624d68 <_ZN7Vehicle16setDoorAnimationEiiPFvPN6glitch5scene19ITimelineControllerEPvE>
  624cec:	ebffd251 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  624cf0:	e59417cc 	ldr	r1, [r4, #1996]
  624cf4:	ebffd288 	bl	61971c <_ZNK7Vehicle13DoorsAndSeats16getOpenSoundNameEi>
  624cf8:	e3500000 	cmp	r0, #0	; 0x0
  624cfc:	0affffd8 	beq	624c64 <_ZN7Vehicle8openDoorEi+0x2c>
  624d00:	ebf5b00a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  624d04:	e28d7034 	add	r7, sp, #52	; 0x34
  624d08:	e28d6008 	add	r6, sp, #8	; 0x8
  624d0c:	e1a0a000 	mov	sl, r0
  624d10:	ebffd248 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  624d14:	e59417cc 	ldr	r1, [r4, #1996]
  624d18:	ebffd27f 	bl	61971c <_ZNK7Vehicle13DoorsAndSeats16getOpenSoundNameEi>
  624d1c:	e1a01004 	mov	r1, r4
  624d20:	e1a02005 	mov	r2, r5
  624d24:	e1a08000 	mov	r8, r0
  624d28:	e1a00007 	mov	r0, r7
  624d2c:	eb0017af 	bl	62abf0 <_ZNK7Vehicle15getDoorPositionEi>
  624d30:	e1a00006 	mov	r0, r6
  624d34:	e1a0100a 	mov	r1, sl
  624d38:	e1a02008 	mov	r2, r8
  624d3c:	e1a03007 	mov	r3, r7
  624d40:	e3a0c000 	mov	ip, #0	; 0x0
  624d44:	eddf7a05 	flds	s15, [pc, #20]
  624d48:	e58dc000 	str	ip, [sp]
  624d4c:	edcd7a01 	fsts	s15, [sp, #4]
  624d50:	eb002941 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  624d54:	e1a00006 	mov	r0, r6
  624d58:	eb0bcea6 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  624d5c:	eaffffc0 	b	624c64 <_ZN7Vehicle8openDoorEi+0x2c>
  624d60:	00000000 	.word	0x00000000
  624d64:	00861364 	.word	0x00861364
