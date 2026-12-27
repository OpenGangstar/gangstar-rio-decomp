/* _ZN14ScriptCommands14MissionStoreIDC2EP6Script
 * ScriptCommands::MissionStoreID::MissionStoreID(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12579
 * Address: 0x00607620  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12579
 * Status: analysis listing
 */

00607620 <_ZN14ScriptCommands14MissionStoreIDC2EP6Script>:
  607620:	e59fc034 	ldr	ip, [pc, #52]	; 60765c <_ZN14ScriptCommands14MissionStoreIDC2EP6Script+0x3c>
  607624:	e59f2034 	ldr	r2, [pc, #52]	; 607660 <_ZN14ScriptCommands14MissionStoreIDC2EP6Script+0x40>
  607628:	e08fc00c 	add	ip, pc, ip
  60762c:	e5801004 	str	r1, [r0, #4]
  607630:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  607634:	e79c2002 	ldr	r2, [ip, r2]
  607638:	e3a04000 	mov	r4, #0	; 0x0
  60763c:	e5804010 	str	r4, [r0, #16]
  607640:	e2821040 	add	r1, r2, #64	; 0x40
  607644:	e580400c 	str	r4, [r0, #12]
  607648:	e2822008 	add	r2, r2, #8	; 0x8
  60764c:	e5801008 	str	r1, [r0, #8]
  607650:	e5802000 	str	r2, [r0]
  607654:	e8bd0010 	pop	{r4}
  607658:	e12fff1e 	bx	lr
  60765c:	0087de7c 	.word	0x0087de7c
  607660:	00002068 	.word	0x00002068
