/* _ZN14ScriptCommands8ActorRunC2EP6Script
 * ScriptCommands::ActorRun::ActorRun(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34063
 * Address: 0x006010a8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34063
 * Status: analysis listing
 */

006010a8 <_ZN14ScriptCommands8ActorRunC2EP6Script>:
  6010a8:	e59f2040 	ldr	r2, [pc, #64]	; 6010f0 <_ZN14ScriptCommands8ActorRunC2EP6Script+0x48>
  6010ac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6010b0:	e59fc03c 	ldr	ip, [pc, #60]	; 6010f4 <_ZN14ScriptCommands8ActorRunC2EP6Script+0x4c>
  6010b4:	e59f403c 	ldr	r4, [pc, #60]	; 6010f8 <_ZN14ScriptCommands8ActorRunC2EP6Script+0x50>
  6010b8:	e08f2002 	add	r2, pc, r2
  6010bc:	e5801004 	str	r1, [r0, #4]
  6010c0:	e792c00c 	ldr	ip, [r2, ip]
  6010c4:	e7924004 	ldr	r4, [r2, r4]
  6010c8:	e3a02000 	mov	r2, #0	; 0x0
  6010cc:	e580200c 	str	r2, [r0, #12]
  6010d0:	e28c2040 	add	r2, ip, #64	; 0x40
  6010d4:	e284400c 	add	r4, r4, #12	; 0xc
  6010d8:	e28cc008 	add	ip, ip, #8	; 0x8
  6010dc:	e5804010 	str	r4, [r0, #16]
  6010e0:	e5802008 	str	r2, [r0, #8]
  6010e4:	e580c000 	str	ip, [r0]
  6010e8:	e8bd0010 	pop	{r4}
  6010ec:	e12fff1e 	bx	lr
  6010f0:	008843ec 	.word	0x008843ec
  6010f4:	00000b68 	.word	0x00000b68
  6010f8:	000041b8 	.word	0x000041b8
