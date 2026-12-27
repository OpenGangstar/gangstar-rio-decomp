/* _ZN14ScriptCommands13TrainSetSpeed5setupEv
 * ScriptCommands::TrainSetSpeed::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28774
 * Address: 0x00614f9c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28774
 * Status: analysis listing
 */

00614f9c <_ZN14ScriptCommands13TrainSetSpeed5setupEv>:
  614f9c:	e92d4010 	push	{r4, lr}
  614fa0:	e2801014 	add	r1, r0, #20	; 0x14
  614fa4:	e1a04000 	mov	r4, r0
  614fa8:	e5900004 	ldr	r0, [r0, #4]
  614fac:	ebf9b6b2 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  614fb0:	e5941010 	ldr	r1, [r4, #16]
  614fb4:	e5903050 	ldr	r3, [r0, #80]
  614fb8:	e35300d6 	cmp	r3, #214	; 0xd6
  614fbc:	18bd8010 	popne	{r4, pc}
  614fc0:	ee071a90 	fmsr	s15, r1
  614fc4:	eef87ae7 	fsitos	s15, s15
  614fc8:	ee171a90 	fmrs	r1, s15
  614fcc:	e8bd4010 	pop	{r4, lr}
  614fd0:	eafb9961 	b	4fb55c <_ZN9EngineCar8SetSpeedEf>
