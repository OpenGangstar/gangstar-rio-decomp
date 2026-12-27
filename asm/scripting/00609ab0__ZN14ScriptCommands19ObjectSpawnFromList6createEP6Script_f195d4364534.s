/* _ZN14ScriptCommands19ObjectSpawnFromList6createEP6Script
 * ScriptCommands::ObjectSpawnFromList::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13965
 * Address: 0x00609ab0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13965
 * Status: analysis listing
 */

00609ab0 <_ZN14ScriptCommands19ObjectSpawnFromList6createEP6Script>:
  609ab0:	e59f102c 	ldr	r1, [pc, #44]	; 609ae4 <_ZN14ScriptCommands19ObjectSpawnFromList6createEP6Script+0x34>
  609ab4:	e3012233 	movw	r2, #4659	; 0x1233
  609ab8:	e92d4070 	push	{r4, r5, r6, lr}
  609abc:	e3a03001 	mov	r3, #1	; 0x1
  609ac0:	e1a04000 	mov	r4, r0
  609ac4:	e08f1001 	add	r1, pc, r1
  609ac8:	e3a00024 	mov	r0, #36	; 0x24
  609acc:	ebf609f6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  609ad0:	e1a01004 	mov	r1, r4
  609ad4:	e1a05000 	mov	r5, r0
  609ad8:	eb000041 	bl	609be4 <_ZN14ScriptCommands19ObjectSpawnFromListC1EP6Script>
  609adc:	e1a00005 	mov	r0, r5
  609ae0:	e8bd8070 	pop	{r4, r5, r6, pc}
  609ae4:	00749920 	.word	0x00749920
