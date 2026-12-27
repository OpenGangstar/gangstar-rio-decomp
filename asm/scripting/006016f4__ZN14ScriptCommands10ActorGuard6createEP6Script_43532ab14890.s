/* _ZN14ScriptCommands10ActorGuard6createEP6Script
 * ScriptCommands::ActorGuard::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2777
 * Address: 0x006016f4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2777
 * Status: analysis listing
 */

006016f4 <_ZN14ScriptCommands10ActorGuard6createEP6Script>:
  6016f4:	e59f102c 	ldr	r1, [pc, #44]	; 601728 <_ZN14ScriptCommands10ActorGuard6createEP6Script+0x34>
  6016f8:	e3002869 	movw	r2, #2153	; 0x869
  6016fc:	e92d4070 	push	{r4, r5, r6, lr}
  601700:	e3a03001 	mov	r3, #1	; 0x1
  601704:	e1a04000 	mov	r4, r0
  601708:	e08f1001 	add	r1, pc, r1
  60170c:	e3a00014 	mov	r0, #20	; 0x14
  601710:	ebf62ae5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  601714:	e1a01004 	mov	r1, r4
  601718:	e1a05000 	mov	r5, r0
  60171c:	eb00001b 	bl	601790 <_ZN14ScriptCommands10ActorGuardC1EP6Script>
  601720:	e1a00005 	mov	r0, r5
  601724:	e8bd8070 	pop	{r4, r5, r6, pc}
  601728:	00751cdc 	.word	0x00751cdc
