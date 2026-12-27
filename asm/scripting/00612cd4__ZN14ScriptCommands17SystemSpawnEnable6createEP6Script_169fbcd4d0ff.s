/* _ZN14ScriptCommands17SystemSpawnEnable6createEP6Script
 * ScriptCommands::SystemSpawnEnable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5490
 * Address: 0x00612cd4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5490
 * Status: analysis listing
 */

00612cd4 <_ZN14ScriptCommands17SystemSpawnEnable6createEP6Script>:
  612cd4:	e59f102c 	ldr	r1, [pc, #44]	; 612d08 <_ZN14ScriptCommands17SystemSpawnEnable6createEP6Script+0x34>
  612cd8:	e3012ca5 	movw	r2, #7333	; 0x1ca5
  612cdc:	e92d4070 	push	{r4, r5, r6, lr}
  612ce0:	e3a03001 	mov	r3, #1	; 0x1
  612ce4:	e1a04000 	mov	r4, r0
  612ce8:	e08f1001 	add	r1, pc, r1
  612cec:	e3a00014 	mov	r0, #20	; 0x14
  612cf0:	ebf5e56d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612cf4:	e1a01004 	mov	r1, r4
  612cf8:	e1a05000 	mov	r5, r0
  612cfc:	eb000017 	bl	612d60 <_ZN14ScriptCommands17SystemSpawnEnableC1EP6Script>
  612d00:	e1a00005 	mov	r0, r5
  612d04:	e8bd8070 	pop	{r4, r5, r6, pc}
  612d08:	007406fc 	.word	0x007406fc
