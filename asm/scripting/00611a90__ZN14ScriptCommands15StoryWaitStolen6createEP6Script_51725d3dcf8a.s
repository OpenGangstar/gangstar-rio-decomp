/* _ZN14ScriptCommands15StoryWaitStolen6createEP6Script
 * ScriptCommands::StoryWaitStolen::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14323
 * Address: 0x00611a90  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14323
 * Status: analysis listing
 */

00611a90 <_ZN14ScriptCommands15StoryWaitStolen6createEP6Script>:
  611a90:	e59f102c 	ldr	r1, [pc, #44]	; 611ac4 <_ZN14ScriptCommands15StoryWaitStolen6createEP6Script+0x34>
  611a94:	e3012b75 	movw	r2, #7029	; 0x1b75
  611a98:	e92d4070 	push	{r4, r5, r6, lr}
  611a9c:	e3a03001 	mov	r3, #1	; 0x1
  611aa0:	e1a04000 	mov	r4, r0
  611aa4:	e08f1001 	add	r1, pc, r1
  611aa8:	e3a00018 	mov	r0, #24	; 0x18
  611aac:	ebf5e9fe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  611ab0:	e1a01004 	mov	r1, r4
  611ab4:	e1a05000 	mov	r5, r0
  611ab8:	eb00001c 	bl	611b30 <_ZN14ScriptCommands15StoryWaitStolenC1EP6Script>
  611abc:	e1a00005 	mov	r0, r5
  611ac0:	e8bd8070 	pop	{r4, r5, r6, pc}
  611ac4:	00741940 	.word	0x00741940
