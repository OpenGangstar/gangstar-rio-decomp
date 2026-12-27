/* _ZN14ScriptCommands21ActorEquipMeleeWeapon6createEP6Script
 * ScriptCommands::ActorEquipMeleeWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2953
 * Address: 0x00600c08  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2953
 * Status: analysis listing
 */

00600c08 <_ZN14ScriptCommands21ActorEquipMeleeWeapon6createEP6Script>:
  600c08:	e59f102c 	ldr	r1, [pc, #44]	; 600c3c <_ZN14ScriptCommands21ActorEquipMeleeWeapon6createEP6Script+0x34>
  600c0c:	e30027b2 	movw	r2, #1970	; 0x7b2
  600c10:	e92d4070 	push	{r4, r5, r6, lr}
  600c14:	e3a03001 	mov	r3, #1	; 0x1
  600c18:	e1a04000 	mov	r4, r0
  600c1c:	e08f1001 	add	r1, pc, r1
  600c20:	e3a00014 	mov	r0, #20	; 0x14
  600c24:	ebf62da0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  600c28:	e1a01004 	mov	r1, r4
  600c2c:	e1a05000 	mov	r5, r0
  600c30:	eb00001b 	bl	600ca4 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script>
  600c34:	e1a00005 	mov	r0, r5
  600c38:	e8bd8070 	pop	{r4, r5, r6, pc}
  600c3c:	007527c8 	.word	0x007527c8
