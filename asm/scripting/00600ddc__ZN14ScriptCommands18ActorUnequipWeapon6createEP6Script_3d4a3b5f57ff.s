/* _ZN14ScriptCommands18ActorUnequipWeapon6createEP6Script
 * ScriptCommands::ActorUnequipWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18299
 * Address: 0x00600ddc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18299
 * Status: analysis listing
 */

00600ddc <_ZN14ScriptCommands18ActorUnequipWeapon6createEP6Script>:
  600ddc:	e59f102c 	ldr	r1, [pc, #44]	; 600e10 <_ZN14ScriptCommands18ActorUnequipWeapon6createEP6Script+0x34>
  600de0:	e30027d9 	movw	r2, #2009	; 0x7d9
  600de4:	e92d4070 	push	{r4, r5, r6, lr}
  600de8:	e3a03001 	mov	r3, #1	; 0x1
  600dec:	e1a04000 	mov	r4, r0
  600df0:	e08f1001 	add	r1, pc, r1
  600df4:	e3a00014 	mov	r0, #20	; 0x14
  600df8:	ebf62d2b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  600dfc:	e1a01004 	mov	r1, r4
  600e00:	e1a05000 	mov	r5, r0
  600e04:	eb00001b 	bl	600e78 <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script>
  600e08:	e1a00005 	mov	r0, r5
  600e0c:	e8bd8070 	pop	{r4, r5, r6, pc}
  600e10:	007525f4 	.word	0x007525f4
