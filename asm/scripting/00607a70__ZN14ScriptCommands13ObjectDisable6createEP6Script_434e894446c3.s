/* _ZN14ScriptCommands13ObjectDisable6createEP6Script
 * ScriptCommands::ObjectDisable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10767
 * Address: 0x00607a70  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10767
 * Status: analysis listing
 */

00607a70 <_ZN14ScriptCommands13ObjectDisable6createEP6Script>:
  607a70:	e59f102c 	ldr	r1, [pc, #44]	; 607aa4 <_ZN14ScriptCommands13ObjectDisable6createEP6Script+0x34>
  607a74:	e3012025 	movw	r2, #4133	; 0x1025
  607a78:	e92d4070 	push	{r4, r5, r6, lr}
  607a7c:	e3a03001 	mov	r3, #1	; 0x1
  607a80:	e1a04000 	mov	r4, r0
  607a84:	e08f1001 	add	r1, pc, r1
  607a88:	e3a00018 	mov	r0, #24	; 0x18
  607a8c:	ebf61206 	bl	38c2ac <_Z11CustomAllocjPKcii>
  607a90:	e1a01004 	mov	r1, r4
  607a94:	e1a05000 	mov	r5, r0
  607a98:	eb00001b 	bl	607b0c <_ZN14ScriptCommands13ObjectDisableC1EP6Script>
  607a9c:	e1a00005 	mov	r0, r5
  607aa0:	e8bd8070 	pop	{r4, r5, r6, pc}
  607aa4:	0074b960 	.word	0x0074b960
