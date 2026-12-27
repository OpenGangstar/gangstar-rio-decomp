/* _ZN14ScriptCommands14StorySetWanted6createEP6Script
 * ScriptCommands::StorySetWanted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23452
 * Address: 0x0060e654  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23452
 * Status: analysis listing
 */

0060e654 <_ZN14ScriptCommands14StorySetWanted6createEP6Script>:
  60e654:	e59f102c 	ldr	r1, [pc, #44]	; 60e688 <_ZN14ScriptCommands14StorySetWanted6createEP6Script+0x34>
  60e658:	e3012739 	movw	r2, #5945	; 0x1739
  60e65c:	e92d4070 	push	{r4, r5, r6, lr}
  60e660:	e3a03001 	mov	r3, #1	; 0x1
  60e664:	e1a04000 	mov	r4, r0
  60e668:	e08f1001 	add	r1, pc, r1
  60e66c:	e3a00014 	mov	r0, #20	; 0x14
  60e670:	ebf5f70d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60e674:	e1a01004 	mov	r1, r4
  60e678:	e1a05000 	mov	r5, r0
  60e67c:	eb000017 	bl	60e6e0 <_ZN14ScriptCommands14StorySetWantedC1EP6Script>
  60e680:	e1a00005 	mov	r0, r5
  60e684:	e8bd8070 	pop	{r4, r5, r6, pc}
  60e688:	00744d7c 	.word	0x00744d7c
