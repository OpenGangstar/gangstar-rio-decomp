/* _ZN17GSRespectShopMenuC2Ev
 * GSRespectShopMenu::GSRespectShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15947
 * Address: 0x003c3904  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15947
 * Status: analysis listing
 */

003c3904 <_ZN17GSRespectShopMenuC2Ev>:
  3c3904:	e59f3048 	ldr	r3, [pc, #72]	; 3c3954 <_ZN17GSRespectShopMenuC2Ev+0x50>
  3c3908:	e3a01000 	mov	r1, #0	; 0x0
  3c390c:	e92d0070 	push	{r4, r5, r6}
  3c3910:	e59f5040 	ldr	r5, [pc, #64]	; 3c3958 <_ZN17GSRespectShopMenuC2Ev+0x54>
  3c3914:	e59f6040 	ldr	r6, [pc, #64]	; 3c395c <_ZN17GSRespectShopMenuC2Ev+0x58>
  3c3918:	e08f3003 	add	r3, pc, r3
  3c391c:	e59fc03c 	ldr	ip, [pc, #60]	; 3c3960 <_ZN17GSRespectShopMenuC2Ev+0x5c>
  3c3920:	e3a04001 	mov	r4, #1	; 0x1
  3c3924:	e7935005 	ldr	r5, [r3, r5]
  3c3928:	e7936006 	ldr	r6, [r3, r6]
  3c392c:	e793c00c 	ldr	ip, [r3, ip]
  3c3930:	e5c01006 	strb	r1, [r0, #6]
  3c3934:	e5c01004 	strb	r1, [r0, #4]
  3c3938:	e28cc008 	add	ip, ip, #8	; 0x8
  3c393c:	e5c01005 	strb	r1, [r0, #5]
  3c3940:	e580c000 	str	ip, [r0]
  3c3944:	e5c64000 	strb	r4, [r6]
  3c3948:	e5c54000 	strb	r4, [r5]
  3c394c:	e8bd0070 	pop	{r4, r5, r6}
  3c3950:	e12fff1e 	bx	lr
  3c3954:	00ac1b8c 	.word	0x00ac1b8c
  3c3958:	00003e4c 	.word	0x00003e4c
  3c395c:	0000405c 	.word	0x0000405c
  3c3960:	00002900 	.word	0x00002900
