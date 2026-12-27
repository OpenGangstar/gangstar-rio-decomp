/* _ZN14ScriptCommands15StoryWaitBeaten6revertEv
 * ScriptCommands::StoryWaitBeaten::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1830
 * Address: 0x0060fad4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1830
 * Status: analysis listing
 */

0060fad4 <_ZN14ScriptCommands15StoryWaitBeaten6revertEv>:
  60fad4:	e92d4010 	push	{r4, lr}
  60fad8:	e1a04000 	mov	r4, r0
  60fadc:	e5901010 	ldr	r1, [r0, #16]
  60fae0:	ebffffb0 	bl	60f9a8 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc>
  60fae4:	e1a00004 	mov	r0, r4
  60fae8:	e5941014 	ldr	r1, [r4, #20]
  60faec:	ebffffad 	bl	60f9a8 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc>
  60faf0:	e1a00004 	mov	r0, r4
  60faf4:	e5941018 	ldr	r1, [r4, #24]
  60faf8:	ebffffaa 	bl	60f9a8 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc>
  60fafc:	e1a00004 	mov	r0, r4
  60fb00:	e594101c 	ldr	r1, [r4, #28]
  60fb04:	ebffffa7 	bl	60f9a8 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc>
  60fb08:	e1a00004 	mov	r0, r4
  60fb0c:	e5941020 	ldr	r1, [r4, #32]
  60fb10:	e8bd4010 	pop	{r4, lr}
  60fb14:	eaffffa3 	b	60f9a8 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc>
