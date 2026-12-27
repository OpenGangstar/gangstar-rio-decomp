/* _ZN14ScriptCommands9CineStart17canStartCinematicEv
 * ScriptCommands::CineStart::canStartCinematic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11143
 * Address: 0x00604b24  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11143
 * Status: analysis listing
 */

00604b24 <_ZN14ScriptCommands9CineStart17canStartCinematicEv>:
  604b24:	e59f2024 	ldr	r2, [pc, #36]	; 604b50 <_ZN14ScriptCommands9CineStart17canStartCinematicEv+0x2c>
  604b28:	e3073af4 	movw	r3, #31476	; 0x7af4
  604b2c:	e92d4010 	push	{r4, lr}
  604b30:	e79f2002 	ldr	r2, [pc, r2]
  604b34:	e3403001 	movt	r3, #1	; 0x1
  604b38:	e5922000 	ldr	r2, [r2]
  604b3c:	e7920003 	ldr	r0, [r2, r3]
  604b40:	ebf8e663 	bl	43e4d4 <_ZN15CControlManager14isInTransitionEv>
  604b44:	e2200001 	eor	r0, r0, #1	; 0x1
  604b48:	e6ef0070 	uxtb	r0, r0
  604b4c:	e8bd8010 	pop	{r4, pc}
  604b50:	00885154 	.word	0x00885154
