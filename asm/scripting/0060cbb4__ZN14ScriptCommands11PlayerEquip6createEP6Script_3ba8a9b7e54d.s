/* _ZN14ScriptCommands11PlayerEquip6createEP6Script
 * ScriptCommands::PlayerEquip::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2876
 * Address: 0x0060cbb4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2876
 * Status: analysis listing
 */

0060cbb4 <_ZN14ScriptCommands11PlayerEquip6createEP6Script>:
  60cbb4:	e59f102c 	ldr	r1, [pc, #44]	; 60cbe8 <_ZN14ScriptCommands11PlayerEquip6createEP6Script+0x34>
  60cbb8:	e3012570 	movw	r2, #5488	; 0x1570
  60cbbc:	e92d4070 	push	{r4, r5, r6, lr}
  60cbc0:	e3a03001 	mov	r3, #1	; 0x1
  60cbc4:	e1a04000 	mov	r4, r0
  60cbc8:	e08f1001 	add	r1, pc, r1
  60cbcc:	e3a00014 	mov	r0, #20	; 0x14
  60cbd0:	ebf5fdb5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60cbd4:	e1a01004 	mov	r1, r4
  60cbd8:	e1a05000 	mov	r5, r0
  60cbdc:	eb000017 	bl	60cc40 <_ZN14ScriptCommands11PlayerEquipC1EP6Script>
  60cbe0:	e1a00005 	mov	r0, r5
  60cbe4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60cbe8:	0074681c 	.word	0x0074681c
