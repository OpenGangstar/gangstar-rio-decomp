/* _ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEE11TriangleUID
 * SideMission::addNPC(int, int, glitch::core::vector3d<float>, TriangleUID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29601
 * Address: 0x0047c12c  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29601
 * Status: analysis listing
 */

0047c12c <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEE11TriangleUID>:
  47c12c:	e92d4010 	push	{r4, lr}
  47c130:	e24dd018 	sub	sp, sp, #24	; 0x18
  47c134:	e1a04000 	mov	r4, r0
  47c138:	e1a0c003 	mov	ip, r3
  47c13c:	e59d0020 	ldr	r0, [sp, #32]
  47c140:	e28d3008 	add	r3, sp, #8	; 0x8
  47c144:	eddc7a02 	flds	s15, [ip, #8]
  47c148:	e590e000 	ldr	lr, [r0]
  47c14c:	edcd7a04 	fsts	s15, [sp, #16]
  47c150:	e59f0068 	ldr	r0, [pc, #104]	; 47c1c0 <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEE11TriangleUID+0x94>
  47c154:	eddc7a00 	flds	s15, [ip]
  47c158:	edcd7a02 	fsts	s15, [sp, #8]
  47c15c:	e79f0000 	ldr	r0, [pc, r0]
  47c160:	e58de014 	str	lr, [sp, #20]
  47c164:	eddc7a01 	flds	s15, [ip, #4]
  47c168:	e28dc014 	add	ip, sp, #20	; 0x14
  47c16c:	edcd7a03 	fsts	s15, [sp, #12]
  47c170:	e58dc000 	str	ip, [sp]
  47c174:	eb058834 	bl	5de24c <_ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEE11TriangleUID>
  47c178:	e3a01078 	mov	r1, #120	; 0x78
  47c17c:	e3a02001 	mov	r2, #1	; 0x1
  47c180:	e5840018 	str	r0, [r4, #24]
  47c184:	e5903008 	ldr	r3, [r0, #8]
  47c188:	e3c33080 	bic	r3, r3, #128	; 0x80
  47c18c:	e5803008 	str	r3, [r0, #8]
  47c190:	e5943018 	ldr	r3, [r4, #24]
  47c194:	e1a00003 	mov	r0, r3
  47c198:	e5933000 	ldr	r3, [r3]
  47c19c:	e1a0e00f 	mov	lr, pc
  47c1a0:	e593f028 	ldr	pc, [r3, #40]
  47c1a4:	e5943018 	ldr	r3, [r4, #24]
  47c1a8:	e1a00003 	mov	r0, r3
  47c1ac:	e5933000 	ldr	r3, [r3]
  47c1b0:	e1a0e00f 	mov	lr, pc
  47c1b4:	e593f0fc 	ldr	pc, [r3, #252]
  47c1b8:	e28dd018 	add	sp, sp, #24	; 0x18
  47c1bc:	e8bd8010 	pop	{r4, pc}
  47c1c0:	00a0c948 	.word	0x00a0c948
