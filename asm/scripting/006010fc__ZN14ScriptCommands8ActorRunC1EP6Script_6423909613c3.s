/* _ZN14ScriptCommands8ActorRunC1EP6Script
 * ScriptCommands::ActorRun::ActorRun(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28330
 * Address: 0x006010fc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28330
 * Status: analysis listing
 */

006010fc <_ZN14ScriptCommands8ActorRunC1EP6Script>:
  6010fc:	e59f2040 	ldr	r2, [pc, #64]	; 601144 <_ZN14ScriptCommands8ActorRunC1EP6Script+0x48>
  601100:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601104:	e59fc03c 	ldr	ip, [pc, #60]	; 601148 <_ZN14ScriptCommands8ActorRunC1EP6Script+0x4c>
  601108:	e59f403c 	ldr	r4, [pc, #60]	; 60114c <_ZN14ScriptCommands8ActorRunC1EP6Script+0x50>
  60110c:	e08f2002 	add	r2, pc, r2
  601110:	e5801004 	str	r1, [r0, #4]
  601114:	e792c00c 	ldr	ip, [r2, ip]
  601118:	e7924004 	ldr	r4, [r2, r4]
  60111c:	e3a02000 	mov	r2, #0	; 0x0
  601120:	e580200c 	str	r2, [r0, #12]
  601124:	e28c2040 	add	r2, ip, #64	; 0x40
  601128:	e284400c 	add	r4, r4, #12	; 0xc
  60112c:	e28cc008 	add	ip, ip, #8	; 0x8
  601130:	e5804010 	str	r4, [r0, #16]
  601134:	e5802008 	str	r2, [r0, #8]
  601138:	e580c000 	str	ip, [r0]
  60113c:	e8bd0010 	pop	{r4}
  601140:	e12fff1e 	bx	lr
  601144:	00884398 	.word	0x00884398
  601148:	00000b68 	.word	0x00000b68
  60114c:	000041b8 	.word	0x000041b8
