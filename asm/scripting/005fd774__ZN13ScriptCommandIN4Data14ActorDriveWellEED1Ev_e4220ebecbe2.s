/* _ZN13ScriptCommandIN4Data14ActorDriveWellEED1Ev
 * ScriptCommand<Data::ActorDriveWell>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24096
 * Address: 0x005fd774  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24096
 * Status: analysis listing
 */

005fd774 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED1Ev>:
  5fd774:	e59f3044 	ldr	r3, [pc, #68]	; 5fd7c0 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED1Ev+0x4c>
  5fd778:	e92d4010 	push	{r4, lr}
  5fd77c:	e59f1040 	ldr	r1, [pc, #64]	; 5fd7c4 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED1Ev+0x50>
  5fd780:	e1a04000 	mov	r4, r0
  5fd784:	e59f003c 	ldr	r0, [pc, #60]	; 5fd7c8 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED1Ev+0x54>
  5fd788:	e08f3003 	add	r3, pc, r3
  5fd78c:	e1a02004 	mov	r2, r4
  5fd790:	e7930000 	ldr	r0, [r3, r0]
  5fd794:	e7931001 	ldr	r1, [r3, r1]
  5fd798:	e2800008 	add	r0, r0, #8	; 0x8
  5fd79c:	e4820008 	str	r0, [r2], #8
  5fd7a0:	e2811008 	add	r1, r1, #8	; 0x8
  5fd7a4:	e5841008 	str	r1, [r4, #8]
  5fd7a8:	e592000c 	ldr	r0, [r2, #12]
  5fd7ac:	e3500000 	cmp	r0, #0	; 0x0
  5fd7b0:	0a000000 	beq	5fd7b8 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED1Ev+0x44>
  5fd7b4:	ebf63bac 	bl	38c66c <_ZdaPv>
  5fd7b8:	e1a00004 	mov	r0, r4
  5fd7bc:	e8bd8010 	pop	{r4, pc}
  5fd7c0:	00887d1c 	.word	0x00887d1c
  5fd7c4:	00001c3c 	.word	0x00001c3c
  5fd7c8:	000040b4 	.word	0x000040b4
