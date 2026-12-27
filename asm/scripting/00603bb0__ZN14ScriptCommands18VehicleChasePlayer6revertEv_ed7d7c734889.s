/* _ZN14ScriptCommands18VehicleChasePlayer6revertEv
 * ScriptCommands::VehicleChasePlayer::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12176
 * Address: 0x00603bb0  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12176
 * Status: analysis listing
 */

00603bb0 <_ZN14ScriptCommands18VehicleChasePlayer6revertEv>:
  603bb0:	e92d4010 	push	{r4, lr}
  603bb4:	e2801010 	add	r1, r0, #16	; 0x10
  603bb8:	e5900004 	ldr	r0, [r0, #4]
  603bbc:	ebf9fbae 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603bc0:	e59f3010 	ldr	r3, [pc, #16]	; 603bd8 <_ZN14ScriptCommands18VehicleChasePlayer6revertEv+0x28>
  603bc4:	e3a02000 	mov	r2, #0	; 0x0
  603bc8:	e1a01000 	mov	r1, r0
  603bcc:	e79f0003 	ldr	r0, [pc, r3]
  603bd0:	e8bd4010 	pop	{r4, lr}
  603bd4:	eaff6d16 	b	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  603bd8:	00884ed8 	.word	0x00884ed8
