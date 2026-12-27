/* _ZN14ScriptCommands12ObjectEnable6createEP6Script
 * ScriptCommands::ObjectEnable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5721
 * Address: 0x00607c20  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5721
 * Status: analysis listing
 */

00607c20 <_ZN14ScriptCommands12ObjectEnable6createEP6Script>:
  607c20:	e59f102c 	ldr	r1, [pc, #44]	; 607c54 <_ZN14ScriptCommands12ObjectEnable6createEP6Script+0x34>
  607c24:	e3012053 	movw	r2, #4179	; 0x1053
  607c28:	e92d4070 	push	{r4, r5, r6, lr}
  607c2c:	e3a03001 	mov	r3, #1	; 0x1
  607c30:	e1a04000 	mov	r4, r0
  607c34:	e08f1001 	add	r1, pc, r1
  607c38:	e3a00020 	mov	r0, #32	; 0x20
  607c3c:	ebf6119a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  607c40:	e1a01004 	mov	r1, r4
  607c44:	e1a05000 	mov	r5, r0
  607c48:	eb00001f 	bl	607ccc <_ZN14ScriptCommands12ObjectEnableC1EP6Script>
  607c4c:	e1a00005 	mov	r0, r5
  607c50:	e8bd8070 	pop	{r4, r5, r6, pc}
  607c54:	0074b7b0 	.word	0x0074b7b0
