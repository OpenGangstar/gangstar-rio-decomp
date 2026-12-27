/* _ZN14ScriptCommands10ScriptLock6createEP6Script
 * ScriptCommands::ScriptLock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6650
 * Address: 0x0060dca8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6650
 * Status: analysis listing
 */

0060dca8 <_ZN14ScriptCommands10ScriptLock6createEP6Script>:
  60dca8:	e59f102c 	ldr	r1, [pc, #44]	; 60dcdc <_ZN14ScriptCommands10ScriptLock6createEP6Script+0x34>
  60dcac:	e3012687 	movw	r2, #5767	; 0x1687
  60dcb0:	e92d4070 	push	{r4, r5, r6, lr}
  60dcb4:	e3a03001 	mov	r3, #1	; 0x1
  60dcb8:	e1a04000 	mov	r4, r0
  60dcbc:	e08f1001 	add	r1, pc, r1
  60dcc0:	e3a00014 	mov	r0, #20	; 0x14
  60dcc4:	ebf5f978 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60dcc8:	e1a01004 	mov	r1, r4
  60dccc:	e1a05000 	mov	r5, r0
  60dcd0:	eb000017 	bl	60dd34 <_ZN14ScriptCommands10ScriptLockC1EP6Script>
  60dcd4:	e1a00005 	mov	r0, r5
  60dcd8:	e8bd8070 	pop	{r4, r5, r6, pc}
  60dcdc:	00745728 	.word	0x00745728
