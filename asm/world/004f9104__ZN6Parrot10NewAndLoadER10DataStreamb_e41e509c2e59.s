/* _ZN6Parrot10NewAndLoadER10DataStreamb
 * Parrot::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11955
 * Address: 0x004f9104  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11955
 * Status: analysis listing
 */

004f9104 <_ZN6Parrot10NewAndLoadER10DataStreamb>:
  4f9104:	e59f206c 	ldr	r2, [pc, #108]	; 4f9178 <_ZN6Parrot10NewAndLoadER10DataStreamb+0x74>
  4f9108:	e59f306c 	ldr	r3, [pc, #108]	; 4f917c <_ZN6Parrot10NewAndLoadER10DataStreamb+0x78>
  4f910c:	e08f2002 	add	r2, pc, r2
  4f9110:	e92d4030 	push	{r4, r5, lr}
  4f9114:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4f9118:	e28d4004 	add	r4, sp, #4	; 0x4
  4f911c:	e7923003 	ldr	r3, [r2, r3]
  4f9120:	e1a05001 	mov	r5, r1
  4f9124:	e1a01000 	mov	r1, r0
  4f9128:	e1a00004 	mov	r0, r4
  4f912c:	e283300c 	add	r3, r3, #12	; 0xc
  4f9130:	e3a02000 	mov	r2, #0	; 0x0
  4f9134:	e58d3038 	str	r3, [sp, #56]
  4f9138:	e58d2018 	str	r2, [sp, #24]
  4f913c:	e58d3008 	str	r3, [sp, #8]
  4f9140:	e58d2010 	str	r2, [sp, #16]
  4f9144:	e58d2014 	str	r2, [sp, #20]
  4f9148:	e58d302c 	str	r3, [sp, #44]
  4f914c:	e58d3034 	str	r3, [sp, #52]
  4f9150:	ebfeac1f 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4f9154:	e1a01005 	mov	r1, r5
  4f9158:	e1a00004 	mov	r0, r4
  4f915c:	eb000007 	bl	4f9180 <_ZN6Parrot10NewAndLoadERKN7Structs6ParrotEb>
  4f9160:	e1a05000 	mov	r5, r0
  4f9164:	e1a00004 	mov	r0, r4
  4f9168:	ebfe5fbd 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4f916c:	e1a00005 	mov	r0, r5
  4f9170:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4f9174:	e8bd8030 	pop	{r4, r5, pc}
  4f9178:	0098c398 	.word	0x0098c398
  4f917c:	000041b8 	.word	0x000041b8
