/* _ZN14ScriptCommands16ActorPitManeuver6createEP6Script
 * ScriptCommands::ActorPitManeuver::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21358
 * Address: 0x005fdeec  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21358
 * Status: analysis listing
 */

005fdeec <_ZN14ScriptCommands16ActorPitManeuver6createEP6Script>:
  5fdeec:	e59f102c 	ldr	r1, [pc, #44]	; 5fdf20 <_ZN14ScriptCommands16ActorPitManeuver6createEP6Script+0x34>
  5fdef0:	e30024d7 	movw	r2, #1239	; 0x4d7
  5fdef4:	e92d4070 	push	{r4, r5, r6, lr}
  5fdef8:	e3a03001 	mov	r3, #1	; 0x1
  5fdefc:	e1a04000 	mov	r4, r0
  5fdf00:	e08f1001 	add	r1, pc, r1
  5fdf04:	e3a00014 	mov	r0, #20	; 0x14
  5fdf08:	ebf638e7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fdf0c:	e1a01004 	mov	r1, r4
  5fdf10:	e1a05000 	mov	r5, r0
  5fdf14:	eb00001b 	bl	5fdf88 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script>
  5fdf18:	e1a00005 	mov	r0, r5
  5fdf1c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fdf20:	007554e4 	.word	0x007554e4
