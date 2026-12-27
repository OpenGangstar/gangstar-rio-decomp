/* _ZN7GasTank10NewAndLoadER10DataStreamb
 * GasTank::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32424
 * Address: 0x004f7ad0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32424
 * Status: analysis listing
 */

004f7ad0 <_ZN7GasTank10NewAndLoadER10DataStreamb>:
  4f7ad0:	e59f206c 	ldr	r2, [pc, #108]	; 4f7b44 <_ZN7GasTank10NewAndLoadER10DataStreamb+0x74>
  4f7ad4:	e59f306c 	ldr	r3, [pc, #108]	; 4f7b48 <_ZN7GasTank10NewAndLoadER10DataStreamb+0x78>
  4f7ad8:	e08f2002 	add	r2, pc, r2
  4f7adc:	e92d4030 	push	{r4, r5, lr}
  4f7ae0:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4f7ae4:	e28d4004 	add	r4, sp, #4	; 0x4
  4f7ae8:	e7923003 	ldr	r3, [r2, r3]
  4f7aec:	e1a05001 	mov	r5, r1
  4f7af0:	e1a01000 	mov	r1, r0
  4f7af4:	e1a00004 	mov	r0, r4
  4f7af8:	e283300c 	add	r3, r3, #12	; 0xc
  4f7afc:	e3a02000 	mov	r2, #0	; 0x0
  4f7b00:	e58d3038 	str	r3, [sp, #56]
  4f7b04:	e58d2018 	str	r2, [sp, #24]
  4f7b08:	e58d3008 	str	r3, [sp, #8]
  4f7b0c:	e58d2010 	str	r2, [sp, #16]
  4f7b10:	e58d2014 	str	r2, [sp, #20]
  4f7b14:	e58d302c 	str	r3, [sp, #44]
  4f7b18:	e58d3034 	str	r3, [sp, #52]
  4f7b1c:	ebfeb1ac 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4f7b20:	e1a01005 	mov	r1, r5
  4f7b24:	e1a00004 	mov	r0, r4
  4f7b28:	eb000007 	bl	4f7b4c <_ZN7GasTank10NewAndLoadERKN7Structs7GasTankEb>
  4f7b2c:	e1a05000 	mov	r5, r0
  4f7b30:	e1a00004 	mov	r0, r4
  4f7b34:	ebfe654a 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4f7b38:	e1a00005 	mov	r0, r5
  4f7b3c:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4f7b40:	e8bd8030 	pop	{r4, r5, pc}
  4f7b44:	0098d9cc 	.word	0x0098d9cc
  4f7b48:	000041b8 	.word	0x000041b8
