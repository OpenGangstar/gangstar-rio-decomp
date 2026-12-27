/* _ZN14ScriptCommands12ActorDriveToC1EP6Script
 * ScriptCommands::ActorDriveTo::ActorDriveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23978
 * Address: 0x005fd258  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23978
 * Status: analysis listing
 */

005fd258 <_ZN14ScriptCommands12ActorDriveToC1EP6Script>:
  5fd258:	e59f2044 	ldr	r2, [pc, #68]	; 5fd2a4 <_ZN14ScriptCommands12ActorDriveToC1EP6Script+0x4c>
  5fd25c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fd260:	e59fc040 	ldr	ip, [pc, #64]	; 5fd2a8 <_ZN14ScriptCommands12ActorDriveToC1EP6Script+0x50>
  5fd264:	e59f4040 	ldr	r4, [pc, #64]	; 5fd2ac <_ZN14ScriptCommands12ActorDriveToC1EP6Script+0x54>
  5fd268:	e08f2002 	add	r2, pc, r2
  5fd26c:	e5801004 	str	r1, [r0, #4]
  5fd270:	e792c00c 	ldr	ip, [r2, ip]
  5fd274:	e7924004 	ldr	r4, [r2, r4]
  5fd278:	e3a02000 	mov	r2, #0	; 0x0
  5fd27c:	e580200c 	str	r2, [r0, #12]
  5fd280:	e28c2040 	add	r2, ip, #64	; 0x40
  5fd284:	e284400c 	add	r4, r4, #12	; 0xc
  5fd288:	e28cc008 	add	ip, ip, #8	; 0x8
  5fd28c:	e5804014 	str	r4, [r0, #20]
  5fd290:	e5802008 	str	r2, [r0, #8]
  5fd294:	e580c000 	str	ip, [r0]
  5fd298:	e5804010 	str	r4, [r0, #16]
  5fd29c:	e8bd0010 	pop	{r4}
  5fd2a0:	e12fff1e 	bx	lr
  5fd2a4:	0088823c 	.word	0x0088823c
  5fd2a8:	00000704 	.word	0x00000704
  5fd2ac:	000041b8 	.word	0x000041b8
