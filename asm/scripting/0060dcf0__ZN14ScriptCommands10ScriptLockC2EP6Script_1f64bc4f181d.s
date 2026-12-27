/* _ZN14ScriptCommands10ScriptLockC2EP6Script
 * ScriptCommands::ScriptLock::ScriptLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22563
 * Address: 0x0060dcf0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22563
 * Status: analysis listing
 */

0060dcf0 <_ZN14ScriptCommands10ScriptLockC2EP6Script>:
  60dcf0:	e59fc034 	ldr	ip, [pc, #52]	; 60dd2c <_ZN14ScriptCommands10ScriptLockC2EP6Script+0x3c>
  60dcf4:	e59f2034 	ldr	r2, [pc, #52]	; 60dd30 <_ZN14ScriptCommands10ScriptLockC2EP6Script+0x40>
  60dcf8:	e08fc00c 	add	ip, pc, ip
  60dcfc:	e5801004 	str	r1, [r0, #4]
  60dd00:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60dd04:	e79c2002 	ldr	r2, [ip, r2]
  60dd08:	e3a04000 	mov	r4, #0	; 0x0
  60dd0c:	e5804010 	str	r4, [r0, #16]
  60dd10:	e2821040 	add	r1, r2, #64	; 0x40
  60dd14:	e580400c 	str	r4, [r0, #12]
  60dd18:	e2822008 	add	r2, r2, #8	; 0x8
  60dd1c:	e5801008 	str	r1, [r0, #8]
  60dd20:	e5802000 	str	r2, [r0]
  60dd24:	e8bd0010 	pop	{r4}
  60dd28:	e12fff1e 	bx	lr
  60dd2c:	008777ac 	.word	0x008777ac
  60dd30:	00000cdc 	.word	0x00000cdc
