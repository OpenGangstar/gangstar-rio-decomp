/* _ZN14ScriptCommands14ActorSetBustedC1EP6Script
 * ScriptCommands::ActorSetBusted::ActorSetBusted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8173
 * Address: 0x005ff738  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8173
 * Status: analysis listing
 */

005ff738 <_ZN14ScriptCommands14ActorSetBustedC1EP6Script>:
  5ff738:	e59f2044 	ldr	r2, [pc, #68]	; 5ff784 <_ZN14ScriptCommands14ActorSetBustedC1EP6Script+0x4c>
  5ff73c:	e92d0030 	push	{r4, r5}
  5ff740:	e59fc040 	ldr	ip, [pc, #64]	; 5ff788 <_ZN14ScriptCommands14ActorSetBustedC1EP6Script+0x50>
  5ff744:	e59f4040 	ldr	r4, [pc, #64]	; 5ff78c <_ZN14ScriptCommands14ActorSetBustedC1EP6Script+0x54>
  5ff748:	e08f2002 	add	r2, pc, r2
  5ff74c:	e3a05000 	mov	r5, #0	; 0x0
  5ff750:	e5801004 	str	r1, [r0, #4]
  5ff754:	e792c00c 	ldr	ip, [r2, ip]
  5ff758:	e7924004 	ldr	r4, [r2, r4]
  5ff75c:	e5c05010 	strb	r5, [r0, #16]
  5ff760:	e28c2040 	add	r2, ip, #64	; 0x40
  5ff764:	e284400c 	add	r4, r4, #12	; 0xc
  5ff768:	e28cc008 	add	ip, ip, #8	; 0x8
  5ff76c:	e5804014 	str	r4, [r0, #20]
  5ff770:	e5802008 	str	r2, [r0, #8]
  5ff774:	e580c000 	str	ip, [r0]
  5ff778:	e580500c 	str	r5, [r0, #12]
  5ff77c:	e8bd0030 	pop	{r4, r5}
  5ff780:	e12fff1e 	bx	lr
  5ff784:	00885d5c 	.word	0x00885d5c
  5ff788:	00002674 	.word	0x00002674
  5ff78c:	000041b8 	.word	0x000041b8
