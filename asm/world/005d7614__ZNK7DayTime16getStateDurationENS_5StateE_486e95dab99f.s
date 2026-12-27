/* _ZNK7DayTime16getStateDurationENS_5StateE
 * DayTime::getStateDuration(DayTime::State) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25013
 * Address: 0x005d7614  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 25013
 * Status: analysis listing
 */

005d7614 <_ZNK7DayTime16getStateDurationENS_5StateE>:
  5d7614:	e59f3014 	ldr	r3, [pc, #20]	; 5d7630 <_ZNK7DayTime16getStateDurationENS_5StateE+0x1c>
  5d7618:	e0811081 	add	r1, r1, r1, lsl #1
  5d761c:	e79f3003 	ldr	r3, [pc, r3]
  5d7620:	e0831101 	add	r1, r3, r1, lsl #2
  5d7624:	e5913008 	ldr	r3, [r1, #8]
  5d7628:	e5930000 	ldr	r0, [r3]
  5d762c:	e12fff1e 	bx	lr
  5d7630:	008b25dc 	.word	0x008b25dc
