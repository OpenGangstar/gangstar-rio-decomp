/* _ZN14ScriptCommands19SystemActivateSpawn5setupEv
 * ScriptCommands::SystemActivateSpawn::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22776
 * Address: 0x00613764  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22776
 * Status: analysis listing
 */

00613764 <_ZN14ScriptCommands19SystemActivateSpawn5setupEv>:
  613764:	e92d4010 	push	{r4, lr}
  613768:	e1a04000 	mov	r4, r0
  61376c:	ebfab451 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  613770:	e5d41010 	ldrb	r1, [r4, #16]
  613774:	e2211001 	eor	r1, r1, #1	; 0x1
  613778:	e8bd4010 	pop	{r4, lr}
  61377c:	eafabb5e 	b	4c24fc <_ZN8SpawnMgr5PauseEb>
