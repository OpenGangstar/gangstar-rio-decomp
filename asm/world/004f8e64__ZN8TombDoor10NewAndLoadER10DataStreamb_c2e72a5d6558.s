/* _ZN8TombDoor10NewAndLoadER10DataStreamb
 * TombDoor::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30319
 * Address: 0x004f8e64  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TombDoor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30319
 * Status: analysis listing
 */

004f8e64 <_ZN8TombDoor10NewAndLoadER10DataStreamb>:
  4f8e64:	e59f206c 	ldr	r2, [pc, #108]	; 4f8ed8 <_ZN8TombDoor10NewAndLoadER10DataStreamb+0x74>
  4f8e68:	e59f306c 	ldr	r3, [pc, #108]	; 4f8edc <_ZN8TombDoor10NewAndLoadER10DataStreamb+0x78>
  4f8e6c:	e08f2002 	add	r2, pc, r2
  4f8e70:	e92d4030 	push	{r4, r5, lr}
  4f8e74:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4f8e78:	e28d4004 	add	r4, sp, #4	; 0x4
  4f8e7c:	e7923003 	ldr	r3, [r2, r3]
  4f8e80:	e1a05001 	mov	r5, r1
  4f8e84:	e1a01000 	mov	r1, r0
  4f8e88:	e1a00004 	mov	r0, r4
  4f8e8c:	e283300c 	add	r3, r3, #12	; 0xc
  4f8e90:	e3a02000 	mov	r2, #0	; 0x0
  4f8e94:	e58d3038 	str	r3, [sp, #56]
  4f8e98:	e58d2018 	str	r2, [sp, #24]
  4f8e9c:	e58d3008 	str	r3, [sp, #8]
  4f8ea0:	e58d2010 	str	r2, [sp, #16]
  4f8ea4:	e58d2014 	str	r2, [sp, #20]
  4f8ea8:	e58d302c 	str	r3, [sp, #44]
  4f8eac:	e58d3034 	str	r3, [sp, #52]
  4f8eb0:	ebfeacc7 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4f8eb4:	e1a01005 	mov	r1, r5
  4f8eb8:	e1a00004 	mov	r0, r4
  4f8ebc:	eb000007 	bl	4f8ee0 <_ZN8TombDoor10NewAndLoadERKN7Structs8TombDoorEb>
  4f8ec0:	e1a05000 	mov	r5, r0
  4f8ec4:	e1a00004 	mov	r0, r4
  4f8ec8:	ebfe6065 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4f8ecc:	e1a00005 	mov	r0, r5
  4f8ed0:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4f8ed4:	e8bd8030 	pop	{r4, r5, pc}
  4f8ed8:	0098c638 	.word	0x0098c638
  4f8edc:	000041b8 	.word	0x000041b8
