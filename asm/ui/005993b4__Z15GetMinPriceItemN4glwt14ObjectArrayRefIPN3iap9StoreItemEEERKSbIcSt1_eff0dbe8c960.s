/* _Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GetMinPriceItem(glwt::ObjectArrayRef<iap::StoreItem*>, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34388
 * Address: 0x005993b4  Size: 0x354
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GetMinPriceItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34388
 * Status: analysis listing
 */

005993b4 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  5993b4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5993b8:	ed2d8b02 	vstmdb	sp!, {d8}
  5993bc:	e24dd024 	sub	sp, sp, #36	; 0x24
  5993c0:	e59f9324 	ldr	r9, [pc, #804]	; 5996ec <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x338>
  5993c4:	e1a05000 	mov	r5, r0
  5993c8:	e58d1014 	str	r1, [sp, #20]
  5993cc:	e5903004 	ldr	r3, [r0, #4]
  5993d0:	e08f9009 	add	r9, pc, r9
  5993d4:	e3530000 	cmp	r3, #0	; 0x0
  5993d8:	0a0000c0 	beq	5996e0 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x32c>
  5993dc:	e5932018 	ldr	r2, [r3, #24]
  5993e0:	e593301c 	ldr	r3, [r3, #28]
  5993e4:	e0623003 	rsb	r3, r2, r3
  5993e8:	e1b03123 	lsrs	r3, r3, #2
  5993ec:	0a0000bb 	beq	5996e0 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x32c>
  5993f0:	e59f32f8 	ldr	r3, [pc, #760]	; 5996f0 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x33c>
  5993f4:	e3a06000 	mov	r6, #0	; 0x0
  5993f8:	e59fb2f4 	ldr	fp, [pc, #756]	; 5996f4 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x340>
  5993fc:	e2807008 	add	r7, r0, #8	; 0x8
  599400:	e08f3003 	add	r3, pc, r3
  599404:	e58d3018 	str	r3, [sp, #24]
  599408:	e59f32e8 	ldr	r3, [pc, #744]	; 5996f8 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x344>
  59940c:	e1a04006 	mov	r4, r6
  599410:	e58d6008 	str	r6, [sp, #8]
  599414:	e08f3003 	add	r3, pc, r3
  599418:	e58d301c 	str	r3, [sp, #28]
  59941c:	e59f32d8 	ldr	r3, [pc, #728]	; 5996fc <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x348>
  599420:	e08f3003 	add	r3, pc, r3
  599424:	e58d300c 	str	r3, [sp, #12]
  599428:	e59f32d0 	ldr	r3, [pc, #720]	; 599700 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x34c>
  59942c:	e08f3003 	add	r3, pc, r3
  599430:	e58d3010 	str	r3, [sp, #16]
  599434:	eb131ec7 	bl	a60f58 <_ZN3iap10InAppStore16GetStoreInstanceEv>
  599438:	e5953004 	ldr	r3, [r5, #4]
  59943c:	e3530000 	cmp	r3, #0	; 0x0
  599440:	e1a08000 	mov	r8, r0
  599444:	0a000005 	beq	599460 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xac>
  599448:	e593201c 	ldr	r2, [r3, #28]
  59944c:	e5933018 	ldr	r3, [r3, #24]
  599450:	e0632002 	rsb	r2, r3, r2
  599454:	e1560142 	cmp	r6, r2, asr #2
  599458:	30833106 	addcc	r3, r3, r6, lsl #2
  59945c:	3a000000 	bcc	599464 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb0>
  599460:	e1a03007 	mov	r3, r7
  599464:	e5930000 	ldr	r0, [r3]
  599468:	eb131300 	bl	a5e070 <_ZNK3iap9StoreItem6GetUidEv>
  59946c:	e1a01000 	mov	r1, r0
  599470:	e1a00008 	mov	r0, r8
  599474:	eb13233d 	bl	a62170 <_ZN3iap10InAppStore11GetItemInfoEPKc>
  599478:	e2508000 	subs	r8, r0, #0	; 0x0
  59947c:	0a000005 	beq	599498 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  599480:	eb1312fa 	bl	a5e070 <_ZNK3iap9StoreItem6GetUidEv>
  599484:	e799300b 	ldr	r3, [r9, fp]
  599488:	e5931000 	ldr	r1, [r3]
  59948c:	ebf75d69 	bl	370a38 <strcmp@plt>
  599490:	e3500000 	cmp	r0, #0	; 0x0
  599494:	1a00000d 	bne	5994d0 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x11c>
  599498:	e5953004 	ldr	r3, [r5, #4]
  59949c:	e3530000 	cmp	r3, #0	; 0x0
  5994a0:	0a000006 	beq	5994c0 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x10c>
  5994a4:	e5932018 	ldr	r2, [r3, #24]
  5994a8:	e2844001 	add	r4, r4, #1	; 0x1
  5994ac:	e593301c 	ldr	r3, [r3, #28]
  5994b0:	e1a06004 	mov	r6, r4
  5994b4:	e0622003 	rsb	r2, r2, r3
  5994b8:	e1540142 	cmp	r4, r2, asr #2
  5994bc:	3affffdc 	bcc	599434 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x80>
  5994c0:	e59d0008 	ldr	r0, [sp, #8]
  5994c4:	e28dd024 	add	sp, sp, #36	; 0x24
  5994c8:	ecbd8b02 	vldmia	sp!, {d8}
  5994cc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5994d0:	e59d1018 	ldr	r1, [sp, #24]
  5994d4:	e1a00008 	mov	r0, r8
  5994d8:	eb13149a 	bl	a5e748 <_ZNK3iap9StoreItem11GetPropertyEPKc>
  5994dc:	e59d3014 	ldr	r3, [sp, #20]
  5994e0:	e593a000 	ldr	sl, [r3]
  5994e4:	e58d0004 	str	r0, [sp, #4]
  5994e8:	ebf75c1d 	bl	370564 <strlen@plt>
  5994ec:	e59d1004 	ldr	r1, [sp, #4]
  5994f0:	e1a03000 	mov	r3, r0
  5994f4:	e1a0000a 	mov	r0, sl
  5994f8:	e51aa00c 	ldr	sl, [sl, #-12]
  5994fc:	e58d3004 	str	r3, [sp, #4]
  599500:	e153000a 	cmp	r3, sl
  599504:	31a02003 	movcc	r2, r3
  599508:	21a0200a 	movcs	r2, sl
  59950c:	ebf75e00 	bl	370d14 <memcmp@plt>
  599510:	e59d3004 	ldr	r3, [sp, #4]
  599514:	e3500000 	cmp	r0, #0	; 0x0
  599518:	1affffde 	bne	599498 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  59951c:	e15a0003 	cmp	sl, r3
  599520:	1affffdc 	bne	599498 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  599524:	e1a00008 	mov	r0, r8
  599528:	e59d101c 	ldr	r1, [sp, #28]
  59952c:	eb13152b 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  599530:	ec410b17 	vmov	d7, r0, r1
  599534:	eeb57b40 	fcmpzd	d7
  599538:	eef1fa10 	fmstat
  59953c:	0affffd5 	beq	599498 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  599540:	e59d3008 	ldr	r3, [sp, #8]
  599544:	e3530000 	cmp	r3, #0	; 0x0
  599548:	0a000026 	beq	5995e8 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x234>
  59954c:	e5953004 	ldr	r3, [r5, #4]
  599550:	e3530000 	cmp	r3, #0	; 0x0
  599554:	0a000005 	beq	599570 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1bc>
  599558:	e593201c 	ldr	r2, [r3, #28]
  59955c:	e5933018 	ldr	r3, [r3, #24]
  599560:	e0632002 	rsb	r2, r3, r2
  599564:	e1560142 	cmp	r6, r2, asr #2
  599568:	30833106 	addcc	r3, r3, r6, lsl #2
  59956c:	3a000000 	bcc	599574 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1c0>
  599570:	e1a03007 	mov	r3, r7
  599574:	e5930000 	ldr	r0, [r3]
  599578:	e59d100c 	ldr	r1, [sp, #12]
  59957c:	eb131517 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  599580:	ec410b17 	vmov	d7, r0, r1
  599584:	eeb57b40 	fcmpzd	d7
  599588:	eef1fa10 	fmstat
  59958c:	0a000022 	beq	59961c <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x268>
  599590:	e59d0008 	ldr	r0, [sp, #8]
  599594:	e59d100c 	ldr	r1, [sp, #12]
  599598:	eb131510 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  59959c:	e5953004 	ldr	r3, [r5, #4]
  5995a0:	e3530000 	cmp	r3, #0	; 0x0
  5995a4:	ec410b18 	vmov	d8, r0, r1
  5995a8:	0a000005 	beq	5995c4 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x210>
  5995ac:	e593201c 	ldr	r2, [r3, #28]
  5995b0:	e5933018 	ldr	r3, [r3, #24]
  5995b4:	e0632002 	rsb	r2, r3, r2
  5995b8:	e1560142 	cmp	r6, r2, asr #2
  5995bc:	30833106 	addcc	r3, r3, r6, lsl #2
  5995c0:	3a000000 	bcc	5995c8 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x214>
  5995c4:	e1a03007 	mov	r3, r7
  5995c8:	e59f1134 	ldr	r1, [pc, #308]	; 599704 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x350>
  5995cc:	e5930000 	ldr	r0, [r3]
  5995d0:	e08f1001 	add	r1, pc, r1
  5995d4:	eb131501 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  5995d8:	ec410b17 	vmov	d7, r0, r1
  5995dc:	eeb48bc7 	fcmped	d8, d7
  5995e0:	eef1fa10 	fmstat
  5995e4:	da00000c 	ble	59961c <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x268>
  5995e8:	e5953004 	ldr	r3, [r5, #4]
  5995ec:	e3530000 	cmp	r3, #0	; 0x0
  5995f0:	0a000005 	beq	59960c <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x258>
  5995f4:	e5932018 	ldr	r2, [r3, #24]
  5995f8:	e593101c 	ldr	r1, [r3, #28]
  5995fc:	e0621001 	rsb	r1, r2, r1
  599600:	e1560141 	cmp	r6, r1, asr #2
  599604:	30822106 	addcc	r2, r2, r6, lsl #2
  599608:	3a000000 	bcc	599610 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x25c>
  59960c:	e1a02007 	mov	r2, r7
  599610:	e5922000 	ldr	r2, [r2]
  599614:	e58d2008 	str	r2, [sp, #8]
  599618:	eaffff9f 	b	59949c <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe8>
  59961c:	e5953004 	ldr	r3, [r5, #4]
  599620:	e3530000 	cmp	r3, #0	; 0x0
  599624:	0a000005 	beq	599640 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28c>
  599628:	e593201c 	ldr	r2, [r3, #28]
  59962c:	e5933018 	ldr	r3, [r3, #24]
  599630:	e0632002 	rsb	r2, r3, r2
  599634:	e1560142 	cmp	r6, r2, asr #2
  599638:	30833106 	addcc	r3, r3, r6, lsl #2
  59963c:	3a000000 	bcc	599644 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x290>
  599640:	e1a03007 	mov	r3, r7
  599644:	e5930000 	ldr	r0, [r3]
  599648:	e59d1010 	ldr	r1, [sp, #16]
  59964c:	eb1314e3 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  599650:	ec410b17 	vmov	d7, r0, r1
  599654:	eeb57b40 	fcmpzd	d7
  599658:	eef1fa10 	fmstat
  59965c:	1affff8d 	bne	599498 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  599660:	e59d0008 	ldr	r0, [sp, #8]
  599664:	eb131711 	bl	a5f2b0 <_ZNK3iap9StoreItem9GetAmountEv>
  599668:	e5953004 	ldr	r3, [r5, #4]
  59966c:	e3530000 	cmp	r3, #0	; 0x0
  599670:	e1a08000 	mov	r8, r0
  599674:	0a000005 	beq	599690 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2dc>
  599678:	e593201c 	ldr	r2, [r3, #28]
  59967c:	e5933018 	ldr	r3, [r3, #24]
  599680:	e0632002 	rsb	r2, r3, r2
  599684:	e1560142 	cmp	r6, r2, asr #2
  599688:	30833106 	addcc	r3, r3, r6, lsl #2
  59968c:	3a000000 	bcc	599694 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2e0>
  599690:	e1a03007 	mov	r3, r7
  599694:	e5930000 	ldr	r0, [r3]
  599698:	eb131704 	bl	a5f2b0 <_ZNK3iap9StoreItem9GetAmountEv>
  59969c:	e1580000 	cmp	r8, r0
  5996a0:	daffff7c 	ble	599498 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  5996a4:	e5953004 	ldr	r3, [r5, #4]
  5996a8:	e3530000 	cmp	r3, #0	; 0x0
  5996ac:	0a000005 	beq	5996c8 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x314>
  5996b0:	e593201c 	ldr	r2, [r3, #28]
  5996b4:	e5933018 	ldr	r3, [r3, #24]
  5996b8:	e0632002 	rsb	r2, r3, r2
  5996bc:	e1560142 	cmp	r6, r2, asr #2
  5996c0:	30833106 	addcc	r3, r3, r6, lsl #2
  5996c4:	3a000000 	bcc	5996cc <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x318>
  5996c8:	e1a03007 	mov	r3, r7
  5996cc:	e5930000 	ldr	r0, [r3]
  5996d0:	eb1316f6 	bl	a5f2b0 <_ZNK3iap9StoreItem9GetAmountEv>
  5996d4:	e3500000 	cmp	r0, #0	; 0x0
  5996d8:	caffffc2 	bgt	5995e8 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x234>
  5996dc:	eaffff6d 	b	599498 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  5996e0:	e3a03000 	mov	r3, #0	; 0x0
  5996e4:	e58d3008 	str	r3, [sp, #8]
  5996e8:	eaffff74 	b	5994c0 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x10c>
  5996ec:	008ec0d4 	.word	0x008ec0d4
  5996f0:	007ad6a4 	.word	0x007ad6a4
  5996f4:	00000674 	.word	0x00000674
  5996f8:	007fbccc 	.word	0x007fbccc
  5996fc:	007fbcc0 	.word	0x007fbcc0
  599700:	007fbcb4 	.word	0x007fbcb4
  599704:	007fbb10 	.word	0x007fbb10
