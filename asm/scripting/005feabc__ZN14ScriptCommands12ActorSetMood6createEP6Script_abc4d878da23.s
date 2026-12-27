/* _ZN14ScriptCommands12ActorSetMood6createEP6Script
 * ScriptCommands::ActorSetMood::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12251
 * Address: 0x005feabc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12251
 * Status: analysis listing
 */

005feabc <_ZN14ScriptCommands12ActorSetMood6createEP6Script>:
  5feabc:	e59f102c 	ldr	r1, [pc, #44]	; 5feaf0 <_ZN14ScriptCommands12ActorSetMood6createEP6Script+0x34>
  5feac0:	e300258a 	movw	r2, #1418	; 0x58a
  5feac4:	e92d4070 	push	{r4, r5, r6, lr}
  5feac8:	e3a03001 	mov	r3, #1	; 0x1
  5feacc:	e1a04000 	mov	r4, r0
  5fead0:	e08f1001 	add	r1, pc, r1
  5fead4:	e3a00018 	mov	r0, #24	; 0x18
  5fead8:	ebf635f3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5feadc:	e1a01004 	mov	r1, r4
  5feae0:	e1a05000 	mov	r5, r0
  5feae4:	eb00001c 	bl	5feb5c <_ZN14ScriptCommands12ActorSetMoodC1EP6Script>
  5feae8:	e1a00005 	mov	r0, r5
  5feaec:	e8bd8070 	pop	{r4, r5, r6, pc}
  5feaf0:	00754914 	.word	0x00754914
