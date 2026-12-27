/* _ZN14ScriptCommands21ActorSetMoveAnimation5setupEv
 * ScriptCommands::ActorSetMoveAnimation::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6526
 * Address: 0x00603318  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6526
 * Status: analysis listing
 */

00603318 <_ZN14ScriptCommands21ActorSetMoveAnimation5setupEv>:
  603318:	ed907a05 	flds	s14, [r0, #20]
  60331c:	eddf7a05 	flds	s15, [pc, #20]
  603320:	ee676a27 	fmuls	s13, s14, s15
  603324:	e5903004 	ldr	r3, [r0, #4]
  603328:	e5d02010 	ldrb	r2, [r0, #16]
  60332c:	e5930018 	ldr	r0, [r3, #24]
  603330:	ee161a90 	fmrs	r1, s13
  603334:	eafdde17 	b	57ab98 <_ZN9Character16setMoveAnimationEfb>
  603338:	3a83126f 	.word	0x3a83126f
