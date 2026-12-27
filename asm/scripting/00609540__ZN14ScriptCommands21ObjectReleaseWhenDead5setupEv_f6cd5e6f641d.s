/* _ZN14ScriptCommands21ObjectReleaseWhenDead5setupEv
 * ScriptCommands::ObjectReleaseWhenDead::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6179
 * Address: 0x00609540  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6179
 * Status: analysis listing
 */

00609540 <_ZN14ScriptCommands21ObjectReleaseWhenDead5setupEv>:
  609540:	e92d4010 	push	{r4, lr}
  609544:	e2801010 	add	r1, r0, #16	; 0x10
  609548:	e5900004 	ldr	r0, [r0, #4]
  60954c:	ebf9e54a 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  609550:	e3500000 	cmp	r0, #0	; 0x0
  609554:	15903008 	ldrne	r3, [r0, #8]
  609558:	13833702 	orrne	r3, r3, #524288	; 0x80000
  60955c:	15803008 	strne	r3, [r0, #8]
  609560:	e8bd8010 	pop	{r4, pc}
