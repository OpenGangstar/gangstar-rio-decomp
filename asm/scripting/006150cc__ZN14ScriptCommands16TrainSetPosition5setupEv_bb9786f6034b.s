/* _ZN14ScriptCommands16TrainSetPosition5setupEv
 * ScriptCommands::TrainSetPosition::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27160
 * Address: 0x006150cc  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27160
 * Status: analysis listing
 */

006150cc <_ZN14ScriptCommands16TrainSetPosition5setupEv>:
  6150cc:	e92d4010 	push	{r4, lr}
  6150d0:	e2801014 	add	r1, r0, #20	; 0x14
  6150d4:	e1a04000 	mov	r4, r0
  6150d8:	e5900004 	ldr	r0, [r0, #4]
  6150dc:	ebf9b666 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6150e0:	e5903050 	ldr	r3, [r0, #80]
  6150e4:	e35300d6 	cmp	r3, #214	; 0xd6
  6150e8:	18bd8010 	popne	{r4, pc}
  6150ec:	e5941010 	ldr	r1, [r4, #16]
  6150f0:	e8bd4010 	pop	{r4, lr}
  6150f4:	eafb99f8 	b	4fb8dc <_ZN9EngineCar18SetPositionByIndexEj>
