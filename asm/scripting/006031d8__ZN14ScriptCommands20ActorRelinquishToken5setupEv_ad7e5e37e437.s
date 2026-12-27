/* _ZN14ScriptCommands20ActorRelinquishToken5setupEv
 * ScriptCommands::ActorRelinquishToken::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9212
 * Address: 0x006031d8  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9212
 * Status: analysis listing
 */

006031d8 <_ZN14ScriptCommands20ActorRelinquishToken5setupEv>:
  6031d8:	e5903004 	ldr	r3, [r0, #4]
  6031dc:	e5930018 	ldr	r0, [r3, #24]
  6031e0:	eafe3e64 	b	592b78 <_ZN9Character21relinquishCombatTokenEv>
