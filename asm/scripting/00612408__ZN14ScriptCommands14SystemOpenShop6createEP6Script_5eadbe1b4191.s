/* _ZN14ScriptCommands14SystemOpenShop6createEP6Script
 * ScriptCommands::SystemOpenShop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2538
 * Address: 0x00612408  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2538
 * Status: analysis listing
 */

00612408 <_ZN14ScriptCommands14SystemOpenShop6createEP6Script>:
  612408:	e59f102c 	ldr	r1, [pc, #44]	; 61243c <_ZN14ScriptCommands14SystemOpenShop6createEP6Script+0x34>
  61240c:	e3012c38 	movw	r2, #7224	; 0x1c38
  612410:	e92d4070 	push	{r4, r5, r6, lr}
  612414:	e3a03001 	mov	r3, #1	; 0x1
  612418:	e1a04000 	mov	r4, r0
  61241c:	e08f1001 	add	r1, pc, r1
  612420:	e3a00014 	mov	r0, #20	; 0x14
  612424:	ebf5e7a0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  612428:	e1a01004 	mov	r1, r4
  61242c:	e1a05000 	mov	r5, r0
  612430:	eb00001b 	bl	6124a4 <_ZN14ScriptCommands14SystemOpenShopC1EP6Script>
  612434:	e1a00005 	mov	r0, r5
  612438:	e8bd8070 	pop	{r4, r5, r6, pc}
  61243c:	00740fc8 	.word	0x00740fc8
