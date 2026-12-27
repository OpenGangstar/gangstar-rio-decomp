/* _ZN7ASprite10GetAnimIdxEPKc
 * ASprite::GetAnimIdx(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33921
 * Address: 0x005eb910  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 33921
 * Status: analysis listing
 */

005eb910 <_ZN7ASprite10GetAnimIdxEPKc>:
  5eb910:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5eb914:	e5906004 	ldr	r6, [r0, #4]
  5eb918:	e1a08001 	mov	r8, r1
  5eb91c:	e5967014 	ldr	r7, [r6, #20]
  5eb920:	e3570000 	cmp	r7, #0	; 0x0
  5eb924:	da000017 	ble	5eb988 <_ZN7ASprite10GetAnimIdxEPKc+0x78>
  5eb928:	e596a030 	ldr	sl, [r6, #48]
  5eb92c:	e3a04000 	mov	r4, #0	; 0x0
  5eb930:	e1a05004 	mov	r5, r4
  5eb934:	e086a00a 	add	sl, r6, sl
  5eb938:	ea000002 	b	5eb948 <_ZN7ASprite10GetAnimIdxEPKc+0x38>
  5eb93c:	e2855001 	add	r5, r5, #1	; 0x1
  5eb940:	e1550007 	cmp	r5, r7
  5eb944:	0a00000f 	beq	5eb988 <_ZN7ASprite10GetAnimIdxEPKc+0x78>
  5eb948:	e08a3004 	add	r3, sl, r4
  5eb94c:	e1a00008 	mov	r0, r8
  5eb950:	e284400c 	add	r4, r4, #12	; 0xc
  5eb954:	e5d3c009 	ldrb	ip, [r3, #9]
  5eb958:	e5d3200a 	ldrb	r2, [r3, #10]
  5eb95c:	e5d31008 	ldrb	r1, [r3, #8]
  5eb960:	e5d3300b 	ldrb	r3, [r3, #11]
  5eb964:	e181140c 	orr	r1, r1, ip, lsl #8
  5eb968:	e1811802 	orr	r1, r1, r2, lsl #16
  5eb96c:	e1811c03 	orr	r1, r1, r3, lsl #24
  5eb970:	e0861001 	add	r1, r6, r1
  5eb974:	ebf6142f 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5eb978:	e3500000 	cmp	r0, #0	; 0x0
  5eb97c:	1affffee 	bne	5eb93c <_ZN7ASprite10GetAnimIdxEPKc+0x2c>
  5eb980:	e1a00005 	mov	r0, r5
  5eb984:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5eb988:	e3e05000 	mvn	r5, #0	; 0x0
  5eb98c:	e1a00005 	mov	r0, r5
  5eb990:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
