/* _ZN14ScriptCommands9ActorFlee6createEP6Script
 * ScriptCommands::ActorFlee::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21924
 * Address: 0x005fd3a8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21924
 * Status: analysis listing
 */

005fd3a8 <_ZN14ScriptCommands9ActorFlee6createEP6Script>:
  5fd3a8:	e59f102c 	ldr	r1, [pc, #44]	; 5fd3dc <_ZN14ScriptCommands9ActorFlee6createEP6Script+0x34>
  5fd3ac:	e3002449 	movw	r2, #1097	; 0x449
  5fd3b0:	e92d4070 	push	{r4, r5, r6, lr}
  5fd3b4:	e3a03001 	mov	r3, #1	; 0x1
  5fd3b8:	e1a04000 	mov	r4, r0
  5fd3bc:	e08f1001 	add	r1, pc, r1
  5fd3c0:	e3a00018 	mov	r0, #24	; 0x18
  5fd3c4:	ebf63bb8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fd3c8:	e1a01004 	mov	r1, r4
  5fd3cc:	e1a05000 	mov	r5, r0
  5fd3d0:	eb00001c 	bl	5fd448 <_ZN14ScriptCommands9ActorFleeC1EP6Script>
  5fd3d4:	e1a00005 	mov	r0, r5
  5fd3d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fd3dc:	00756028 	.word	0x00756028
