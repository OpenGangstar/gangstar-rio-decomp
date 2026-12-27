/* _ZN14ScriptCommands14ActorWaitGetInC1EP6Script
 * ScriptCommands::ActorWaitGetIn::ActorWaitGetIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23265
 * Address: 0x00601928  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23265
 * Status: analysis listing
 */

00601928 <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script>:
  601928:	e59f2044 	ldr	r2, [pc, #68]	; 601974 <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script+0x4c>
  60192c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601930:	e59fc040 	ldr	ip, [pc, #64]	; 601978 <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script+0x50>
  601934:	e59f4040 	ldr	r4, [pc, #64]	; 60197c <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script+0x54>
  601938:	e08f2002 	add	r2, pc, r2
  60193c:	e5801004 	str	r1, [r0, #4]
  601940:	e792c00c 	ldr	ip, [r2, ip]
  601944:	e7924004 	ldr	r4, [r2, r4]
  601948:	e3a02000 	mov	r2, #0	; 0x0
  60194c:	e580200c 	str	r2, [r0, #12]
  601950:	e28c2040 	add	r2, ip, #64	; 0x40
  601954:	e284400c 	add	r4, r4, #12	; 0xc
  601958:	e28cc008 	add	ip, ip, #8	; 0x8
  60195c:	e5804014 	str	r4, [r0, #20]
  601960:	e5802008 	str	r2, [r0, #8]
  601964:	e580c000 	str	ip, [r0]
  601968:	e5804010 	str	r4, [r0, #16]
  60196c:	e8bd0010 	pop	{r4}
  601970:	e12fff1e 	bx	lr
  601974:	00883b6c 	.word	0x00883b6c
  601978:	00001edc 	.word	0x00001edc
  60197c:	000041b8 	.word	0x000041b8
