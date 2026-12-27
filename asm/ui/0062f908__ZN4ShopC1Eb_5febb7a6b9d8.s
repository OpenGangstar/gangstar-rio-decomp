/* _ZN4ShopC1Eb
 * Shop::Shop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23263
 * Address: 0x0062f908  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23263
 * Status: analysis listing
 */

0062f908 <_ZN4ShopC1Eb>:
  62f908:	e92d4070 	push	{r4, r5, r6, lr}
  62f90c:	e59f5030 	ldr	r5, [pc, #48]	; 62f944 <_ZN4ShopC1Eb+0x3c>
  62f910:	e1a04000 	mov	r4, r0
  62f914:	ebf95bcd 	bl	486850 <_ZN10CheckpointC2Eb>
  62f918:	e59f3028 	ldr	r3, [pc, #40]	; 62f948 <_ZN4ShopC1Eb+0x40>
  62f91c:	e08f5005 	add	r5, pc, r5
  62f920:	e3a02000 	mov	r2, #0	; 0x0
  62f924:	e1a00004 	mov	r0, r4
  62f928:	e5c420a0 	strb	r2, [r4, #160]
  62f92c:	e7953003 	ldr	r3, [r5, r3]
  62f930:	e2832f47 	add	r2, r3, #284	; 0x11c
  62f934:	e2833008 	add	r3, r3, #8	; 0x8
  62f938:	e5842004 	str	r2, [r4, #4]
  62f93c:	e5843000 	str	r3, [r4]
  62f940:	e8bd8070 	pop	{r4, r5, r6, pc}
  62f944:	00855b88 	.word	0x00855b88
  62f948:	00004a80 	.word	0x00004a80
