/* _ZN14ScriptCommands23ObjectFindClosestByNameC2EP6Script
 * ScriptCommands::ObjectFindClosestByName::ObjectFindClosestByName(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34510
 * Address: 0x00608464  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34510
 * Status: analysis listing
 */

00608464 <_ZN14ScriptCommands23ObjectFindClosestByNameC2EP6Script>:
  608464:	e59f2048 	ldr	r2, [pc, #72]	; 6084b4 <_ZN14ScriptCommands23ObjectFindClosestByNameC2EP6Script+0x50>
  608468:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60846c:	e59fc044 	ldr	ip, [pc, #68]	; 6084b8 <_ZN14ScriptCommands23ObjectFindClosestByNameC2EP6Script+0x54>
  608470:	e59f4044 	ldr	r4, [pc, #68]	; 6084bc <_ZN14ScriptCommands23ObjectFindClosestByNameC2EP6Script+0x58>
  608474:	e08f2002 	add	r2, pc, r2
  608478:	e5801004 	str	r1, [r0, #4]
  60847c:	e792c00c 	ldr	ip, [r2, ip]
  608480:	e7924004 	ldr	r4, [r2, r4]
  608484:	e3a02000 	mov	r2, #0	; 0x0
  608488:	e580200c 	str	r2, [r0, #12]
  60848c:	e28c2040 	add	r2, ip, #64	; 0x40
  608490:	e284400c 	add	r4, r4, #12	; 0xc
  608494:	e28cc008 	add	ip, ip, #8	; 0x8
  608498:	e5804018 	str	r4, [r0, #24]
  60849c:	e5802008 	str	r2, [r0, #8]
  6084a0:	e580c000 	str	ip, [r0]
  6084a4:	e5804010 	str	r4, [r0, #16]
  6084a8:	e5804014 	str	r4, [r0, #20]
  6084ac:	e8bd0010 	pop	{r4}
  6084b0:	e12fff1e 	bx	lr
  6084b4:	0087d030 	.word	0x0087d030
  6084b8:	000022a8 	.word	0x000022a8
  6084bc:	000041b8 	.word	0x000041b8
