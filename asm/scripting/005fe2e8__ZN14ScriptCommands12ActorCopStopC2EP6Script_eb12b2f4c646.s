/* _ZN14ScriptCommands12ActorCopStopC2EP6Script
 * ScriptCommands::ActorCopStop::ActorCopStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35381
 * Address: 0x005fe2e8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35381
 * Status: analysis listing
 */

005fe2e8 <_ZN14ScriptCommands12ActorCopStopC2EP6Script>:
  5fe2e8:	e59f2040 	ldr	r2, [pc, #64]	; 5fe330 <_ZN14ScriptCommands12ActorCopStopC2EP6Script+0x48>
  5fe2ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe2f0:	e59fc03c 	ldr	ip, [pc, #60]	; 5fe334 <_ZN14ScriptCommands12ActorCopStopC2EP6Script+0x4c>
  5fe2f4:	e59f403c 	ldr	r4, [pc, #60]	; 5fe338 <_ZN14ScriptCommands12ActorCopStopC2EP6Script+0x50>
  5fe2f8:	e08f2002 	add	r2, pc, r2
  5fe2fc:	e5801004 	str	r1, [r0, #4]
  5fe300:	e792c00c 	ldr	ip, [r2, ip]
  5fe304:	e7924004 	ldr	r4, [r2, r4]
  5fe308:	e3a02000 	mov	r2, #0	; 0x0
  5fe30c:	e580200c 	str	r2, [r0, #12]
  5fe310:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe314:	e284400c 	add	r4, r4, #12	; 0xc
  5fe318:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe31c:	e5804010 	str	r4, [r0, #16]
  5fe320:	e5802008 	str	r2, [r0, #8]
  5fe324:	e580c000 	str	ip, [r0]
  5fe328:	e8bd0010 	pop	{r4}
  5fe32c:	e12fff1e 	bx	lr
  5fe330:	008871ac 	.word	0x008871ac
  5fe334:	00001d74 	.word	0x00001d74
  5fe338:	000041b8 	.word	0x000041b8
