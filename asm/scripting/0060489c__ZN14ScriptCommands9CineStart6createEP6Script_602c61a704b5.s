/* _ZN14ScriptCommands9CineStart6createEP6Script
 * ScriptCommands::CineStart::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36324
 * Address: 0x0060489c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36324
 * Status: analysis listing
 */

0060489c <_ZN14ScriptCommands9CineStart6createEP6Script>:
  60489c:	e59f102c 	ldr	r1, [pc, #44]	; 6048d0 <_ZN14ScriptCommands9CineStart6createEP6Script+0x34>
  6048a0:	e3002bf1 	movw	r2, #3057	; 0xbf1
  6048a4:	e92d4070 	push	{r4, r5, r6, lr}
  6048a8:	e3a03001 	mov	r3, #1	; 0x1
  6048ac:	e1a04000 	mov	r4, r0
  6048b0:	e08f1001 	add	r1, pc, r1
  6048b4:	e3a00014 	mov	r0, #20	; 0x14
  6048b8:	ebf61e7b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6048bc:	e1a01004 	mov	r1, r4
  6048c0:	e1a05000 	mov	r5, r0
  6048c4:	eb000017 	bl	604928 <_ZN14ScriptCommands9CineStartC1EP6Script>
  6048c8:	e1a00005 	mov	r0, r5
  6048cc:	e8bd8070 	pop	{r4, r5, r6, pc}
  6048d0:	0074eb34 	.word	0x0074eb34
