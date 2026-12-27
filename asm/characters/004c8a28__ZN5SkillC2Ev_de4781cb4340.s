/* _ZN5SkillC2Ev
 * Skill::Skill()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30071
 * Address: 0x004c8a28  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30071
 * Status: analysis listing
 */

004c8a28 <_ZN5SkillC2Ev>:
  4c8a28:	e59f1048 	ldr	r1, [pc, #72]	; 4c8a78 <_ZN5SkillC2Ev+0x50>
  4c8a2c:	e3a02000 	mov	r2, #0	; 0x0
  4c8a30:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  4c8a34:	e59fc040 	ldr	ip, [pc, #64]	; 4c8a7c <_ZN5SkillC2Ev+0x54>
  4c8a38:	e59f4040 	ldr	r4, [pc, #64]	; 4c8a80 <_ZN5SkillC2Ev+0x58>
  4c8a3c:	e08f1001 	add	r1, pc, r1
  4c8a40:	e580201c 	str	r2, [r0, #28]
  4c8a44:	e791c00c 	ldr	ip, [r1, ip]
  4c8a48:	e7914004 	ldr	r4, [r1, r4]
  4c8a4c:	e28cc008 	add	ip, ip, #8	; 0x8
  4c8a50:	e5802008 	str	r2, [r0, #8]
  4c8a54:	e284400c 	add	r4, r4, #12	; 0xc
  4c8a58:	e580c000 	str	ip, [r0]
  4c8a5c:	e5804020 	str	r4, [r0, #32]
  4c8a60:	e580200c 	str	r2, [r0, #12]
  4c8a64:	e5802010 	str	r2, [r0, #16]
  4c8a68:	e5802014 	str	r2, [r0, #20]
  4c8a6c:	e5802018 	str	r2, [r0, #24]
  4c8a70:	e8bd0010 	pop	{r4}
  4c8a74:	e12fff1e 	bx	lr
  4c8a78:	009bca68 	.word	0x009bca68
  4c8a7c:	000040ac 	.word	0x000040ac
  4c8a80:	000041b8 	.word	0x000041b8
