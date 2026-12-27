/* _ZN11LevelObjectC1Eb
 * LevelObject::LevelObject(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 819
 * Address: 0x003ca8a8  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 819
 * Status: analysis listing
 */

003ca8a8 <_ZN11LevelObjectC1Eb>:
  3ca8a8:	e92d00f0 	push	{r4, r5, r6, r7}
  3ca8ac:	e59f40a0 	ldr	r4, [pc, #160]	; 3ca954 <_ZN11LevelObjectC1Eb+0xac>
  3ca8b0:	e59f70a0 	ldr	r7, [pc, #160]	; 3ca958 <_ZN11LevelObjectC1Eb+0xb0>
  3ca8b4:	e3a02000 	mov	r2, #0	; 0x0
  3ca8b8:	e08f4004 	add	r4, pc, r4
  3ca8bc:	e59f5098 	ldr	r5, [pc, #152]	; 3ca95c <_ZN11LevelObjectC1Eb+0xb4>
  3ca8c0:	e59f6098 	ldr	r6, [pc, #152]	; 3ca960 <_ZN11LevelObjectC1Eb+0xb8>
  3ca8c4:	e3e0c000 	mvn	ip, #0	; 0x0
  3ca8c8:	e7947007 	ldr	r7, [r4, r7]
  3ca8cc:	e7945005 	ldr	r5, [r4, r5]
  3ca8d0:	e7946006 	ldr	r6, [r4, r6]
  3ca8d4:	e5c01068 	strb	r1, [r0, #104]
  3ca8d8:	e2851f45 	add	r1, r5, #276	; 0x114
  3ca8dc:	e286600c 	add	r6, r6, #12	; 0xc
  3ca8e0:	e5801004 	str	r1, [r0, #4]
  3ca8e4:	e2855008 	add	r5, r5, #8	; 0x8
  3ca8e8:	e3a01008 	mov	r1, #8	; 0x8
  3ca8ec:	e580700c 	str	r7, [r0, #12]
  3ca8f0:	e5c01020 	strb	r1, [r0, #32]
  3ca8f4:	e5805000 	str	r5, [r0]
  3ca8f8:	e5806030 	str	r6, [r0, #48]
  3ca8fc:	e5c0c054 	strb	ip, [r0, #84]
  3ca900:	e5802064 	str	r2, [r0, #100]
  3ca904:	e5802008 	str	r2, [r0, #8]
  3ca908:	e5802010 	str	r2, [r0, #16]
  3ca90c:	e5802014 	str	r2, [r0, #20]
  3ca910:	e5802018 	str	r2, [r0, #24]
  3ca914:	e5802024 	str	r2, [r0, #36]
  3ca918:	e5802028 	str	r2, [r0, #40]
  3ca91c:	e580202c 	str	r2, [r0, #44]
  3ca920:	e5802034 	str	r2, [r0, #52]
  3ca924:	e5c0c038 	strb	ip, [r0, #56]
  3ca928:	e5c0c039 	strb	ip, [r0, #57]
  3ca92c:	e5c0c03a 	strb	ip, [r0, #58]
  3ca930:	e5c0c03b 	strb	ip, [r0, #59]
  3ca934:	e5802044 	str	r2, [r0, #68]
  3ca938:	e5802048 	str	r2, [r0, #72]
  3ca93c:	e580c050 	str	ip, [r0, #80]
  3ca940:	e5802058 	str	r2, [r0, #88]
  3ca944:	e580205c 	str	r2, [r0, #92]
  3ca948:	e5802060 	str	r2, [r0, #96]
  3ca94c:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3ca950:	e12fff1e 	bx	lr
  3ca954:	00ababec 	.word	0x00ababec
  3ca958:	00003600 	.word	0x00003600
  3ca95c:	000048b4 	.word	0x000048b4
  3ca960:	000041b8 	.word	0x000041b8
