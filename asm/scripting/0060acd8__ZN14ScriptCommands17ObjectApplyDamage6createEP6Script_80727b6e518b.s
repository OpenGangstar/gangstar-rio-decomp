/* _ZN14ScriptCommands17ObjectApplyDamage6createEP6Script
 * ScriptCommands::ObjectApplyDamage::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32924
 * Address: 0x0060acd8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32924
 * Status: analysis listing
 */

0060acd8 <_ZN14ScriptCommands17ObjectApplyDamage6createEP6Script>:
  60acd8:	e59f102c 	ldr	r1, [pc, #44]	; 60ad0c <_ZN14ScriptCommands17ObjectApplyDamage6createEP6Script+0x34>
  60acdc:	e301234a 	movw	r2, #4938	; 0x134a
  60ace0:	e92d4070 	push	{r4, r5, r6, lr}
  60ace4:	e3a03001 	mov	r3, #1	; 0x1
  60ace8:	e1a04000 	mov	r4, r0
  60acec:	e08f1001 	add	r1, pc, r1
  60acf0:	e3a0001c 	mov	r0, #28	; 0x1c
  60acf4:	ebf6056c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60acf8:	e1a01004 	mov	r1, r4
  60acfc:	e1a05000 	mov	r5, r0
  60ad00:	eb00001d 	bl	60ad7c <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script>
  60ad04:	e1a00005 	mov	r0, r5
  60ad08:	e8bd8070 	pop	{r4, r5, r6, pc}
  60ad0c:	007486f8 	.word	0x007486f8
