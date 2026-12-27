/* _ZN14ScriptCommands9ActorStopC1EP6Script
 * ScriptCommands::ActorStop::ActorStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6420
 * Address: 0x00601348  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6420
 * Status: analysis listing
 */

00601348 <_ZN14ScriptCommands9ActorStopC1EP6Script>:
  601348:	e59f2040 	ldr	r2, [pc, #64]	; 601390 <_ZN14ScriptCommands9ActorStopC1EP6Script+0x48>
  60134c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601350:	e59fc03c 	ldr	ip, [pc, #60]	; 601394 <_ZN14ScriptCommands9ActorStopC1EP6Script+0x4c>
  601354:	e59f403c 	ldr	r4, [pc, #60]	; 601398 <_ZN14ScriptCommands9ActorStopC1EP6Script+0x50>
  601358:	e08f2002 	add	r2, pc, r2
  60135c:	e5801004 	str	r1, [r0, #4]
  601360:	e792c00c 	ldr	ip, [r2, ip]
  601364:	e7924004 	ldr	r4, [r2, r4]
  601368:	e3a02000 	mov	r2, #0	; 0x0
  60136c:	e580200c 	str	r2, [r0, #12]
  601370:	e28c2040 	add	r2, ip, #64	; 0x40
  601374:	e284400c 	add	r4, r4, #12	; 0xc
  601378:	e28cc008 	add	ip, ip, #8	; 0x8
  60137c:	e5804010 	str	r4, [r0, #16]
  601380:	e5802008 	str	r2, [r0, #8]
  601384:	e580c000 	str	ip, [r0]
  601388:	e8bd0010 	pop	{r4}
  60138c:	e12fff1e 	bx	lr
  601390:	0088414c 	.word	0x0088414c
  601394:	00004364 	.word	0x00004364
  601398:	000041b8 	.word	0x000041b8
