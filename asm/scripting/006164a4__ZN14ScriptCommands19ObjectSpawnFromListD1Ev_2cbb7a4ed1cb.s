/* _ZN14ScriptCommands19ObjectSpawnFromListD1Ev
 * ScriptCommands::ObjectSpawnFromList::~ObjectSpawnFromList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26105
 * Address: 0x006164a4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26105
 * Status: analysis listing
 */

006164a4 <_ZN14ScriptCommands19ObjectSpawnFromListD1Ev>:
  6164a4:	e59f302c 	ldr	r3, [pc, #44]	; 6164d8 <_ZN14ScriptCommands19ObjectSpawnFromListD1Ev+0x34>
  6164a8:	e59f202c 	ldr	r2, [pc, #44]	; 6164dc <_ZN14ScriptCommands19ObjectSpawnFromListD1Ev+0x38>
  6164ac:	e08f3003 	add	r3, pc, r3
  6164b0:	e92d4010 	push	{r4, lr}
  6164b4:	e7932002 	ldr	r2, [r3, r2]
  6164b8:	e1a04000 	mov	r4, r0
  6164bc:	e2823048 	add	r3, r2, #72	; 0x48
  6164c0:	e2822008 	add	r2, r2, #8	; 0x8
  6164c4:	e5842000 	str	r2, [r4]
  6164c8:	e5a03008 	str	r3, [r0, #8]!
  6164cc:	ebff584c 	bl	5ec604 <_ZN4Data19ObjectSpawnFromListD2Ev>
  6164d0:	e1a00004 	mov	r0, r4
  6164d4:	e8bd8010 	pop	{r4, pc}
  6164d8:	0086eff8 	.word	0x0086eff8
  6164dc:	00002adc 	.word	0x00002adc
