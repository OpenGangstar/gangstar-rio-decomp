/* _ZN14ScriptCommands12SystemRandomC2EP6Script
 * ScriptCommands::SystemRandom::SystemRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2773
 * Address: 0x00612a3c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2773
 * Status: analysis listing
 */

00612a3c <_ZN14ScriptCommands12SystemRandomC2EP6Script>:
  612a3c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612a40:	e59f4038 	ldr	r4, [pc, #56]	; 612a80 <_ZN14ScriptCommands12SystemRandomC2EP6Script+0x44>
  612a44:	e59fc038 	ldr	ip, [pc, #56]	; 612a84 <_ZN14ScriptCommands12SystemRandomC2EP6Script+0x48>
  612a48:	e3a02000 	mov	r2, #0	; 0x0
  612a4c:	e08f4004 	add	r4, pc, r4
  612a50:	e5801004 	str	r1, [r0, #4]
  612a54:	e5802018 	str	r2, [r0, #24]
  612a58:	e794c00c 	ldr	ip, [r4, ip]
  612a5c:	e580200c 	str	r2, [r0, #12]
  612a60:	e28c1040 	add	r1, ip, #64	; 0x40
  612a64:	e5802010 	str	r2, [r0, #16]
  612a68:	e28cc008 	add	ip, ip, #8	; 0x8
  612a6c:	e5801008 	str	r1, [r0, #8]
  612a70:	e580c000 	str	ip, [r0]
  612a74:	e5802014 	str	r2, [r0, #20]
  612a78:	e8bd0010 	pop	{r4}
  612a7c:	e12fff1e 	bx	lr
  612a80:	00872a58 	.word	0x00872a58
  612a84:	000047f4 	.word	0x000047f4
