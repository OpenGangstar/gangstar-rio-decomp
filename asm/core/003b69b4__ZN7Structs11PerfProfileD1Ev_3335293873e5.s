/* _ZN7Structs11PerfProfileD1Ev
 * Structs::PerfProfile::~PerfProfile()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18149
 * Address: 0x003b69b4  Size: 0x21c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18149
 * Status: analysis listing
 */

003b69b4 <_ZN7Structs11PerfProfileD1Ev>:
  3b69b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3b69b8:	e59040f0 	ldr	r4, [r0, #240]
  3b69bc:	e59080f4 	ldr	r8, [r0, #244]
  3b69c0:	e1a07000 	mov	r7, r0
  3b69c4:	e1540008 	cmp	r4, r8
  3b69c8:	0a00004e 	beq	3b6b08 <_ZN7Structs11PerfProfileD1Ev+0x154>
  3b69cc:	e59f31f4 	ldr	r3, [pc, #500]	; 3b6bc8 <_ZN7Structs11PerfProfileD1Ev+0x214>
  3b69d0:	e79f5003 	ldr	r5, [pc, r3]
  3b69d4:	e5946000 	ldr	r6, [r4]
  3b69d8:	e2844008 	add	r4, r4, #8	; 0x8
  3b69dc:	e246600c 	sub	r6, r6, #12	; 0xc
  3b69e0:	e1560005 	cmp	r6, r5
  3b69e4:	1a00004a 	bne	3b6b14 <_ZN7Structs11PerfProfileD1Ev+0x160>
  3b69e8:	e1580004 	cmp	r8, r4
  3b69ec:	1afffff8 	bne	3b69d4 <_ZN7Structs11PerfProfileD1Ev+0x20>
  3b69f0:	e59700f0 	ldr	r0, [r7, #240]
  3b69f4:	e3500000 	cmp	r0, #0	; 0x0
  3b69f8:	0a000001 	beq	3b6a04 <_ZN7Structs11PerfProfileD1Ev+0x50>
  3b69fc:	e3a01000 	mov	r1, #0	; 0x0
  3b6a00:	ebff565e 	bl	38c380 <_Z10CustomFreePvi>
  3b6a04:	e59740c4 	ldr	r4, [r7, #196]
  3b6a08:	e244400c 	sub	r4, r4, #12	; 0xc
  3b6a0c:	e1540005 	cmp	r4, r5
  3b6a10:	1a000063 	bne	3b6ba4 <_ZN7Structs11PerfProfileD1Ev+0x1f0>
  3b6a14:	e28700ac 	add	r0, r7, #172	; 0xac
  3b6a18:	eb00fcce 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  3b6a1c:	e5974078 	ldr	r4, [r7, #120]
  3b6a20:	e597807c 	ldr	r8, [r7, #124]
  3b6a24:	e1540008 	cmp	r4, r8
  3b6a28:	0a000012 	beq	3b6a78 <_ZN7Structs11PerfProfileD1Ev+0xc4>
  3b6a2c:	e5943010 	ldr	r3, [r4, #16]
  3b6a30:	e3a01000 	mov	r1, #0	; 0x0
  3b6a34:	e1530001 	cmp	r3, r1
  3b6a38:	e1a00003 	mov	r0, r3
  3b6a3c:	0a000000 	beq	3b6a44 <_ZN7Structs11PerfProfileD1Ev+0x90>
  3b6a40:	ebff564e 	bl	38c380 <_Z10CustomFreePvi>
  3b6a44:	e5943004 	ldr	r3, [r4, #4]
  3b6a48:	e3a01000 	mov	r1, #0	; 0x0
  3b6a4c:	e1530001 	cmp	r3, r1
  3b6a50:	e1a00003 	mov	r0, r3
  3b6a54:	0a000000 	beq	3b6a5c <_ZN7Structs11PerfProfileD1Ev+0xa8>
  3b6a58:	ebff5648 	bl	38c380 <_Z10CustomFreePvi>
  3b6a5c:	e5946000 	ldr	r6, [r4]
  3b6a60:	e284401c 	add	r4, r4, #28	; 0x1c
  3b6a64:	e246600c 	sub	r6, r6, #12	; 0xc
  3b6a68:	e1560005 	cmp	r6, r5
  3b6a6c:	1a000043 	bne	3b6b80 <_ZN7Structs11PerfProfileD1Ev+0x1cc>
  3b6a70:	e1580004 	cmp	r8, r4
  3b6a74:	1affffec 	bne	3b6a2c <_ZN7Structs11PerfProfileD1Ev+0x78>
  3b6a78:	e5970078 	ldr	r0, [r7, #120]
  3b6a7c:	e3500000 	cmp	r0, #0	; 0x0
  3b6a80:	0a000001 	beq	3b6a8c <_ZN7Structs11PerfProfileD1Ev+0xd8>
  3b6a84:	e3a01000 	mov	r1, #0	; 0x0
  3b6a88:	ebff563c 	bl	38c380 <_Z10CustomFreePvi>
  3b6a8c:	e5974050 	ldr	r4, [r7, #80]
  3b6a90:	e244400c 	sub	r4, r4, #12	; 0xc
  3b6a94:	e1540005 	cmp	r4, r5
  3b6a98:	1a00002f 	bne	3b6b5c <_ZN7Structs11PerfProfileD1Ev+0x1a8>
  3b6a9c:	e5970040 	ldr	r0, [r7, #64]
  3b6aa0:	e3500000 	cmp	r0, #0	; 0x0
  3b6aa4:	0a000001 	beq	3b6ab0 <_ZN7Structs11PerfProfileD1Ev+0xfc>
  3b6aa8:	e3a01000 	mov	r1, #0	; 0x0
  3b6aac:	ebff5633 	bl	38c380 <_Z10CustomFreePvi>
  3b6ab0:	e5970034 	ldr	r0, [r7, #52]
  3b6ab4:	e3500000 	cmp	r0, #0	; 0x0
  3b6ab8:	0a000001 	beq	3b6ac4 <_ZN7Structs11PerfProfileD1Ev+0x110>
  3b6abc:	e3a01000 	mov	r1, #0	; 0x0
  3b6ac0:	ebff562e 	bl	38c380 <_Z10CustomFreePvi>
  3b6ac4:	e5974030 	ldr	r4, [r7, #48]
  3b6ac8:	e244400c 	sub	r4, r4, #12	; 0xc
  3b6acc:	e1540005 	cmp	r4, r5
  3b6ad0:	1a000018 	bne	3b6b38 <_ZN7Structs11PerfProfileD1Ev+0x184>
  3b6ad4:	e2870024 	add	r0, r7, #36	; 0x24
  3b6ad8:	eb00fc9e 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  3b6adc:	e5970018 	ldr	r0, [r7, #24]
  3b6ae0:	e3500000 	cmp	r0, #0	; 0x0
  3b6ae4:	0a000001 	beq	3b6af0 <_ZN7Structs11PerfProfileD1Ev+0x13c>
  3b6ae8:	e3a01000 	mov	r1, #0	; 0x0
  3b6aec:	ebff5623 	bl	38c380 <_Z10CustomFreePvi>
  3b6af0:	e287000c 	add	r0, r7, #12	; 0xc
  3b6af4:	eb00fc97 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  3b6af8:	e1a00007 	mov	r0, r7
  3b6afc:	eb00fc95 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  3b6b00:	e1a00007 	mov	r0, r7
  3b6b04:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3b6b08:	e59f30bc 	ldr	r3, [pc, #188]	; 3b6bcc <_ZN7Structs11PerfProfileD1Ev+0x218>
  3b6b0c:	e79f5003 	ldr	r5, [pc, r3]
  3b6b10:	eaffffb6 	b	3b69f0 <_ZN7Structs11PerfProfileD1Ev+0x3c>
  3b6b14:	e3e01000 	mvn	r1, #0	; 0x0
  3b6b18:	e2860008 	add	r0, r6, #8	; 0x8
  3b6b1c:	eb2334ef 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b6b20:	e3500000 	cmp	r0, #0	; 0x0
  3b6b24:	caffffaf 	bgt	3b69e8 <_ZN7Structs11PerfProfileD1Ev+0x34>
  3b6b28:	e1a00006 	mov	r0, r6
  3b6b2c:	e3a01000 	mov	r1, #0	; 0x0
  3b6b30:	ebff5612 	bl	38c380 <_Z10CustomFreePvi>
  3b6b34:	eaffffab 	b	3b69e8 <_ZN7Structs11PerfProfileD1Ev+0x34>
  3b6b38:	e2840008 	add	r0, r4, #8	; 0x8
  3b6b3c:	e3e01000 	mvn	r1, #0	; 0x0
  3b6b40:	eb2334e6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b6b44:	e3500000 	cmp	r0, #0	; 0x0
  3b6b48:	caffffe1 	bgt	3b6ad4 <_ZN7Structs11PerfProfileD1Ev+0x120>
  3b6b4c:	e1a00004 	mov	r0, r4
  3b6b50:	e3a01000 	mov	r1, #0	; 0x0
  3b6b54:	ebff5609 	bl	38c380 <_Z10CustomFreePvi>
  3b6b58:	eaffffdd 	b	3b6ad4 <_ZN7Structs11PerfProfileD1Ev+0x120>
  3b6b5c:	e2840008 	add	r0, r4, #8	; 0x8
  3b6b60:	e3e01000 	mvn	r1, #0	; 0x0
  3b6b64:	eb2334dd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b6b68:	e3500000 	cmp	r0, #0	; 0x0
  3b6b6c:	caffffca 	bgt	3b6a9c <_ZN7Structs11PerfProfileD1Ev+0xe8>
  3b6b70:	e1a00004 	mov	r0, r4
  3b6b74:	e3a01000 	mov	r1, #0	; 0x0
  3b6b78:	ebff5600 	bl	38c380 <_Z10CustomFreePvi>
  3b6b7c:	eaffffc6 	b	3b6a9c <_ZN7Structs11PerfProfileD1Ev+0xe8>
  3b6b80:	e3e01000 	mvn	r1, #0	; 0x0
  3b6b84:	e2860008 	add	r0, r6, #8	; 0x8
  3b6b88:	eb2334d4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b6b8c:	e3500000 	cmp	r0, #0	; 0x0
  3b6b90:	caffffb6 	bgt	3b6a70 <_ZN7Structs11PerfProfileD1Ev+0xbc>
  3b6b94:	e1a00006 	mov	r0, r6
  3b6b98:	e3a01000 	mov	r1, #0	; 0x0
  3b6b9c:	ebff55f7 	bl	38c380 <_Z10CustomFreePvi>
  3b6ba0:	eaffffb2 	b	3b6a70 <_ZN7Structs11PerfProfileD1Ev+0xbc>
  3b6ba4:	e2840008 	add	r0, r4, #8	; 0x8
  3b6ba8:	e3e01000 	mvn	r1, #0	; 0x0
  3b6bac:	eb2334cb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b6bb0:	e3500000 	cmp	r0, #0	; 0x0
  3b6bb4:	caffff96 	bgt	3b6a14 <_ZN7Structs11PerfProfileD1Ev+0x60>
  3b6bb8:	e1a00004 	mov	r0, r4
  3b6bbc:	e3a01000 	mov	r1, #0	; 0x0
  3b6bc0:	ebff55ee 	bl	38c380 <_Z10CustomFreePvi>
  3b6bc4:	eaffff92 	b	3b6a14 <_ZN7Structs11PerfProfileD1Ev+0x60>
  3b6bc8:	00ad2c8c 	.word	0x00ad2c8c
  3b6bcc:	00ad2b50 	.word	0x00ad2b50
