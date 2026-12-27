/* _ZN14ScriptCommands31BehaviorMonitorAnimationForExit5setupEv
 * ScriptCommands::BehaviorMonitorAnimationForExit::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31414
 * Address: 0x00615f88  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31414
 * Status: analysis listing
 */

00615f88 <_ZN14ScriptCommands31BehaviorMonitorAnimationForExit5setupEv>:
  615f88:	e92d4010 	push	{r4, lr}
  615f8c:	e2801014 	add	r1, r0, #20	; 0x14
  615f90:	e1a04000 	mov	r4, r0
  615f94:	e5900004 	ldr	r0, [r0, #4]
  615f98:	ebf9b2b7 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  615f9c:	e5d42018 	ldrb	r2, [r4, #24]
  615fa0:	e5941010 	ldr	r1, [r4, #16]
  615fa4:	e8bd4010 	pop	{r4, lr}
  615fa8:	eafd41c4 	b	5666c0 <_ZN9Character21setAnimationToMonitorEib>
