/* _ZN14ScriptCommands9TimeSleep5setupEv
 * ScriptCommands::TimeSleep::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12814
 * Address: 0x006148e4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12814
 * Status: analysis listing
 */

006148e4 <_ZN14ScriptCommands9TimeSleep5setupEv>:
  6148e4:	e92d4010 	push	{r4, lr}
  6148e8:	ebf6479f 	bl	3a676c <_ZN7DayTime3GetEv>
  6148ec:	e8bd4010 	pop	{r4, lr}
  6148f0:	eaff0daa 	b	5d7fa0 <_ZN7DayTime5SleepEv>
