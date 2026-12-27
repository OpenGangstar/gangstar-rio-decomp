/* _ZN14ScriptCommands11PlayerUnbuyC2EP6Script
 * ScriptCommands::PlayerUnbuy::PlayerUnbuy(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35080
 * Address: 0x0060d064  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35080
 * Status: analysis listing
 */

0060d064 <_ZN14ScriptCommands11PlayerUnbuyC2EP6Script>:
  60d064:	e59fc034 	ldr	ip, [pc, #52]	; 60d0a0 <_ZN14ScriptCommands11PlayerUnbuyC2EP6Script+0x3c>
  60d068:	e59f2034 	ldr	r2, [pc, #52]	; 60d0a4 <_ZN14ScriptCommands11PlayerUnbuyC2EP6Script+0x40>
  60d06c:	e08fc00c 	add	ip, pc, ip
  60d070:	e5801004 	str	r1, [r0, #4]
  60d074:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60d078:	e79c2002 	ldr	r2, [ip, r2]
  60d07c:	e3a04000 	mov	r4, #0	; 0x0
  60d080:	e5804010 	str	r4, [r0, #16]
  60d084:	e2821040 	add	r1, r2, #64	; 0x40
  60d088:	e580400c 	str	r4, [r0, #12]
  60d08c:	e2822008 	add	r2, r2, #8	; 0x8
  60d090:	e5801008 	str	r1, [r0, #8]
  60d094:	e5802000 	str	r2, [r0]
  60d098:	e8bd0010 	pop	{r4}
  60d09c:	e12fff1e 	bx	lr
  60d0a0:	00878438 	.word	0x00878438
  60d0a4:	00001a5c 	.word	0x00001a5c
