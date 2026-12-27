/* _ZN14ScriptCommands19ActorCutoffManeuver5setupEv
 * ScriptCommands::ActorCutoffManeuver::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16263
 * Address: 0x005fe118  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16263
 * Status: analysis listing
 */

005fe118 <_ZN14ScriptCommands19ActorCutoffManeuver5setupEv>:
  5fe118:	e59f303c 	ldr	r3, [pc, #60]	; 5fe15c <_ZN14ScriptCommands19ActorCutoffManeuver5setupEv+0x44>
  5fe11c:	e92d4010 	push	{r4, lr}
  5fe120:	e79f3003 	ldr	r3, [pc, r3]
  5fe124:	e1a04000 	mov	r4, r0
  5fe128:	e5d33000 	ldrb	r3, [r3]
  5fe12c:	e3530000 	cmp	r3, #0	; 0x0
  5fe130:	0a000004 	beq	5fe148 <_ZN14ScriptCommands19ActorCutoffManeuver5setupEv+0x30>
  5fe134:	e1a01000 	mov	r1, r0
  5fe138:	e5902010 	ldr	r2, [r0, #16]
  5fe13c:	e59f001c 	ldr	r0, [pc, #28]	; 5fe160 <_ZN14ScriptCommands19ActorCutoffManeuver5setupEv+0x48>
  5fe140:	e08f0000 	add	r0, pc, r0
  5fe144:	eb0c1b6f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fe148:	e2841010 	add	r1, r4, #16	; 0x10
  5fe14c:	e5940004 	ldr	r0, [r4, #4]
  5fe150:	ebfa1249 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe154:	e8bd4010 	pop	{r4, lr}
  5fe158:	eafdb0b2 	b	56a428 <_ZN9Character14cutoffManeuverEv>
  5fe15c:	0088b868 	.word	0x0088b868
  5fe160:	007556c4 	.word	0x007556c4
