/* _ZN14ScriptCommands11CineFadeOut4skipEv
 * ScriptCommands::CineFadeOut::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27092
 * Address: 0x00605920  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27092
 * Status: analysis listing
 */

00605920 <_ZN14ScriptCommands11CineFadeOut4skipEv>:
  605920:	e92d4010 	push	{r4, lr}
  605924:	eb000004 	bl	60593c <_ZN14ScriptCommands11CineFadeOut4initEv>
  605928:	ebf61472 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  60592c:	ebf87b93 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  605930:	ebf61470 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  605934:	e8bd4010 	pop	{r4, lr}
  605938:	eaf87526 	b	422dd8 <_ZN11CHudManager4hideEv>
