/* _ZN14ScriptCommands11CineFadeOut5setupEv
 * ScriptCommands::CineFadeOut::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17475
 * Address: 0x0060575c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17475
 * Status: analysis listing
 */

0060575c <_ZN14ScriptCommands11CineFadeOut5setupEv>:
  60575c:	e92d4010 	push	{r4, lr}
  605760:	ebf614e4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  605764:	ebf87c05 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  605768:	ebf614e2 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  60576c:	e8bd4010 	pop	{r4, lr}
  605770:	eaf87598 	b	422dd8 <_ZN11CHudManager4hideEv>
