/* _ZN14ScriptCommands12ActorDriveToC2EP6Script
 * ScriptCommands::ActorDriveTo::ActorDriveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25590
 * Address: 0x005fd200  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25590
 * Status: analysis listing
 */

005fd200 <_ZN14ScriptCommands12ActorDriveToC2EP6Script>:
  5fd200:	e59f2044 	ldr	r2, [pc, #68]	; 5fd24c <_ZN14ScriptCommands12ActorDriveToC2EP6Script+0x4c>
  5fd204:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fd208:	e59fc040 	ldr	ip, [pc, #64]	; 5fd250 <_ZN14ScriptCommands12ActorDriveToC2EP6Script+0x50>
  5fd20c:	e59f4040 	ldr	r4, [pc, #64]	; 5fd254 <_ZN14ScriptCommands12ActorDriveToC2EP6Script+0x54>
  5fd210:	e08f2002 	add	r2, pc, r2
  5fd214:	e5801004 	str	r1, [r0, #4]
  5fd218:	e792c00c 	ldr	ip, [r2, ip]
  5fd21c:	e7924004 	ldr	r4, [r2, r4]
  5fd220:	e3a02000 	mov	r2, #0	; 0x0
  5fd224:	e580200c 	str	r2, [r0, #12]
  5fd228:	e28c2040 	add	r2, ip, #64	; 0x40
  5fd22c:	e284400c 	add	r4, r4, #12	; 0xc
  5fd230:	e28cc008 	add	ip, ip, #8	; 0x8
  5fd234:	e5804014 	str	r4, [r0, #20]
  5fd238:	e5802008 	str	r2, [r0, #8]
  5fd23c:	e580c000 	str	ip, [r0]
  5fd240:	e5804010 	str	r4, [r0, #16]
  5fd244:	e8bd0010 	pop	{r4}
  5fd248:	e12fff1e 	bx	lr
  5fd24c:	00888294 	.word	0x00888294
  5fd250:	00000704 	.word	0x00000704
  5fd254:	000041b8 	.word	0x000041b8
