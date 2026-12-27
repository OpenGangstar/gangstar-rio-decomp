/* _ZN14ScriptCommands11ActorGetOut6createEP6Script
 * ScriptCommands::ActorGetOut::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3013
 * Address: 0x005fc360  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3013
 * Status: analysis listing
 */

005fc360 <_ZN14ScriptCommands11ActorGetOut6createEP6Script>:
  5fc360:	e59f102c 	ldr	r1, [pc, #44]	; 5fc394 <_ZN14ScriptCommands11ActorGetOut6createEP6Script+0x34>
  5fc364:	e30022ed 	movw	r2, #749	; 0x2ed
  5fc368:	e92d4070 	push	{r4, r5, r6, lr}
  5fc36c:	e3a03001 	mov	r3, #1	; 0x1
  5fc370:	e1a04000 	mov	r4, r0
  5fc374:	e08f1001 	add	r1, pc, r1
  5fc378:	e3a0001c 	mov	r0, #28	; 0x1c
  5fc37c:	ebf63fca 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fc380:	e1a01004 	mov	r1, r4
  5fc384:	e1a05000 	mov	r5, r0
  5fc388:	eb00001d 	bl	5fc404 <_ZN14ScriptCommands11ActorGetOutC1EP6Script>
  5fc38c:	e1a00005 	mov	r0, r5
  5fc390:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fc394:	00757070 	.word	0x00757070
