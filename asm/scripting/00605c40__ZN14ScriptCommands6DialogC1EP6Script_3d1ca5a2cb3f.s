/* _ZN14ScriptCommands6DialogC1EP6Script
 * ScriptCommands::Dialog::Dialog(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28269
 * Address: 0x00605c40  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28269
 * Status: analysis listing
 */

00605c40 <_ZN14ScriptCommands6DialogC1EP6Script>:
  605c40:	e59fc094 	ldr	ip, [pc, #148]	; 605cdc <_ZN14ScriptCommands6DialogC1EP6Script+0x9c>
  605c44:	e3a02000 	mov	r2, #0	; 0x0
  605c48:	e92d0370 	push	{r4, r5, r6, r8, r9}
  605c4c:	e59f608c 	ldr	r6, [pc, #140]	; 605ce0 <_ZN14ScriptCommands6DialogC1EP6Script+0xa0>
  605c50:	e59f408c 	ldr	r4, [pc, #140]	; 605ce4 <_ZN14ScriptCommands6DialogC1EP6Script+0xa4>
  605c54:	e08fc00c 	add	ip, pc, ip
  605c58:	e59f5088 	ldr	r5, [pc, #136]	; 605ce8 <_ZN14ScriptCommands6DialogC1EP6Script+0xa8>
  605c5c:	e3e08000 	mvn	r8, #0	; 0x0
  605c60:	e79c6006 	ldr	r6, [ip, r6]
  605c64:	e3e09000 	mvn	r9, #0	; 0x0
  605c68:	e79c4004 	ldr	r4, [ip, r4]
  605c6c:	e79c5005 	ldr	r5, [ip, r5]
  605c70:	e286600c 	add	r6, r6, #12	; 0xc
  605c74:	e3a0c001 	mov	ip, #1	; 0x1
  605c78:	e5801004 	str	r1, [r0, #4]
  605c7c:	e5c0c064 	strb	ip, [r0, #100]
  605c80:	e2855008 	add	r5, r5, #8	; 0x8
  605c84:	e284c040 	add	ip, r4, #64	; 0x40
  605c88:	e580601c 	str	r6, [r0, #28]
  605c8c:	e2844008 	add	r4, r4, #8	; 0x8
  605c90:	e580c008 	str	ip, [r0, #8]
  605c94:	e5804000 	str	r4, [r0]
  605c98:	e1c084f0 	strd	r8, [r0, #64]
  605c9c:	e5802058 	str	r2, [r0, #88]
  605ca0:	e5805038 	str	r5, [r0, #56]
  605ca4:	e580200c 	str	r2, [r0, #12]
  605ca8:	e5802010 	str	r2, [r0, #16]
  605cac:	e5802014 	str	r2, [r0, #20]
  605cb0:	e5802020 	str	r2, [r0, #32]
  605cb4:	e5802024 	str	r2, [r0, #36]
  605cb8:	e5802028 	str	r2, [r0, #40]
  605cbc:	e580202c 	str	r2, [r0, #44]
  605cc0:	e5806018 	str	r6, [r0, #24]
  605cc4:	e5802048 	str	r2, [r0, #72]
  605cc8:	e580204c 	str	r2, [r0, #76]
  605ccc:	e5802050 	str	r2, [r0, #80]
  605cd0:	e5802054 	str	r2, [r0, #84]
  605cd4:	e8bd0370 	pop	{r4, r5, r6, r8, r9}
  605cd8:	e12fff1e 	bx	lr
  605cdc:	0087f850 	.word	0x0087f850
  605ce0:	000041b8 	.word	0x000041b8
  605ce4:	000012c4 	.word	0x000012c4
  605ce8:	00002e28 	.word	0x00002e28
