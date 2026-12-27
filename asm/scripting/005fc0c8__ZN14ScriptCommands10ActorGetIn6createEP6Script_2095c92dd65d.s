/* _ZN14ScriptCommands10ActorGetIn6createEP6Script
 * ScriptCommands::ActorGetIn::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12070
 * Address: 0x005fc0c8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12070
 * Status: analysis listing
 */

005fc0c8 <_ZN14ScriptCommands10ActorGetIn6createEP6Script>:
  5fc0c8:	e59f102c 	ldr	r1, [pc, #44]	; 5fc0fc <_ZN14ScriptCommands10ActorGetIn6createEP6Script+0x34>
  5fc0cc:	e3a02d0b 	mov	r2, #704	; 0x2c0
  5fc0d0:	e92d4070 	push	{r4, r5, r6, lr}
  5fc0d4:	e3a03001 	mov	r3, #1	; 0x1
  5fc0d8:	e1a04000 	mov	r4, r0
  5fc0dc:	e08f1001 	add	r1, pc, r1
  5fc0e0:	e3a00024 	mov	r0, #36	; 0x24
  5fc0e4:	ebf64070 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fc0e8:	e1a01004 	mov	r1, r4
  5fc0ec:	e1a05000 	mov	r5, r0
  5fc0f0:	eb00001f 	bl	5fc174 <_ZN14ScriptCommands10ActorGetInC1EP6Script>
  5fc0f4:	e1a00005 	mov	r0, r5
  5fc0f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fc0fc:	00757308 	.word	0x00757308
