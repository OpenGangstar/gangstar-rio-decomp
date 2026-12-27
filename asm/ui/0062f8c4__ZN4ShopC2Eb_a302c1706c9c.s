/* _ZN4ShopC2Eb
 * Shop::Shop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26460
 * Address: 0x0062f8c4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26460
 * Status: analysis listing
 */

0062f8c4 <_ZN4ShopC2Eb>:
  62f8c4:	e92d4070 	push	{r4, r5, r6, lr}
  62f8c8:	e59f5030 	ldr	r5, [pc, #48]	; 62f900 <_ZN4ShopC2Eb+0x3c>
  62f8cc:	e1a04000 	mov	r4, r0
  62f8d0:	ebf95bde 	bl	486850 <_ZN10CheckpointC2Eb>
  62f8d4:	e59f3028 	ldr	r3, [pc, #40]	; 62f904 <_ZN4ShopC2Eb+0x40>
  62f8d8:	e08f5005 	add	r5, pc, r5
  62f8dc:	e3a02000 	mov	r2, #0	; 0x0
  62f8e0:	e1a00004 	mov	r0, r4
  62f8e4:	e5c420a0 	strb	r2, [r4, #160]
  62f8e8:	e7953003 	ldr	r3, [r5, r3]
  62f8ec:	e2832f47 	add	r2, r3, #284	; 0x11c
  62f8f0:	e2833008 	add	r3, r3, #8	; 0x8
  62f8f4:	e5842004 	str	r2, [r4, #4]
  62f8f8:	e5843000 	str	r3, [r4]
  62f8fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  62f900:	00855bcc 	.word	0x00855bcc
  62f904:	00004a80 	.word	0x00004a80
