/* _ZN14ScriptCommands14TrainEnableAll5setupEv
 * ScriptCommands::TrainEnableAll::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32487
 * Address: 0x00614e94  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32487
 * Status: analysis listing
 */

00614e94 <_ZN14ScriptCommands14TrainEnableAll5setupEv>:
  614e94:	e92d4010 	push	{r4, lr}
  614e98:	ebfba89b 	bl	4ff10c <_ZN12TrainManager11getInstanceEv>
  614e9c:	e8bd4010 	pop	{r4, lr}
  614ea0:	eafbaafa 	b	4ffa90 <_ZN12TrainManager15createAllTrainsEv>
