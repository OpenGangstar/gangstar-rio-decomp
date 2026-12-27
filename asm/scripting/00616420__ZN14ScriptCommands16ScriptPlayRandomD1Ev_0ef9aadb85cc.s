/* _ZN14ScriptCommands16ScriptPlayRandomD1Ev
 * ScriptCommands::ScriptPlayRandom::~ScriptPlayRandom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2627
 * Address: 0x00616420  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2627
 * Status: analysis listing
 */

00616420 <_ZN14ScriptCommands16ScriptPlayRandomD1Ev>:
  616420:	e59f3044 	ldr	r3, [pc, #68]	; 61646c <_ZN14ScriptCommands16ScriptPlayRandomD1Ev+0x4c>
  616424:	e92d4010 	push	{r4, lr}
  616428:	e59f1040 	ldr	r1, [pc, #64]	; 616470 <_ZN14ScriptCommands16ScriptPlayRandomD1Ev+0x50>
  61642c:	e1a04000 	mov	r4, r0
  616430:	e59f003c 	ldr	r0, [pc, #60]	; 616474 <_ZN14ScriptCommands16ScriptPlayRandomD1Ev+0x54>
  616434:	e08f3003 	add	r3, pc, r3
  616438:	e1a02004 	mov	r2, r4
  61643c:	e7930000 	ldr	r0, [r3, r0]
  616440:	e7931001 	ldr	r1, [r3, r1]
  616444:	e2800008 	add	r0, r0, #8	; 0x8
  616448:	e4820008 	str	r0, [r2], #8
  61644c:	e2811008 	add	r1, r1, #8	; 0x8
  616450:	e5841008 	str	r1, [r4, #8]
  616454:	e592000c 	ldr	r0, [r2, #12]
  616458:	e3500000 	cmp	r0, #0	; 0x0
  61645c:	0a000000 	beq	616464 <_ZN14ScriptCommands16ScriptPlayRandomD1Ev+0x44>
  616460:	ebf5d881 	bl	38c66c <_ZdaPv>
  616464:	e1a00004 	mov	r0, r4
  616468:	e8bd8010 	pop	{r4, pc}
  61646c:	0086f070 	.word	0x0086f070
  616470:	00003f1c 	.word	0x00003f1c
  616474:	000029a4 	.word	0x000029a4
