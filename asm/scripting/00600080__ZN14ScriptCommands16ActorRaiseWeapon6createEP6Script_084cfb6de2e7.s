/* _ZN14ScriptCommands16ActorRaiseWeapon6createEP6Script
 * ScriptCommands::ActorRaiseWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33124
 * Address: 0x00600080  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33124
 * Status: analysis listing
 */

00600080 <_ZN14ScriptCommands16ActorRaiseWeapon6createEP6Script>:
  600080:	e59f102c 	ldr	r1, [pc, #44]	; 6000b4 <_ZN14ScriptCommands16ActorRaiseWeapon6createEP6Script+0x34>
  600084:	e3002701 	movw	r2, #1793	; 0x701
  600088:	e92d4070 	push	{r4, r5, r6, lr}
  60008c:	e3a03001 	mov	r3, #1	; 0x1
  600090:	e1a04000 	mov	r4, r0
  600094:	e08f1001 	add	r1, pc, r1
  600098:	e3a00014 	mov	r0, #20	; 0x14
  60009c:	ebf63082 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6000a0:	e1a01004 	mov	r1, r4
  6000a4:	e1a05000 	mov	r5, r0
  6000a8:	eb00001b 	bl	60011c <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script>
  6000ac:	e1a00005 	mov	r0, r5
  6000b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6000b4:	00753350 	.word	0x00753350
