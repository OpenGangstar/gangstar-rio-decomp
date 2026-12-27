/* _ZN14ScriptCommands9StoryWait6updateEi
 * ScriptCommands::StoryWait::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29466
 * Address: 0x0060f6b4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29466
 * Status: analysis listing
 */

0060f6b4 <_ZN14ScriptCommands9StoryWait6updateEi>:
  60f6b4:	e5902014 	ldr	r2, [r0, #20]
  60f6b8:	e1a03000 	mov	r3, r0
  60f6bc:	e3720001 	cmn	r2, #1	; 0x1
  60f6c0:	10611002 	rsbne	r1, r1, r2
  60f6c4:	05901010 	ldreq	r1, [r0, #16]
  60f6c8:	e3510000 	cmp	r1, #0	; 0x0
  60f6cc:	e5801014 	str	r1, [r0, #20]
  60f6d0:	b3e02000 	mvnlt	r2, #0	; 0x0
  60f6d4:	a3a00000 	movge	r0, #0	; 0x0
  60f6d8:	b3a00001 	movlt	r0, #1	; 0x1
  60f6dc:	b5832014 	strlt	r2, [r3, #20]
  60f6e0:	e12fff1e 	bx	lr
