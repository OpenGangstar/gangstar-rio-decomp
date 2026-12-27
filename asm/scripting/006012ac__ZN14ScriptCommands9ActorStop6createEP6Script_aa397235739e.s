/* _ZN14ScriptCommands9ActorStop6createEP6Script
 * ScriptCommands::ActorStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13592
 * Address: 0x006012ac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13592
 * Status: analysis listing
 */

006012ac <_ZN14ScriptCommands9ActorStop6createEP6Script>:
  6012ac:	e59f102c 	ldr	r1, [pc, #44]	; 6012e0 <_ZN14ScriptCommands9ActorStop6createEP6Script+0x34>
  6012b0:	e3002821 	movw	r2, #2081	; 0x821
  6012b4:	e92d4070 	push	{r4, r5, r6, lr}
  6012b8:	e3a03001 	mov	r3, #1	; 0x1
  6012bc:	e1a04000 	mov	r4, r0
  6012c0:	e08f1001 	add	r1, pc, r1
  6012c4:	e3a00014 	mov	r0, #20	; 0x14
  6012c8:	ebf62bf7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6012cc:	e1a01004 	mov	r1, r4
  6012d0:	e1a05000 	mov	r5, r0
  6012d4:	eb00001b 	bl	601348 <_ZN14ScriptCommands9ActorStopC1EP6Script>
  6012d8:	e1a00005 	mov	r0, r5
  6012dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  6012e0:	00752124 	.word	0x00752124
