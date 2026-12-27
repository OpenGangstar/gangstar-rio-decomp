/* _ZN14ScriptCommands13ObjectDisableC2EP6Script
 * ScriptCommands::ObjectDisable::ObjectDisable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25478
 * Address: 0x00607ab8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25478
 * Status: analysis listing
 */

00607ab8 <_ZN14ScriptCommands13ObjectDisableC2EP6Script>:
  607ab8:	e59f2040 	ldr	r2, [pc, #64]	; 607b00 <_ZN14ScriptCommands13ObjectDisableC2EP6Script+0x48>
  607abc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  607ac0:	e59fc03c 	ldr	ip, [pc, #60]	; 607b04 <_ZN14ScriptCommands13ObjectDisableC2EP6Script+0x4c>
  607ac4:	e59f403c 	ldr	r4, [pc, #60]	; 607b08 <_ZN14ScriptCommands13ObjectDisableC2EP6Script+0x50>
  607ac8:	e08f2002 	add	r2, pc, r2
  607acc:	e5801004 	str	r1, [r0, #4]
  607ad0:	e792c00c 	ldr	ip, [r2, ip]
  607ad4:	e7924004 	ldr	r4, [r2, r4]
  607ad8:	e3a02000 	mov	r2, #0	; 0x0
  607adc:	e580200c 	str	r2, [r0, #12]
  607ae0:	e28c2040 	add	r2, ip, #64	; 0x40
  607ae4:	e284400c 	add	r4, r4, #12	; 0xc
  607ae8:	e28cc008 	add	ip, ip, #8	; 0x8
  607aec:	e5804010 	str	r4, [r0, #16]
  607af0:	e5802008 	str	r2, [r0, #8]
  607af4:	e580c000 	str	ip, [r0]
  607af8:	e8bd0010 	pop	{r4}
  607afc:	e12fff1e 	bx	lr
  607b00:	0087d9dc 	.word	0x0087d9dc
  607b04:	00003ecc 	.word	0x00003ecc
  607b08:	000041b8 	.word	0x000041b8
