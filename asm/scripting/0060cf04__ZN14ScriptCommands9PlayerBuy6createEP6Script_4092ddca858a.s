/* _ZN14ScriptCommands9PlayerBuy6createEP6Script
 * ScriptCommands::PlayerBuy::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11428
 * Address: 0x0060cf04  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11428
 * Status: analysis listing
 */

0060cf04 <_ZN14ScriptCommands9PlayerBuy6createEP6Script>:
  60cf04:	e59f102c 	ldr	r1, [pc, #44]	; 60cf38 <_ZN14ScriptCommands9PlayerBuy6createEP6Script+0x34>
  60cf08:	e30125a5 	movw	r2, #5541	; 0x15a5
  60cf0c:	e92d4070 	push	{r4, r5, r6, lr}
  60cf10:	e3a03001 	mov	r3, #1	; 0x1
  60cf14:	e1a04000 	mov	r4, r0
  60cf18:	e08f1001 	add	r1, pc, r1
  60cf1c:	e3a00014 	mov	r0, #20	; 0x14
  60cf20:	ebf5fce1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60cf24:	e1a01004 	mov	r1, r4
  60cf28:	e1a05000 	mov	r5, r0
  60cf2c:	eb000017 	bl	60cf90 <_ZN14ScriptCommands9PlayerBuyC1EP6Script>
  60cf30:	e1a00005 	mov	r0, r5
  60cf34:	e8bd8070 	pop	{r4, r5, r6, pc}
  60cf38:	007464cc 	.word	0x007464cc
