/* _ZN14ScriptCommands9ActorWalkC1EP6Script
 * ScriptCommands::ActorWalk::ActorWalk(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34632
 * Address: 0x00601214  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34632
 * Status: analysis listing
 */

00601214 <_ZN14ScriptCommands9ActorWalkC1EP6Script>:
  601214:	e59f2040 	ldr	r2, [pc, #64]	; 60125c <_ZN14ScriptCommands9ActorWalkC1EP6Script+0x48>
  601218:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60121c:	e59fc03c 	ldr	ip, [pc, #60]	; 601260 <_ZN14ScriptCommands9ActorWalkC1EP6Script+0x4c>
  601220:	e59f403c 	ldr	r4, [pc, #60]	; 601264 <_ZN14ScriptCommands9ActorWalkC1EP6Script+0x50>
  601224:	e08f2002 	add	r2, pc, r2
  601228:	e5801004 	str	r1, [r0, #4]
  60122c:	e792c00c 	ldr	ip, [r2, ip]
  601230:	e7924004 	ldr	r4, [r2, r4]
  601234:	e3a02000 	mov	r2, #0	; 0x0
  601238:	e580200c 	str	r2, [r0, #12]
  60123c:	e28c2040 	add	r2, ip, #64	; 0x40
  601240:	e284400c 	add	r4, r4, #12	; 0xc
  601244:	e28cc008 	add	ip, ip, #8	; 0x8
  601248:	e5804010 	str	r4, [r0, #16]
  60124c:	e5802008 	str	r2, [r0, #8]
  601250:	e580c000 	str	ip, [r0]
  601254:	e8bd0010 	pop	{r4}
  601258:	e12fff1e 	bx	lr
  60125c:	00884280 	.word	0x00884280
  601260:	0000147c 	.word	0x0000147c
  601264:	000041b8 	.word	0x000041b8
