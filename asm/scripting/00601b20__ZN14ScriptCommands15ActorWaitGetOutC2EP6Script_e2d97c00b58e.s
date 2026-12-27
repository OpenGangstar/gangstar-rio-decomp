/* _ZN14ScriptCommands15ActorWaitGetOutC2EP6Script
 * ScriptCommands::ActorWaitGetOut::ActorWaitGetOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33403
 * Address: 0x00601b20  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33403
 * Status: analysis listing
 */

00601b20 <_ZN14ScriptCommands15ActorWaitGetOutC2EP6Script>:
  601b20:	e59f2040 	ldr	r2, [pc, #64]	; 601b68 <_ZN14ScriptCommands15ActorWaitGetOutC2EP6Script+0x48>
  601b24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601b28:	e59fc03c 	ldr	ip, [pc, #60]	; 601b6c <_ZN14ScriptCommands15ActorWaitGetOutC2EP6Script+0x4c>
  601b2c:	e59f403c 	ldr	r4, [pc, #60]	; 601b70 <_ZN14ScriptCommands15ActorWaitGetOutC2EP6Script+0x50>
  601b30:	e08f2002 	add	r2, pc, r2
  601b34:	e5801004 	str	r1, [r0, #4]
  601b38:	e792c00c 	ldr	ip, [r2, ip]
  601b3c:	e7924004 	ldr	r4, [r2, r4]
  601b40:	e3a02000 	mov	r2, #0	; 0x0
  601b44:	e580200c 	str	r2, [r0, #12]
  601b48:	e28c2040 	add	r2, ip, #64	; 0x40
  601b4c:	e284400c 	add	r4, r4, #12	; 0xc
  601b50:	e28cc008 	add	ip, ip, #8	; 0x8
  601b54:	e5804010 	str	r4, [r0, #16]
  601b58:	e5802008 	str	r2, [r0, #8]
  601b5c:	e580c000 	str	ip, [r0]
  601b60:	e8bd0010 	pop	{r4}
  601b64:	e12fff1e 	bx	lr
  601b68:	00883974 	.word	0x00883974
  601b6c:	000015ac 	.word	0x000015ac
  601b70:	000041b8 	.word	0x000041b8
