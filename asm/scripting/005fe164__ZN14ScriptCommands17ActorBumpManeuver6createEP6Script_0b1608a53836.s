/* _ZN14ScriptCommands17ActorBumpManeuver6createEP6Script
 * ScriptCommands::ActorBumpManeuver::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5254
 * Address: 0x005fe164  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5254
 * Status: analysis listing
 */

005fe164 <_ZN14ScriptCommands17ActorBumpManeuver6createEP6Script>:
  5fe164:	e59f102c 	ldr	r1, [pc, #44]	; 5fe198 <_ZN14ScriptCommands17ActorBumpManeuver6createEP6Script+0x34>
  5fe168:	e30024f7 	movw	r2, #1271	; 0x4f7
  5fe16c:	e92d4070 	push	{r4, r5, r6, lr}
  5fe170:	e3a03001 	mov	r3, #1	; 0x1
  5fe174:	e1a04000 	mov	r4, r0
  5fe178:	e08f1001 	add	r1, pc, r1
  5fe17c:	e3a00014 	mov	r0, #20	; 0x14
  5fe180:	ebf63849 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fe184:	e1a01004 	mov	r1, r4
  5fe188:	e1a05000 	mov	r5, r0
  5fe18c:	eb00001b 	bl	5fe200 <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script>
  5fe190:	e1a00005 	mov	r0, r5
  5fe194:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fe198:	0075526c 	.word	0x0075526c
