/* _ZN14ScriptCommands13ActorSetAnim2C1EP6Script
 * ScriptCommands::ActorSetAnim2::ActorSetAnim2(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18552
 * Address: 0x005fe988  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18552
 * Status: analysis listing
 */

005fe988 <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script>:
  5fe988:	e59f2048 	ldr	r2, [pc, #72]	; 5fe9d8 <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script+0x50>
  5fe98c:	e92d0030 	push	{r4, r5}
  5fe990:	e59fc044 	ldr	ip, [pc, #68]	; 5fe9dc <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script+0x54>
  5fe994:	e59f5044 	ldr	r5, [pc, #68]	; 5fe9e0 <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script+0x58>
  5fe998:	e08f2002 	add	r2, pc, r2
  5fe99c:	e3a04000 	mov	r4, #0	; 0x0
  5fe9a0:	e5801004 	str	r1, [r0, #4]
  5fe9a4:	e792c00c 	ldr	ip, [r2, ip]
  5fe9a8:	e7925005 	ldr	r5, [r2, r5]
  5fe9ac:	e5804014 	str	r4, [r0, #20]
  5fe9b0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe9b4:	e285500c 	add	r5, r5, #12	; 0xc
  5fe9b8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe9bc:	e5805018 	str	r5, [r0, #24]
  5fe9c0:	e5802008 	str	r2, [r0, #8]
  5fe9c4:	e580c000 	str	ip, [r0]
  5fe9c8:	e580400c 	str	r4, [r0, #12]
  5fe9cc:	e5804010 	str	r4, [r0, #16]
  5fe9d0:	e8bd0030 	pop	{r4, r5}
  5fe9d4:	e12fff1e 	bx	lr
  5fe9d8:	00886b0c 	.word	0x00886b0c
  5fe9dc:	0000488c 	.word	0x0000488c
  5fe9e0:	000041b8 	.word	0x000041b8
