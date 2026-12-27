/* _ZN14ScriptCommands13PlayerSetName5setupEv
 * ScriptCommands::PlayerSetName::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1159
 * Address: 0x0060bc6c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1159
 * Status: analysis listing
 */

0060bc6c <_ZN14ScriptCommands13PlayerSetName5setupEv>:
  60bc6c:	e59f300c 	ldr	r3, [pc, #12]	; 60bc80 <_ZN14ScriptCommands13PlayerSetName5setupEv+0x14>
  60bc70:	e5901010 	ldr	r1, [r0, #16]
  60bc74:	e79f3003 	ldr	r3, [pc, r3]
  60bc78:	e5930000 	ldr	r0, [r3]
  60bc7c:	eafdd4f8 	b	581064 <_ZN9Character12setNameStrIDEi>
  60bc80:	0087cf78 	.word	0x0087cf78
