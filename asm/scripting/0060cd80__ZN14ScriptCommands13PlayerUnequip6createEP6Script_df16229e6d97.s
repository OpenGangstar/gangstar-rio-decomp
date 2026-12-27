/* _ZN14ScriptCommands13PlayerUnequip6createEP6Script
 * ScriptCommands::PlayerUnequip::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32201
 * Address: 0x0060cd80  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32201
 * Status: analysis listing
 */

0060cd80 <_ZN14ScriptCommands13PlayerUnequip6createEP6Script>:
  60cd80:	e59f102c 	ldr	r1, [pc, #44]	; 60cdb4 <_ZN14ScriptCommands13PlayerUnequip6createEP6Script+0x34>
  60cd84:	e301258b 	movw	r2, #5515	; 0x158b
  60cd88:	e92d4070 	push	{r4, r5, r6, lr}
  60cd8c:	e3a03001 	mov	r3, #1	; 0x1
  60cd90:	e1a04000 	mov	r4, r0
  60cd94:	e08f1001 	add	r1, pc, r1
  60cd98:	e3a00014 	mov	r0, #20	; 0x14
  60cd9c:	ebf5fd42 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60cda0:	e1a01004 	mov	r1, r4
  60cda4:	e1a05000 	mov	r5, r0
  60cda8:	eb000017 	bl	60ce0c <_ZN14ScriptCommands13PlayerUnequipC1EP6Script>
  60cdac:	e1a00005 	mov	r0, r5
  60cdb0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60cdb4:	00746650 	.word	0x00746650
