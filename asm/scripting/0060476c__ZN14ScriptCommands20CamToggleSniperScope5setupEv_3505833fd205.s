/* _ZN14ScriptCommands20CamToggleSniperScope5setupEv
 * ScriptCommands::CamToggleSniperScope::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10117
 * Address: 0x0060476c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10117
 * Status: analysis listing
 */

0060476c <_ZN14ScriptCommands20CamToggleSniperScope5setupEv>:
  60476c:	e92d4010 	push	{r4, lr}
  604770:	e1a04000 	mov	r4, r0
  604774:	ebf618df 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  604778:	e5d41010 	ldrb	r1, [r4, #16]
  60477c:	e8bd4010 	pop	{r4, lr}
  604780:	eaf88077 	b	424964 <_ZN11CHudManager18toggleSnipingScopeEb>
