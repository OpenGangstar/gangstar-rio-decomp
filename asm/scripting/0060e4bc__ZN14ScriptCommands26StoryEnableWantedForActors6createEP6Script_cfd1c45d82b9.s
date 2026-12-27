/* _ZN14ScriptCommands26StoryEnableWantedForActors6createEP6Script
 * ScriptCommands::StoryEnableWantedForActors::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14329
 * Address: 0x0060e4bc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14329
 * Status: analysis listing
 */

0060e4bc <_ZN14ScriptCommands26StoryEnableWantedForActors6createEP6Script>:
  60e4bc:	e59f102c 	ldr	r1, [pc, #44]	; 60e4f0 <_ZN14ScriptCommands26StoryEnableWantedForActors6createEP6Script+0x34>
  60e4c0:	e3012728 	movw	r2, #5928	; 0x1728
  60e4c4:	e92d4070 	push	{r4, r5, r6, lr}
  60e4c8:	e3a03001 	mov	r3, #1	; 0x1
  60e4cc:	e1a04000 	mov	r4, r0
  60e4d0:	e08f1001 	add	r1, pc, r1
  60e4d4:	e3a00014 	mov	r0, #20	; 0x14
  60e4d8:	ebf5f773 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e4dc:	e1a01004 	mov	r1, r4
  60e4e0:	e1a05000 	mov	r5, r0
  60e4e4:	eb000017 	bl	60e548 <_ZN14ScriptCommands26StoryEnableWantedForActorsC1EP6Script>
  60e4e8:	e1a00005 	mov	r0, r5
  60e4ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e4f0:	00744f14 	.word	0x00744f14
