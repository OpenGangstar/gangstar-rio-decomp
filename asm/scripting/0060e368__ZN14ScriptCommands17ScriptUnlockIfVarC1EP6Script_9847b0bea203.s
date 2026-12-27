/* _ZN14ScriptCommands17ScriptUnlockIfVarC1EP6Script
 * ScriptCommands::ScriptUnlockIfVar::ScriptUnlockIfVar(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9505
 * Address: 0x0060e368  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9505
 * Status: analysis listing
 */

0060e368 <_ZN14ScriptCommands17ScriptUnlockIfVarC1EP6Script>:
  60e368:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e36c:	e59f403c 	ldr	r4, [pc, #60]	; 60e3b0 <_ZN14ScriptCommands17ScriptUnlockIfVarC1EP6Script+0x48>
  60e370:	e59fc03c 	ldr	ip, [pc, #60]	; 60e3b4 <_ZN14ScriptCommands17ScriptUnlockIfVarC1EP6Script+0x4c>
  60e374:	e3a02000 	mov	r2, #0	; 0x0
  60e378:	e08f4004 	add	r4, pc, r4
  60e37c:	e5801004 	str	r1, [r0, #4]
  60e380:	e580201c 	str	r2, [r0, #28]
  60e384:	e794c00c 	ldr	ip, [r4, ip]
  60e388:	e580200c 	str	r2, [r0, #12]
  60e38c:	e28c1040 	add	r1, ip, #64	; 0x40
  60e390:	e5802010 	str	r2, [r0, #16]
  60e394:	e28cc008 	add	ip, ip, #8	; 0x8
  60e398:	e5801008 	str	r1, [r0, #8]
  60e39c:	e580c000 	str	ip, [r0]
  60e3a0:	e5802014 	str	r2, [r0, #20]
  60e3a4:	e5802018 	str	r2, [r0, #24]
  60e3a8:	e8bd0010 	pop	{r4}
  60e3ac:	e12fff1e 	bx	lr
  60e3b0:	0087712c 	.word	0x0087712c
  60e3b4:	0000308c 	.word	0x0000308c
