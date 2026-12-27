/* _ZN14ScriptCommands23ObjectDisableCollisions6createEP6Script
 * ScriptCommands::ObjectDisableCollisions::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20660
 * Address: 0x0060abac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20660
 * Status: analysis listing
 */

0060abac <_ZN14ScriptCommands23ObjectDisableCollisions6createEP6Script>:
  60abac:	e59f102c 	ldr	r1, [pc, #44]	; 60abe0 <_ZN14ScriptCommands23ObjectDisableCollisions6createEP6Script+0x34>
  60abb0:	e3012337 	movw	r2, #4919	; 0x1337
  60abb4:	e92d4070 	push	{r4, r5, r6, lr}
  60abb8:	e3a03001 	mov	r3, #1	; 0x1
  60abbc:	e1a04000 	mov	r4, r0
  60abc0:	e08f1001 	add	r1, pc, r1
  60abc4:	e3a00014 	mov	r0, #20	; 0x14
  60abc8:	ebf605b7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60abcc:	e1a01004 	mov	r1, r4
  60abd0:	e1a05000 	mov	r5, r0
  60abd4:	eb00001b 	bl	60ac48 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script>
  60abd8:	e1a00005 	mov	r0, r5
  60abdc:	e8bd8070 	pop	{r4, r5, r6, pc}
  60abe0:	00748824 	.word	0x00748824
