/* _ZN14ScriptCommands11ActorReload6createEP6Script
 * ScriptCommands::ActorReload::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23027
 * Address: 0x006007c0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23027
 * Status: analysis listing
 */

006007c0 <_ZN14ScriptCommands11ActorReload6createEP6Script>:
  6007c0:	e59f102c 	ldr	r1, [pc, #44]	; 6007f4 <_ZN14ScriptCommands11ActorReload6createEP6Script+0x34>
  6007c4:	e3002772 	movw	r2, #1906	; 0x772
  6007c8:	e92d4070 	push	{r4, r5, r6, lr}
  6007cc:	e3a03001 	mov	r3, #1	; 0x1
  6007d0:	e1a04000 	mov	r4, r0
  6007d4:	e08f1001 	add	r1, pc, r1
  6007d8:	e3a00014 	mov	r0, #20	; 0x14
  6007dc:	ebf62eb2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6007e0:	e1a01004 	mov	r1, r4
  6007e4:	e1a05000 	mov	r5, r0
  6007e8:	eb00001b 	bl	60085c <_ZN14ScriptCommands11ActorReloadC1EP6Script>
  6007ec:	e1a00005 	mov	r0, r5
  6007f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  6007f4:	00752c10 	.word	0x00752c10
