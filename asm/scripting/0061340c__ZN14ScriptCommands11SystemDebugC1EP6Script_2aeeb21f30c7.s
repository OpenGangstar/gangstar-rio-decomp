/* _ZN14ScriptCommands11SystemDebugC1EP6Script
 * ScriptCommands::SystemDebug::SystemDebug(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14520
 * Address: 0x0061340c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14520
 * Status: analysis listing
 */

0061340c <_ZN14ScriptCommands11SystemDebugC1EP6Script>:
  61340c:	e59f2040 	ldr	r2, [pc, #64]	; 613454 <_ZN14ScriptCommands11SystemDebugC1EP6Script+0x48>
  613410:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613414:	e59fc03c 	ldr	ip, [pc, #60]	; 613458 <_ZN14ScriptCommands11SystemDebugC1EP6Script+0x4c>
  613418:	e59f403c 	ldr	r4, [pc, #60]	; 61345c <_ZN14ScriptCommands11SystemDebugC1EP6Script+0x50>
  61341c:	e08f2002 	add	r2, pc, r2
  613420:	e5801004 	str	r1, [r0, #4]
  613424:	e792c00c 	ldr	ip, [r2, ip]
  613428:	e7924004 	ldr	r4, [r2, r4]
  61342c:	e3a02000 	mov	r2, #0	; 0x0
  613430:	e580200c 	str	r2, [r0, #12]
  613434:	e28c2040 	add	r2, ip, #64	; 0x40
  613438:	e284400c 	add	r4, r4, #12	; 0xc
  61343c:	e28cc008 	add	ip, ip, #8	; 0x8
  613440:	e5804010 	str	r4, [r0, #16]
  613444:	e5802008 	str	r2, [r0, #8]
  613448:	e580c000 	str	ip, [r0]
  61344c:	e8bd0010 	pop	{r4}
  613450:	e12fff1e 	bx	lr
  613454:	00872088 	.word	0x00872088
  613458:	00003a84 	.word	0x00003a84
  61345c:	000041b8 	.word	0x000041b8
