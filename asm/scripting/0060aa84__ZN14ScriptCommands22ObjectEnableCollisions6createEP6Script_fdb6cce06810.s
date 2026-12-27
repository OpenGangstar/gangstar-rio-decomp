/* _ZN14ScriptCommands22ObjectEnableCollisions6createEP6Script
 * ScriptCommands::ObjectEnableCollisions::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13834
 * Address: 0x0060aa84  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13834
 * Status: analysis listing
 */

0060aa84 <_ZN14ScriptCommands22ObjectEnableCollisions6createEP6Script>:
  60aa84:	e59f102c 	ldr	r1, [pc, #44]	; 60aab8 <_ZN14ScriptCommands22ObjectEnableCollisions6createEP6Script+0x34>
  60aa88:	e3012324 	movw	r2, #4900	; 0x1324
  60aa8c:	e92d4070 	push	{r4, r5, r6, lr}
  60aa90:	e3a03001 	mov	r3, #1	; 0x1
  60aa94:	e1a04000 	mov	r4, r0
  60aa98:	e08f1001 	add	r1, pc, r1
  60aa9c:	e3a00014 	mov	r0, #20	; 0x14
  60aaa0:	ebf60601 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60aaa4:	e1a01004 	mov	r1, r4
  60aaa8:	e1a05000 	mov	r5, r0
  60aaac:	eb00001b 	bl	60ab20 <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script>
  60aab0:	e1a00005 	mov	r0, r5
  60aab4:	e8bd8070 	pop	{r4, r5, r6, pc}
  60aab8:	0074894c 	.word	0x0074894c
