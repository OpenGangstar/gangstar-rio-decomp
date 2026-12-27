/* _ZN14ScriptCommands11ActorReloadC2EP6Script
 * ScriptCommands::ActorReload::ActorReload(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25342
 * Address: 0x00600808  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25342
 * Status: analysis listing
 */

00600808 <_ZN14ScriptCommands11ActorReloadC2EP6Script>:
  600808:	e59f2040 	ldr	r2, [pc, #64]	; 600850 <_ZN14ScriptCommands11ActorReloadC2EP6Script+0x48>
  60080c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600810:	e59fc03c 	ldr	ip, [pc, #60]	; 600854 <_ZN14ScriptCommands11ActorReloadC2EP6Script+0x4c>
  600814:	e59f403c 	ldr	r4, [pc, #60]	; 600858 <_ZN14ScriptCommands11ActorReloadC2EP6Script+0x50>
  600818:	e08f2002 	add	r2, pc, r2
  60081c:	e5801004 	str	r1, [r0, #4]
  600820:	e792c00c 	ldr	ip, [r2, ip]
  600824:	e7924004 	ldr	r4, [r2, r4]
  600828:	e3a02000 	mov	r2, #0	; 0x0
  60082c:	e580200c 	str	r2, [r0, #12]
  600830:	e28c2040 	add	r2, ip, #64	; 0x40
  600834:	e284400c 	add	r4, r4, #12	; 0xc
  600838:	e28cc008 	add	ip, ip, #8	; 0x8
  60083c:	e5804010 	str	r4, [r0, #16]
  600840:	e5802008 	str	r2, [r0, #8]
  600844:	e580c000 	str	ip, [r0]
  600848:	e8bd0010 	pop	{r4}
  60084c:	e12fff1e 	bx	lr
  600850:	00884c8c 	.word	0x00884c8c
  600854:	000043b8 	.word	0x000043b8
  600858:	000041b8 	.word	0x000041b8
