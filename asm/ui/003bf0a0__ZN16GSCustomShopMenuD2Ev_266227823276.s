/* _ZN16GSCustomShopMenuD2Ev
 * GSCustomShopMenu::~GSCustomShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18764
 * Address: 0x003bf0a0  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18764
 * Status: analysis listing
 */

003bf0a0 <_ZN16GSCustomShopMenuD2Ev>:
  3bf0a0:	e92d4070 	push	{r4, r5, r6, lr}
  3bf0a4:	e59f60b0 	ldr	r6, [pc, #176]	; 3bf15c <_ZN16GSCustomShopMenuD2Ev+0xbc>
  3bf0a8:	e59f20b0 	ldr	r2, [pc, #176]	; 3bf160 <_ZN16GSCustomShopMenuD2Ev+0xc0>
  3bf0ac:	e1a04000 	mov	r4, r0
  3bf0b0:	e08f6006 	add	r6, pc, r6
  3bf0b4:	e590304c 	ldr	r3, [r0, #76]
  3bf0b8:	e7962002 	ldr	r2, [r6, r2]
  3bf0bc:	e3530000 	cmp	r3, #0	; 0x0
  3bf0c0:	e2822008 	add	r2, r2, #8	; 0x8
  3bf0c4:	e5802000 	str	r2, [r0]
  3bf0c8:	0a000003 	beq	3bf0dc <_ZN16GSCustomShopMenuD2Ev+0x3c>
  3bf0cc:	e1a00003 	mov	r0, r3
  3bf0d0:	e5933000 	ldr	r3, [r3]
  3bf0d4:	e1a0e00f 	mov	lr, pc
  3bf0d8:	e593f004 	ldr	pc, [r3, #4]
  3bf0dc:	e59f3080 	ldr	r3, [pc, #128]	; 3bf164 <_ZN16GSCustomShopMenuD2Ev+0xc4>
  3bf0e0:	e5945028 	ldr	r5, [r4, #40]
  3bf0e4:	e7963003 	ldr	r3, [r6, r3]
  3bf0e8:	e245500c 	sub	r5, r5, #12	; 0xc
  3bf0ec:	e1550003 	cmp	r5, r3
  3bf0f0:	1a000010 	bne	3bf138 <_ZN16GSCustomShopMenuD2Ev+0x98>
  3bf0f4:	e594001c 	ldr	r0, [r4, #28]
  3bf0f8:	e3500000 	cmp	r0, #0	; 0x0
  3bf0fc:	0a000001 	beq	3bf108 <_ZN16GSCustomShopMenuD2Ev+0x68>
  3bf100:	e3a01000 	mov	r1, #0	; 0x0
  3bf104:	ebff349d 	bl	38c380 <_Z10CustomFreePvi>
  3bf108:	e5940010 	ldr	r0, [r4, #16]
  3bf10c:	e3500000 	cmp	r0, #0	; 0x0
  3bf110:	0a000001 	beq	3bf11c <_ZN16GSCustomShopMenuD2Ev+0x7c>
  3bf114:	e3a01000 	mov	r1, #0	; 0x0
  3bf118:	ebff3498 	bl	38c380 <_Z10CustomFreePvi>
  3bf11c:	e5940004 	ldr	r0, [r4, #4]
  3bf120:	e3500000 	cmp	r0, #0	; 0x0
  3bf124:	0a000001 	beq	3bf130 <_ZN16GSCustomShopMenuD2Ev+0x90>
  3bf128:	e3a01000 	mov	r1, #0	; 0x0
  3bf12c:	ebff3493 	bl	38c380 <_Z10CustomFreePvi>
  3bf130:	e1a00004 	mov	r0, r4
  3bf134:	e8bd8070 	pop	{r4, r5, r6, pc}
  3bf138:	e2850008 	add	r0, r5, #8	; 0x8
  3bf13c:	e3e01000 	mvn	r1, #0	; 0x0
  3bf140:	eb231366 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bf144:	e3500000 	cmp	r0, #0	; 0x0
  3bf148:	caffffe9 	bgt	3bf0f4 <_ZN16GSCustomShopMenuD2Ev+0x54>
  3bf14c:	e1a00005 	mov	r0, r5
  3bf150:	e3a01000 	mov	r1, #0	; 0x0
  3bf154:	ebff3489 	bl	38c380 <_Z10CustomFreePvi>
  3bf158:	eaffffe5 	b	3bf0f4 <_ZN16GSCustomShopMenuD2Ev+0x54>
  3bf15c:	00ac63f4 	.word	0x00ac63f4
  3bf160:	00000d1c 	.word	0x00000d1c
  3bf164:	000041b8 	.word	0x000041b8
