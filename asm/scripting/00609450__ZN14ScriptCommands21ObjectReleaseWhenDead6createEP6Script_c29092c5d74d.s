/* _ZN14ScriptCommands21ObjectReleaseWhenDead6createEP6Script
 * ScriptCommands::ObjectReleaseWhenDead::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13803
 * Address: 0x00609450  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13803
 * Status: analysis listing
 */

00609450 <_ZN14ScriptCommands21ObjectReleaseWhenDead6createEP6Script>:
  609450:	e59f102c 	ldr	r1, [pc, #44]	; 609484 <_ZN14ScriptCommands21ObjectReleaseWhenDead6createEP6Script+0x34>
  609454:	e30121c8 	movw	r2, #4552	; 0x11c8
  609458:	e92d4070 	push	{r4, r5, r6, lr}
  60945c:	e3a03001 	mov	r3, #1	; 0x1
  609460:	e1a04000 	mov	r4, r0
  609464:	e08f1001 	add	r1, pc, r1
  609468:	e3a00014 	mov	r0, #20	; 0x14
  60946c:	ebf60b8e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  609470:	e1a01004 	mov	r1, r4
  609474:	e1a05000 	mov	r5, r0
  609478:	eb00001b 	bl	6094ec <_ZN14ScriptCommands21ObjectReleaseWhenDeadC1EP6Script>
  60947c:	e1a00005 	mov	r0, r5
  609480:	e8bd8070 	pop	{r4, r5, r6, pc}
  609484:	00749f80 	.word	0x00749f80
