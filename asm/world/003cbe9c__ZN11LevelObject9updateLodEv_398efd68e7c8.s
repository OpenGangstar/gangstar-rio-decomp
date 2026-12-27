/* _ZN11LevelObject9updateLodEv
 * LevelObject::updateLod()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22591
 * Address: 0x003cbe9c  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 22591
 * Status: analysis listing
 */

003cbe9c <_ZN11LevelObject9updateLodEv>:
  3cbe9c:	e92d4030 	push	{r4, r5, lr}
  3cbea0:	e5903024 	ldr	r3, [r0, #36]
  3cbea4:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3cbea8:	e1a04000 	mov	r4, r0
  3cbeac:	e3530000 	cmp	r3, #0	; 0x0
  3cbeb0:	0a000025 	beq	3cbf4c <_ZN11LevelObject9updateLodEv+0xb0>
  3cbeb4:	e5903000 	ldr	r3, [r0]
  3cbeb8:	e1a0e00f 	mov	lr, pc
  3cbebc:	e593f0f4 	ldr	pc, [r3, #244]
  3cbec0:	e3500000 	cmp	r0, #0	; 0x0
  3cbec4:	0a000020 	beq	3cbf4c <_ZN11LevelObject9updateLodEv+0xb0>
  3cbec8:	eb04d5b5 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3cbecc:	eb04e039 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  3cbed0:	e1a01004 	mov	r1, r4
  3cbed4:	e5943000 	ldr	r3, [r4]
  3cbed8:	e1a05000 	mov	r5, r0
  3cbedc:	e28d000c 	add	r0, sp, #12	; 0xc
  3cbee0:	e1a0e00f 	mov	lr, pc
  3cbee4:	e593f06c 	ldr	pc, [r3, #108]
  3cbee8:	e1a00005 	mov	r0, r5
  3cbeec:	e5953000 	ldr	r3, [r5]
  3cbef0:	e1a0e00f 	mov	lr, pc
  3cbef4:	e593f0a4 	ldr	pc, [r3, #164]
  3cbef8:	ed9d6a03 	flds	s12, [sp, #12]
  3cbefc:	edd06a00 	flds	s13, [r0]
  3cbf00:	ee766a66 	fsubs	s13, s12, s13
  3cbf04:	edd07a02 	flds	s15, [r0, #8]
  3cbf08:	ed907a01 	flds	s14, [r0, #4]
  3cbf0c:	ed9d6a04 	flds	s12, [sp, #16]
  3cbf10:	e1a0000d 	mov	r0, sp
  3cbf14:	ee367a47 	fsubs	s14, s12, s14
  3cbf18:	edcd6a00 	fsts	s13, [sp]
  3cbf1c:	eddd6a05 	flds	s13, [sp, #20]
  3cbf20:	ee767ae7 	fsubs	s15, s13, s15
  3cbf24:	ed8d7a01 	fsts	s14, [sp, #4]
  3cbf28:	edcd7a02 	fsts	s15, [sp, #8]
  3cbf2c:	eb00aaac 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  3cbf30:	eddf7a40 	flds	s15, [pc, #256]
  3cbf34:	ee070a10 	fmsr	s14, r0
  3cbf38:	eec77a27 	fdivs	s15, s14, s15
  3cbf3c:	eef57ac0 	fcmpezs	s15
  3cbf40:	edc47a10 	fsts	s15, [r4, #64]
  3cbf44:	eef1fa10 	fmstat
  3cbf48:	5a000001 	bpl	3cbf54 <_ZN11LevelObject9updateLodEv+0xb8>
  3cbf4c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3cbf50:	e8bd8030 	pop	{r4, r5, pc}
  3cbf54:	e594200c 	ldr	r2, [r4, #12]
  3cbf58:	e5d4303c 	ldrb	r3, [r4, #60]
  3cbf5c:	e59220b4 	ldr	r2, [r2, #180]
  3cbf60:	e0833083 	add	r3, r3, r3, lsl #1
  3cbf64:	e0825283 	add	r5, r2, r3, lsl #5
  3cbf68:	e2850014 	add	r0, r5, #20	; 0x14
  3cbf6c:	eb00a70f 	bl	3f5bb0 <_ZNKSt6vectorIf13GameAllocatorIfEE4sizeEv>
  3cbf70:	e5952018 	ldr	r2, [r5, #24]
  3cbf74:	e5953014 	ldr	r3, [r5, #20]
  3cbf78:	e0632002 	rsb	r2, r3, r2
  3cbf7c:	e1b02142 	asrs	r2, r2, #2
  3cbf80:	e2405001 	sub	r5, r0, #1	; 0x1
  3cbf84:	0a00000f 	beq	3cbfc8 <_ZN11LevelObject9updateLodEv+0x12c>
  3cbf88:	ed947a10 	flds	s14, [r4, #64]
  3cbf8c:	edd37a00 	flds	s15, [r3]
  3cbf90:	eeb47ae7 	fcmpes	s14, s15
  3cbf94:	eef1fa10 	fmstat
  3cbf98:	43a05000 	movmi	r5, #0	; 0x0
  3cbf9c:	53a01000 	movpl	r1, #0	; 0x0
  3cbfa0:	5a000005 	bpl	3cbfbc <_ZN11LevelObject9updateLodEv+0x120>
  3cbfa4:	ea000007 	b	3cbfc8 <_ZN11LevelObject9updateLodEv+0x12c>
  3cbfa8:	e0830101 	add	r0, r3, r1, lsl #2
  3cbfac:	edd07a00 	flds	s15, [r0]
  3cbfb0:	eef47ac7 	fcmpes	s15, s14
  3cbfb4:	eef1fa10 	fmstat
  3cbfb8:	ca00001c 	bgt	3cc030 <_ZN11LevelObject9updateLodEv+0x194>
  3cbfbc:	e2811001 	add	r1, r1, #1	; 0x1
  3cbfc0:	e1510002 	cmp	r1, r2
  3cbfc4:	1afffff7 	bne	3cbfa8 <_ZN11LevelObject9updateLodEv+0x10c>
  3cbfc8:	ebff1314 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3cbfcc:	eb062a4e 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  3cbfd0:	e3500000 	cmp	r0, #0	; 0x0
  3cbfd4:	1a000013 	bne	3cc028 <_ZN11LevelObject9updateLodEv+0x18c>
  3cbfd8:	e594304c 	ldr	r3, [r4, #76]
  3cbfdc:	e5d33020 	ldrb	r3, [r3, #32]
  3cbfe0:	e3530000 	cmp	r3, #0	; 0x0
  3cbfe4:	1a000006 	bne	3cc004 <_ZN11LevelObject9updateLodEv+0x168>
  3cbfe8:	e5d43054 	ldrb	r3, [r4, #84]
  3cbfec:	e1530005 	cmp	r3, r5
  3cbff0:	0affffd5 	beq	3cbf4c <_ZN11LevelObject9updateLodEv+0xb0>
  3cbff4:	e1a00004 	mov	r0, r4
  3cbff8:	e6ef1075 	uxtb	r1, r5
  3cbffc:	ebfffb1d 	bl	3cac78 <_ZN11LevelObject6setLodEh>
  3cc000:	eaffffd1 	b	3cbf4c <_ZN11LevelObject9updateLodEv+0xb0>
  3cc004:	e59437d0 	ldr	r3, [r4, #2000]
  3cc008:	e3530000 	cmp	r3, #0	; 0x0
  3cc00c:	c59437dc 	ldrgt	r3, [r4, #2012]
  3cc010:	c5930000 	ldrgt	r0, [r3]
  3cc014:	e59f3020 	ldr	r3, [pc, #32]	; 3cc03c <_ZN11LevelObject9updateLodEv+0x1a0>
  3cc018:	e79f3003 	ldr	r3, [pc, r3]
  3cc01c:	e5933000 	ldr	r3, [r3]
  3cc020:	e1530000 	cmp	r3, r0
  3cc024:	1affffef 	bne	3cbfe8 <_ZN11LevelObject9updateLodEv+0x14c>
  3cc028:	e3a05000 	mov	r5, #0	; 0x0
  3cc02c:	eaffffed 	b	3cbfe8 <_ZN11LevelObject9updateLodEv+0x14c>
  3cc030:	e1a05001 	mov	r5, r1
  3cc034:	eaffffe3 	b	3cbfc8 <_ZN11LevelObject9updateLodEv+0x12c>
  3cc038:	42c80000 	.word	0x42c80000
  3cc03c:	00abcbd4 	.word	0x00abcbd4
