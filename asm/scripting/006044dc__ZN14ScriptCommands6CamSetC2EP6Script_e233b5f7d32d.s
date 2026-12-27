/* _ZN14ScriptCommands6CamSetC2EP6Script
 * ScriptCommands::CamSet::CamSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34829
 * Address: 0x006044dc  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34829
 * Status: analysis listing
 */

006044dc <_ZN14ScriptCommands6CamSetC2EP6Script>:
  6044dc:	e59f204c 	ldr	r2, [pc, #76]	; 604530 <_ZN14ScriptCommands6CamSetC2EP6Script+0x54>
  6044e0:	e92d0030 	push	{r4, r5}
  6044e4:	e59fc048 	ldr	ip, [pc, #72]	; 604534 <_ZN14ScriptCommands6CamSetC2EP6Script+0x58>
  6044e8:	e59f5048 	ldr	r5, [pc, #72]	; 604538 <_ZN14ScriptCommands6CamSetC2EP6Script+0x5c>
  6044ec:	e08f2002 	add	r2, pc, r2
  6044f0:	e3a04000 	mov	r4, #0	; 0x0
  6044f4:	e5801004 	str	r1, [r0, #4]
  6044f8:	e792c00c 	ldr	ip, [r2, ip]
  6044fc:	e7925005 	ldr	r5, [r2, r5]
  604500:	e580401c 	str	r4, [r0, #28]
  604504:	e28c2040 	add	r2, ip, #64	; 0x40
  604508:	e285500c 	add	r5, r5, #12	; 0xc
  60450c:	e28cc008 	add	ip, ip, #8	; 0x8
  604510:	e5805018 	str	r5, [r0, #24]
  604514:	e5802008 	str	r2, [r0, #8]
  604518:	e580c000 	str	ip, [r0]
  60451c:	e580400c 	str	r4, [r0, #12]
  604520:	e5c04014 	strb	r4, [r0, #20]
  604524:	e5805010 	str	r5, [r0, #16]
  604528:	e8bd0030 	pop	{r4, r5}
  60452c:	e12fff1e 	bx	lr
  604530:	00880fb8 	.word	0x00880fb8
  604534:	000044f8 	.word	0x000044f8
  604538:	000041b8 	.word	0x000041b8
