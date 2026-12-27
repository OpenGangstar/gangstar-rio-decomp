/* _ZN14ScriptCommands9ObjectUseC2EP6Script
 * ScriptCommands::ObjectUse::ObjectUse(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14605
 * Address: 0x0060ae60  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14605
 * Status: analysis listing
 */

0060ae60 <_ZN14ScriptCommands9ObjectUseC2EP6Script>:
  60ae60:	e59f2040 	ldr	r2, [pc, #64]	; 60aea8 <_ZN14ScriptCommands9ObjectUseC2EP6Script+0x48>
  60ae64:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60ae68:	e59fc03c 	ldr	ip, [pc, #60]	; 60aeac <_ZN14ScriptCommands9ObjectUseC2EP6Script+0x4c>
  60ae6c:	e59f403c 	ldr	r4, [pc, #60]	; 60aeb0 <_ZN14ScriptCommands9ObjectUseC2EP6Script+0x50>
  60ae70:	e08f2002 	add	r2, pc, r2
  60ae74:	e5801004 	str	r1, [r0, #4]
  60ae78:	e792c00c 	ldr	ip, [r2, ip]
  60ae7c:	e7924004 	ldr	r4, [r2, r4]
  60ae80:	e3a02000 	mov	r2, #0	; 0x0
  60ae84:	e580200c 	str	r2, [r0, #12]
  60ae88:	e28c2040 	add	r2, ip, #64	; 0x40
  60ae8c:	e284400c 	add	r4, r4, #12	; 0xc
  60ae90:	e28cc008 	add	ip, ip, #8	; 0x8
  60ae94:	e5804010 	str	r4, [r0, #16]
  60ae98:	e5802008 	str	r2, [r0, #8]
  60ae9c:	e580c000 	str	ip, [r0]
  60aea0:	e8bd0010 	pop	{r4}
  60aea4:	e12fff1e 	bx	lr
  60aea8:	0087a634 	.word	0x0087a634
  60aeac:	000019b0 	.word	0x000019b0
  60aeb0:	000041b8 	.word	0x000041b8
