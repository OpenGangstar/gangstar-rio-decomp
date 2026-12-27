/* _ZN14ScriptCommands14ActorSneakFrom6createEP6Script
 * ScriptCommands::ActorSneakFrom::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1020
 * Address: 0x00602260  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1020
 * Status: analysis listing
 */

00602260 <_ZN14ScriptCommands14ActorSneakFrom6createEP6Script>:
  602260:	e59f102c 	ldr	r1, [pc, #44]	; 602294 <_ZN14ScriptCommands14ActorSneakFrom6createEP6Script+0x34>
  602264:	e300293f 	movw	r2, #2367	; 0x93f
  602268:	e92d4070 	push	{r4, r5, r6, lr}
  60226c:	e3a03001 	mov	r3, #1	; 0x1
  602270:	e1a04000 	mov	r4, r0
  602274:	e08f1001 	add	r1, pc, r1
  602278:	e3a0001c 	mov	r0, #28	; 0x1c
  60227c:	ebf6280a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602280:	e1a01004 	mov	r1, r4
  602284:	e1a05000 	mov	r5, r0
  602288:	eb00001d 	bl	602304 <_ZN14ScriptCommands14ActorSneakFromC1EP6Script>
  60228c:	e1a00005 	mov	r0, r5
  602290:	e8bd8070 	pop	{r4, r5, r6, pc}
  602294:	00751170 	.word	0x00751170
