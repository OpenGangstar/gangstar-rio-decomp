/* _ZN7Vehicle9closeDoorEi
 * Vehicle::closeDoor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17263
 * Address: 0x00624b44  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 17263
 * Status: analysis listing
 */

00624b44 <_ZN7Vehicle9closeDoorEi>:
  624b44:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  624b48:	e2515000 	subs	r5, r1, #0	; 0x0
  624b4c:	e24dd044 	sub	sp, sp, #68	; 0x44
  624b50:	e1a04000 	mov	r4, r0
  624b54:	ba000005 	blt	624b70 <_ZN7Vehicle9closeDoorEi+0x2c>
  624b58:	e59037d4 	ldr	r3, [r0, #2004]
  624b5c:	e1550003 	cmp	r5, r3
  624b60:	aa000002 	bge	624b70 <_ZN7Vehicle9closeDoorEi+0x2c>
  624b64:	e5d037d8 	ldrb	r3, [r0, #2008]
  624b68:	e3530000 	cmp	r3, #0	; 0x0
  624b6c:	1a000001 	bne	624b78 <_ZN7Vehicle9closeDoorEi+0x34>
  624b70:	e28dd044 	add	sp, sp, #68	; 0x44
  624b74:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  624b78:	ebffff90 	bl	6249c0 <_ZNK7Vehicle12isDoorClosedEi>
  624b7c:	e2506000 	subs	r6, r0, #0	; 0x0
  624b80:	1afffffa 	bne	624b70 <_ZN7Vehicle9closeDoorEi+0x2c>
  624b84:	e3a0202c 	mov	r2, #44	; 0x2c
  624b88:	e594c7e8 	ldr	ip, [r4, #2024]
  624b8c:	e3a0e003 	mov	lr, #3	; 0x3
  624b90:	e59f309c 	ldr	r3, [pc, #156]	; 624c34 <_ZN7Vehicle9closeDoorEi+0xf0>
  624b94:	e0020592 	mul	r2, r2, r5
  624b98:	e1a01005 	mov	r1, r5
  624b9c:	e79f3003 	ldr	r3, [pc, r3]
  624ba0:	e1a00004 	mov	r0, r4
  624ba4:	e08cc002 	add	ip, ip, r2
  624ba8:	e58ce008 	str	lr, [ip, #8]
  624bac:	e594c7e8 	ldr	ip, [r4, #2024]
  624bb0:	e08c2002 	add	r2, ip, r2
  624bb4:	e5922010 	ldr	r2, [r2, #16]
  624bb8:	eb00006a 	bl	624d68 <_ZN7Vehicle16setDoorAnimationEiiPFvPN6glitch5scene19ITimelineControllerEPvE>
  624bbc:	ebffd29d 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  624bc0:	e59417cc 	ldr	r1, [r4, #1996]
  624bc4:	ebffd2d8 	bl	61972c <_ZNK7Vehicle13DoorsAndSeats17getCloseSoundNameEi>
  624bc8:	e3500000 	cmp	r0, #0	; 0x0
  624bcc:	0affffe7 	beq	624b70 <_ZN7Vehicle9closeDoorEi+0x2c>
  624bd0:	ebf5b056 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  624bd4:	e28d7034 	add	r7, sp, #52	; 0x34
  624bd8:	e28d5008 	add	r5, sp, #8	; 0x8
  624bdc:	e1a0a000 	mov	sl, r0
  624be0:	ebffd294 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  624be4:	e59417cc 	ldr	r1, [r4, #1996]
  624be8:	ebffd2cf 	bl	61972c <_ZNK7Vehicle13DoorsAndSeats17getCloseSoundNameEi>
  624bec:	e1a01004 	mov	r1, r4
  624bf0:	e5943000 	ldr	r3, [r4]
  624bf4:	e1a08000 	mov	r8, r0
  624bf8:	e1a00007 	mov	r0, r7
  624bfc:	e1a0e00f 	mov	lr, pc
  624c00:	e593f06c 	ldr	pc, [r3, #108]
  624c04:	e1a00005 	mov	r0, r5
  624c08:	e1a0100a 	mov	r1, sl
  624c0c:	e1a02008 	mov	r2, r8
  624c10:	e1a03007 	mov	r3, r7
  624c14:	eddf7a05 	flds	s15, [pc, #20]
  624c18:	e58d6000 	str	r6, [sp]
  624c1c:	edcd7a01 	fsts	s15, [sp, #4]
  624c20:	eb00298d 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  624c24:	e1a00005 	mov	r0, r5
  624c28:	eb0bcef2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  624c2c:	eaffffcf 	b	624b70 <_ZN7Vehicle9closeDoorEi+0x2c>
  624c30:	00000000 	.word	0x00000000
  624c34:	008637d4 	.word	0x008637d4
