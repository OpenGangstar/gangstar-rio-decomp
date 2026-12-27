/* _ZN14ScriptCommands14MissionStoreIDC1EP6Script
 * ScriptCommands::MissionStoreID::MissionStoreID(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16188
 * Address: 0x00607664  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16188
 * Status: analysis listing
 */

00607664 <_ZN14ScriptCommands14MissionStoreIDC1EP6Script>:
  607664:	e59fc034 	ldr	ip, [pc, #52]	; 6076a0 <_ZN14ScriptCommands14MissionStoreIDC1EP6Script+0x3c>
  607668:	e59f2034 	ldr	r2, [pc, #52]	; 6076a4 <_ZN14ScriptCommands14MissionStoreIDC1EP6Script+0x40>
  60766c:	e08fc00c 	add	ip, pc, ip
  607670:	e5801004 	str	r1, [r0, #4]
  607674:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  607678:	e79c2002 	ldr	r2, [ip, r2]
  60767c:	e3a04000 	mov	r4, #0	; 0x0
  607680:	e5804010 	str	r4, [r0, #16]
  607684:	e2821040 	add	r1, r2, #64	; 0x40
  607688:	e580400c 	str	r4, [r0, #12]
  60768c:	e2822008 	add	r2, r2, #8	; 0x8
  607690:	e5801008 	str	r1, [r0, #8]
  607694:	e5802000 	str	r2, [r0]
  607698:	e8bd0010 	pop	{r4}
  60769c:	e12fff1e 	bx	lr
  6076a0:	0087de38 	.word	0x0087de38
  6076a4:	00002068 	.word	0x00002068
