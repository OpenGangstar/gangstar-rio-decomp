/* _ZN13ScriptCommandIN4Data13ActorDriveBadEED1Ev
 * ScriptCommand<Data::ActorDriveBad>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4159
 * Address: 0x005fc67c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4159
 * Status: analysis listing
 */

005fc67c <_ZN13ScriptCommandIN4Data13ActorDriveBadEED1Ev>:
  5fc67c:	e59f3044 	ldr	r3, [pc, #68]	; 5fc6c8 <_ZN13ScriptCommandIN4Data13ActorDriveBadEED1Ev+0x4c>
  5fc680:	e92d4010 	push	{r4, lr}
  5fc684:	e59f1040 	ldr	r1, [pc, #64]	; 5fc6cc <_ZN13ScriptCommandIN4Data13ActorDriveBadEED1Ev+0x50>
  5fc688:	e1a04000 	mov	r4, r0
  5fc68c:	e59f003c 	ldr	r0, [pc, #60]	; 5fc6d0 <_ZN13ScriptCommandIN4Data13ActorDriveBadEED1Ev+0x54>
  5fc690:	e08f3003 	add	r3, pc, r3
  5fc694:	e1a02004 	mov	r2, r4
  5fc698:	e7930000 	ldr	r0, [r3, r0]
  5fc69c:	e7931001 	ldr	r1, [r3, r1]
  5fc6a0:	e2800008 	add	r0, r0, #8	; 0x8
  5fc6a4:	e4820008 	str	r0, [r2], #8
  5fc6a8:	e2811008 	add	r1, r1, #8	; 0x8
  5fc6ac:	e5841008 	str	r1, [r4, #8]
  5fc6b0:	e592000c 	ldr	r0, [r2, #12]
  5fc6b4:	e3500000 	cmp	r0, #0	; 0x0
  5fc6b8:	0a000000 	beq	5fc6c0 <_ZN13ScriptCommandIN4Data13ActorDriveBadEED1Ev+0x44>
  5fc6bc:	ebf63fea 	bl	38c66c <_ZdaPv>
  5fc6c0:	e1a00004 	mov	r0, r4
  5fc6c4:	e8bd8010 	pop	{r4, pc}
  5fc6c8:	00888e14 	.word	0x00888e14
  5fc6cc:	000023bc 	.word	0x000023bc
  5fc6d0:	00002264 	.word	0x00002264
