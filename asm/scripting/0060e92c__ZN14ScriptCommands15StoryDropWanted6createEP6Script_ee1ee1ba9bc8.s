/* _ZN14ScriptCommands15StoryDropWanted6createEP6Script
 * ScriptCommands::StoryDropWanted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11592
 * Address: 0x0060e92c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11592
 * Status: analysis listing
 */

0060e92c <_ZN14ScriptCommands15StoryDropWanted6createEP6Script>:
  60e92c:	e59f102c 	ldr	r1, [pc, #44]	; 60e960 <_ZN14ScriptCommands15StoryDropWanted6createEP6Script+0x34>
  60e930:	e3012757 	movw	r2, #5975	; 0x1757
  60e934:	e92d4070 	push	{r4, r5, r6, lr}
  60e938:	e3a03001 	mov	r3, #1	; 0x1
  60e93c:	e1a04000 	mov	r4, r0
  60e940:	e08f1001 	add	r1, pc, r1
  60e944:	e3a00014 	mov	r0, #20	; 0x14
  60e948:	ebf5f657 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e94c:	e1a01004 	mov	r1, r4
  60e950:	e1a05000 	mov	r5, r0
  60e954:	eb000017 	bl	60e9b8 <_ZN14ScriptCommands15StoryDropWantedC1EP6Script>
  60e958:	e1a00005 	mov	r0, r5
  60e95c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e960:	00744aa4 	.word	0x00744aa4
