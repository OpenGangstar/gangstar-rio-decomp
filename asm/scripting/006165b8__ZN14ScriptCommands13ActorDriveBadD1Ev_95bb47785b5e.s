/* _ZN14ScriptCommands13ActorDriveBadD1Ev
 * ScriptCommands::ActorDriveBad::~ActorDriveBad()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13410
 * Address: 0x006165b8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13410
 * Status: analysis listing
 */

006165b8 <_ZN14ScriptCommands13ActorDriveBadD1Ev>:
  6165b8:	e59f3044 	ldr	r3, [pc, #68]	; 616604 <_ZN14ScriptCommands13ActorDriveBadD1Ev+0x4c>
  6165bc:	e92d4010 	push	{r4, lr}
  6165c0:	e59f1040 	ldr	r1, [pc, #64]	; 616608 <_ZN14ScriptCommands13ActorDriveBadD1Ev+0x50>
  6165c4:	e1a04000 	mov	r4, r0
  6165c8:	e59f003c 	ldr	r0, [pc, #60]	; 61660c <_ZN14ScriptCommands13ActorDriveBadD1Ev+0x54>
  6165cc:	e08f3003 	add	r3, pc, r3
  6165d0:	e1a02004 	mov	r2, r4
  6165d4:	e7930000 	ldr	r0, [r3, r0]
  6165d8:	e7931001 	ldr	r1, [r3, r1]
  6165dc:	e2800008 	add	r0, r0, #8	; 0x8
  6165e0:	e4820008 	str	r0, [r2], #8
  6165e4:	e2811008 	add	r1, r1, #8	; 0x8
  6165e8:	e5841008 	str	r1, [r4, #8]
  6165ec:	e592000c 	ldr	r0, [r2, #12]
  6165f0:	e3500000 	cmp	r0, #0	; 0x0
  6165f4:	0a000000 	beq	6165fc <_ZN14ScriptCommands13ActorDriveBadD1Ev+0x44>
  6165f8:	ebf5d81b 	bl	38c66c <_ZdaPv>
  6165fc:	e1a00004 	mov	r0, r4
  616600:	e8bd8010 	pop	{r4, pc}
  616604:	0086eed8 	.word	0x0086eed8
  616608:	000023bc 	.word	0x000023bc
  61660c:	00002264 	.word	0x00002264
