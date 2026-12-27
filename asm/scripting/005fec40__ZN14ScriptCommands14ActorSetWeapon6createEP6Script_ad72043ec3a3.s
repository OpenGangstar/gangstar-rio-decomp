/* _ZN14ScriptCommands14ActorSetWeapon6createEP6Script
 * ScriptCommands::ActorSetWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25317
 * Address: 0x005fec40  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25317
 * Status: analysis listing
 */

005fec40 <_ZN14ScriptCommands14ActorSetWeapon6createEP6Script>:
  5fec40:	e59f102c 	ldr	r1, [pc, #44]	; 5fec74 <_ZN14ScriptCommands14ActorSetWeapon6createEP6Script+0x34>
  5fec44:	e3002599 	movw	r2, #1433	; 0x599
  5fec48:	e92d4070 	push	{r4, r5, r6, lr}
  5fec4c:	e3a03001 	mov	r3, #1	; 0x1
  5fec50:	e1a04000 	mov	r4, r0
  5fec54:	e08f1001 	add	r1, pc, r1
  5fec58:	e3a00020 	mov	r0, #32	; 0x20
  5fec5c:	ebf63592 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fec60:	e1a01004 	mov	r1, r4
  5fec64:	e1a05000 	mov	r5, r0
  5fec68:	eb00001d 	bl	5fece4 <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script>
  5fec6c:	e1a00005 	mov	r0, r5
  5fec70:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fec74:	00754790 	.word	0x00754790
