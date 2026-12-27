/* _ZN14ScriptCommands13ObjectPlaySFX5setupEv
 * ScriptCommands::ObjectPlaySFX::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32317
 * Address: 0x0060b358  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32317
 * Status: analysis listing
 */

0060b358 <_ZN14ScriptCommands13ObjectPlaySFX5setupEv>:
  60b358:	e92d4010 	push	{r4, lr}
  60b35c:	e2801014 	add	r1, r0, #20	; 0x14
  60b360:	e1a04000 	mov	r4, r0
  60b364:	e5900004 	ldr	r0, [r0, #4]
  60b368:	ebf9ddc3 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60b36c:	e5941010 	ldr	r1, [r4, #16]
  60b370:	e5903000 	ldr	r3, [r0]
  60b374:	e1a0e00f 	mov	lr, pc
  60b378:	e593f0d8 	ldr	pc, [r3, #216]
  60b37c:	e8bd8010 	pop	{r4, pc}
