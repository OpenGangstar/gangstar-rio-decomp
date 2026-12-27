/* _ZN15ShopItemManagerC2Ev
 * ShopItemManager::ShopItemManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22943
 * Address: 0x003e701c  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22943
 * Status: analysis listing
 */

003e701c <_ZN15ShopItemManagerC2Ev>:
  3e701c:	e59fc0dc 	ldr	ip, [pc, #220]	; 3e7100 <_ZN15ShopItemManagerC2Ev+0xe4>
  3e7020:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3e7024:	e59f60d8 	ldr	r6, [pc, #216]	; 3e7104 <_ZN15ShopItemManagerC2Ev+0xe8>
  3e7028:	e08fc00c 	add	ip, pc, ip
  3e702c:	e1a04000 	mov	r4, r0
  3e7030:	e59f10d0 	ldr	r1, [pc, #208]	; 3e7108 <_ZN15ShopItemManagerC2Ev+0xec>
  3e7034:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3e7038:	e79c6006 	ldr	r6, [ip, r6]
  3e703c:	e3a05000 	mov	r5, #0	; 0x0
  3e7040:	e08f1001 	add	r1, pc, r1
  3e7044:	e5805000 	str	r5, [r0]
  3e7048:	e5805004 	str	r5, [r0, #4]
  3e704c:	e286300c 	add	r3, r6, #12	; 0xc
  3e7050:	e5805008 	str	r5, [r0, #8]
  3e7054:	e28d2004 	add	r2, sp, #4	; 0x4
  3e7058:	e580305c 	str	r3, [r0, #92]
  3e705c:	e1a0000d 	mov	r0, sp
  3e7060:	e5843048 	str	r3, [r4, #72]
  3e7064:	e584304c 	str	r3, [r4, #76]
  3e7068:	e5843050 	str	r3, [r4, #80]
  3e706c:	e5843054 	str	r3, [r4, #84]
  3e7070:	e5843058 	str	r3, [r4, #88]
  3e7074:	e584500c 	str	r5, [r4, #12]
  3e7078:	e5845010 	str	r5, [r4, #16]
  3e707c:	e5845014 	str	r5, [r4, #20]
  3e7080:	e5845018 	str	r5, [r4, #24]
  3e7084:	e584501c 	str	r5, [r4, #28]
  3e7088:	e5845020 	str	r5, [r4, #32]
  3e708c:	e5845024 	str	r5, [r4, #36]
  3e7090:	e5845028 	str	r5, [r4, #40]
  3e7094:	e584502c 	str	r5, [r4, #44]
  3e7098:	e5845030 	str	r5, [r4, #48]
  3e709c:	e5845034 	str	r5, [r4, #52]
  3e70a0:	e5845038 	str	r5, [r4, #56]
  3e70a4:	e584503c 	str	r5, [r4, #60]
  3e70a8:	e5845040 	str	r5, [r4, #64]
  3e70ac:	e5845044 	str	r5, [r4, #68]
  3e70b0:	eb0037e4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3e70b4:	e1a00004 	mov	r0, r4
  3e70b8:	e1a0100d 	mov	r1, sp
  3e70bc:	eb0001b2 	bl	3e778c <_ZN15ShopItemManager4LoadERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e70c0:	e59d7000 	ldr	r7, [sp]
  3e70c4:	e247700c 	sub	r7, r7, #12	; 0xc
  3e70c8:	e1570006 	cmp	r7, r6
  3e70cc:	1a000002 	bne	3e70dc <_ZN15ShopItemManagerC2Ev+0xc0>
  3e70d0:	e1a00004 	mov	r0, r4
  3e70d4:	e28dd00c 	add	sp, sp, #12	; 0xc
  3e70d8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3e70dc:	e2870008 	add	r0, r7, #8	; 0x8
  3e70e0:	e3e01000 	mvn	r1, #0	; 0x0
  3e70e4:	eb22737d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e70e8:	e1500005 	cmp	r0, r5
  3e70ec:	cafffff7 	bgt	3e70d0 <_ZN15ShopItemManagerC2Ev+0xb4>
  3e70f0:	e1a00007 	mov	r0, r7
  3e70f4:	e1a01005 	mov	r1, r5
  3e70f8:	ebfe94a0 	bl	38c380 <_Z10CustomFreePvi>
  3e70fc:	eafffff3 	b	3e70d0 <_ZN15ShopItemManagerC2Ev+0xb4>
  3e7100:	00a9e47c 	.word	0x00a9e47c
  3e7104:	000041b8 	.word	0x000041b8
  3e7108:	00947158 	.word	0x00947158
