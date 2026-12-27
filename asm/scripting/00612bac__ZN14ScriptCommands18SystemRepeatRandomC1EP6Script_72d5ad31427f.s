/* _ZN14ScriptCommands18SystemRepeatRandomC1EP6Script
 * ScriptCommands::SystemRepeatRandom::SystemRepeatRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31405
 * Address: 0x00612bac  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31405
 * Status: analysis listing
 */

00612bac <_ZN14ScriptCommands18SystemRepeatRandomC1EP6Script>:
  612bac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612bb0:	e59f4038 	ldr	r4, [pc, #56]	; 612bf0 <_ZN14ScriptCommands18SystemRepeatRandomC1EP6Script+0x44>
  612bb4:	e59fc038 	ldr	ip, [pc, #56]	; 612bf4 <_ZN14ScriptCommands18SystemRepeatRandomC1EP6Script+0x48>
  612bb8:	e3a02000 	mov	r2, #0	; 0x0
  612bbc:	e08f4004 	add	r4, pc, r4
  612bc0:	e5801004 	str	r1, [r0, #4]
  612bc4:	e5802018 	str	r2, [r0, #24]
  612bc8:	e794c00c 	ldr	ip, [r4, ip]
  612bcc:	e580200c 	str	r2, [r0, #12]
  612bd0:	e28c1040 	add	r1, ip, #64	; 0x40
  612bd4:	e5802010 	str	r2, [r0, #16]
  612bd8:	e28cc008 	add	ip, ip, #8	; 0x8
  612bdc:	e5801008 	str	r1, [r0, #8]
  612be0:	e580c000 	str	ip, [r0]
  612be4:	e5802014 	str	r2, [r0, #20]
  612be8:	e8bd0010 	pop	{r4}
  612bec:	e12fff1e 	bx	lr
  612bf0:	008728e8 	.word	0x008728e8
  612bf4:	00003454 	.word	0x00003454
