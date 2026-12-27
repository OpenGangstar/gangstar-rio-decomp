/* _ZN14ScriptCommands32ObjectPlaySFXWithWeaponCondition6createEP6Script
 * ScriptCommands::ObjectPlaySFXWithWeaponCondition::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21866
 * Address: 0x0060b380  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21866
 * Status: analysis listing
 */

0060b380 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponCondition6createEP6Script>:
  60b380:	e59f102c 	ldr	r1, [pc, #44]	; 60b3b4 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponCondition6createEP6Script+0x34>
  60b384:	e30123b6 	movw	r2, #5046	; 0x13b6
  60b388:	e92d4070 	push	{r4, r5, r6, lr}
  60b38c:	e3a03001 	mov	r3, #1	; 0x1
  60b390:	e1a04000 	mov	r4, r0
  60b394:	e08f1001 	add	r1, pc, r1
  60b398:	e3a00024 	mov	r0, #36	; 0x24
  60b39c:	ebf603c2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60b3a0:	e1a01004 	mov	r1, r4
  60b3a4:	e1a05000 	mov	r5, r0
  60b3a8:	eb00001f 	bl	60b42c <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC1EP6Script>
  60b3ac:	e1a00005 	mov	r0, r5
  60b3b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b3b4:	00748050 	.word	0x00748050
