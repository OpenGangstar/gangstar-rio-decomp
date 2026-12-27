/* _ZN11LevelObjectC2Eb
 * LevelObject::LevelObject(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6191
 * Address: 0x003ca7ec  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 6191
 * Status: analysis listing
 */

003ca7ec <_ZN11LevelObjectC2Eb>:
  3ca7ec:	e92d00f0 	push	{r4, r5, r6, r7}
  3ca7f0:	e59f40a0 	ldr	r4, [pc, #160]	; 3ca898 <_ZN11LevelObjectC2Eb+0xac>
  3ca7f4:	e59f70a0 	ldr	r7, [pc, #160]	; 3ca89c <_ZN11LevelObjectC2Eb+0xb0>
  3ca7f8:	e3a02000 	mov	r2, #0	; 0x0
  3ca7fc:	e08f4004 	add	r4, pc, r4
  3ca800:	e59f5098 	ldr	r5, [pc, #152]	; 3ca8a0 <_ZN11LevelObjectC2Eb+0xb4>
  3ca804:	e59f6098 	ldr	r6, [pc, #152]	; 3ca8a4 <_ZN11LevelObjectC2Eb+0xb8>
  3ca808:	e3e0c000 	mvn	ip, #0	; 0x0
  3ca80c:	e7947007 	ldr	r7, [r4, r7]
  3ca810:	e7945005 	ldr	r5, [r4, r5]
  3ca814:	e7946006 	ldr	r6, [r4, r6]
  3ca818:	e5c01068 	strb	r1, [r0, #104]
  3ca81c:	e2851f45 	add	r1, r5, #276	; 0x114
  3ca820:	e286600c 	add	r6, r6, #12	; 0xc
  3ca824:	e5801004 	str	r1, [r0, #4]
  3ca828:	e2855008 	add	r5, r5, #8	; 0x8
  3ca82c:	e3a01008 	mov	r1, #8	; 0x8
  3ca830:	e580700c 	str	r7, [r0, #12]
  3ca834:	e5c01020 	strb	r1, [r0, #32]
  3ca838:	e5805000 	str	r5, [r0]
  3ca83c:	e5806030 	str	r6, [r0, #48]
  3ca840:	e5c0c054 	strb	ip, [r0, #84]
  3ca844:	e5802064 	str	r2, [r0, #100]
  3ca848:	e5802008 	str	r2, [r0, #8]
  3ca84c:	e5802010 	str	r2, [r0, #16]
  3ca850:	e5802014 	str	r2, [r0, #20]
  3ca854:	e5802018 	str	r2, [r0, #24]
  3ca858:	e5802024 	str	r2, [r0, #36]
  3ca85c:	e5802028 	str	r2, [r0, #40]
  3ca860:	e580202c 	str	r2, [r0, #44]
  3ca864:	e5802034 	str	r2, [r0, #52]
  3ca868:	e5c0c038 	strb	ip, [r0, #56]
  3ca86c:	e5c0c039 	strb	ip, [r0, #57]
  3ca870:	e5c0c03a 	strb	ip, [r0, #58]
  3ca874:	e5c0c03b 	strb	ip, [r0, #59]
  3ca878:	e5802044 	str	r2, [r0, #68]
  3ca87c:	e5802048 	str	r2, [r0, #72]
  3ca880:	e580c050 	str	ip, [r0, #80]
  3ca884:	e5802058 	str	r2, [r0, #88]
  3ca888:	e580205c 	str	r2, [r0, #92]
  3ca88c:	e5802060 	str	r2, [r0, #96]
  3ca890:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3ca894:	e12fff1e 	bx	lr
  3ca898:	00abaca8 	.word	0x00abaca8
  3ca89c:	00003600 	.word	0x00003600
  3ca8a0:	000048b4 	.word	0x000048b4
  3ca8a4:	000041b8 	.word	0x000041b8
