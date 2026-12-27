/* _ZN14ScriptCommands12ActorCopStopC1EP6Script
 * ScriptCommands::ActorCopStop::ActorCopStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16867
 * Address: 0x005fe33c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16867
 * Status: analysis listing
 */

005fe33c <_ZN14ScriptCommands12ActorCopStopC1EP6Script>:
  5fe33c:	e59f2040 	ldr	r2, [pc, #64]	; 5fe384 <_ZN14ScriptCommands12ActorCopStopC1EP6Script+0x48>
  5fe340:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe344:	e59fc03c 	ldr	ip, [pc, #60]	; 5fe388 <_ZN14ScriptCommands12ActorCopStopC1EP6Script+0x4c>
  5fe348:	e59f403c 	ldr	r4, [pc, #60]	; 5fe38c <_ZN14ScriptCommands12ActorCopStopC1EP6Script+0x50>
  5fe34c:	e08f2002 	add	r2, pc, r2
  5fe350:	e5801004 	str	r1, [r0, #4]
  5fe354:	e792c00c 	ldr	ip, [r2, ip]
  5fe358:	e7924004 	ldr	r4, [r2, r4]
  5fe35c:	e3a02000 	mov	r2, #0	; 0x0
  5fe360:	e580200c 	str	r2, [r0, #12]
  5fe364:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe368:	e284400c 	add	r4, r4, #12	; 0xc
  5fe36c:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe370:	e5804010 	str	r4, [r0, #16]
  5fe374:	e5802008 	str	r2, [r0, #8]
  5fe378:	e580c000 	str	ip, [r0]
  5fe37c:	e8bd0010 	pop	{r4}
  5fe380:	e12fff1e 	bx	lr
  5fe384:	00887158 	.word	0x00887158
  5fe388:	00001d74 	.word	0x00001d74
  5fe38c:	000041b8 	.word	0x000041b8
