/* _ZN14ScriptCommands16ScriptPlayRandomD0Ev
 * ScriptCommands::ScriptPlayRandom::~ScriptPlayRandom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31455
 * Address: 0x00616480  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31455
 * Status: analysis listing
 */

00616480 <_ZN14ScriptCommands16ScriptPlayRandomD0Ev>:
  616480:	e92d4010 	push	{r4, lr}
  616484:	e1a04000 	mov	r4, r0
  616488:	ebffffe4 	bl	616420 <_ZN14ScriptCommands16ScriptPlayRandomD1Ev>
  61648c:	e1a00004 	mov	r0, r4
  616490:	ebf5d873 	bl	38c664 <_ZdlPv>
  616494:	e1a00004 	mov	r0, r4
  616498:	e8bd8010 	pop	{r4, pc}
