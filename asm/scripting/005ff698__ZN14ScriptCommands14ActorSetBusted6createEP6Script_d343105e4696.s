/* _ZN14ScriptCommands14ActorSetBusted6createEP6Script
 * ScriptCommands::ActorSetBusted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14440
 * Address: 0x005ff698  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14440
 * Status: analysis listing
 */

005ff698 <_ZN14ScriptCommands14ActorSetBusted6createEP6Script>:
  5ff698:	e59f102c 	ldr	r1, [pc, #44]	; 5ff6cc <_ZN14ScriptCommands14ActorSetBusted6createEP6Script+0x34>
  5ff69c:	e3002662 	movw	r2, #1634	; 0x662
  5ff6a0:	e92d4070 	push	{r4, r5, r6, lr}
  5ff6a4:	e3a03001 	mov	r3, #1	; 0x1
  5ff6a8:	e1a04000 	mov	r4, r0
  5ff6ac:	e08f1001 	add	r1, pc, r1
  5ff6b0:	e3a00018 	mov	r0, #24	; 0x18
  5ff6b4:	ebf632fc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ff6b8:	e1a01004 	mov	r1, r4
  5ff6bc:	e1a05000 	mov	r5, r0
  5ff6c0:	eb00001c 	bl	5ff738 <_ZN14ScriptCommands14ActorSetBustedC1EP6Script>
  5ff6c4:	e1a00005 	mov	r0, r5
  5ff6c8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff6cc:	00753d38 	.word	0x00753d38
