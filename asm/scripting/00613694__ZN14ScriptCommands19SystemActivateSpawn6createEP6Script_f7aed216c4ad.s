/* _ZN14ScriptCommands19SystemActivateSpawn6createEP6Script
 * ScriptCommands::SystemActivateSpawn::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4610
 * Address: 0x00613694  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4610
 * Status: analysis listing
 */

00613694 <_ZN14ScriptCommands19SystemActivateSpawn6createEP6Script>:
  613694:	e59f102c 	ldr	r1, [pc, #44]	; 6136c8 <_ZN14ScriptCommands19SystemActivateSpawn6createEP6Script+0x34>
  613698:	e3012db2 	movw	r2, #7602	; 0x1db2
  61369c:	e92d4070 	push	{r4, r5, r6, lr}
  6136a0:	e3a03001 	mov	r3, #1	; 0x1
  6136a4:	e1a04000 	mov	r4, r0
  6136a8:	e08f1001 	add	r1, pc, r1
  6136ac:	e3a00014 	mov	r0, #20	; 0x14
  6136b0:	ebf5e2fd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6136b4:	e1a01004 	mov	r1, r4
  6136b8:	e1a05000 	mov	r5, r0
  6136bc:	eb000017 	bl	613720 <_ZN14ScriptCommands19SystemActivateSpawnC1EP6Script>
  6136c0:	e1a00005 	mov	r0, r5
  6136c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6136c8:	0073fd3c 	.word	0x0073fd3c
