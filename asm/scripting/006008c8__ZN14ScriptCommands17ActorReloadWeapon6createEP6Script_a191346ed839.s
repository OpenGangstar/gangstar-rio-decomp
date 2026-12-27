/* _ZN14ScriptCommands17ActorReloadWeapon6createEP6Script
 * ScriptCommands::ActorReloadWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 680
 * Address: 0x006008c8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 680
 * Status: analysis listing
 */

006008c8 <_ZN14ScriptCommands17ActorReloadWeapon6createEP6Script>:
  6008c8:	e59f102c 	ldr	r1, [pc, #44]	; 6008fc <_ZN14ScriptCommands17ActorReloadWeapon6createEP6Script+0x34>
  6008cc:	e3002781 	movw	r2, #1921	; 0x781
  6008d0:	e92d4070 	push	{r4, r5, r6, lr}
  6008d4:	e3a03001 	mov	r3, #1	; 0x1
  6008d8:	e1a04000 	mov	r4, r0
  6008dc:	e08f1001 	add	r1, pc, r1
  6008e0:	e3a00014 	mov	r0, #20	; 0x14
  6008e4:	ebf62e70 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6008e8:	e1a01004 	mov	r1, r4
  6008ec:	e1a05000 	mov	r5, r0
  6008f0:	eb00001b 	bl	600964 <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script>
  6008f4:	e1a00005 	mov	r0, r5
  6008f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6008fc:	00752b08 	.word	0x00752b08
