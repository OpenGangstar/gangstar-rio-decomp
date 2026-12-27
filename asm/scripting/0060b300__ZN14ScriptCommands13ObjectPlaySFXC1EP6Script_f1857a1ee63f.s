/* _ZN14ScriptCommands13ObjectPlaySFXC1EP6Script
 * ScriptCommands::ObjectPlaySFX::ObjectPlaySFX(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26828
 * Address: 0x0060b300  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26828
 * Status: analysis listing
 */

0060b300 <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script>:
  60b300:	e59f2044 	ldr	r2, [pc, #68]	; 60b34c <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script+0x4c>
  60b304:	e92d0030 	push	{r4, r5}
  60b308:	e59fc040 	ldr	ip, [pc, #64]	; 60b350 <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script+0x50>
  60b30c:	e59f4040 	ldr	r4, [pc, #64]	; 60b354 <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script+0x54>
  60b310:	e08f2002 	add	r2, pc, r2
  60b314:	e3a05000 	mov	r5, #0	; 0x0
  60b318:	e5801004 	str	r1, [r0, #4]
  60b31c:	e792c00c 	ldr	ip, [r2, ip]
  60b320:	e7924004 	ldr	r4, [r2, r4]
  60b324:	e5805010 	str	r5, [r0, #16]
  60b328:	e28c2040 	add	r2, ip, #64	; 0x40
  60b32c:	e284400c 	add	r4, r4, #12	; 0xc
  60b330:	e28cc008 	add	ip, ip, #8	; 0x8
  60b334:	e5804014 	str	r4, [r0, #20]
  60b338:	e5802008 	str	r2, [r0, #8]
  60b33c:	e580c000 	str	ip, [r0]
  60b340:	e580500c 	str	r5, [r0, #12]
  60b344:	e8bd0030 	pop	{r4, r5}
  60b348:	e12fff1e 	bx	lr
  60b34c:	0087a194 	.word	0x0087a194
  60b350:	00000eac 	.word	0x00000eac
  60b354:	000041b8 	.word	0x000041b8
