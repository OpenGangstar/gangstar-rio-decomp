/* _ZN14ScriptCommands12SystemRandomC1EP6Script
 * ScriptCommands::SystemRandom::SystemRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22628
 * Address: 0x00612a88  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22628
 * Status: analysis listing
 */

00612a88 <_ZN14ScriptCommands12SystemRandomC1EP6Script>:
  612a88:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612a8c:	e59f4038 	ldr	r4, [pc, #56]	; 612acc <_ZN14ScriptCommands12SystemRandomC1EP6Script+0x44>
  612a90:	e59fc038 	ldr	ip, [pc, #56]	; 612ad0 <_ZN14ScriptCommands12SystemRandomC1EP6Script+0x48>
  612a94:	e3a02000 	mov	r2, #0	; 0x0
  612a98:	e08f4004 	add	r4, pc, r4
  612a9c:	e5801004 	str	r1, [r0, #4]
  612aa0:	e5802018 	str	r2, [r0, #24]
  612aa4:	e794c00c 	ldr	ip, [r4, ip]
  612aa8:	e580200c 	str	r2, [r0, #12]
  612aac:	e28c1040 	add	r1, ip, #64	; 0x40
  612ab0:	e5802010 	str	r2, [r0, #16]
  612ab4:	e28cc008 	add	ip, ip, #8	; 0x8
  612ab8:	e5801008 	str	r1, [r0, #8]
  612abc:	e580c000 	str	ip, [r0]
  612ac0:	e5802014 	str	r2, [r0, #20]
  612ac4:	e8bd0010 	pop	{r4}
  612ac8:	e12fff1e 	bx	lr
  612acc:	00872a0c 	.word	0x00872a0c
  612ad0:	000047f4 	.word	0x000047f4
