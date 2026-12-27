/* _ZN14ScriptCommands11ObjectAlias6createEP6Script
 * ScriptCommands::ObjectAlias::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30600
 * Address: 0x006076b8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30600
 * Status: analysis listing
 */

006076b8 <_ZN14ScriptCommands11ObjectAlias6createEP6Script>:
  6076b8:	e59f102c 	ldr	r1, [pc, #44]	; 6076ec <_ZN14ScriptCommands11ObjectAlias6createEP6Script+0x34>
  6076bc:	e3002feb 	movw	r2, #4075	; 0xfeb
  6076c0:	e92d4070 	push	{r4, r5, r6, lr}
  6076c4:	e3a03001 	mov	r3, #1	; 0x1
  6076c8:	e1a04000 	mov	r4, r0
  6076cc:	e08f1001 	add	r1, pc, r1
  6076d0:	e3a00018 	mov	r0, #24	; 0x18
  6076d4:	ebf612f4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6076d8:	e1a01004 	mov	r1, r4
  6076dc:	e1a05000 	mov	r5, r0
  6076e0:	eb00001c 	bl	607758 <_ZN14ScriptCommands11ObjectAliasC1EP6Script>
  6076e4:	e1a00005 	mov	r0, r5
  6076e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6076ec:	0074bd18 	.word	0x0074bd18
