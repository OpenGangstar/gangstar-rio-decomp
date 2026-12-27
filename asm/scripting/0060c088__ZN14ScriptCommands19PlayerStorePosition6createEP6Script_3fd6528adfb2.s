/* _ZN14ScriptCommands19PlayerStorePosition6createEP6Script
 * ScriptCommands::PlayerStorePosition::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8307
 * Address: 0x0060c088  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8307
 * Status: analysis listing
 */

0060c088 <_ZN14ScriptCommands19PlayerStorePosition6createEP6Script>:
  60c088:	e59f102c 	ldr	r1, [pc, #44]	; 60c0bc <_ZN14ScriptCommands19PlayerStorePosition6createEP6Script+0x34>
  60c08c:	e30124e7 	movw	r2, #5351	; 0x14e7
  60c090:	e92d4070 	push	{r4, r5, r6, lr}
  60c094:	e3a03001 	mov	r3, #1	; 0x1
  60c098:	e1a04000 	mov	r4, r0
  60c09c:	e08f1001 	add	r1, pc, r1
  60c0a0:	e3a00010 	mov	r0, #16	; 0x10
  60c0a4:	ebf60080 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60c0a8:	e1a01004 	mov	r1, r4
  60c0ac:	e1a05000 	mov	r5, r0
  60c0b0:	eb000014 	bl	60c108 <_ZN14ScriptCommands19PlayerStorePositionC1EP6Script>
  60c0b4:	e1a00005 	mov	r0, r5
  60c0b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  60c0bc:	00747348 	.word	0x00747348
