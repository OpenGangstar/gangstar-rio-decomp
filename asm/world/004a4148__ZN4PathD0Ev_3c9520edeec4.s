/* _ZN4PathD0Ev
 * Path::~Path()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18787
 * Address: 0x004a4148  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18787
 * Status: analysis listing
 */

004a4148 <_ZN4PathD0Ev>:
  4a4148:	e92d4070 	push	{r4, r5, r6, lr}
  4a414c:	e59f5074 	ldr	r5, [pc, #116]	; 4a41c8 <_ZN4PathD0Ev+0x80>
  4a4150:	e59f3074 	ldr	r3, [pc, #116]	; 4a41cc <_ZN4PathD0Ev+0x84>
  4a4154:	e1a04000 	mov	r4, r0
  4a4158:	e08f5005 	add	r5, pc, r5
  4a415c:	e59000b0 	ldr	r0, [r0, #176]
  4a4160:	e7953003 	ldr	r3, [r5, r3]
  4a4164:	e3500000 	cmp	r0, #0	; 0x0
  4a4168:	e2832f45 	add	r2, r3, #276	; 0x114
  4a416c:	e2833008 	add	r3, r3, #8	; 0x8
  4a4170:	e5842004 	str	r2, [r4, #4]
  4a4174:	e5843000 	str	r3, [r4]
  4a4178:	0a000001 	beq	4a4184 <_ZN4PathD0Ev+0x3c>
  4a417c:	e3a01000 	mov	r1, #0	; 0x0
  4a4180:	ebfba07e 	bl	38c380 <_Z10CustomFreePvi>
  4a4184:	e59400a4 	ldr	r0, [r4, #164]
  4a4188:	e3500000 	cmp	r0, #0	; 0x0
  4a418c:	0a000001 	beq	4a4198 <_ZN4PathD0Ev+0x50>
  4a4190:	e3a01000 	mov	r1, #0	; 0x0
  4a4194:	ebfba079 	bl	38c380 <_Z10CustomFreePvi>
  4a4198:	e59f3030 	ldr	r3, [pc, #48]	; 4a41d0 <_ZN4PathD0Ev+0x88>
  4a419c:	e1a00004 	mov	r0, r4
  4a41a0:	e7953003 	ldr	r3, [r5, r3]
  4a41a4:	e2832f45 	add	r2, r3, #276	; 0x114
  4a41a8:	e2833008 	add	r3, r3, #8	; 0x8
  4a41ac:	e5842004 	str	r2, [r4, #4]
  4a41b0:	e5843000 	str	r3, [r4]
  4a41b4:	ebfc99ea 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a41b8:	e1a00004 	mov	r0, r4
  4a41bc:	ebfba128 	bl	38c664 <_ZdlPv>
  4a41c0:	e1a00004 	mov	r0, r4
  4a41c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a41c8:	009e134c 	.word	0x009e134c
  4a41cc:	00000604 	.word	0x00000604
  4a41d0:	00000824 	.word	0x00000824
