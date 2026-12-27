/* _ZN6SkillsC2Ev
 * Skills::Skills()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21213
 * Address: 0x004c8bd8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21213
 * Status: analysis listing
 */

004c8bd8 <_ZN6SkillsC2Ev>:
  4c8bd8:	e59f1054 	ldr	r1, [pc, #84]	; 4c8c34 <_ZN6SkillsC2Ev+0x5c>
  4c8bdc:	e3a02000 	mov	r2, #0	; 0x0
  4c8be0:	e59f3050 	ldr	r3, [pc, #80]	; 4c8c38 <_ZN6SkillsC2Ev+0x60>
  4c8be4:	e08f1001 	add	r1, pc, r1
  4c8be8:	e92d4010 	push	{r4, lr}
  4c8bec:	e7913003 	ldr	r3, [r1, r3]
  4c8bf0:	e1c022b0 	strh	r2, [r0, #32]
  4c8bf4:	e1a04000 	mov	r4, r0
  4c8bf8:	e283300c 	add	r3, r3, #12	; 0xc
  4c8bfc:	e5802000 	str	r2, [r0]
  4c8c00:	e5802004 	str	r2, [r0, #4]
  4c8c04:	e5803018 	str	r3, [r0, #24]
  4c8c08:	e5802008 	str	r2, [r0, #8]
  4c8c0c:	e580300c 	str	r3, [r0, #12]
  4c8c10:	e5803010 	str	r3, [r0, #16]
  4c8c14:	e5803014 	str	r3, [r0, #20]
  4c8c18:	ebffffc8 	bl	4c8b40 <_ZN6Skills6encodeEv>
  4c8c1c:	e59f1018 	ldr	r1, [pc, #24]	; 4c8c3c <_ZN6SkillsC2Ev+0x64>
  4c8c20:	e1a00004 	mov	r0, r4
  4c8c24:	e08f1001 	add	r1, pc, r1
  4c8c28:	eb0000fc 	bl	4c9020 <_ZN6Skills9LoadSkillEPKc>
  4c8c2c:	e1a00004 	mov	r0, r4
  4c8c30:	e8bd8010 	pop	{r4, pc}
  4c8c34:	009bc8c0 	.word	0x009bc8c0
  4c8c38:	000041b8 	.word	0x000041b8
  4c8c3c:	00872650 	.word	0x00872650
