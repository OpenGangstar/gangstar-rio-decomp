/* _ZN14ScriptCommands16ActorEquipWeapon6createEP6Script
 * ScriptCommands::ActorEquipWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27376
 * Address: 0x00600ab0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27376
 * Status: analysis listing
 */

00600ab0 <_ZN14ScriptCommands16ActorEquipWeapon6createEP6Script>:
  600ab0:	e59f102c 	ldr	r1, [pc, #44]	; 600ae4 <_ZN14ScriptCommands16ActorEquipWeapon6createEP6Script+0x34>
  600ab4:	e300279b 	movw	r2, #1947	; 0x79b
  600ab8:	e92d4070 	push	{r4, r5, r6, lr}
  600abc:	e3a03001 	mov	r3, #1	; 0x1
  600ac0:	e1a04000 	mov	r4, r0
  600ac4:	e08f1001 	add	r1, pc, r1
  600ac8:	e3a00014 	mov	r0, #20	; 0x14
  600acc:	ebf62df6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  600ad0:	e1a01004 	mov	r1, r4
  600ad4:	e1a05000 	mov	r5, r0
  600ad8:	eb00001b 	bl	600b4c <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script>
  600adc:	e1a00005 	mov	r0, r5
  600ae0:	e8bd8070 	pop	{r4, r5, r6, pc}
  600ae4:	00752920 	.word	0x00752920
