/* _ZN14ScriptCommands9StoryWait6createEP6Script
 * ScriptCommands::StoryWait::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25028
 * Address: 0x0060f5d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25028
 * Status: analysis listing
 */

0060f5d8 <_ZN14ScriptCommands9StoryWait6createEP6Script>:
  60f5d8:	e59f102c 	ldr	r1, [pc, #44]	; 60f60c <_ZN14ScriptCommands9StoryWait6createEP6Script+0x34>
  60f5dc:	e301283f 	movw	r2, #6207	; 0x183f
  60f5e0:	e92d4070 	push	{r4, r5, r6, lr}
  60f5e4:	e3a03001 	mov	r3, #1	; 0x1
  60f5e8:	e1a04000 	mov	r4, r0
  60f5ec:	e08f1001 	add	r1, pc, r1
  60f5f0:	e3a00018 	mov	r0, #24	; 0x18
  60f5f4:	ebf5f32c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60f5f8:	e1a01004 	mov	r1, r4
  60f5fc:	e1a05000 	mov	r5, r0
  60f600:	eb000017 	bl	60f664 <_ZN14ScriptCommands9StoryWaitC1EP6Script>
  60f604:	e1a00005 	mov	r0, r5
  60f608:	e8bd8070 	pop	{r4, r5, r6, pc}
  60f60c:	00743df8 	.word	0x00743df8
