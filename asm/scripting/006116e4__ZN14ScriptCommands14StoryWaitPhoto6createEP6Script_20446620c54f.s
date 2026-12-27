/* _ZN14ScriptCommands14StoryWaitPhoto6createEP6Script
 * ScriptCommands::StoryWaitPhoto::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18427
 * Address: 0x006116e4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18427
 * Status: analysis listing
 */

006116e4 <_ZN14ScriptCommands14StoryWaitPhoto6createEP6Script>:
  6116e4:	e59f102c 	ldr	r1, [pc, #44]	; 611718 <_ZN14ScriptCommands14StoryWaitPhoto6createEP6Script+0x34>
  6116e8:	e3012b38 	movw	r2, #6968	; 0x1b38
  6116ec:	e92d4070 	push	{r4, r5, r6, lr}
  6116f0:	e3a03001 	mov	r3, #1	; 0x1
  6116f4:	e1a04000 	mov	r4, r0
  6116f8:	e08f1001 	add	r1, pc, r1
  6116fc:	e3a00020 	mov	r0, #32	; 0x20
  611700:	ebf5eae9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  611704:	e1a01004 	mov	r1, r4
  611708:	e1a05000 	mov	r5, r0
  61170c:	eb00001b 	bl	611780 <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script>
  611710:	e1a00005 	mov	r0, r5
  611714:	e8bd8070 	pop	{r4, r5, r6, pc}
  611718:	00741cec 	.word	0x00741cec
