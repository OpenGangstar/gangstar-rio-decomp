/* _ZN9Character10followWallERKN6glitch4core8vector3dIfEE
 * Character::followWall(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36352
 * Address: 0x005710d8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 36352
 * Status: analysis listing
 */

005710d8 <_ZN9Character10followWallERKN6glitch4core8vector3dIfEE>:
  5710d8:	e92d4030 	push	{r4, r5, lr}
  5710dc:	e1a04000 	mov	r4, r0
  5710e0:	e24dd034 	sub	sp, sp, #52	; 0x34
  5710e4:	e1a05001 	mov	r5, r1
  5710e8:	e28d0024 	add	r0, sp, #36	; 0x24
  5710ec:	e1a01004 	mov	r1, r4
  5710f0:	e5943000 	ldr	r3, [r4]
  5710f4:	e1a0e00f 	mov	lr, pc
  5710f8:	e593f06c 	ldr	pc, [r3, #108]
  5710fc:	e28d0018 	add	r0, sp, #24	; 0x18
  571100:	e1a01004 	mov	r1, r4
  571104:	e5943000 	ldr	r3, [r4]
  571108:	e1a0e00f 	mov	lr, pc
  57110c:	e593f078 	ldr	pc, [r3, #120]
  571110:	edd55a01 	flds	s11, [r5, #4]
  571114:	eddd7a07 	flds	s15, [sp, #28]
  571118:	ee657aa7 	fmuls	s15, s11, s15
  57111c:	ed955a00 	flds	s10, [r5]
  571120:	ed9d4a06 	flds	s8, [sp, #24]
  571124:	edd54a02 	flds	s9, [r5, #8]
  571128:	eddd6a09 	flds	s13, [sp, #36]
  57112c:	ed9d7a0a 	flds	s14, [sp, #40]
  571130:	ed9d6a0b 	flds	s12, [sp, #44]
  571134:	e1a00004 	mov	r0, r4
  571138:	e28d100c 	add	r1, sp, #12	; 0xc
  57113c:	e3a02064 	mov	r2, #100	; 0x64
  571140:	e3a03001 	mov	r3, #1	; 0x1
  571144:	e3a0c000 	mov	ip, #0	; 0x0
  571148:	e58dc004 	str	ip, [sp, #4]
  57114c:	e58dc000 	str	ip, [sp]
  571150:	ee457a04 	fmacs	s15, s10, s8
  571154:	ed9d4a08 	flds	s8, [sp, #32]
  571158:	ee447a84 	fmacs	s15, s9, s8
  57115c:	ed9f4a0c 	flds	s8, [pc, #48]
  571160:	eef57ac0 	fcmpezs	s15
  571164:	eddf7a0b 	flds	s15, [pc, #44]
  571168:	eef1fa10 	fmstat
  57116c:	4ef07a44 	fcpysmi	s15, s8
  571170:	ee076aa4 	fmacs	s12, s15, s9
  571174:	ee476a85 	fmacs	s13, s15, s10
  571178:	ed8d6a05 	fsts	s12, [sp, #20]
  57117c:	ee077aa5 	fmacs	s14, s15, s11
  571180:	edcd6a03 	fsts	s13, [sp, #12]
  571184:	ed8d7a04 	fsts	s14, [sp, #16]
  571188:	eb000059 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  57118c:	e28dd034 	add	sp, sp, #52	; 0x34
  571190:	e8bd8030 	pop	{r4, r5, pc}
  571194:	c3fa0000 	.word	0xc3fa0000
  571198:	43fa0000 	.word	0x43fa0000
