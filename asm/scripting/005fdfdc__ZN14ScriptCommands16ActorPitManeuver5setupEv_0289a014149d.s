/* _ZN14ScriptCommands16ActorPitManeuver5setupEv
 * ScriptCommands::ActorPitManeuver::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16726
 * Address: 0x005fdfdc  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16726
 * Status: analysis listing
 */

005fdfdc <_ZN14ScriptCommands16ActorPitManeuver5setupEv>:
  5fdfdc:	e59f303c 	ldr	r3, [pc, #60]	; 5fe020 <_ZN14ScriptCommands16ActorPitManeuver5setupEv+0x44>
  5fdfe0:	e92d4010 	push	{r4, lr}
  5fdfe4:	e79f3003 	ldr	r3, [pc, r3]
  5fdfe8:	e1a04000 	mov	r4, r0
  5fdfec:	e5d33000 	ldrb	r3, [r3]
  5fdff0:	e3530000 	cmp	r3, #0	; 0x0
  5fdff4:	0a000004 	beq	5fe00c <_ZN14ScriptCommands16ActorPitManeuver5setupEv+0x30>
  5fdff8:	e1a01000 	mov	r1, r0
  5fdffc:	e5902010 	ldr	r2, [r0, #16]
  5fe000:	e59f001c 	ldr	r0, [pc, #28]	; 5fe024 <_ZN14ScriptCommands16ActorPitManeuver5setupEv+0x48>
  5fe004:	e08f0000 	add	r0, pc, r0
  5fe008:	eb0c1bbe 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fe00c:	e2841010 	add	r1, r4, #16	; 0x10
  5fe010:	e5940004 	ldr	r0, [r4, #4]
  5fe014:	ebfa1298 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe018:	e8bd4010 	pop	{r4, lr}
  5fe01c:	eafdb1b3 	b	56a6f0 <_ZN9Character11pitManeuverEv>
  5fe020:	0088b9a4 	.word	0x0088b9a4
  5fe024:	007557c0 	.word	0x007557c0
