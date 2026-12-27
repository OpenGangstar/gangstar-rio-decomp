/* _ZN14ScriptCommands15StoryWaitScript6updateEi
 * ScriptCommands::StoryWaitScript::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21471
 * Address: 0x00611a60  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21471
 * Status: analysis listing
 */

00611a60 <_ZN14ScriptCommands15StoryWaitScript6updateEi>:
  611a60:	e92d4070 	push	{r4, r5, r6, lr}
  611a64:	e1a05000 	mov	r5, r0
  611a68:	e5904014 	ldr	r4, [r0, #20]
  611a6c:	ebf5fc6b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  611a70:	e5951010 	ldr	r1, [r5, #16]
  611a74:	e3a02000 	mov	r2, #0	; 0x0
  611a78:	ebfd1320 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  611a7c:	e590000c 	ldr	r0, [r0, #12]
  611a80:	e1540000 	cmp	r4, r0
  611a84:	a3a00000 	movge	r0, #0	; 0x0
  611a88:	b3a00001 	movlt	r0, #1	; 0x1
  611a8c:	e8bd8070 	pop	{r4, r5, r6, pc}
