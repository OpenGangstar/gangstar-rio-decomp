/* _ZN14ScriptCommands15SystemStopMusic6updateEi
 * ScriptCommands::SystemStopMusic::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4628
 * Address: 0x00612128  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4628
 * Status: analysis listing
 */

00612128 <_ZN14ScriptCommands15SystemStopMusic6updateEi>:
  612128:	e92d4010 	push	{r4, lr}
  61212c:	e1a04000 	mov	r4, r0
  612130:	ebf5fafe 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  612134:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  612138:	e5941010 	ldr	r1, [r4, #16]
  61213c:	ebfcbcf0 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  612140:	e3a00001 	mov	r0, #1	; 0x1
  612144:	e8bd8010 	pop	{r4, pc}
