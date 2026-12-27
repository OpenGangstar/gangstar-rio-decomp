/* _ZN14ScriptCommands11ActorReloadC1EP6Script
 * ScriptCommands::ActorReload::ActorReload(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11954
 * Address: 0x0060085c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11954
 * Status: analysis listing
 */

0060085c <_ZN14ScriptCommands11ActorReloadC1EP6Script>:
  60085c:	e59f2040 	ldr	r2, [pc, #64]	; 6008a4 <_ZN14ScriptCommands11ActorReloadC1EP6Script+0x48>
  600860:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600864:	e59fc03c 	ldr	ip, [pc, #60]	; 6008a8 <_ZN14ScriptCommands11ActorReloadC1EP6Script+0x4c>
  600868:	e59f403c 	ldr	r4, [pc, #60]	; 6008ac <_ZN14ScriptCommands11ActorReloadC1EP6Script+0x50>
  60086c:	e08f2002 	add	r2, pc, r2
  600870:	e5801004 	str	r1, [r0, #4]
  600874:	e792c00c 	ldr	ip, [r2, ip]
  600878:	e7924004 	ldr	r4, [r2, r4]
  60087c:	e3a02000 	mov	r2, #0	; 0x0
  600880:	e580200c 	str	r2, [r0, #12]
  600884:	e28c2040 	add	r2, ip, #64	; 0x40
  600888:	e284400c 	add	r4, r4, #12	; 0xc
  60088c:	e28cc008 	add	ip, ip, #8	; 0x8
  600890:	e5804010 	str	r4, [r0, #16]
  600894:	e5802008 	str	r2, [r0, #8]
  600898:	e580c000 	str	ip, [r0]
  60089c:	e8bd0010 	pop	{r4}
  6008a0:	e12fff1e 	bx	lr
  6008a4:	00884c38 	.word	0x00884c38
  6008a8:	000043b8 	.word	0x000043b8
  6008ac:	000041b8 	.word	0x000041b8
