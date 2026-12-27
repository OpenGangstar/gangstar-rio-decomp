/* _ZN14ScriptCommands12ActorSetAnimC2EP6Script
 * ScriptCommands::ActorSetAnim::ActorSetAnim(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 148
 * Address: 0x005fe750  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 148
 * Status: analysis listing
 */

005fe750 <_ZN14ScriptCommands12ActorSetAnimC2EP6Script>:
  5fe750:	e59f2054 	ldr	r2, [pc, #84]	; 5fe7ac <_ZN14ScriptCommands12ActorSetAnimC2EP6Script+0x5c>
  5fe754:	eddf7a13 	flds	s15, [pc, #76]
  5fe758:	e92d0030 	push	{r4, r5}
  5fe75c:	edc07a06 	fsts	s15, [r0, #24]
  5fe760:	e59f5048 	ldr	r5, [pc, #72]	; 5fe7b0 <_ZN14ScriptCommands12ActorSetAnimC2EP6Script+0x60>
  5fe764:	e59fc048 	ldr	ip, [pc, #72]	; 5fe7b4 <_ZN14ScriptCommands12ActorSetAnimC2EP6Script+0x64>
  5fe768:	e08f2002 	add	r2, pc, r2
  5fe76c:	e3a04000 	mov	r4, #0	; 0x0
  5fe770:	e5801004 	str	r1, [r0, #4]
  5fe774:	e7925005 	ldr	r5, [r2, r5]
  5fe778:	e792c00c 	ldr	ip, [r2, ip]
  5fe77c:	e285500c 	add	r5, r5, #12	; 0xc
  5fe780:	e5804014 	str	r4, [r0, #20]
  5fe784:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe788:	e580501c 	str	r5, [r0, #28]
  5fe78c:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe790:	e5802008 	str	r2, [r0, #8]
  5fe794:	e580c000 	str	ip, [r0]
  5fe798:	e580400c 	str	r4, [r0, #12]
  5fe79c:	e5804010 	str	r4, [r0, #16]
  5fe7a0:	e8bd0030 	pop	{r4, r5}
  5fe7a4:	e12fff1e 	bx	lr
  5fe7a8:	00000000 	.word	0x00000000
  5fe7ac:	00886d3c 	.word	0x00886d3c
  5fe7b0:	000041b8 	.word	0x000041b8
  5fe7b4:	00001ec4 	.word	0x00001ec4
