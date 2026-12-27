/* _ZN14ScriptCommands15StoryWaitBeaten6createEP6Script
 * ScriptCommands::StoryWaitBeaten::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5608
 * Address: 0x0060f6e4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5608
 * Status: analysis listing
 */

0060f6e4 <_ZN14ScriptCommands15StoryWaitBeaten6createEP6Script>:
  60f6e4:	e59f102c 	ldr	r1, [pc, #44]	; 60f718 <_ZN14ScriptCommands15StoryWaitBeaten6createEP6Script+0x34>
  60f6e8:	e301285d 	movw	r2, #6237	; 0x185d
  60f6ec:	e92d4070 	push	{r4, r5, r6, lr}
  60f6f0:	e3a03001 	mov	r3, #1	; 0x1
  60f6f4:	e1a04000 	mov	r4, r0
  60f6f8:	e08f1001 	add	r1, pc, r1
  60f6fc:	e3a00030 	mov	r0, #48	; 0x30
  60f700:	ebf5f2e9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60f704:	e1a01004 	mov	r1, r4
  60f708:	e1a05000 	mov	r5, r0
  60f70c:	eb000022 	bl	60f79c <_ZN14ScriptCommands15StoryWaitBeatenC1EP6Script>
  60f710:	e1a00005 	mov	r0, r5
  60f714:	e8bd8070 	pop	{r4, r5, r6, pc}
  60f718:	00743cec 	.word	0x00743cec
