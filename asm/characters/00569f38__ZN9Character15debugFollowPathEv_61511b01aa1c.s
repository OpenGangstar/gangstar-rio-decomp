/* _ZN9Character15debugFollowPathEv
 * Character::debugFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 657
 * Address: 0x00569f38  Size: 0x270
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 657
 * Status: analysis listing
 */

00569f38 <_ZN9Character15debugFollowPathEv>:
  569f38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  569f3c:	ed2d8b02 	vstmdb	sp!, {d8}
  569f40:	e1a06000 	mov	r6, r0
  569f44:	e5900914 	ldr	r0, [r0, #2324]
  569f48:	e24dd064 	sub	sp, sp, #100	; 0x64
  569f4c:	e3500000 	cmp	r0, #0	; 0x0
  569f50:	0a000053 	beq	56a0a4 <_ZN9Character15debugFollowPathEv+0x16c>
  569f54:	eddf7a91 	flds	s15, [pc, #580]
  569f58:	edcd7a10 	fsts	s15, [sp, #64]
  569f5c:	edcd7a14 	fsts	s15, [sp, #80]
  569f60:	edcd7a15 	fsts	s15, [sp, #84]
  569f64:	edcd7a16 	fsts	s15, [sp, #88]
  569f68:	edcd7a11 	fsts	s15, [sp, #68]
  569f6c:	edcd7a12 	fsts	s15, [sp, #72]
  569f70:	edcd7a13 	fsts	s15, [sp, #76]
  569f74:	edcd7a0e 	fsts	s15, [sp, #56]
  569f78:	edcd7a0f 	fsts	s15, [sp, #60]
  569f7c:	e59010a8 	ldr	r1, [r0, #168]
  569f80:	e1a03000 	mov	r3, r0
  569f84:	e59020a4 	ldr	r2, [r0, #164]
  569f88:	e0622001 	rsb	r2, r2, r1
  569f8c:	e352000b 	cmp	r2, #11	; 0xb
  569f90:	da00003d 	ble	56a08c <_ZN9Character15debugFollowPathEv+0x154>
  569f94:	e3a04000 	mov	r4, #0	; 0x0
  569f98:	e28d3020 	add	r3, sp, #32	; 0x20
  569f9c:	e28d7050 	add	r7, sp, #80	; 0x50
  569fa0:	e28d805c 	add	r8, sp, #92	; 0x5c
  569fa4:	e3e05000 	mvn	r5, #0	; 0x0
  569fa8:	e1a0a004 	mov	sl, r4
  569fac:	e28d9038 	add	r9, sp, #56	; 0x38
  569fb0:	e28db02c 	add	fp, sp, #44	; 0x2c
  569fb4:	e58d3004 	str	r3, [sp, #4]
  569fb8:	ed9f8a79 	flds	s16, [pc, #484]
  569fbc:	ea00000c 	b	569ff4 <_ZN9Character15debugFollowPathEv+0xbc>
  569fc0:	e5960914 	ldr	r0, [r6, #2324]
  569fc4:	e1a03000 	mov	r3, r0
  569fc8:	e59010a8 	ldr	r1, [r0, #168]
  569fcc:	e59020a4 	ldr	r2, [r0, #164]
  569fd0:	e0622001 	rsb	r2, r2, r1
  569fd4:	e1a02142 	asr	r2, r2, #2
  569fd8:	e0821102 	add	r1, r2, r2, lsl #2
  569fdc:	e0811201 	add	r1, r1, r1, lsl #4
  569fe0:	e0811401 	add	r1, r1, r1, lsl #8
  569fe4:	e0811801 	add	r1, r1, r1, lsl #16
  569fe8:	e0821081 	add	r1, r2, r1, lsl #1
  569fec:	e1540001 	cmp	r4, r1
  569ff0:	aa000025 	bge	56a08c <_ZN9Character15debugFollowPathEv+0x154>
  569ff4:	e5963924 	ldr	r3, [r6, #2340]
  569ff8:	e1a01004 	mov	r1, r4
  569ffc:	e1a02007 	mov	r2, r7
  56a000:	e5cd505f 	strb	r5, [sp, #95]
  56a004:	e1530004 	cmp	r3, r4
  56a008:	e5cd505c 	strb	r5, [sp, #92]
  56a00c:	05cda05d 	strbeq	sl, [sp, #93]
  56a010:	05cda05e 	strbeq	sl, [sp, #94]
  56a014:	15cd505d 	strbne	r5, [sp, #93]
  56a018:	15cd505e 	strbne	r5, [sp, #94]
  56a01c:	ebfd13a2 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  56a020:	eddd7a16 	flds	s15, [sp, #88]
  56a024:	ee777a88 	fadds	s15, s15, s16
  56a028:	e3001000 	movw	r1, #0	; 0x0
  56a02c:	e1a00007 	mov	r0, r7
  56a030:	e34412c8 	movt	r1, #17096	; 0x42c8
  56a034:	e3a02f5a 	mov	r2, #360	; 0x168
  56a038:	e1a03008 	mov	r3, r8
  56a03c:	edcd7a16 	fsts	s15, [sp, #88]
  56a040:	ebf923bd 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  56a044:	e3540000 	cmp	r4, #0	; 0x0
  56a048:	e2844001 	add	r4, r4, #1	; 0x1
  56a04c:	1affffdb 	bne	569fc0 <_ZN9Character15debugFollowPathEv+0x88>
  56a050:	e3001000 	movw	r1, #0	; 0x0
  56a054:	e1a03008 	mov	r3, r8
  56a058:	e1a00007 	mov	r0, r7
  56a05c:	e3441120 	movt	r1, #16672	; 0x4120
  56a060:	e3a02f5a 	mov	r2, #360	; 0x168
  56a064:	ebf923b4 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  56a068:	e5d6391f 	ldrb	r3, [r6, #2335]
  56a06c:	e3530000 	cmp	r3, #0	; 0x0
  56a070:	1affffd2 	bne	569fc0 <_ZN9Character15debugFollowPathEv+0x88>
  56a074:	e5963914 	ldr	r3, [r6, #2324]
  56a078:	e59310a8 	ldr	r1, [r3, #168]
  56a07c:	e59320a4 	ldr	r2, [r3, #164]
  56a080:	e0622001 	rsb	r2, r2, r1
  56a084:	e3520017 	cmp	r2, #23	; 0x17
  56a088:	ca00002c 	bgt	56a140 <_ZN9Character15debugFollowPathEv+0x208>
  56a08c:	e5d6291c 	ldrb	r2, [r6, #2332]
  56a090:	e3520000 	cmp	r2, #0	; 0x0
  56a094:	0a000002 	beq	56a0a4 <_ZN9Character15debugFollowPathEv+0x16c>
  56a098:	e5d6191d 	ldrb	r1, [r6, #2333]
  56a09c:	e3510000 	cmp	r1, #0	; 0x0
  56a0a0:	0a000002 	beq	56a0b0 <_ZN9Character15debugFollowPathEv+0x178>
  56a0a4:	e28dd064 	add	sp, sp, #100	; 0x64
  56a0a8:	ecbd8b02 	vldmia	sp!, {d8}
  56a0ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56a0b0:	e28d2044 	add	r2, sp, #68	; 0x44
  56a0b4:	e1a00003 	mov	r0, r3
  56a0b8:	ebfd137b 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  56a0bc:	e5961914 	ldr	r1, [r6, #2324]
  56a0c0:	e28d2038 	add	r2, sp, #56	; 0x38
  56a0c4:	e1a00001 	mov	r0, r1
  56a0c8:	e591c0a8 	ldr	ip, [r1, #168]
  56a0cc:	e59130a4 	ldr	r3, [r1, #164]
  56a0d0:	e063300c 	rsb	r3, r3, ip
  56a0d4:	e1a03143 	asr	r3, r3, #2
  56a0d8:	e0831103 	add	r1, r3, r3, lsl #2
  56a0dc:	e0811201 	add	r1, r1, r1, lsl #4
  56a0e0:	e0811401 	add	r1, r1, r1, lsl #8
  56a0e4:	e0811801 	add	r1, r1, r1, lsl #16
  56a0e8:	e0831081 	add	r1, r3, r1, lsl #1
  56a0ec:	e2411001 	sub	r1, r1, #1	; 0x1
  56a0f0:	ebfd136d 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  56a0f4:	e3002000 	movw	r2, #0	; 0x0
  56a0f8:	e28d0014 	add	r0, sp, #20	; 0x14
  56a0fc:	e28d1008 	add	r1, sp, #8	; 0x8
  56a100:	e3e03000 	mvn	r3, #0	; 0x0
  56a104:	e3442348 	movt	r2, #17224	; 0x4348
  56a108:	eddd7a11 	flds	s15, [sp, #68]
  56a10c:	edcd7a05 	fsts	s15, [sp, #20]
  56a110:	eddd7a12 	flds	s15, [sp, #72]
  56a114:	edcd7a06 	fsts	s15, [sp, #24]
  56a118:	eddd7a13 	flds	s15, [sp, #76]
  56a11c:	edcd7a07 	fsts	s15, [sp, #28]
  56a120:	eddd7a0e 	flds	s15, [sp, #56]
  56a124:	edcd7a02 	fsts	s15, [sp, #8]
  56a128:	eddd7a0f 	flds	s15, [sp, #60]
  56a12c:	edcd7a03 	fsts	s15, [sp, #12]
  56a130:	eddd7a10 	flds	s15, [sp, #64]
  56a134:	edcd7a04 	fsts	s15, [sp, #16]
  56a138:	ebf92483 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  56a13c:	eaffffd8 	b	56a0a4 <_ZN9Character15debugFollowPathEv+0x16c>
  56a140:	e1a02009 	mov	r2, r9
  56a144:	e1a00003 	mov	r0, r3
  56a148:	e3a01001 	mov	r1, #1	; 0x1
  56a14c:	ebfd1356 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  56a150:	eddd7a10 	flds	s15, [sp, #64]
  56a154:	ee777a88 	fadds	s15, s15, s16
  56a158:	e1a0000b 	mov	r0, fp
  56a15c:	e59d1004 	ldr	r1, [sp, #4]
  56a160:	e3a02000 	mov	r2, #0	; 0x0
  56a164:	e59d305c 	ldr	r3, [sp, #92]
  56a168:	ed9d7a14 	flds	s14, [sp, #80]
  56a16c:	ed8d7a0b 	fsts	s14, [sp, #44]
  56a170:	ed9d7a15 	flds	s14, [sp, #84]
  56a174:	ed8d7a0c 	fsts	s14, [sp, #48]
  56a178:	ed9d7a16 	flds	s14, [sp, #88]
  56a17c:	ed8d7a0d 	fsts	s14, [sp, #52]
  56a180:	ed9d7a0e 	flds	s14, [sp, #56]
  56a184:	ed8d7a08 	fsts	s14, [sp, #32]
  56a188:	ed9d7a0f 	flds	s14, [sp, #60]
  56a18c:	ed8d7a09 	fsts	s14, [sp, #36]
  56a190:	edcd7a0a 	fsts	s15, [sp, #40]
  56a194:	edcd7a10 	fsts	s15, [sp, #64]
  56a198:	ebf9246b 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  56a19c:	eaffff87 	b	569fc0 <_ZN9Character15debugFollowPathEv+0x88>
  56a1a0:	00000000 	.word	0x00000000
  56a1a4:	43480000 	.word	0x43480000
