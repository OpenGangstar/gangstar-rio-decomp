/* _ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script
 * ScriptCommands::ObjectSetBehavior::ObjectSetBehavior(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13725
 * Address: 0x00609604  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13725
 * Status: analysis listing
 */

00609604 <_ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script>:
  609604:	e59f2044 	ldr	r2, [pc, #68]	; 609650 <_ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script+0x4c>
  609608:	e92d0030 	push	{r4, r5}
  60960c:	e59fc040 	ldr	ip, [pc, #64]	; 609654 <_ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script+0x50>
  609610:	e59f4040 	ldr	r4, [pc, #64]	; 609658 <_ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script+0x54>
  609614:	e08f2002 	add	r2, pc, r2
  609618:	e3a05000 	mov	r5, #0	; 0x0
  60961c:	e5801004 	str	r1, [r0, #4]
  609620:	e792c00c 	ldr	ip, [r2, ip]
  609624:	e7924004 	ldr	r4, [r2, r4]
  609628:	e5805010 	str	r5, [r0, #16]
  60962c:	e28c2040 	add	r2, ip, #64	; 0x40
  609630:	e284400c 	add	r4, r4, #12	; 0xc
  609634:	e28cc008 	add	ip, ip, #8	; 0x8
  609638:	e5804014 	str	r4, [r0, #20]
  60963c:	e5802008 	str	r2, [r0, #8]
  609640:	e580c000 	str	ip, [r0]
  609644:	e580500c 	str	r5, [r0, #12]
  609648:	e8bd0030 	pop	{r4, r5}
  60964c:	e12fff1e 	bx	lr
  609650:	0087be90 	.word	0x0087be90
  609654:	00003980 	.word	0x00003980
  609658:	000041b8 	.word	0x000041b8
