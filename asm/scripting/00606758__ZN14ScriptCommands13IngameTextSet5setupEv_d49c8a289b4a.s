/* _ZN14ScriptCommands13IngameTextSet5setupEv
 * ScriptCommands::IngameTextSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3641
 * Address: 0x00606758  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3641
 * Status: analysis listing
 */

00606758 <_ZN14ScriptCommands13IngameTextSet5setupEv>:
  606758:	e92d4010 	push	{r4, lr}
  60675c:	e1a04000 	mov	r4, r0
  606760:	ebf628a9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606764:	e5941010 	ldr	r1, [r4, #16]
  606768:	e5900004 	ldr	r0, [r0, #4]
  60676c:	e8bd4010 	pop	{r4, lr}
  606770:	eafedd06 	b	5bdb90 <_ZN16InGameTextLayout19setInGameTextDialogEi>
