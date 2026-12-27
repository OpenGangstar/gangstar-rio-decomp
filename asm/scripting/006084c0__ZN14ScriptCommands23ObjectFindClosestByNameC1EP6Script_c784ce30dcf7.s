/* _ZN14ScriptCommands23ObjectFindClosestByNameC1EP6Script
 * ScriptCommands::ObjectFindClosestByName::ObjectFindClosestByName(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31240
 * Address: 0x006084c0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31240
 * Status: analysis listing
 */

006084c0 <_ZN14ScriptCommands23ObjectFindClosestByNameC1EP6Script>:
  6084c0:	e59f2048 	ldr	r2, [pc, #72]	; 608510 <_ZN14ScriptCommands23ObjectFindClosestByNameC1EP6Script+0x50>
  6084c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6084c8:	e59fc044 	ldr	ip, [pc, #68]	; 608514 <_ZN14ScriptCommands23ObjectFindClosestByNameC1EP6Script+0x54>
  6084cc:	e59f4044 	ldr	r4, [pc, #68]	; 608518 <_ZN14ScriptCommands23ObjectFindClosestByNameC1EP6Script+0x58>
  6084d0:	e08f2002 	add	r2, pc, r2
  6084d4:	e5801004 	str	r1, [r0, #4]
  6084d8:	e792c00c 	ldr	ip, [r2, ip]
  6084dc:	e7924004 	ldr	r4, [r2, r4]
  6084e0:	e3a02000 	mov	r2, #0	; 0x0
  6084e4:	e580200c 	str	r2, [r0, #12]
  6084e8:	e28c2040 	add	r2, ip, #64	; 0x40
  6084ec:	e284400c 	add	r4, r4, #12	; 0xc
  6084f0:	e28cc008 	add	ip, ip, #8	; 0x8
  6084f4:	e5804018 	str	r4, [r0, #24]
  6084f8:	e5802008 	str	r2, [r0, #8]
  6084fc:	e580c000 	str	ip, [r0]
  608500:	e5804010 	str	r4, [r0, #16]
  608504:	e5804014 	str	r4, [r0, #20]
  608508:	e8bd0010 	pop	{r4}
  60850c:	e12fff1e 	bx	lr
  608510:	0087cfd4 	.word	0x0087cfd4
  608514:	000022a8 	.word	0x000022a8
  608518:	000041b8 	.word	0x000041b8
