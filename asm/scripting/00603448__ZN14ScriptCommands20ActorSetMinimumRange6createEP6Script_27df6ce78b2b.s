/* _ZN14ScriptCommands20ActorSetMinimumRange6createEP6Script
 * ScriptCommands::ActorSetMinimumRange::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22710
 * Address: 0x00603448  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22710
 * Status: analysis listing
 */

00603448 <_ZN14ScriptCommands20ActorSetMinimumRange6createEP6Script>:
  603448:	e59f105c 	ldr	r1, [pc, #92]	; 6034ac <_ZN14ScriptCommands20ActorSetMinimumRange6createEP6Script+0x64>
  60344c:	e3002a84 	movw	r2, #2692	; 0xa84
  603450:	e92d4070 	push	{r4, r5, r6, lr}
  603454:	e08f1001 	add	r1, pc, r1
  603458:	e1a05000 	mov	r5, r0
  60345c:	e3a03001 	mov	r3, #1	; 0x1
  603460:	e3a00018 	mov	r0, #24	; 0x18
  603464:	e59f4044 	ldr	r4, [pc, #68]	; 6034b0 <_ZN14ScriptCommands20ActorSetMinimumRange6createEP6Script+0x68>
  603468:	ebf6238f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60346c:	e59f1040 	ldr	r1, [pc, #64]	; 6034b4 <_ZN14ScriptCommands20ActorSetMinimumRange6createEP6Script+0x6c>
  603470:	e59f2040 	ldr	r2, [pc, #64]	; 6034b8 <_ZN14ScriptCommands20ActorSetMinimumRange6createEP6Script+0x70>
  603474:	e08f4004 	add	r4, pc, r4
  603478:	e3a0c000 	mov	ip, #0	; 0x0
  60347c:	e7941001 	ldr	r1, [r4, r1]
  603480:	e7942002 	ldr	r2, [r4, r2]
  603484:	e281100c 	add	r1, r1, #12	; 0xc
  603488:	e5805004 	str	r5, [r0, #4]
  60348c:	e5801014 	str	r1, [r0, #20]
  603490:	e2821040 	add	r1, r2, #64	; 0x40
  603494:	e580c010 	str	ip, [r0, #16]
  603498:	e2822008 	add	r2, r2, #8	; 0x8
  60349c:	e5801008 	str	r1, [r0, #8]
  6034a0:	e5802000 	str	r2, [r0]
  6034a4:	e580c00c 	str	ip, [r0, #12]
  6034a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6034ac:	0074ff90 	.word	0x0074ff90
  6034b0:	00882030 	.word	0x00882030
  6034b4:	000041b8 	.word	0x000041b8
  6034b8:	00000c44 	.word	0x00000c44
