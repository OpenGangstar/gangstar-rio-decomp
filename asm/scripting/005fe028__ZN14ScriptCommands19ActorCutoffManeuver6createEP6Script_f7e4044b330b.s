/* _ZN14ScriptCommands19ActorCutoffManeuver6createEP6Script
 * ScriptCommands::ActorCutoffManeuver::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 143
 * Address: 0x005fe028  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 143
 * Status: analysis listing
 */

005fe028 <_ZN14ScriptCommands19ActorCutoffManeuver6createEP6Script>:
  5fe028:	e59f102c 	ldr	r1, [pc, #44]	; 5fe05c <_ZN14ScriptCommands19ActorCutoffManeuver6createEP6Script+0x34>
  5fe02c:	e30024e7 	movw	r2, #1255	; 0x4e7
  5fe030:	e92d4070 	push	{r4, r5, r6, lr}
  5fe034:	e3a03001 	mov	r3, #1	; 0x1
  5fe038:	e1a04000 	mov	r4, r0
  5fe03c:	e08f1001 	add	r1, pc, r1
  5fe040:	e3a00014 	mov	r0, #20	; 0x14
  5fe044:	ebf63898 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fe048:	e1a01004 	mov	r1, r4
  5fe04c:	e1a05000 	mov	r5, r0
  5fe050:	eb00001b 	bl	5fe0c4 <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script>
  5fe054:	e1a00005 	mov	r0, r5
  5fe058:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fe05c:	007553a8 	.word	0x007553a8
