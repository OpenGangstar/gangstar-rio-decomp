/* _ZN14ScriptCommands14ActorDriveWellD1Ev
 * ScriptCommands::ActorDriveWell::~ActorDriveWell()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36420
 * Address: 0x00616534  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36420
 * Status: analysis listing
 */

00616534 <_ZN14ScriptCommands14ActorDriveWellD1Ev>:
  616534:	e59f3044 	ldr	r3, [pc, #68]	; 616580 <_ZN14ScriptCommands14ActorDriveWellD1Ev+0x4c>
  616538:	e92d4010 	push	{r4, lr}
  61653c:	e59f1040 	ldr	r1, [pc, #64]	; 616584 <_ZN14ScriptCommands14ActorDriveWellD1Ev+0x50>
  616540:	e1a04000 	mov	r4, r0
  616544:	e59f003c 	ldr	r0, [pc, #60]	; 616588 <_ZN14ScriptCommands14ActorDriveWellD1Ev+0x54>
  616548:	e08f3003 	add	r3, pc, r3
  61654c:	e1a02004 	mov	r2, r4
  616550:	e7930000 	ldr	r0, [r3, r0]
  616554:	e7931001 	ldr	r1, [r3, r1]
  616558:	e2800008 	add	r0, r0, #8	; 0x8
  61655c:	e4820008 	str	r0, [r2], #8
  616560:	e2811008 	add	r1, r1, #8	; 0x8
  616564:	e5841008 	str	r1, [r4, #8]
  616568:	e592000c 	ldr	r0, [r2, #12]
  61656c:	e3500000 	cmp	r0, #0	; 0x0
  616570:	0a000000 	beq	616578 <_ZN14ScriptCommands14ActorDriveWellD1Ev+0x44>
  616574:	ebf5d83c 	bl	38c66c <_ZdaPv>
  616578:	e1a00004 	mov	r0, r4
  61657c:	e8bd8010 	pop	{r4, pc}
  616580:	0086ef5c 	.word	0x0086ef5c
  616584:	00001c3c 	.word	0x00001c3c
  616588:	000040b4 	.word	0x000040b4
