/* _ZN14ScriptCommands23ActorSetPathDestination5setupEv
 * ScriptCommands::ActorSetPathDestination::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24680
 * Address: 0x00602c30  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24680
 * Status: analysis listing
 */

00602c30 <_ZN14ScriptCommands23ActorSetPathDestination5setupEv>:
  602c30:	e5d02010 	ldrb	r2, [r0, #16]
  602c34:	e5903004 	ldr	r3, [r0, #4]
  602c38:	e3520000 	cmp	r2, #0	; 0x0
  602c3c:	e5930018 	ldr	r0, [r3, #24]
  602c40:	1a000000 	bne	602c48 <_ZN14ScriptCommands23ActorSetPathDestination5setupEv+0x18>
  602c44:	eafd9b78 	b	569a2c <_ZN9Character16resumeFollowPathEv>
  602c48:	eafd9b5c 	b	5699c0 <_ZN9Character15pauseFollowPathEv>
