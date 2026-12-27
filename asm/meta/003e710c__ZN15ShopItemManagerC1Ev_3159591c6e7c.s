/* _ZN15ShopItemManagerC1Ev
 * ShopItemManager::ShopItemManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13229
 * Address: 0x003e710c  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13229
 * Status: analysis listing
 */

003e710c <_ZN15ShopItemManagerC1Ev>:
  3e710c:	e59fc0dc 	ldr	ip, [pc, #220]	; 3e71f0 <_ZN15ShopItemManagerC1Ev+0xe4>
  3e7110:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3e7114:	e59f60d8 	ldr	r6, [pc, #216]	; 3e71f4 <_ZN15ShopItemManagerC1Ev+0xe8>
  3e7118:	e08fc00c 	add	ip, pc, ip
  3e711c:	e1a04000 	mov	r4, r0
  3e7120:	e59f10d0 	ldr	r1, [pc, #208]	; 3e71f8 <_ZN15ShopItemManagerC1Ev+0xec>
  3e7124:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3e7128:	e79c6006 	ldr	r6, [ip, r6]
  3e712c:	e3a05000 	mov	r5, #0	; 0x0
  3e7130:	e08f1001 	add	r1, pc, r1
  3e7134:	e5805000 	str	r5, [r0]
  3e7138:	e5805004 	str	r5, [r0, #4]
  3e713c:	e286300c 	add	r3, r6, #12	; 0xc
  3e7140:	e5805008 	str	r5, [r0, #8]
  3e7144:	e28d2004 	add	r2, sp, #4	; 0x4
  3e7148:	e580305c 	str	r3, [r0, #92]
  3e714c:	e1a0000d 	mov	r0, sp
  3e7150:	e5843048 	str	r3, [r4, #72]
  3e7154:	e584304c 	str	r3, [r4, #76]
  3e7158:	e5843050 	str	r3, [r4, #80]
  3e715c:	e5843054 	str	r3, [r4, #84]
  3e7160:	e5843058 	str	r3, [r4, #88]
  3e7164:	e584500c 	str	r5, [r4, #12]
  3e7168:	e5845010 	str	r5, [r4, #16]
  3e716c:	e5845014 	str	r5, [r4, #20]
  3e7170:	e5845018 	str	r5, [r4, #24]
  3e7174:	e584501c 	str	r5, [r4, #28]
  3e7178:	e5845020 	str	r5, [r4, #32]
  3e717c:	e5845024 	str	r5, [r4, #36]
  3e7180:	e5845028 	str	r5, [r4, #40]
  3e7184:	e584502c 	str	r5, [r4, #44]
  3e7188:	e5845030 	str	r5, [r4, #48]
  3e718c:	e5845034 	str	r5, [r4, #52]
  3e7190:	e5845038 	str	r5, [r4, #56]
  3e7194:	e584503c 	str	r5, [r4, #60]
  3e7198:	e5845040 	str	r5, [r4, #64]
  3e719c:	e5845044 	str	r5, [r4, #68]
  3e71a0:	eb0037a8 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3e71a4:	e1a00004 	mov	r0, r4
  3e71a8:	e1a0100d 	mov	r1, sp
  3e71ac:	eb000176 	bl	3e778c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e71b0:	e59d7000 	ldr	r7, [sp]
  3e71b4:	e247700c 	sub	r7, r7, #12	; 0xc
  3e71b8:	e1570006 	cmp	r7, r6
  3e71bc:	1a000002 	bne	3e71cc <_ZN15ShopItemManagerC1Ev+0xc0>
  3e71c0:	e1a00004 	mov	r0, r4
  3e71c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  3e71c8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3e71cc:	e2870008 	add	r0, r7, #8	; 0x8
  3e71d0:	e3e01000 	mvn	r1, #0	; 0x0
  3e71d4:	eb227341 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e71d8:	e1500005 	cmp	r0, r5
  3e71dc:	cafffff7 	bgt	3e71c0 <_ZN15ShopItemManagerC1Ev+0xb4>
  3e71e0:	e1a00007 	mov	r0, r7
  3e71e4:	e1a01005 	mov	r1, r5
  3e71e8:	ebfe9464 	bl	38c380 <_Z10CustomFreePvi>
  3e71ec:	eafffff3 	b	3e71c0 <_ZN15ShopItemManagerC1Ev+0xb4>
  3e71f0:	00a9e38c 	.word	0x00a9e38c
  3e71f4:	000041b8 	.word	0x000041b8
  3e71f8:	00947068 	.word	0x00947068
