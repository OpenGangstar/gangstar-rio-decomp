/* _ZN14ScriptCommands12ScriptAssign6createEP6Script
 * ScriptCommands::ScriptAssign::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34092
 * Address: 0x0060d96c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34092
 * Status: analysis listing
 */

0060d96c <_ZN14ScriptCommands12ScriptAssign6createEP6Script>:
  60d96c:	e59f102c 	ldr	r1, [pc, #44]	; 60d9a0 <_ZN14ScriptCommands12ScriptAssign6createEP6Script+0x34>
  60d970:	e301263d 	movw	r2, #5693	; 0x163d
  60d974:	e92d4070 	push	{r4, r5, r6, lr}
  60d978:	e3a03001 	mov	r3, #1	; 0x1
  60d97c:	e1a04000 	mov	r4, r0
  60d980:	e08f1001 	add	r1, pc, r1
  60d984:	e3a00018 	mov	r0, #24	; 0x18
  60d988:	ebf5fa47 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d98c:	e1a01004 	mov	r1, r4
  60d990:	e1a05000 	mov	r5, r0
  60d994:	eb00001c 	bl	60da0c <_ZN14ScriptCommands12ScriptAssignC1EP6Script>
  60d998:	e1a00005 	mov	r0, r5
  60d99c:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d9a0:	00745a64 	.word	0x00745a64
