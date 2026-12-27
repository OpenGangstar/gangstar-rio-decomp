/* _ZN14ScriptCommands16ActorLowerWeapon6createEP6Script
 * ScriptCommands::ActorLowerWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21250
 * Address: 0x00600188  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21250
 * Status: analysis listing
 */

00600188 <_ZN14ScriptCommands16ActorLowerWeapon6createEP6Script>:
  600188:	e59f102c 	ldr	r1, [pc, #44]	; 6001bc <_ZN14ScriptCommands16ActorLowerWeapon6createEP6Script+0x34>
  60018c:	e3a02e71 	mov	r2, #1808	; 0x710
  600190:	e92d4070 	push	{r4, r5, r6, lr}
  600194:	e3a03001 	mov	r3, #1	; 0x1
  600198:	e1a04000 	mov	r4, r0
  60019c:	e08f1001 	add	r1, pc, r1
  6001a0:	e3a00014 	mov	r0, #20	; 0x14
  6001a4:	ebf63040 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6001a8:	e1a01004 	mov	r1, r4
  6001ac:	e1a05000 	mov	r5, r0
  6001b0:	eb00001b 	bl	600224 <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script>
  6001b4:	e1a00005 	mov	r0, r5
  6001b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6001bc:	00753248 	.word	0x00753248
