/* _ZN14ScriptCommands13ActorSetAnim26createEP6Script
 * ScriptCommands::ActorSetAnim2::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35458
 * Address: 0x005fe8e4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35458
 * Status: analysis listing
 */

005fe8e4 <_ZN14ScriptCommands13ActorSetAnim26createEP6Script>:
  5fe8e4:	e59f102c 	ldr	r1, [pc, #44]	; 5fe918 <_ZN14ScriptCommands13ActorSetAnim26createEP6Script+0x34>
  5fe8e8:	e3a02e57 	mov	r2, #1392	; 0x570
  5fe8ec:	e92d4070 	push	{r4, r5, r6, lr}
  5fe8f0:	e3a03001 	mov	r3, #1	; 0x1
  5fe8f4:	e1a04000 	mov	r4, r0
  5fe8f8:	e08f1001 	add	r1, pc, r1
  5fe8fc:	e3a0001c 	mov	r0, #28	; 0x1c
  5fe900:	ebf63669 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fe904:	e1a01004 	mov	r1, r4
  5fe908:	e1a05000 	mov	r5, r0
  5fe90c:	eb00001d 	bl	5fe988 <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script>
  5fe910:	e1a00005 	mov	r0, r5
  5fe914:	e8bd8070 	pop	{r4, r5, r6, pc}
  5fe918:	00754aec 	.word	0x00754aec
