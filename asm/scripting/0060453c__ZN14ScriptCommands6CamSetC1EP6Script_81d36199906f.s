/* _ZN14ScriptCommands6CamSetC1EP6Script
 * ScriptCommands::CamSet::CamSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6418
 * Address: 0x0060453c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6418
 * Status: analysis listing
 */

0060453c <_ZN14ScriptCommands6CamSetC1EP6Script>:
  60453c:	e59f204c 	ldr	r2, [pc, #76]	; 604590 <_ZN14ScriptCommands6CamSetC1EP6Script+0x54>
  604540:	e92d0030 	push	{r4, r5}
  604544:	e59fc048 	ldr	ip, [pc, #72]	; 604594 <_ZN14ScriptCommands6CamSetC1EP6Script+0x58>
  604548:	e59f5048 	ldr	r5, [pc, #72]	; 604598 <_ZN14ScriptCommands6CamSetC1EP6Script+0x5c>
  60454c:	e08f2002 	add	r2, pc, r2
  604550:	e3a04000 	mov	r4, #0	; 0x0
  604554:	e5801004 	str	r1, [r0, #4]
  604558:	e792c00c 	ldr	ip, [r2, ip]
  60455c:	e7925005 	ldr	r5, [r2, r5]
  604560:	e580401c 	str	r4, [r0, #28]
  604564:	e28c2040 	add	r2, ip, #64	; 0x40
  604568:	e285500c 	add	r5, r5, #12	; 0xc
  60456c:	e28cc008 	add	ip, ip, #8	; 0x8
  604570:	e5805018 	str	r5, [r0, #24]
  604574:	e5802008 	str	r2, [r0, #8]
  604578:	e580c000 	str	ip, [r0]
  60457c:	e580400c 	str	r4, [r0, #12]
  604580:	e5c04014 	strb	r4, [r0, #20]
  604584:	e5805010 	str	r5, [r0, #16]
  604588:	e8bd0030 	pop	{r4, r5}
  60458c:	e12fff1e 	bx	lr
  604590:	00880f58 	.word	0x00880f58
  604594:	000044f8 	.word	0x000044f8
  604598:	000041b8 	.word	0x000041b8
