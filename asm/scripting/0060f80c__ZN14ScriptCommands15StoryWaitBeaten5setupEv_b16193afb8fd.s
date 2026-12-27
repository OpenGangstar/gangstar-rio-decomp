/* _ZN14ScriptCommands15StoryWaitBeaten5setupEv
 * ScriptCommands::StoryWaitBeaten::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10300
 * Address: 0x0060f80c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10300
 * Status: analysis listing
 */

0060f80c <_ZN14ScriptCommands15StoryWaitBeaten5setupEv>:
  60f80c:	e92d4010 	push	{r4, lr}
  60f810:	e5903024 	ldr	r3, [r0, #36]
  60f814:	e1a04000 	mov	r4, r0
  60f818:	e5901010 	ldr	r1, [r0, #16]
  60f81c:	e5803028 	str	r3, [r0, #40]
  60f820:	eb00000c 	bl	60f858 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  60f824:	e1a00004 	mov	r0, r4
  60f828:	e5941014 	ldr	r1, [r4, #20]
  60f82c:	eb000009 	bl	60f858 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  60f830:	e1a00004 	mov	r0, r4
  60f834:	e5941018 	ldr	r1, [r4, #24]
  60f838:	eb000006 	bl	60f858 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  60f83c:	e1a00004 	mov	r0, r4
  60f840:	e594101c 	ldr	r1, [r4, #28]
  60f844:	eb000003 	bl	60f858 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
  60f848:	e1a00004 	mov	r0, r4
  60f84c:	e5941020 	ldr	r1, [r4, #32]
  60f850:	e8bd4010 	pop	{r4, lr}
  60f854:	eaffffff 	b	60f858 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>
