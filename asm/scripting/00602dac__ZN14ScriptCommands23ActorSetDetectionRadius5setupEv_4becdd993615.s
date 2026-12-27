/* _ZN14ScriptCommands23ActorSetDetectionRadius5setupEv
 * ScriptCommands::ActorSetDetectionRadius::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18750
 * Address: 0x00602dac  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18750
 * Status: analysis listing
 */

00602dac <_ZN14ScriptCommands23ActorSetDetectionRadius5setupEv>:
  602dac:	e92d4010 	push	{r4, lr}
  602db0:	e2801014 	add	r1, r0, #20	; 0x14
  602db4:	e1a04000 	mov	r4, r0
  602db8:	e5900004 	ldr	r0, [r0, #4]
  602dbc:	ebf9ff2e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602dc0:	edd47a04 	flds	s15, [r4, #16]
  602dc4:	ee173a90 	fmrs	r3, s15
  602dc8:	e5803938 	str	r3, [r0, #2360]
  602dcc:	e8bd8010 	pop	{r4, pc}
