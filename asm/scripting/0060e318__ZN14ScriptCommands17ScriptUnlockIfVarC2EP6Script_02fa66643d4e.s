/* _ZN14ScriptCommands17ScriptUnlockIfVarC2EP6Script
 * ScriptCommands::ScriptUnlockIfVar::ScriptUnlockIfVar(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31785
 * Address: 0x0060e318  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31785
 * Status: analysis listing
 */

0060e318 <_ZN14ScriptCommands17ScriptUnlockIfVarC2EP6Script>:
  60e318:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e31c:	e59f403c 	ldr	r4, [pc, #60]	; 60e360 <_ZN14ScriptCommands17ScriptUnlockIfVarC2EP6Script+0x48>
  60e320:	e59fc03c 	ldr	ip, [pc, #60]	; 60e364 <_ZN14ScriptCommands17ScriptUnlockIfVarC2EP6Script+0x4c>
  60e324:	e3a02000 	mov	r2, #0	; 0x0
  60e328:	e08f4004 	add	r4, pc, r4
  60e32c:	e5801004 	str	r1, [r0, #4]
  60e330:	e580201c 	str	r2, [r0, #28]
  60e334:	e794c00c 	ldr	ip, [r4, ip]
  60e338:	e580200c 	str	r2, [r0, #12]
  60e33c:	e28c1040 	add	r1, ip, #64	; 0x40
  60e340:	e5802010 	str	r2, [r0, #16]
  60e344:	e28cc008 	add	ip, ip, #8	; 0x8
  60e348:	e5801008 	str	r1, [r0, #8]
  60e34c:	e580c000 	str	ip, [r0]
  60e350:	e5802014 	str	r2, [r0, #20]
  60e354:	e5802018 	str	r2, [r0, #24]
  60e358:	e8bd0010 	pop	{r4}
  60e35c:	e12fff1e 	bx	lr
  60e360:	0087717c 	.word	0x0087717c
  60e364:	0000308c 	.word	0x0000308c
