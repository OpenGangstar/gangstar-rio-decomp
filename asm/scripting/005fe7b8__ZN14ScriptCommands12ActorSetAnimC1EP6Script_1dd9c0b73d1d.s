/* _ZN14ScriptCommands12ActorSetAnimC1EP6Script
 * ScriptCommands::ActorSetAnim::ActorSetAnim(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13602
 * Address: 0x005fe7b8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13602
 * Status: analysis listing
 */

005fe7b8 <_ZN14ScriptCommands12ActorSetAnimC1EP6Script>:
  5fe7b8:	e59f2054 	ldr	r2, [pc, #84]	; 5fe814 <_ZN14ScriptCommands12ActorSetAnimC1EP6Script+0x5c>
  5fe7bc:	eddf7a13 	flds	s15, [pc, #76]
  5fe7c0:	e92d0030 	push	{r4, r5}
  5fe7c4:	edc07a06 	fsts	s15, [r0, #24]
  5fe7c8:	e59f5048 	ldr	r5, [pc, #72]	; 5fe818 <_ZN14ScriptCommands12ActorSetAnimC1EP6Script+0x60>
  5fe7cc:	e59fc048 	ldr	ip, [pc, #72]	; 5fe81c <_ZN14ScriptCommands12ActorSetAnimC1EP6Script+0x64>
  5fe7d0:	e08f2002 	add	r2, pc, r2
  5fe7d4:	e3a04000 	mov	r4, #0	; 0x0
  5fe7d8:	e5801004 	str	r1, [r0, #4]
  5fe7dc:	e7925005 	ldr	r5, [r2, r5]
  5fe7e0:	e792c00c 	ldr	ip, [r2, ip]
  5fe7e4:	e285500c 	add	r5, r5, #12	; 0xc
  5fe7e8:	e5804014 	str	r4, [r0, #20]
  5fe7ec:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe7f0:	e580501c 	str	r5, [r0, #28]
  5fe7f4:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe7f8:	e5802008 	str	r2, [r0, #8]
  5fe7fc:	e580c000 	str	ip, [r0]
  5fe800:	e580400c 	str	r4, [r0, #12]
  5fe804:	e5804010 	str	r4, [r0, #16]
  5fe808:	e8bd0030 	pop	{r4, r5}
  5fe80c:	e12fff1e 	bx	lr
  5fe810:	00000000 	.word	0x00000000
  5fe814:	00886cd4 	.word	0x00886cd4
  5fe818:	000041b8 	.word	0x000041b8
  5fe81c:	00001ec4 	.word	0x00001ec4
