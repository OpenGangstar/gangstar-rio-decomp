/* _ZN6SkillsC1Ev
 * Skills::Skills()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27775
 * Address: 0x004c8c40  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27775
 * Status: analysis listing
 */

004c8c40 <_ZN6SkillsC1Ev>:
  4c8c40:	e59f1054 	ldr	r1, [pc, #84]	; 4c8c9c <_ZN6SkillsC1Ev+0x5c>
  4c8c44:	e3a02000 	mov	r2, #0	; 0x0
  4c8c48:	e59f3050 	ldr	r3, [pc, #80]	; 4c8ca0 <_ZN6SkillsC1Ev+0x60>
  4c8c4c:	e08f1001 	add	r1, pc, r1
  4c8c50:	e92d4010 	push	{r4, lr}
  4c8c54:	e7913003 	ldr	r3, [r1, r3]
  4c8c58:	e1c022b0 	strh	r2, [r0, #32]
  4c8c5c:	e1a04000 	mov	r4, r0
  4c8c60:	e283300c 	add	r3, r3, #12	; 0xc
  4c8c64:	e5802000 	str	r2, [r0]
  4c8c68:	e5802004 	str	r2, [r0, #4]
  4c8c6c:	e5803018 	str	r3, [r0, #24]
  4c8c70:	e5802008 	str	r2, [r0, #8]
  4c8c74:	e580300c 	str	r3, [r0, #12]
  4c8c78:	e5803010 	str	r3, [r0, #16]
  4c8c7c:	e5803014 	str	r3, [r0, #20]
  4c8c80:	ebffffae 	bl	4c8b40 <_ZN6Skills6encodeEv>
  4c8c84:	e59f1018 	ldr	r1, [pc, #24]	; 4c8ca4 <_ZN6SkillsC1Ev+0x64>
  4c8c88:	e1a00004 	mov	r0, r4
  4c8c8c:	e08f1001 	add	r1, pc, r1
  4c8c90:	eb0000e2 	bl	4c9020 <_ZN6Skills9LoadSkillEPKc>
  4c8c94:	e1a00004 	mov	r0, r4
  4c8c98:	e8bd8010 	pop	{r4, pc}
  4c8c9c:	009bc858 	.word	0x009bc858
  4c8ca0:	000041b8 	.word	0x000041b8
  4c8ca4:	008725e8 	.word	0x008725e8
