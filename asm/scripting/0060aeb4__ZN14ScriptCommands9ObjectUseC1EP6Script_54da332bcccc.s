/* _ZN14ScriptCommands9ObjectUseC1EP6Script
 * ScriptCommands::ObjectUse::ObjectUse(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20175
 * Address: 0x0060aeb4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20175
 * Status: analysis listing
 */

0060aeb4 <_ZN14ScriptCommands9ObjectUseC1EP6Script>:
  60aeb4:	e59f2040 	ldr	r2, [pc, #64]	; 60aefc <_ZN14ScriptCommands9ObjectUseC1EP6Script+0x48>
  60aeb8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60aebc:	e59fc03c 	ldr	ip, [pc, #60]	; 60af00 <_ZN14ScriptCommands9ObjectUseC1EP6Script+0x4c>
  60aec0:	e59f403c 	ldr	r4, [pc, #60]	; 60af04 <_ZN14ScriptCommands9ObjectUseC1EP6Script+0x50>
  60aec4:	e08f2002 	add	r2, pc, r2
  60aec8:	e5801004 	str	r1, [r0, #4]
  60aecc:	e792c00c 	ldr	ip, [r2, ip]
  60aed0:	e7924004 	ldr	r4, [r2, r4]
  60aed4:	e3a02000 	mov	r2, #0	; 0x0
  60aed8:	e580200c 	str	r2, [r0, #12]
  60aedc:	e28c2040 	add	r2, ip, #64	; 0x40
  60aee0:	e284400c 	add	r4, r4, #12	; 0xc
  60aee4:	e28cc008 	add	ip, ip, #8	; 0x8
  60aee8:	e5804010 	str	r4, [r0, #16]
  60aeec:	e5802008 	str	r2, [r0, #8]
  60aef0:	e580c000 	str	ip, [r0]
  60aef4:	e8bd0010 	pop	{r4}
  60aef8:	e12fff1e 	bx	lr
  60aefc:	0087a5e0 	.word	0x0087a5e0
  60af00:	000019b0 	.word	0x000019b0
  60af04:	000041b8 	.word	0x000041b8
