/* _ZN16GSCustomShopMenuD1Ev
 * GSCustomShopMenu::~GSCustomShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7499
 * Address: 0x003bf168  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7499
 * Status: analysis listing
 */

003bf168 <_ZN16GSCustomShopMenuD1Ev>:
  3bf168:	e92d4070 	push	{r4, r5, r6, lr}
  3bf16c:	e59f60b0 	ldr	r6, [pc, #176]	; 3bf224 <_ZN16GSCustomShopMenuD1Ev+0xbc>
  3bf170:	e59f20b0 	ldr	r2, [pc, #176]	; 3bf228 <_ZN16GSCustomShopMenuD1Ev+0xc0>
  3bf174:	e1a04000 	mov	r4, r0
  3bf178:	e08f6006 	add	r6, pc, r6
  3bf17c:	e590304c 	ldr	r3, [r0, #76]
  3bf180:	e7962002 	ldr	r2, [r6, r2]
  3bf184:	e3530000 	cmp	r3, #0	; 0x0
  3bf188:	e2822008 	add	r2, r2, #8	; 0x8
  3bf18c:	e5802000 	str	r2, [r0]
  3bf190:	0a000003 	beq	3bf1a4 <_ZN16GSCustomShopMenuD1Ev+0x3c>
  3bf194:	e1a00003 	mov	r0, r3
  3bf198:	e5933000 	ldr	r3, [r3]
  3bf19c:	e1a0e00f 	mov	lr, pc
  3bf1a0:	e593f004 	ldr	pc, [r3, #4]
  3bf1a4:	e59f3080 	ldr	r3, [pc, #128]	; 3bf22c <_ZN16GSCustomShopMenuD1Ev+0xc4>
  3bf1a8:	e5945028 	ldr	r5, [r4, #40]
  3bf1ac:	e7963003 	ldr	r3, [r6, r3]
  3bf1b0:	e245500c 	sub	r5, r5, #12	; 0xc
  3bf1b4:	e1550003 	cmp	r5, r3
  3bf1b8:	1a000010 	bne	3bf200 <_ZN16GSCustomShopMenuD1Ev+0x98>
  3bf1bc:	e594001c 	ldr	r0, [r4, #28]
  3bf1c0:	e3500000 	cmp	r0, #0	; 0x0
  3bf1c4:	0a000001 	beq	3bf1d0 <_ZN16GSCustomShopMenuD1Ev+0x68>
  3bf1c8:	e3a01000 	mov	r1, #0	; 0x0
  3bf1cc:	ebff346b 	bl	38c380 <_Z10CustomFreePvi>
  3bf1d0:	e5940010 	ldr	r0, [r4, #16]
  3bf1d4:	e3500000 	cmp	r0, #0	; 0x0
  3bf1d8:	0a000001 	beq	3bf1e4 <_ZN16GSCustomShopMenuD1Ev+0x7c>
  3bf1dc:	e3a01000 	mov	r1, #0	; 0x0
  3bf1e0:	ebff3466 	bl	38c380 <_Z10CustomFreePvi>
  3bf1e4:	e5940004 	ldr	r0, [r4, #4]
  3bf1e8:	e3500000 	cmp	r0, #0	; 0x0
  3bf1ec:	0a000001 	beq	3bf1f8 <_ZN16GSCustomShopMenuD1Ev+0x90>
  3bf1f0:	e3a01000 	mov	r1, #0	; 0x0
  3bf1f4:	ebff3461 	bl	38c380 <_Z10CustomFreePvi>
  3bf1f8:	e1a00004 	mov	r0, r4
  3bf1fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3bf200:	e2850008 	add	r0, r5, #8	; 0x8
  3bf204:	e3e01000 	mvn	r1, #0	; 0x0
  3bf208:	eb231334 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bf20c:	e3500000 	cmp	r0, #0	; 0x0
  3bf210:	caffffe9 	bgt	3bf1bc <_ZN16GSCustomShopMenuD1Ev+0x54>
  3bf214:	e1a00005 	mov	r0, r5
  3bf218:	e3a01000 	mov	r1, #0	; 0x0
  3bf21c:	ebff3457 	bl	38c380 <_Z10CustomFreePvi>
  3bf220:	eaffffe5 	b	3bf1bc <_ZN16GSCustomShopMenuD1Ev+0x54>
  3bf224:	00ac632c 	.word	0x00ac632c
  3bf228:	00000d1c 	.word	0x00000d1c
  3bf22c:	000041b8 	.word	0x000041b8
