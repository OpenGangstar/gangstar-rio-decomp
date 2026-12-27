/* _ZN14ScriptCommands13ObjectRelease5setupEv
 * ScriptCommands::ObjectRelease::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10347
 * Address: 0x00609418  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10347
 * Status: analysis listing
 */

00609418 <_ZN14ScriptCommands13ObjectRelease5setupEv>:
  609418:	e92d4070 	push	{r4, r5, r6, lr}
  60941c:	e5905004 	ldr	r5, [r0, #4]
  609420:	e1a04000 	mov	r4, r0
  609424:	e2801010 	add	r1, r0, #16	; 0x10
  609428:	e1a00005 	mov	r0, r5
  60942c:	ebf9e592 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  609430:	e5850018 	str	r0, [r5, #24]
  609434:	e5943004 	ldr	r3, [r4, #4]
  609438:	e5933018 	ldr	r3, [r3, #24]
  60943c:	e3530000 	cmp	r3, #0	; 0x0
  609440:	15932008 	ldrne	r2, [r3, #8]
  609444:	13822b02 	orrne	r2, r2, #2048	; 0x800
  609448:	15832008 	strne	r2, [r3, #8]
  60944c:	e8bd8070 	pop	{r4, r5, r6, pc}
