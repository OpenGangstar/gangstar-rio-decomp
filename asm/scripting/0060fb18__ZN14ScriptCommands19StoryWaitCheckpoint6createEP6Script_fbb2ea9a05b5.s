/* _ZN14ScriptCommands19StoryWaitCheckpoint6createEP6Script
 * ScriptCommands::StoryWaitCheckpoint::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5836
 * Address: 0x0060fb18  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5836
 * Status: analysis listing
 */

0060fb18 <_ZN14ScriptCommands19StoryWaitCheckpoint6createEP6Script>:
  60fb18:	e59f102c 	ldr	r1, [pc, #44]	; 60fb4c <_ZN14ScriptCommands19StoryWaitCheckpoint6createEP6Script+0x34>
  60fb1c:	e30128b2 	movw	r2, #6322	; 0x18b2
  60fb20:	e92d4070 	push	{r4, r5, r6, lr}
  60fb24:	e3a03001 	mov	r3, #1	; 0x1
  60fb28:	e1a04000 	mov	r4, r0
  60fb2c:	e08f1001 	add	r1, pc, r1
  60fb30:	e3a00020 	mov	r0, #32	; 0x20
  60fb34:	ebf5f1dc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60fb38:	e1a01004 	mov	r1, r4
  60fb3c:	e1a05000 	mov	r5, r0
  60fb40:	eb00001f 	bl	60fbc4 <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script>
  60fb44:	e1a00005 	mov	r0, r5
  60fb48:	e8bd8070 	pop	{r4, r5, r6, pc}
  60fb4c:	007438b8 	.word	0x007438b8
