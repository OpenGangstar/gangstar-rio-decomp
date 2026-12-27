/* _ZN14ScriptCommands23ObjectFindClosestByName6createEP6Script
 * ScriptCommands::ObjectFindClosestByName::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27268
 * Address: 0x0060841c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27268
 * Status: analysis listing
 */

0060841c <_ZN14ScriptCommands23ObjectFindClosestByName6createEP6Script>:
  60841c:	e59f102c 	ldr	r1, [pc, #44]	; 608450 <_ZN14ScriptCommands23ObjectFindClosestByName6createEP6Script+0x34>
  608420:	e3a02c11 	mov	r2, #4352	; 0x1100
  608424:	e92d4070 	push	{r4, r5, r6, lr}
  608428:	e3a03001 	mov	r3, #1	; 0x1
  60842c:	e1a04000 	mov	r4, r0
  608430:	e08f1001 	add	r1, pc, r1
  608434:	e3a0001c 	mov	r0, #28	; 0x1c
  608438:	ebf60f9b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60843c:	e1a01004 	mov	r1, r4
  608440:	e1a05000 	mov	r5, r0
  608444:	eb00001d 	bl	6084c0 <_ZN14ScriptCommands23ObjectFindClosestByNameC1EP6Script>
  608448:	e1a00005 	mov	r0, r5
  60844c:	e8bd8070 	pop	{r4, r5, r6, pc}
  608450:	0074afb4 	.word	0x0074afb4
