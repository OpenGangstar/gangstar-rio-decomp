/* _ZN14ScriptCommands14ActorWaitGetInC2EP6Script
 * ScriptCommands::ActorWaitGetIn::ActorWaitGetIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21219
 * Address: 0x006018d0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21219
 * Status: analysis listing
 */

006018d0 <_ZN14ScriptCommands14ActorWaitGetInC2EP6Script>:
  6018d0:	e59f2044 	ldr	r2, [pc, #68]	; 60191c <_ZN14ScriptCommands14ActorWaitGetInC2EP6Script+0x4c>
  6018d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6018d8:	e59fc040 	ldr	ip, [pc, #64]	; 601920 <_ZN14ScriptCommands14ActorWaitGetInC2EP6Script+0x50>
  6018dc:	e59f4040 	ldr	r4, [pc, #64]	; 601924 <_ZN14ScriptCommands14ActorWaitGetInC2EP6Script+0x54>
  6018e0:	e08f2002 	add	r2, pc, r2
  6018e4:	e5801004 	str	r1, [r0, #4]
  6018e8:	e792c00c 	ldr	ip, [r2, ip]
  6018ec:	e7924004 	ldr	r4, [r2, r4]
  6018f0:	e3a02000 	mov	r2, #0	; 0x0
  6018f4:	e580200c 	str	r2, [r0, #12]
  6018f8:	e28c2040 	add	r2, ip, #64	; 0x40
  6018fc:	e284400c 	add	r4, r4, #12	; 0xc
  601900:	e28cc008 	add	ip, ip, #8	; 0x8
  601904:	e5804014 	str	r4, [r0, #20]
  601908:	e5802008 	str	r2, [r0, #8]
  60190c:	e580c000 	str	ip, [r0]
  601910:	e5804010 	str	r4, [r0, #16]
  601914:	e8bd0010 	pop	{r4}
  601918:	e12fff1e 	bx	lr
  60191c:	00883bc4 	.word	0x00883bc4
  601920:	00001edc 	.word	0x00001edc
  601924:	000041b8 	.word	0x000041b8
