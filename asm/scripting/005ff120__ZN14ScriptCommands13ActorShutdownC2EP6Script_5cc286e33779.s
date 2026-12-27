/* _ZN14ScriptCommands13ActorShutdownC2EP6Script
 * ScriptCommands::ActorShutdown::ActorShutdown(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20520
 * Address: 0x005ff120  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20520
 * Status: analysis listing
 */

005ff120 <_ZN14ScriptCommands13ActorShutdownC2EP6Script>:
  5ff120:	e59f2040 	ldr	r2, [pc, #64]	; 5ff168 <_ZN14ScriptCommands13ActorShutdownC2EP6Script+0x48>
  5ff124:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5ff128:	e59fc03c 	ldr	ip, [pc, #60]	; 5ff16c <_ZN14ScriptCommands13ActorShutdownC2EP6Script+0x4c>
  5ff12c:	e59f403c 	ldr	r4, [pc, #60]	; 5ff170 <_ZN14ScriptCommands13ActorShutdownC2EP6Script+0x50>
  5ff130:	e08f2002 	add	r2, pc, r2
  5ff134:	e5801004 	str	r1, [r0, #4]
  5ff138:	e792c00c 	ldr	ip, [r2, ip]
  5ff13c:	e7924004 	ldr	r4, [r2, r4]
  5ff140:	e3a02000 	mov	r2, #0	; 0x0
  5ff144:	e580200c 	str	r2, [r0, #12]
  5ff148:	e28c2040 	add	r2, ip, #64	; 0x40
  5ff14c:	e284400c 	add	r4, r4, #12	; 0xc
  5ff150:	e28cc008 	add	ip, ip, #8	; 0x8
  5ff154:	e5804010 	str	r4, [r0, #16]
  5ff158:	e5802008 	str	r2, [r0, #8]
  5ff15c:	e580c000 	str	ip, [r0]
  5ff160:	e8bd0010 	pop	{r4}
  5ff164:	e12fff1e 	bx	lr
  5ff168:	00886374 	.word	0x00886374
  5ff16c:	000019c0 	.word	0x000019c0
  5ff170:	000041b8 	.word	0x000041b8
