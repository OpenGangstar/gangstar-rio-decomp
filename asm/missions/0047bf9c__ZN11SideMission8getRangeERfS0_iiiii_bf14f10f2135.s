/* _ZN11SideMission8getRangeERfS0_iiiii
 * SideMission::getRange(float&, float&, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33873
 * Address: 0x0047bf9c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33873
 * Status: analysis listing
 */

0047bf9c <_ZN11SideMission8getRangeERfS0_iiiii>:
  47bf9c:	e92d05f0 	push	{r4, r5, r6, r7, r8, sl}
  47bfa0:	e59dc018 	ldr	ip, [sp, #24]
  47bfa4:	e59d501c 	ldr	r5, [sp, #28]
  47bfa8:	e3064667 	movw	r4, #26215	; 0x6667
  47bfac:	e59d7020 	ldr	r7, [sp, #32]
  47bfb0:	e3464666 	movt	r4, #26214	; 0x6666
  47bfb4:	e0635005 	rsb	r5, r3, r5
  47bfb8:	e3a06064 	mov	r6, #100	; 0x64
  47bfbc:	e06c7007 	rsb	r7, ip, r7
  47bfc0:	e0c8a594 	smull	sl, r8, r4, r5
  47bfc4:	e1a05fc5 	asr	r5, r5, #31
  47bfc8:	e0c4a794 	smull	sl, r4, r4, r7
  47bfcc:	e1a07fc7 	asr	r7, r7, #31
  47bfd0:	e0655148 	rsb	r5, r5, r8, asr #2
  47bfd4:	e0233592 	mla	r3, r2, r5, r3
  47bfd8:	e0674144 	rsb	r4, r7, r4, asr #2
  47bfdc:	e02cc492 	mla	ip, r2, r4, ip
  47bfe0:	e0030396 	mul	r3, r6, r3
  47bfe4:	ee073a10 	fmsr	s14, r3
  47bfe8:	eeb87ac7 	fsitos	s14, s14
  47bfec:	e00c0c96 	mul	ip, r6, ip
  47bff0:	ee07ca90 	fmsr	s15, ip
  47bff4:	eef87ae7 	fsitos	s15, s15
  47bff8:	ed807a00 	fsts	s14, [r0]
  47bffc:	edc17a00 	fsts	s15, [r1]
  47c000:	e8bd05f0 	pop	{r4, r5, r6, r7, r8, sl}
  47c004:	e12fff1e 	bx	lr
