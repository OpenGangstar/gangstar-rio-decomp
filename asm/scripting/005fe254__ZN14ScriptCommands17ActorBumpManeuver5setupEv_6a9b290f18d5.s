/* _ZN14ScriptCommands17ActorBumpManeuver5setupEv
 * ScriptCommands::ActorBumpManeuver::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27405
 * Address: 0x005fe254  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27405
 * Status: analysis listing
 */

005fe254 <_ZN14ScriptCommands17ActorBumpManeuver5setupEv>:
  5fe254:	e59f303c 	ldr	r3, [pc, #60]	; 5fe298 <_ZN14ScriptCommands17ActorBumpManeuver5setupEv+0x44>
  5fe258:	e92d4010 	push	{r4, lr}
  5fe25c:	e79f3003 	ldr	r3, [pc, r3]
  5fe260:	e1a04000 	mov	r4, r0
  5fe264:	e5d33000 	ldrb	r3, [r3]
  5fe268:	e3530000 	cmp	r3, #0	; 0x0
  5fe26c:	0a000004 	beq	5fe284 <_ZN14ScriptCommands17ActorBumpManeuver5setupEv+0x30>
  5fe270:	e1a01000 	mov	r1, r0
  5fe274:	e5902010 	ldr	r2, [r0, #16]
  5fe278:	e59f001c 	ldr	r0, [pc, #28]	; 5fe29c <_ZN14ScriptCommands17ActorBumpManeuver5setupEv+0x48>
  5fe27c:	e08f0000 	add	r0, pc, r0
  5fe280:	eb0c1b20 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fe284:	e2841010 	add	r1, r4, #16	; 0x10
  5fe288:	e5940004 	ldr	r0, [r4, #4]
  5fe28c:	ebfa11fa 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe290:	e8bd4010 	pop	{r4, lr}
  5fe294:	eafdb0f4 	b	56a66c <_ZN9Character12bumpManeuverEv>
  5fe298:	0088b72c 	.word	0x0088b72c
  5fe29c:	007555cc 	.word	0x007555cc
