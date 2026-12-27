/* _ZN14ScriptCommands10ScriptLockC1EP6Script
 * ScriptCommands::ScriptLock::ScriptLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27140
 * Address: 0x0060dd34  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27140
 * Status: analysis listing
 */

0060dd34 <_ZN14ScriptCommands10ScriptLockC1EP6Script>:
  60dd34:	e59fc034 	ldr	ip, [pc, #52]	; 60dd70 <_ZN14ScriptCommands10ScriptLockC1EP6Script+0x3c>
  60dd38:	e59f2034 	ldr	r2, [pc, #52]	; 60dd74 <_ZN14ScriptCommands10ScriptLockC1EP6Script+0x40>
  60dd3c:	e08fc00c 	add	ip, pc, ip
  60dd40:	e5801004 	str	r1, [r0, #4]
  60dd44:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60dd48:	e79c2002 	ldr	r2, [ip, r2]
  60dd4c:	e3a04000 	mov	r4, #0	; 0x0
  60dd50:	e5804010 	str	r4, [r0, #16]
  60dd54:	e2821040 	add	r1, r2, #64	; 0x40
  60dd58:	e580400c 	str	r4, [r0, #12]
  60dd5c:	e2822008 	add	r2, r2, #8	; 0x8
  60dd60:	e5801008 	str	r1, [r0, #8]
  60dd64:	e5802000 	str	r2, [r0]
  60dd68:	e8bd0010 	pop	{r4}
  60dd6c:	e12fff1e 	bx	lr
  60dd70:	00877768 	.word	0x00877768
  60dd74:	00000cdc 	.word	0x00000cdc
