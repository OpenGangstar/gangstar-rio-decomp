/* _ZN14ScriptCommands15ObjectToProtectC2EP6Script
 * ScriptCommands::ObjectToProtect::ObjectToProtect(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17033
 * Address: 0x0060a93c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17033
 * Status: analysis listing
 */

0060a93c <_ZN14ScriptCommands15ObjectToProtectC2EP6Script>:
  60a93c:	e59f2048 	ldr	r2, [pc, #72]	; 60a98c <_ZN14ScriptCommands15ObjectToProtectC2EP6Script+0x50>
  60a940:	e92d0030 	push	{r4, r5}
  60a944:	e59fc044 	ldr	ip, [pc, #68]	; 60a990 <_ZN14ScriptCommands15ObjectToProtectC2EP6Script+0x54>
  60a948:	e59f5044 	ldr	r5, [pc, #68]	; 60a994 <_ZN14ScriptCommands15ObjectToProtectC2EP6Script+0x58>
  60a94c:	e08f2002 	add	r2, pc, r2
  60a950:	e3a04000 	mov	r4, #0	; 0x0
  60a954:	e5801004 	str	r1, [r0, #4]
  60a958:	e792c00c 	ldr	ip, [r2, ip]
  60a95c:	e7925005 	ldr	r5, [r2, r5]
  60a960:	e5c04014 	strb	r4, [r0, #20]
  60a964:	e28c2040 	add	r2, ip, #64	; 0x40
  60a968:	e285500c 	add	r5, r5, #12	; 0xc
  60a96c:	e28cc008 	add	ip, ip, #8	; 0x8
  60a970:	e5805018 	str	r5, [r0, #24]
  60a974:	e5802008 	str	r2, [r0, #8]
  60a978:	e580c000 	str	ip, [r0]
  60a97c:	e580400c 	str	r4, [r0, #12]
  60a980:	e5804010 	str	r4, [r0, #16]
  60a984:	e8bd0030 	pop	{r4, r5}
  60a988:	e12fff1e 	bx	lr
  60a98c:	0087ab58 	.word	0x0087ab58
  60a990:	000020a4 	.word	0x000020a4
  60a994:	000041b8 	.word	0x000041b8
