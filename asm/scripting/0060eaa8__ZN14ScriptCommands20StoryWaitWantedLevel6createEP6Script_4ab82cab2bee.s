/* _ZN14ScriptCommands20StoryWaitWantedLevel6createEP6Script
 * ScriptCommands::StoryWaitWantedLevel::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13474
 * Address: 0x0060eaa8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13474
 * Status: analysis listing
 */

0060eaa8 <_ZN14ScriptCommands20StoryWaitWantedLevel6createEP6Script>:
  60eaa8:	e59f102c 	ldr	r1, [pc, #44]	; 60eadc <_ZN14ScriptCommands20StoryWaitWantedLevel6createEP6Script+0x34>
  60eaac:	e3012768 	movw	r2, #5992	; 0x1768
  60eab0:	e92d4070 	push	{r4, r5, r6, lr}
  60eab4:	e3a03001 	mov	r3, #1	; 0x1
  60eab8:	e1a04000 	mov	r4, r0
  60eabc:	e08f1001 	add	r1, pc, r1
  60eac0:	e3a00018 	mov	r0, #24	; 0x18
  60eac4:	ebf5f5f8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60eac8:	e1a01004 	mov	r1, r4
  60eacc:	e1a05000 	mov	r5, r0
  60ead0:	eb000018 	bl	60eb38 <_ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script>
  60ead4:	e1a00005 	mov	r0, r5
  60ead8:	e8bd8070 	pop	{r4, r5, r6, pc}
  60eadc:	00744928 	.word	0x00744928
