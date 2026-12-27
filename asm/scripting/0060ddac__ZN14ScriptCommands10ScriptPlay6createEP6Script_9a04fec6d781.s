/* _ZN14ScriptCommands10ScriptPlay6createEP6Script
 * ScriptCommands::ScriptPlay::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34079
 * Address: 0x0060ddac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34079
 * Status: analysis listing
 */

0060ddac <_ZN14ScriptCommands10ScriptPlay6createEP6Script>:
  60ddac:	e59f102c 	ldr	r1, [pc, #44]	; 60dde0 <_ZN14ScriptCommands10ScriptPlay6createEP6Script+0x34>
  60ddb0:	e30126a1 	movw	r2, #5793	; 0x16a1
  60ddb4:	e92d4070 	push	{r4, r5, r6, lr}
  60ddb8:	e3a03001 	mov	r3, #1	; 0x1
  60ddbc:	e1a04000 	mov	r4, r0
  60ddc0:	e08f1001 	add	r1, pc, r1
  60ddc4:	e3a00014 	mov	r0, #20	; 0x14
  60ddc8:	ebf5f937 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60ddcc:	e1a01004 	mov	r1, r4
  60ddd0:	e1a05000 	mov	r5, r0
  60ddd4:	eb000017 	bl	60de38 <_ZN14ScriptCommands10ScriptPlayC1EP6Script>
  60ddd8:	e1a00005 	mov	r0, r5
  60dddc:	e8bd8070 	pop	{r4, r5, r6, pc}
  60dde0:	00745624 	.word	0x00745624
