/* _ZN13ScriptManager22resumeBlockingCommandsEv
 * ScriptManager::resumeBlockingCommands()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33633
 * Address: 0x005568b0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 33633
 * Status: analysis listing
 */

005568b0 <_ZN13ScriptManager22resumeBlockingCommandsEv>:
  5568b0:	e92d4010 	push	{r4, lr}
  5568b4:	e5903010 	ldr	r3, [r0, #16]
  5568b8:	e1a04000 	mov	r4, r0
  5568bc:	e3530000 	cmp	r3, #0	; 0x0
  5568c0:	d8bd8010 	pople	{r4, pc}
  5568c4:	e3530001 	cmp	r3, #1	; 0x1
  5568c8:	0a000002 	beq	5568d8 <_ZN13ScriptManager22resumeBlockingCommandsEv+0x28>
  5568cc:	e2433001 	sub	r3, r3, #1	; 0x1
  5568d0:	e5843010 	str	r3, [r4, #16]
  5568d4:	e8bd8010 	pop	{r4, pc}
  5568d8:	ebfc296f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5568dc:	e3a01000 	mov	r1, #0	; 0x0
  5568e0:	e5900004 	ldr	r0, [r0, #4]
  5568e4:	eb01d72b 	bl	5cc598 <_ZN7Mission6updateEi>
  5568e8:	e5943010 	ldr	r3, [r4, #16]
  5568ec:	e2433001 	sub	r3, r3, #1	; 0x1
  5568f0:	e5843010 	str	r3, [r4, #16]
  5568f4:	e8bd8010 	pop	{r4, pc}
