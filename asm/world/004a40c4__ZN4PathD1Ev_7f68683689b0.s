/* _ZN4PathD1Ev
 * Path::~Path()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30164
 * Address: 0x004a40c4  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30164
 * Status: analysis listing
 */

004a40c4 <_ZN4PathD1Ev>:
  4a40c4:	e92d4070 	push	{r4, r5, r6, lr}
  4a40c8:	e59f506c 	ldr	r5, [pc, #108]	; 4a413c <_ZN4PathD1Ev+0x78>
  4a40cc:	e59f306c 	ldr	r3, [pc, #108]	; 4a4140 <_ZN4PathD1Ev+0x7c>
  4a40d0:	e1a04000 	mov	r4, r0
  4a40d4:	e08f5005 	add	r5, pc, r5
  4a40d8:	e59000b0 	ldr	r0, [r0, #176]
  4a40dc:	e7953003 	ldr	r3, [r5, r3]
  4a40e0:	e3500000 	cmp	r0, #0	; 0x0
  4a40e4:	e2832f45 	add	r2, r3, #276	; 0x114
  4a40e8:	e2833008 	add	r3, r3, #8	; 0x8
  4a40ec:	e5842004 	str	r2, [r4, #4]
  4a40f0:	e5843000 	str	r3, [r4]
  4a40f4:	0a000001 	beq	4a4100 <_ZN4PathD1Ev+0x3c>
  4a40f8:	e3a01000 	mov	r1, #0	; 0x0
  4a40fc:	ebfba09f 	bl	38c380 <_Z10CustomFreePvi>
  4a4100:	e59400a4 	ldr	r0, [r4, #164]
  4a4104:	e3500000 	cmp	r0, #0	; 0x0
  4a4108:	0a000001 	beq	4a4114 <_ZN4PathD1Ev+0x50>
  4a410c:	e3a01000 	mov	r1, #0	; 0x0
  4a4110:	ebfba09a 	bl	38c380 <_Z10CustomFreePvi>
  4a4114:	e59f3028 	ldr	r3, [pc, #40]	; 4a4144 <_ZN4PathD1Ev+0x80>
  4a4118:	e1a00004 	mov	r0, r4
  4a411c:	e7953003 	ldr	r3, [r5, r3]
  4a4120:	e2832f45 	add	r2, r3, #276	; 0x114
  4a4124:	e2833008 	add	r3, r3, #8	; 0x8
  4a4128:	e5842004 	str	r2, [r4, #4]
  4a412c:	e5843000 	str	r3, [r4]
  4a4130:	ebfc9a0b 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a4134:	e1a00004 	mov	r0, r4
  4a4138:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a413c:	009e13d0 	.word	0x009e13d0
  4a4140:	00000604 	.word	0x00000604
  4a4144:	00000824 	.word	0x00000824
