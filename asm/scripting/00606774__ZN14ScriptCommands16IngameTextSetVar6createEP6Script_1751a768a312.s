/* _ZN14ScriptCommands16IngameTextSetVar6createEP6Script
 * ScriptCommands::IngameTextSetVar::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16212
 * Address: 0x00606774  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16212
 * Status: analysis listing
 */

00606774 <_ZN14ScriptCommands16IngameTextSetVar6createEP6Script>:
  606774:	e59f102c 	ldr	r1, [pc, #44]	; 6067a8 <_ZN14ScriptCommands16IngameTextSetVar6createEP6Script+0x34>
  606778:	e3002eb9 	movw	r2, #3769	; 0xeb9
  60677c:	e92d4070 	push	{r4, r5, r6, lr}
  606780:	e3a03001 	mov	r3, #1	; 0x1
  606784:	e1a04000 	mov	r4, r0
  606788:	e08f1001 	add	r1, pc, r1
  60678c:	e3a00018 	mov	r0, #24	; 0x18
  606790:	ebf616c5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  606794:	e1a01004 	mov	r1, r4
  606798:	e1a05000 	mov	r5, r0
  60679c:	eb000018 	bl	606804 <_ZN14ScriptCommands16IngameTextSetVarC1EP6Script>
  6067a0:	e1a00005 	mov	r0, r5
  6067a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6067a8:	0074cc5c 	.word	0x0074cc5c
