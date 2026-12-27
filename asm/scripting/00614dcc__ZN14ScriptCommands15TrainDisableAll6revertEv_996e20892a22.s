/* _ZN14ScriptCommands15TrainDisableAll6revertEv
 * ScriptCommands::TrainDisableAll::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19422
 * Address: 0x00614dcc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19422
 * Status: analysis listing
 */

00614dcc <_ZN14ScriptCommands15TrainDisableAll6revertEv>:
  614dcc:	e92d4010 	push	{r4, lr}
  614dd0:	ebfba8cd 	bl	4ff10c <_ZN12TrainManager11getInstanceEv>
  614dd4:	e8bd4010 	pop	{r4, lr}
  614dd8:	eafbab2c 	b	4ffa90 <_ZN12TrainManager15createAllTrainsEv>
