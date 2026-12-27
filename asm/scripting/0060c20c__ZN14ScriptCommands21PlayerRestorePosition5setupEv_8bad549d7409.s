/* _ZN14ScriptCommands21PlayerRestorePosition5setupEv
 * ScriptCommands::PlayerRestorePosition::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7198
 * Address: 0x0060c20c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7198
 * Status: analysis listing
 */

0060c20c <_ZN14ScriptCommands21PlayerRestorePosition5setupEv>:
  60c20c:	e59f3008 	ldr	r3, [pc, #8]	; 60c21c <_ZN14ScriptCommands21PlayerRestorePosition5setupEv+0x10>
  60c210:	e79f3003 	ldr	r3, [pc, r3]
  60c214:	e5930000 	ldr	r0, [r3]
  60c218:	eafaa93a 	b	4b6708 <_ZN6Player15restorePositionEv>
  60c21c:	0087c9dc 	.word	0x0087c9dc
