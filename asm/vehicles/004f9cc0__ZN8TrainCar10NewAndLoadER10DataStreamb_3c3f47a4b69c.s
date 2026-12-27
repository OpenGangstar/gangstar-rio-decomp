/* _ZN8TrainCar10NewAndLoadER10DataStreamb
 * TrainCar::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33157
 * Address: 0x004f9cc0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33157
 * Status: analysis listing
 */

004f9cc0 <_ZN8TrainCar10NewAndLoadER10DataStreamb>:
  4f9cc0:	e59f206c 	ldr	r2, [pc, #108]	; 4f9d34 <_ZN8TrainCar10NewAndLoadER10DataStreamb+0x74>
  4f9cc4:	e59f306c 	ldr	r3, [pc, #108]	; 4f9d38 <_ZN8TrainCar10NewAndLoadER10DataStreamb+0x78>
  4f9cc8:	e08f2002 	add	r2, pc, r2
  4f9ccc:	e92d4030 	push	{r4, r5, lr}
  4f9cd0:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4f9cd4:	e28d4004 	add	r4, sp, #4	; 0x4
  4f9cd8:	e7923003 	ldr	r3, [r2, r3]
  4f9cdc:	e1a05001 	mov	r5, r1
  4f9ce0:	e1a01000 	mov	r1, r0
  4f9ce4:	e1a00004 	mov	r0, r4
  4f9ce8:	e283300c 	add	r3, r3, #12	; 0xc
  4f9cec:	e3a02000 	mov	r2, #0	; 0x0
  4f9cf0:	e58d3038 	str	r3, [sp, #56]
  4f9cf4:	e58d2018 	str	r2, [sp, #24]
  4f9cf8:	e58d3008 	str	r3, [sp, #8]
  4f9cfc:	e58d2010 	str	r2, [sp, #16]
  4f9d00:	e58d2014 	str	r2, [sp, #20]
  4f9d04:	e58d302c 	str	r3, [sp, #44]
  4f9d08:	e58d3034 	str	r3, [sp, #52]
  4f9d0c:	ebfea930 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4f9d10:	e1a01005 	mov	r1, r5
  4f9d14:	e1a00004 	mov	r0, r4
  4f9d18:	eb000007 	bl	4f9d3c <_ZN8TrainCar10NewAndLoadERKN7Structs8TrainCarEb>
  4f9d1c:	e1a05000 	mov	r5, r0
  4f9d20:	e1a00004 	mov	r0, r4
  4f9d24:	ebfe5cce 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4f9d28:	e1a00005 	mov	r0, r5
  4f9d2c:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4f9d30:	e8bd8030 	pop	{r4, r5, pc}
  4f9d34:	0098b7dc 	.word	0x0098b7dc
  4f9d38:	000041b8 	.word	0x000041b8
