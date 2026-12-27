/* _ZN14ScriptCommands15ActorWaitGetOutC1EP6Script
 * ScriptCommands::ActorWaitGetOut::ActorWaitGetOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19427
 * Address: 0x00601b74  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19427
 * Status: analysis listing
 */

00601b74 <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script>:
  601b74:	e59f2040 	ldr	r2, [pc, #64]	; 601bbc <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script+0x48>
  601b78:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601b7c:	e59fc03c 	ldr	ip, [pc, #60]	; 601bc0 <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script+0x4c>
  601b80:	e59f403c 	ldr	r4, [pc, #60]	; 601bc4 <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script+0x50>
  601b84:	e08f2002 	add	r2, pc, r2
  601b88:	e5801004 	str	r1, [r0, #4]
  601b8c:	e792c00c 	ldr	ip, [r2, ip]
  601b90:	e7924004 	ldr	r4, [r2, r4]
  601b94:	e3a02000 	mov	r2, #0	; 0x0
  601b98:	e580200c 	str	r2, [r0, #12]
  601b9c:	e28c2040 	add	r2, ip, #64	; 0x40
  601ba0:	e284400c 	add	r4, r4, #12	; 0xc
  601ba4:	e28cc008 	add	ip, ip, #8	; 0x8
  601ba8:	e5804010 	str	r4, [r0, #16]
  601bac:	e5802008 	str	r2, [r0, #8]
  601bb0:	e580c000 	str	ip, [r0]
  601bb4:	e8bd0010 	pop	{r4}
  601bb8:	e12fff1e 	bx	lr
  601bbc:	00883920 	.word	0x00883920
  601bc0:	000015ac 	.word	0x000015ac
  601bc4:	000041b8 	.word	0x000041b8
