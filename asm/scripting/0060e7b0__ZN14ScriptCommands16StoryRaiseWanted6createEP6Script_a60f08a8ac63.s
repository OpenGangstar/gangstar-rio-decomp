/* _ZN14ScriptCommands16StoryRaiseWanted6createEP6Script
 * ScriptCommands::StoryRaiseWanted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14698
 * Address: 0x0060e7b0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14698
 * Status: analysis listing
 */

0060e7b0 <_ZN14ScriptCommands16StoryRaiseWanted6createEP6Script>:
  60e7b0:	e59f102c 	ldr	r1, [pc, #44]	; 60e7e4 <_ZN14ScriptCommands16StoryRaiseWanted6createEP6Script+0x34>
  60e7b4:	e3012746 	movw	r2, #5958	; 0x1746
  60e7b8:	e92d4070 	push	{r4, r5, r6, lr}
  60e7bc:	e3a03001 	mov	r3, #1	; 0x1
  60e7c0:	e1a04000 	mov	r4, r0
  60e7c4:	e08f1001 	add	r1, pc, r1
  60e7c8:	e3a00014 	mov	r0, #20	; 0x14
  60e7cc:	ebf5f6b6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e7d0:	e1a01004 	mov	r1, r4
  60e7d4:	e1a05000 	mov	r5, r0
  60e7d8:	eb000017 	bl	60e83c <_ZN14ScriptCommands16StoryRaiseWantedC1EP6Script>
  60e7dc:	e1a00005 	mov	r0, r5
  60e7e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e7e4:	00744c20 	.word	0x00744c20
