/* _ZN14ScriptCommands9ActorStopC2EP6Script
 * ScriptCommands::ActorStop::ActorStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27765
 * Address: 0x006012f4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27765
 * Status: analysis listing
 */

006012f4 <_ZN14ScriptCommands9ActorStopC2EP6Script>:
  6012f4:	e59f2040 	ldr	r2, [pc, #64]	; 60133c <_ZN14ScriptCommands9ActorStopC2EP6Script+0x48>
  6012f8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6012fc:	e59fc03c 	ldr	ip, [pc, #60]	; 601340 <_ZN14ScriptCommands9ActorStopC2EP6Script+0x4c>
  601300:	e59f403c 	ldr	r4, [pc, #60]	; 601344 <_ZN14ScriptCommands9ActorStopC2EP6Script+0x50>
  601304:	e08f2002 	add	r2, pc, r2
  601308:	e5801004 	str	r1, [r0, #4]
  60130c:	e792c00c 	ldr	ip, [r2, ip]
  601310:	e7924004 	ldr	r4, [r2, r4]
  601314:	e3a02000 	mov	r2, #0	; 0x0
  601318:	e580200c 	str	r2, [r0, #12]
  60131c:	e28c2040 	add	r2, ip, #64	; 0x40
  601320:	e284400c 	add	r4, r4, #12	; 0xc
  601324:	e28cc008 	add	ip, ip, #8	; 0x8
  601328:	e5804010 	str	r4, [r0, #16]
  60132c:	e5802008 	str	r2, [r0, #8]
  601330:	e580c000 	str	ip, [r0]
  601334:	e8bd0010 	pop	{r4}
  601338:	e12fff1e 	bx	lr
  60133c:	008841a0 	.word	0x008841a0
  601340:	00004364 	.word	0x00004364
  601344:	000041b8 	.word	0x000041b8
