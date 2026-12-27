/* _ZN13GhettoBlaster10NewAndLoadER10DataStreamb
 * GhettoBlaster::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32376
 * Address: 0x004f7ef0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32376
 * Status: analysis listing
 */

004f7ef0 <_ZN13GhettoBlaster10NewAndLoadER10DataStreamb>:
  4f7ef0:	e59f206c 	ldr	r2, [pc, #108]	; 4f7f64 <_ZN13GhettoBlaster10NewAndLoadER10DataStreamb+0x74>
  4f7ef4:	e59f306c 	ldr	r3, [pc, #108]	; 4f7f68 <_ZN13GhettoBlaster10NewAndLoadER10DataStreamb+0x78>
  4f7ef8:	e08f2002 	add	r2, pc, r2
  4f7efc:	e92d4030 	push	{r4, r5, lr}
  4f7f00:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4f7f04:	e28d4004 	add	r4, sp, #4	; 0x4
  4f7f08:	e7923003 	ldr	r3, [r2, r3]
  4f7f0c:	e1a05001 	mov	r5, r1
  4f7f10:	e1a01000 	mov	r1, r0
  4f7f14:	e1a00004 	mov	r0, r4
  4f7f18:	e283300c 	add	r3, r3, #12	; 0xc
  4f7f1c:	e3a02000 	mov	r2, #0	; 0x0
  4f7f20:	e58d3038 	str	r3, [sp, #56]
  4f7f24:	e58d2018 	str	r2, [sp, #24]
  4f7f28:	e58d3008 	str	r3, [sp, #8]
  4f7f2c:	e58d2010 	str	r2, [sp, #16]
  4f7f30:	e58d2014 	str	r2, [sp, #20]
  4f7f34:	e58d302c 	str	r3, [sp, #44]
  4f7f38:	e58d3034 	str	r3, [sp, #52]
  4f7f3c:	ebfeb0a4 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4f7f40:	e1a01005 	mov	r1, r5
  4f7f44:	e1a00004 	mov	r0, r4
  4f7f48:	eb000007 	bl	4f7f6c <_ZN13GhettoBlaster10NewAndLoadERKN7Structs13GhettoBlasterEb>
  4f7f4c:	e1a05000 	mov	r5, r0
  4f7f50:	e1a00004 	mov	r0, r4
  4f7f54:	ebfe6442 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4f7f58:	e1a00005 	mov	r0, r5
  4f7f5c:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4f7f60:	e8bd8030 	pop	{r4, r5, pc}
  4f7f64:	0098d5ac 	.word	0x0098d5ac
  4f7f68:	000041b8 	.word	0x000041b8
