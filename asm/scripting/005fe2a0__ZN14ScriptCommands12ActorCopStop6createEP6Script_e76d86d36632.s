/* _ZN14ScriptCommands12ActorCopStop6createEP6Script
 * ScriptCommands::ActorCopStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30301
 * Address: 0x005fe2a0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30301
 * Status: analysis listing
 */

005fe2a0 <_ZN14ScriptCommands12ActorCopStop6createEP6Script>:
  5fe2a0:	e59f102c 	ldr	r1, [pc, #44]	; 5fe2d4 <_ZN14ScriptCommands12ActorCopStop6createEP6Script+0x34>
  5fe2a4:	e3002507 	movw	r2, #1287	; 0x507
  5fe2a8:	e92d4070 	push	{r4, r5, r6, lr}
  5fe2ac:	e3a03001 	mov	r3, #1	; 0x1
  5fe2b0:	e1a04000 	mov	r4, r0
  5fe2b4:	e08f1001 	add	r1, pc, r1
  5fe2b8:	e3a00014 	mov	r0, #20	; 0x14
  5fe2bc:	ebf637fa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fe2c0:	e1a01004 	mov	r1, r4
  5fe2c4:	e1a05000 	mov	r5, r0
  5fe2c8:	eb00001b 	bl	5fe33c <_ZN14ScriptCommands12ActorCopStopC1EP6Script>
  5fe2cc:	e1a00005 	mov	r0, r5
  5fe2d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fe2d4:	00755130 	.word	0x00755130
