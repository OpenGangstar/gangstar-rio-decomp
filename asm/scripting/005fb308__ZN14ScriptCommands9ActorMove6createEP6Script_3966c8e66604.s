/* _ZN14ScriptCommands9ActorMove6createEP6Script
 * ScriptCommands::ActorMove::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12140
 * Address: 0x005fb308  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12140
 * Status: analysis listing
 */

005fb308 <_ZN14ScriptCommands9ActorMove6createEP6Script>:
  5fb308:	e59f102c 	ldr	r1, [pc, #44]	; 5fb33c <_ZN14ScriptCommands9ActorMove6createEP6Script+0x34>
  5fb30c:	e3a02f75 	mov	r2, #468	; 0x1d4
  5fb310:	e92d4070 	push	{r4, r5, r6, lr}
  5fb314:	e3a03001 	mov	r3, #1	; 0x1
  5fb318:	e1a04000 	mov	r4, r0
  5fb31c:	e08f1001 	add	r1, pc, r1
  5fb320:	e3a00014 	mov	r0, #20	; 0x14
  5fb324:	ebf643e0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fb328:	e1a01004 	mov	r1, r4
  5fb32c:	e1a05000 	mov	r5, r0
  5fb330:	eb00001b 	bl	5fb3a4 <_ZN14ScriptCommands9ActorMoveC1EP6Script>
  5fb334:	e1a00005 	mov	r0, r5
  5fb338:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fb33c:	007580c8 	.word	0x007580c8
