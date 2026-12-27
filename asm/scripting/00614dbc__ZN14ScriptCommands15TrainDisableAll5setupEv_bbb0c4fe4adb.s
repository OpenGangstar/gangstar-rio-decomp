/* _ZN14ScriptCommands15TrainDisableAll5setupEv
 * ScriptCommands::TrainDisableAll::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32919
 * Address: 0x00614dbc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32919
 * Status: analysis listing
 */

00614dbc <_ZN14ScriptCommands15TrainDisableAll5setupEv>:
  614dbc:	e92d4010 	push	{r4, lr}
  614dc0:	ebfba8d1 	bl	4ff10c <_ZN12TrainManager11getInstanceEv>
  614dc4:	e8bd4010 	pop	{r4, lr}
  614dc8:	eafbab64 	b	4ffb60 <_ZN12TrainManager16destroyAllTrainsEv>
