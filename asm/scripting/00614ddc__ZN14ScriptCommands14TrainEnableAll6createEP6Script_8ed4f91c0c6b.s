/* _ZN14ScriptCommands14TrainEnableAll6createEP6Script
 * ScriptCommands::TrainEnableAll::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30763
 * Address: 0x00614ddc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30763
 * Status: analysis listing
 */

00614ddc <_ZN14ScriptCommands14TrainEnableAll6createEP6Script>:
  614ddc:	e59f102c 	ldr	r1, [pc, #44]	; 614e10 <_ZN14ScriptCommands14TrainEnableAll6createEP6Script+0x34>
  614de0:	e3012f73 	movw	r2, #8051	; 0x1f73
  614de4:	e92d4070 	push	{r4, r5, r6, lr}
  614de8:	e3a03001 	mov	r3, #1	; 0x1
  614dec:	e1a04000 	mov	r4, r0
  614df0:	e08f1001 	add	r1, pc, r1
  614df4:	e3a00010 	mov	r0, #16	; 0x10
  614df8:	ebf5dd2b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  614dfc:	e1a01004 	mov	r1, r4
  614e00:	e1a05000 	mov	r5, r0
  614e04:	eb000014 	bl	614e5c <_ZN14ScriptCommands14TrainEnableAllC1EP6Script>
  614e08:	e1a00005 	mov	r0, r5
  614e0c:	e8bd8070 	pop	{r4, r5, r6, pc}
  614e10:	0073e5f4 	.word	0x0073e5f4
