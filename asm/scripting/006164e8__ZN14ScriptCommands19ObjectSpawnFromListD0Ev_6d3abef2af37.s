/* _ZN14ScriptCommands19ObjectSpawnFromListD0Ev
 * ScriptCommands::ObjectSpawnFromList::~ObjectSpawnFromList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33740
 * Address: 0x006164e8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33740
 * Status: analysis listing
 */

006164e8 <_ZN14ScriptCommands19ObjectSpawnFromListD0Ev>:
  6164e8:	e59f3034 	ldr	r3, [pc, #52]	; 616524 <_ZN14ScriptCommands19ObjectSpawnFromListD0Ev+0x3c>
  6164ec:	e59f2034 	ldr	r2, [pc, #52]	; 616528 <_ZN14ScriptCommands19ObjectSpawnFromListD0Ev+0x40>
  6164f0:	e08f3003 	add	r3, pc, r3
  6164f4:	e92d4010 	push	{r4, lr}
  6164f8:	e7932002 	ldr	r2, [r3, r2]
  6164fc:	e1a04000 	mov	r4, r0
  616500:	e2823048 	add	r3, r2, #72	; 0x48
  616504:	e2822008 	add	r2, r2, #8	; 0x8
  616508:	e5842000 	str	r2, [r4]
  61650c:	e5a03008 	str	r3, [r0, #8]!
  616510:	ebff583b 	bl	5ec604 <_ZN4Data19ObjectSpawnFromListD2Ev>
  616514:	e1a00004 	mov	r0, r4
  616518:	ebf5d851 	bl	38c664 <_ZdlPv>
  61651c:	e1a00004 	mov	r0, r4
  616520:	e8bd8010 	pop	{r4, pc}
  616524:	0086efb4 	.word	0x0086efb4
  616528:	00002adc 	.word	0x00002adc
