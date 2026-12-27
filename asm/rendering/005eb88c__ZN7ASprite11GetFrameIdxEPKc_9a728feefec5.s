/* _ZN7ASprite11GetFrameIdxEPKc
 * ASprite::GetFrameIdx(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26704
 * Address: 0x005eb88c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 26704
 * Status: analysis listing
 */

005eb88c <_ZN7ASprite11GetFrameIdxEPKc>:
  5eb88c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5eb890:	e5906004 	ldr	r6, [r0, #4]
  5eb894:	e1a08001 	mov	r8, r1
  5eb898:	e596700c 	ldr	r7, [r6, #12]
  5eb89c:	e3570000 	cmp	r7, #0	; 0x0
  5eb8a0:	da000017 	ble	5eb904 <_ZN7ASprite11GetFrameIdxEPKc+0x78>
  5eb8a4:	e596a028 	ldr	sl, [r6, #40]
  5eb8a8:	e3a04000 	mov	r4, #0	; 0x0
  5eb8ac:	e1a05004 	mov	r5, r4
  5eb8b0:	e086a00a 	add	sl, r6, sl
  5eb8b4:	ea000002 	b	5eb8c4 <_ZN7ASprite11GetFrameIdxEPKc+0x38>
  5eb8b8:	e2855001 	add	r5, r5, #1	; 0x1
  5eb8bc:	e1550007 	cmp	r5, r7
  5eb8c0:	0a00000f 	beq	5eb904 <_ZN7ASprite11GetFrameIdxEPKc+0x78>
  5eb8c4:	e08a3004 	add	r3, sl, r4
  5eb8c8:	e1a00008 	mov	r0, r8
  5eb8cc:	e284401c 	add	r4, r4, #28	; 0x1c
  5eb8d0:	e5d3c019 	ldrb	ip, [r3, #25]
  5eb8d4:	e5d3201a 	ldrb	r2, [r3, #26]
  5eb8d8:	e5d31018 	ldrb	r1, [r3, #24]
  5eb8dc:	e5d3301b 	ldrb	r3, [r3, #27]
  5eb8e0:	e181140c 	orr	r1, r1, ip, lsl #8
  5eb8e4:	e1811802 	orr	r1, r1, r2, lsl #16
  5eb8e8:	e1811c03 	orr	r1, r1, r3, lsl #24
  5eb8ec:	e0861001 	add	r1, r6, r1
  5eb8f0:	ebf61450 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5eb8f4:	e3500000 	cmp	r0, #0	; 0x0
  5eb8f8:	1affffee 	bne	5eb8b8 <_ZN7ASprite11GetFrameIdxEPKc+0x2c>
  5eb8fc:	e1a00005 	mov	r0, r5
  5eb900:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5eb904:	e3e05000 	mvn	r5, #0	; 0x0
  5eb908:	e1a00005 	mov	r0, r5
  5eb90c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
