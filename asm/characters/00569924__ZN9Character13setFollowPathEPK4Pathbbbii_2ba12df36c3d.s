/* _ZN9Character13setFollowPathEPK4Pathbbbii
 * Character::setFollowPath(Path const*, bool, bool, bool, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20224
 * Address: 0x00569924  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20224
 * Status: analysis listing
 */

00569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>:
  569924:	e92d0070 	push	{r4, r5, r6}
  569928:	e3520000 	cmp	r2, #0	; 0x0
  56992c:	e59dc010 	ldr	ip, [sp, #16]
  569930:	03a03000 	moveq	r3, #0	; 0x0
  569934:	e59d4014 	ldr	r4, [sp, #20]
  569938:	e3510000 	cmp	r1, #0	; 0x0
  56993c:	e5dd600c 	ldrb	r6, [sp, #12]
  569940:	e3a05000 	mov	r5, #0	; 0x0
  569944:	e5c0391d 	strb	r3, [r0, #2333]
  569948:	e3e03000 	mvn	r3, #0	; 0x0
  56994c:	e580c920 	str	ip, [r0, #2336]
  569950:	e5c0691e 	strb	r6, [r0, #2334]
  569954:	e5803924 	str	r3, [r0, #2340]
  569958:	e5804928 	str	r4, [r0, #2344]
  56995c:	e5801914 	str	r1, [r0, #2324]
  569960:	e5805918 	str	r5, [r0, #2328]
  569964:	e5c0291c 	strb	r2, [r0, #2332]
  569968:	e5c0591f 	strb	r5, [r0, #2335]
  56996c:	0a00000d 	beq	5699a8 <_ZN9Character13setFollowPathEPK4Pathbbbii+0x84>
  569970:	e59130a4 	ldr	r3, [r1, #164]
  569974:	e59110a8 	ldr	r1, [r1, #168]
  569978:	e0633001 	rsb	r3, r3, r1
  56997c:	e1a03143 	asr	r3, r3, #2
  569980:	e0831103 	add	r1, r3, r3, lsl #2
  569984:	e0811201 	add	r1, r1, r1, lsl #4
  569988:	e0811401 	add	r1, r1, r1, lsl #8
  56998c:	e0811801 	add	r1, r1, r1, lsl #16
  569990:	e0933081 	adds	r3, r3, r1, lsl #1
  569994:	0a000003 	beq	5699a8 <_ZN9Character13setFollowPathEPK4Pathbbbii+0x84>
  569998:	e3530001 	cmp	r3, #1	; 0x1
  56999c:	0a000003 	beq	5699b0 <_ZN9Character13setFollowPathEPK4Pathbbbii+0x8c>
  5699a0:	e8bd0070 	pop	{r4, r5, r6}
  5699a4:	ea000020 	b	569a2c <_ZN9Character16resumeFollowPathEv>
  5699a8:	e8bd0070 	pop	{r4, r5, r6}
  5699ac:	e12fff1e 	bx	lr
  5699b0:	e1520005 	cmp	r2, r5
  5699b4:	15c0591d 	strbne	r5, [r0, #2333]
  5699b8:	15c0591c 	strbne	r5, [r0, #2332]
  5699bc:	eafffff7 	b	5699a0 <_ZN9Character13setFollowPathEPK4Pathbbbii+0x7c>
