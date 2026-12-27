/* _ZN13ScriptCommandIN4Data13ActorDriveBadEED0Ev
 * ScriptCommand<Data::ActorDriveBad>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15569
 * Address: 0x005fc6dc  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15569
 * Status: analysis listing
 */

005fc6dc <_ZN13ScriptCommandIN4Data13ActorDriveBadEED0Ev>:
  5fc6dc:	e59f304c 	ldr	r3, [pc, #76]	; 5fc730 <_ZN13ScriptCommandIN4Data13ActorDriveBadEED0Ev+0x54>
  5fc6e0:	e92d4010 	push	{r4, lr}
  5fc6e4:	e59f1048 	ldr	r1, [pc, #72]	; 5fc734 <_ZN13ScriptCommandIN4Data13ActorDriveBadEED0Ev+0x58>
  5fc6e8:	e1a04000 	mov	r4, r0
  5fc6ec:	e59f0044 	ldr	r0, [pc, #68]	; 5fc738 <_ZN13ScriptCommandIN4Data13ActorDriveBadEED0Ev+0x5c>
  5fc6f0:	e08f3003 	add	r3, pc, r3
  5fc6f4:	e1a02004 	mov	r2, r4
  5fc6f8:	e7930000 	ldr	r0, [r3, r0]
  5fc6fc:	e7931001 	ldr	r1, [r3, r1]
  5fc700:	e2800008 	add	r0, r0, #8	; 0x8
  5fc704:	e4820008 	str	r0, [r2], #8
  5fc708:	e2811008 	add	r1, r1, #8	; 0x8
  5fc70c:	e5841008 	str	r1, [r4, #8]
  5fc710:	e592000c 	ldr	r0, [r2, #12]
  5fc714:	e3500000 	cmp	r0, #0	; 0x0
  5fc718:	0a000000 	beq	5fc720 <_ZN13ScriptCommandIN4Data13ActorDriveBadEED0Ev+0x44>
  5fc71c:	ebf63fd2 	bl	38c66c <_ZdaPv>
  5fc720:	e1a00004 	mov	r0, r4
  5fc724:	ebf63fce 	bl	38c664 <_ZdlPv>
  5fc728:	e1a00004 	mov	r0, r4
  5fc72c:	e8bd8010 	pop	{r4, pc}
  5fc730:	00888db4 	.word	0x00888db4
  5fc734:	000023bc 	.word	0x000023bc
  5fc738:	00002264 	.word	0x00002264
