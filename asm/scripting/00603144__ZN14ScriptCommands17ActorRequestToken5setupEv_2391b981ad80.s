/* _ZN14ScriptCommands17ActorRequestToken5setupEv
 * ScriptCommands::ActorRequestToken::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20737
 * Address: 0x00603144  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20737
 * Status: analysis listing
 */

00603144 <_ZN14ScriptCommands17ActorRequestToken5setupEv>:
  603144:	e92d4010 	push	{r4, lr}
  603148:	e5903004 	ldr	r3, [r0, #4]
  60314c:	e5934018 	ldr	r4, [r3, #24]
  603150:	e1a00004 	mov	r0, r4
  603154:	ebfd9eea 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  603158:	e3500000 	cmp	r0, #0	; 0x0
  60315c:	18bd8010 	popne	{r4, pc}
  603160:	e1a00004 	mov	r0, r4
  603164:	e8bd4010 	pop	{r4, lr}
  603168:	eafe3c9f 	b	5923ec <_ZN9Character18requestCombatTokenEv>
