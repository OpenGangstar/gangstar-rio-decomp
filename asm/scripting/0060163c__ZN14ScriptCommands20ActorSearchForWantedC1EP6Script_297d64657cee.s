/* _ZN14ScriptCommands20ActorSearchForWantedC1EP6Script
 * ScriptCommands::ActorSearchForWanted::ActorSearchForWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4961
 * Address: 0x0060163c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4961
 * Status: analysis listing
 */

0060163c <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script>:
  60163c:	e59f2040 	ldr	r2, [pc, #64]	; 601684 <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script+0x48>
  601640:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601644:	e59fc03c 	ldr	ip, [pc, #60]	; 601688 <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script+0x4c>
  601648:	e59f403c 	ldr	r4, [pc, #60]	; 60168c <_ZN14ScriptCommands20ActorSearchForWantedC1EP6Script+0x50>
  60164c:	e08f2002 	add	r2, pc, r2
  601650:	e5801004 	str	r1, [r0, #4]
  601654:	e792c00c 	ldr	ip, [r2, ip]
  601658:	e7924004 	ldr	r4, [r2, r4]
  60165c:	e3a02000 	mov	r2, #0	; 0x0
  601660:	e580200c 	str	r2, [r0, #12]
  601664:	e28c2040 	add	r2, ip, #64	; 0x40
  601668:	e284400c 	add	r4, r4, #12	; 0xc
  60166c:	e28cc008 	add	ip, ip, #8	; 0x8
  601670:	e5804010 	str	r4, [r0, #16]
  601674:	e5802008 	str	r2, [r0, #8]
  601678:	e580c000 	str	ip, [r0]
  60167c:	e8bd0010 	pop	{r4}
  601680:	e12fff1e 	bx	lr
  601684:	00883e58 	.word	0x00883e58
  601688:	000013c8 	.word	0x000013c8
  60168c:	000041b8 	.word	0x000041b8
