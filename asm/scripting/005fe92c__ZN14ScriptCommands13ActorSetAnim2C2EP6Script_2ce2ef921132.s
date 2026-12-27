/* _ZN14ScriptCommands13ActorSetAnim2C2EP6Script
 * ScriptCommands::ActorSetAnim2::ActorSetAnim2(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9204
 * Address: 0x005fe92c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9204
 * Status: analysis listing
 */

005fe92c <_ZN14ScriptCommands13ActorSetAnim2C2EP6Script>:
  5fe92c:	e59f2048 	ldr	r2, [pc, #72]	; 5fe97c <_ZN14ScriptCommands13ActorSetAnim2C2EP6Script+0x50>
  5fe930:	e92d0030 	push	{r4, r5}
  5fe934:	e59fc044 	ldr	ip, [pc, #68]	; 5fe980 <_ZN14ScriptCommands13ActorSetAnim2C2EP6Script+0x54>
  5fe938:	e59f5044 	ldr	r5, [pc, #68]	; 5fe984 <_ZN14ScriptCommands13ActorSetAnim2C2EP6Script+0x58>
  5fe93c:	e08f2002 	add	r2, pc, r2
  5fe940:	e3a04000 	mov	r4, #0	; 0x0
  5fe944:	e5801004 	str	r1, [r0, #4]
  5fe948:	e792c00c 	ldr	ip, [r2, ip]
  5fe94c:	e7925005 	ldr	r5, [r2, r5]
  5fe950:	e5804014 	str	r4, [r0, #20]
  5fe954:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe958:	e285500c 	add	r5, r5, #12	; 0xc
  5fe95c:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe960:	e5805018 	str	r5, [r0, #24]
  5fe964:	e5802008 	str	r2, [r0, #8]
  5fe968:	e580c000 	str	ip, [r0]
  5fe96c:	e580400c 	str	r4, [r0, #12]
  5fe970:	e5804010 	str	r4, [r0, #16]
  5fe974:	e8bd0030 	pop	{r4, r5}
  5fe978:	e12fff1e 	bx	lr
  5fe97c:	00886b68 	.word	0x00886b68
  5fe980:	0000488c 	.word	0x0000488c
  5fe984:	000041b8 	.word	0x000041b8
