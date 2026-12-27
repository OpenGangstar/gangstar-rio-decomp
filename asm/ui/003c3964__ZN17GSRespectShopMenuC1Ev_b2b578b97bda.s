/* _ZN17GSRespectShopMenuC1Ev
 * GSRespectShopMenu::GSRespectShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17244
 * Address: 0x003c3964  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17244
 * Status: analysis listing
 */

003c3964 <_ZN17GSRespectShopMenuC1Ev>:
  3c3964:	e59f3048 	ldr	r3, [pc, #72]	; 3c39b4 <_ZN17GSRespectShopMenuC1Ev+0x50>
  3c3968:	e3a01000 	mov	r1, #0	; 0x0
  3c396c:	e92d0070 	push	{r4, r5, r6}
  3c3970:	e59f5040 	ldr	r5, [pc, #64]	; 3c39b8 <_ZN17GSRespectShopMenuC1Ev+0x54>
  3c3974:	e59f6040 	ldr	r6, [pc, #64]	; 3c39bc <_ZN17GSRespectShopMenuC1Ev+0x58>
  3c3978:	e08f3003 	add	r3, pc, r3
  3c397c:	e59fc03c 	ldr	ip, [pc, #60]	; 3c39c0 <_ZN17GSRespectShopMenuC1Ev+0x5c>
  3c3980:	e3a04001 	mov	r4, #1	; 0x1
  3c3984:	e7935005 	ldr	r5, [r3, r5]
  3c3988:	e7936006 	ldr	r6, [r3, r6]
  3c398c:	e793c00c 	ldr	ip, [r3, ip]
  3c3990:	e5c01006 	strb	r1, [r0, #6]
  3c3994:	e5c01004 	strb	r1, [r0, #4]
  3c3998:	e28cc008 	add	ip, ip, #8	; 0x8
  3c399c:	e5c01005 	strb	r1, [r0, #5]
  3c39a0:	e580c000 	str	ip, [r0]
  3c39a4:	e5c64000 	strb	r4, [r6]
  3c39a8:	e5c54000 	strb	r4, [r5]
  3c39ac:	e8bd0070 	pop	{r4, r5, r6}
  3c39b0:	e12fff1e 	bx	lr
  3c39b4:	00ac1b2c 	.word	0x00ac1b2c
  3c39b8:	00003e4c 	.word	0x00003e4c
  3c39bc:	0000405c 	.word	0x0000405c
  3c39c0:	00002900 	.word	0x00002900
