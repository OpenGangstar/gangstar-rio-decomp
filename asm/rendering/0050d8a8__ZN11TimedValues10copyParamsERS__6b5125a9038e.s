/* _ZN11TimedValues10copyParamsERS_
 * TimedValues::copyParams(TimedValues&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20021
 * Address: 0x0050d8a8  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20021
 * Status: analysis listing
 */

0050d8a8 <_ZN11TimedValues10copyParamsERS_>:
  50d8a8:	e5913020 	ldr	r3, [r1, #32]
  50d8ac:	e92d01f0 	push	{r4, r5, r6, r7, r8}
  50d8b0:	e3068db7 	movw	r8, #28087	; 0x6db7
  50d8b4:	e5803020 	str	r3, [r0, #32]
  50d8b8:	edd17a09 	flds	s15, [r1, #36]
  50d8bc:	edc07a09 	fsts	s15, [r0, #36]
  50d8c0:	edd17a0a 	flds	s15, [r1, #40]
  50d8c4:	edc07a0a 	fsts	s15, [r0, #40]
  50d8c8:	edd17a0b 	flds	s15, [r1, #44]
  50d8cc:	edc07a0b 	fsts	s15, [r0, #44]
  50d8d0:	edd17a0c 	flds	s15, [r1, #48]
  50d8d4:	edc07a0c 	fsts	s15, [r0, #48]
  50d8d8:	edd17a0e 	flds	s15, [r1, #56]
  50d8dc:	edc07a0e 	fsts	s15, [r0, #56]
  50d8e0:	edd17a0d 	flds	s15, [r1, #52]
  50d8e4:	edc07a0d 	fsts	s15, [r0, #52]
  50d8e8:	edd17a0f 	flds	s15, [r1, #60]
  50d8ec:	edc07a0f 	fsts	s15, [r0, #60]
  50d8f0:	edd17a10 	flds	s15, [r1, #64]
  50d8f4:	edc07a10 	fsts	s15, [r0, #64]
  50d8f8:	edd17a11 	flds	s15, [r1, #68]
  50d8fc:	edc07a11 	fsts	s15, [r0, #68]
  50d900:	edd17a12 	flds	s15, [r1, #72]
  50d904:	edc07a12 	fsts	s15, [r0, #72]
  50d908:	edd17a13 	flds	s15, [r1, #76]
  50d90c:	edc07a13 	fsts	s15, [r0, #76]
  50d910:	edd17a14 	flds	s15, [r1, #80]
  50d914:	edc07a14 	fsts	s15, [r0, #80]
  50d918:	edd17a15 	flds	s15, [r1, #84]
  50d91c:	edc07a15 	fsts	s15, [r0, #84]
  50d920:	edd17a16 	flds	s15, [r1, #88]
  50d924:	edc07a16 	fsts	s15, [r0, #88]
  50d928:	edd17a17 	flds	s15, [r1, #92]
  50d92c:	edc07a17 	fsts	s15, [r0, #92]
  50d930:	edd17a18 	flds	s15, [r1, #96]
  50d934:	edc07a18 	fsts	s15, [r0, #96]
  50d938:	e5904010 	ldr	r4, [r0, #16]
  50d93c:	e5903014 	ldr	r3, [r0, #20]
  50d940:	e34b86db 	movt	r8, #46811	; 0xb6db
  50d944:	edd17a19 	flds	s15, [r1, #100]
  50d948:	edc07a19 	fsts	s15, [r0, #100]
  50d94c:	e0643003 	rsb	r3, r4, r3
  50d950:	edd17a1a 	flds	s15, [r1, #104]
  50d954:	edc07a1a 	fsts	s15, [r0, #104]
  50d958:	e1a03143 	asr	r3, r3, #2
  50d95c:	e0030398 	mul	r3, r8, r3
  50d960:	e3530000 	cmp	r3, #0	; 0x0
  50d964:	0a00001d 	beq	50d9e0 <_ZN11TimedValues10copyParamsERS_+0x138>
  50d968:	e3a06000 	mov	r6, #0	; 0x0
  50d96c:	e1a05006 	mov	r5, r6
  50d970:	e1a0c286 	lsl	ip, r6, #5
  50d974:	e5917010 	ldr	r7, [r1, #16]
  50d978:	e2855001 	add	r5, r5, #1	; 0x1
  50d97c:	e04cc106 	sub	ip, ip, r6, lsl #2
  50d980:	e1a06005 	mov	r6, r5
  50d984:	e087200c 	add	r2, r7, ip
  50d988:	e084300c 	add	r3, r4, ip
  50d98c:	e7d7700c 	ldrb	r7, [r7, ip]
  50d990:	e7c4700c 	strb	r7, [r4, ip]
  50d994:	e592c004 	ldr	ip, [r2, #4]
  50d998:	e583c004 	str	ip, [r3, #4]
  50d99c:	e592c008 	ldr	ip, [r2, #8]
  50d9a0:	e583c008 	str	ip, [r3, #8]
  50d9a4:	e592c00c 	ldr	ip, [r2, #12]
  50d9a8:	e583c00c 	str	ip, [r3, #12]
  50d9ac:	edd27a04 	flds	s15, [r2, #16]
  50d9b0:	edc37a04 	fsts	s15, [r3, #16]
  50d9b4:	edd27a05 	flds	s15, [r2, #20]
  50d9b8:	edc37a05 	fsts	s15, [r3, #20]
  50d9bc:	edd27a06 	flds	s15, [r2, #24]
  50d9c0:	edc37a06 	fsts	s15, [r3, #24]
  50d9c4:	e5904010 	ldr	r4, [r0, #16]
  50d9c8:	e5903014 	ldr	r3, [r0, #20]
  50d9cc:	e0643003 	rsb	r3, r4, r3
  50d9d0:	e1a03143 	asr	r3, r3, #2
  50d9d4:	e0030398 	mul	r3, r8, r3
  50d9d8:	e1530005 	cmp	r3, r5
  50d9dc:	8affffe3 	bhi	50d970 <_ZN11TimedValues10copyParamsERS_+0xc8>
  50d9e0:	e8bd01f0 	pop	{r4, r5, r6, r7, r8}
  50d9e4:	e12fff1e 	bx	lr
