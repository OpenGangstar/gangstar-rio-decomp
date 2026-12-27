/* _ZN9EngineCar10NewAndLoadER10DataStreamb
 * EngineCar::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30282
 * Address: 0x004fb0b8  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30282
 * Status: analysis listing
 */

004fb0b8 <_ZN9EngineCar10NewAndLoadER10DataStreamb>:
  4fb0b8:	e59f206c 	ldr	r2, [pc, #108]	; 4fb12c <_ZN9EngineCar10NewAndLoadER10DataStreamb+0x74>
  4fb0bc:	e59f306c 	ldr	r3, [pc, #108]	; 4fb130 <_ZN9EngineCar10NewAndLoadER10DataStreamb+0x78>
  4fb0c0:	e08f2002 	add	r2, pc, r2
  4fb0c4:	e92d4030 	push	{r4, r5, lr}
  4fb0c8:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4fb0cc:	e28d4004 	add	r4, sp, #4	; 0x4
  4fb0d0:	e7923003 	ldr	r3, [r2, r3]
  4fb0d4:	e1a05001 	mov	r5, r1
  4fb0d8:	e1a01000 	mov	r1, r0
  4fb0dc:	e1a00004 	mov	r0, r4
  4fb0e0:	e283300c 	add	r3, r3, #12	; 0xc
  4fb0e4:	e3a02000 	mov	r2, #0	; 0x0
  4fb0e8:	e58d3038 	str	r3, [sp, #56]
  4fb0ec:	e58d2018 	str	r2, [sp, #24]
  4fb0f0:	e58d3008 	str	r3, [sp, #8]
  4fb0f4:	e58d2010 	str	r2, [sp, #16]
  4fb0f8:	e58d2014 	str	r2, [sp, #20]
  4fb0fc:	e58d302c 	str	r3, [sp, #44]
  4fb100:	e58d3034 	str	r3, [sp, #52]
  4fb104:	ebfea432 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4fb108:	e1a01005 	mov	r1, r5
  4fb10c:	e1a00004 	mov	r0, r4
  4fb110:	eb000007 	bl	4fb134 <_ZN9EngineCar10NewAndLoadERKN7Structs9EngineCarEb>
  4fb114:	e1a05000 	mov	r5, r0
  4fb118:	e1a00004 	mov	r0, r4
  4fb11c:	ebfe57d0 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4fb120:	e1a00005 	mov	r0, r5
  4fb124:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4fb128:	e8bd8030 	pop	{r4, r5, pc}
  4fb12c:	0098a3e4 	.word	0x0098a3e4
  4fb130:	000041b8 	.word	0x000041b8
