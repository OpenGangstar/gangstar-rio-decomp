/* _ZN14ScriptCommands14PlayerGiveCash6createEP6Script
 * ScriptCommands::PlayerGiveCash::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22123
 * Address: 0x0060bd8c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22123
 * Status: analysis listing
 */

0060bd8c <_ZN14ScriptCommands14PlayerGiveCash6createEP6Script>:
  60bd8c:	e59f102c 	ldr	r1, [pc, #44]	; 60bdc0 <_ZN14ScriptCommands14PlayerGiveCash6createEP6Script+0x34>
  60bd90:	e30124b0 	movw	r2, #5296	; 0x14b0
  60bd94:	e92d4070 	push	{r4, r5, r6, lr}
  60bd98:	e3a03001 	mov	r3, #1	; 0x1
  60bd9c:	e1a04000 	mov	r4, r0
  60bda0:	e08f1001 	add	r1, pc, r1
  60bda4:	e3a00014 	mov	r0, #20	; 0x14
  60bda8:	ebf6013f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60bdac:	e1a01004 	mov	r1, r4
  60bdb0:	e1a05000 	mov	r5, r0
  60bdb4:	eb000017 	bl	60be18 <_ZN14ScriptCommands14PlayerGiveCashC1EP6Script>
  60bdb8:	e1a00005 	mov	r0, r5
  60bdbc:	e8bd8070 	pop	{r4, r5, r6, pc}
  60bdc0:	00747644 	.word	0x00747644
