/* _ZN5SkillC1Ev
 * Skill::Skill()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22614
 * Address: 0x004c8a84  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22614
 * Status: analysis listing
 */

004c8a84 <_ZN5SkillC1Ev>:
  4c8a84:	e59f1048 	ldr	r1, [pc, #72]	; 4c8ad4 <_ZN5SkillC1Ev+0x50>
  4c8a88:	e3a02000 	mov	r2, #0	; 0x0
  4c8a8c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  4c8a90:	e59fc040 	ldr	ip, [pc, #64]	; 4c8ad8 <_ZN5SkillC1Ev+0x54>
  4c8a94:	e59f4040 	ldr	r4, [pc, #64]	; 4c8adc <_ZN5SkillC1Ev+0x58>
  4c8a98:	e08f1001 	add	r1, pc, r1
  4c8a9c:	e580201c 	str	r2, [r0, #28]
  4c8aa0:	e791c00c 	ldr	ip, [r1, ip]
  4c8aa4:	e7914004 	ldr	r4, [r1, r4]
  4c8aa8:	e28cc008 	add	ip, ip, #8	; 0x8
  4c8aac:	e5802008 	str	r2, [r0, #8]
  4c8ab0:	e284400c 	add	r4, r4, #12	; 0xc
  4c8ab4:	e580c000 	str	ip, [r0]
  4c8ab8:	e5804020 	str	r4, [r0, #32]
  4c8abc:	e580200c 	str	r2, [r0, #12]
  4c8ac0:	e5802010 	str	r2, [r0, #16]
  4c8ac4:	e5802014 	str	r2, [r0, #20]
  4c8ac8:	e5802018 	str	r2, [r0, #24]
  4c8acc:	e8bd0010 	pop	{r4}
  4c8ad0:	e12fff1e 	bx	lr
  4c8ad4:	009bca0c 	.word	0x009bca0c
  4c8ad8:	000040ac 	.word	0x000040ac
  4c8adc:	000041b8 	.word	0x000041b8
