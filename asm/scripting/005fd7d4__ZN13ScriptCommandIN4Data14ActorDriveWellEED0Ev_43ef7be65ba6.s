/* _ZN13ScriptCommandIN4Data14ActorDriveWellEED0Ev
 * ScriptCommand<Data::ActorDriveWell>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22315
 * Address: 0x005fd7d4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22315
 * Status: analysis listing
 */

005fd7d4 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED0Ev>:
  5fd7d4:	e59f304c 	ldr	r3, [pc, #76]	; 5fd828 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED0Ev+0x54>
  5fd7d8:	e92d4010 	push	{r4, lr}
  5fd7dc:	e59f1048 	ldr	r1, [pc, #72]	; 5fd82c <_ZN13ScriptCommandIN4Data14ActorDriveWellEED0Ev+0x58>
  5fd7e0:	e1a04000 	mov	r4, r0
  5fd7e4:	e59f0044 	ldr	r0, [pc, #68]	; 5fd830 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED0Ev+0x5c>
  5fd7e8:	e08f3003 	add	r3, pc, r3
  5fd7ec:	e1a02004 	mov	r2, r4
  5fd7f0:	e7930000 	ldr	r0, [r3, r0]
  5fd7f4:	e7931001 	ldr	r1, [r3, r1]
  5fd7f8:	e2800008 	add	r0, r0, #8	; 0x8
  5fd7fc:	e4820008 	str	r0, [r2], #8
  5fd800:	e2811008 	add	r1, r1, #8	; 0x8
  5fd804:	e5841008 	str	r1, [r4, #8]
  5fd808:	e592000c 	ldr	r0, [r2, #12]
  5fd80c:	e3500000 	cmp	r0, #0	; 0x0
  5fd810:	0a000000 	beq	5fd818 <_ZN13ScriptCommandIN4Data14ActorDriveWellEED0Ev+0x44>
  5fd814:	ebf63b94 	bl	38c66c <_ZdaPv>
  5fd818:	e1a00004 	mov	r0, r4
  5fd81c:	ebf63b90 	bl	38c664 <_ZdlPv>
  5fd820:	e1a00004 	mov	r0, r4
  5fd824:	e8bd8010 	pop	{r4, pc}
  5fd828:	00887cbc 	.word	0x00887cbc
  5fd82c:	00001c3c 	.word	0x00001c3c
  5fd830:	000040b4 	.word	0x000040b4
