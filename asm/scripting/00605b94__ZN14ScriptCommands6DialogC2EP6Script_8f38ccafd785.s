/* _ZN14ScriptCommands6DialogC2EP6Script
 * ScriptCommands::Dialog::Dialog(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24821
 * Address: 0x00605b94  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24821
 * Status: analysis listing
 */

00605b94 <_ZN14ScriptCommands6DialogC2EP6Script>:
  605b94:	e59fc094 	ldr	ip, [pc, #148]	; 605c30 <_ZN14ScriptCommands6DialogC2EP6Script+0x9c>
  605b98:	e3a02000 	mov	r2, #0	; 0x0
  605b9c:	e92d0370 	push	{r4, r5, r6, r8, r9}
  605ba0:	e59f608c 	ldr	r6, [pc, #140]	; 605c34 <_ZN14ScriptCommands6DialogC2EP6Script+0xa0>
  605ba4:	e59f408c 	ldr	r4, [pc, #140]	; 605c38 <_ZN14ScriptCommands6DialogC2EP6Script+0xa4>
  605ba8:	e08fc00c 	add	ip, pc, ip
  605bac:	e59f5088 	ldr	r5, [pc, #136]	; 605c3c <_ZN14ScriptCommands6DialogC2EP6Script+0xa8>
  605bb0:	e3e08000 	mvn	r8, #0	; 0x0
  605bb4:	e79c6006 	ldr	r6, [ip, r6]
  605bb8:	e3e09000 	mvn	r9, #0	; 0x0
  605bbc:	e79c4004 	ldr	r4, [ip, r4]
  605bc0:	e79c5005 	ldr	r5, [ip, r5]
  605bc4:	e286600c 	add	r6, r6, #12	; 0xc
  605bc8:	e3a0c001 	mov	ip, #1	; 0x1
  605bcc:	e5801004 	str	r1, [r0, #4]
  605bd0:	e5c0c064 	strb	ip, [r0, #100]
  605bd4:	e2855008 	add	r5, r5, #8	; 0x8
  605bd8:	e284c040 	add	ip, r4, #64	; 0x40
  605bdc:	e580601c 	str	r6, [r0, #28]
  605be0:	e2844008 	add	r4, r4, #8	; 0x8
  605be4:	e580c008 	str	ip, [r0, #8]
  605be8:	e5804000 	str	r4, [r0]
  605bec:	e1c084f0 	strd	r8, [r0, #64]
  605bf0:	e5802058 	str	r2, [r0, #88]
  605bf4:	e5805038 	str	r5, [r0, #56]
  605bf8:	e580200c 	str	r2, [r0, #12]
  605bfc:	e5802010 	str	r2, [r0, #16]
  605c00:	e5802014 	str	r2, [r0, #20]
  605c04:	e5802020 	str	r2, [r0, #32]
  605c08:	e5802024 	str	r2, [r0, #36]
  605c0c:	e5802028 	str	r2, [r0, #40]
  605c10:	e580202c 	str	r2, [r0, #44]
  605c14:	e5806018 	str	r6, [r0, #24]
  605c18:	e5802048 	str	r2, [r0, #72]
  605c1c:	e580204c 	str	r2, [r0, #76]
  605c20:	e5802050 	str	r2, [r0, #80]
  605c24:	e5802054 	str	r2, [r0, #84]
  605c28:	e8bd0370 	pop	{r4, r5, r6, r8, r9}
  605c2c:	e12fff1e 	bx	lr
  605c30:	0087f8fc 	.word	0x0087f8fc
  605c34:	000041b8 	.word	0x000041b8
  605c38:	000012c4 	.word	0x000012c4
  605c3c:	00002e28 	.word	0x00002e28
