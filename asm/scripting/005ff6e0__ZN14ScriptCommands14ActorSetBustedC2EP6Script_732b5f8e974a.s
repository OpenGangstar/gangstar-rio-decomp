/* _ZN14ScriptCommands14ActorSetBustedC2EP6Script
 * ScriptCommands::ActorSetBusted::ActorSetBusted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22522
 * Address: 0x005ff6e0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22522
 * Status: analysis listing
 */

005ff6e0 <_ZN14ScriptCommands14ActorSetBustedC2EP6Script>:
  5ff6e0:	e59f2044 	ldr	r2, [pc, #68]	; 5ff72c <_ZN14ScriptCommands14ActorSetBustedC2EP6Script+0x4c>
  5ff6e4:	e92d0030 	push	{r4, r5}
  5ff6e8:	e59fc040 	ldr	ip, [pc, #64]	; 5ff730 <_ZN14ScriptCommands14ActorSetBustedC2EP6Script+0x50>
  5ff6ec:	e59f4040 	ldr	r4, [pc, #64]	; 5ff734 <_ZN14ScriptCommands14ActorSetBustedC2EP6Script+0x54>
  5ff6f0:	e08f2002 	add	r2, pc, r2
  5ff6f4:	e3a05000 	mov	r5, #0	; 0x0
  5ff6f8:	e5801004 	str	r1, [r0, #4]
  5ff6fc:	e792c00c 	ldr	ip, [r2, ip]
  5ff700:	e7924004 	ldr	r4, [r2, r4]
  5ff704:	e5c05010 	strb	r5, [r0, #16]
  5ff708:	e28c2040 	add	r2, ip, #64	; 0x40
  5ff70c:	e284400c 	add	r4, r4, #12	; 0xc
  5ff710:	e28cc008 	add	ip, ip, #8	; 0x8
  5ff714:	e5804014 	str	r4, [r0, #20]
  5ff718:	e5802008 	str	r2, [r0, #8]
  5ff71c:	e580c000 	str	ip, [r0]
  5ff720:	e580500c 	str	r5, [r0, #12]
  5ff724:	e8bd0030 	pop	{r4, r5}
  5ff728:	e12fff1e 	bx	lr
  5ff72c:	00885db4 	.word	0x00885db4
  5ff730:	00002674 	.word	0x00002674
  5ff734:	000041b8 	.word	0x000041b8
