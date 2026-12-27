/* _ZN14GSCashShopMenuC2Ev
 * GSCashShopMenu::GSCashShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13448
 * Address: 0x003bb1a0  Size: 0x1bf4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13448
 * Status: analysis listing
 */

003bb1a0 <_ZN14GSCashShopMenuC2Ev>:
  3bb1a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3bb1a4:	e59f5fcc 	ldr	r5, [pc, #4044]	; 3bc178 <_ZN14GSCashShopMenuC2Ev+0xfd8>
  3bb1a8:	e59f3fcc 	ldr	r3, [pc, #4044]	; 3bc17c <_ZN14GSCashShopMenuC2Ev+0xfdc>
  3bb1ac:	e1a07000 	mov	r7, r0
  3bb1b0:	e08f5005 	add	r5, pc, r5
  3bb1b4:	e59f1fc4 	ldr	r1, [pc, #4036]	; 3bc180 <_ZN14GSCashShopMenuC2Ev+0xfe0>
  3bb1b8:	e24dde41 	sub	sp, sp, #1040	; 0x410
  3bb1bc:	e3a08000 	mov	r8, #0	; 0x0
  3bb1c0:	e795c003 	ldr	ip, [r5, r3]
  3bb1c4:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3bb1c8:	e59f3fb4 	ldr	r3, [pc, #4020]	; 3bc184 <_ZN14GSCashShopMenuC2Ev+0xfe4>
  3bb1cc:	e3a04001 	mov	r4, #1	; 0x1
  3bb1d0:	e7951001 	ldr	r1, [r5, r1]
  3bb1d4:	e282200c 	add	r2, r2, #12	; 0xc
  3bb1d8:	e5878004 	str	r8, [r7, #4]
  3bb1dc:	e28d0f8b 	add	r0, sp, #556	; 0x22c
  3bb1e0:	e7953003 	ldr	r3, [r5, r3]
  3bb1e4:	e2811008 	add	r1, r1, #8	; 0x8
  3bb1e8:	e5871000 	str	r1, [r7]
  3bb1ec:	e2876004 	add	r6, r7, #4	; 0x4
  3bb1f0:	e59f1f90 	ldr	r1, [pc, #3984]	; 3bc188 <_ZN14GSCashShopMenuC2Ev+0xfe8>
  3bb1f4:	e5878008 	str	r8, [r7, #8]
  3bb1f8:	e587800c 	str	r8, [r7, #12]
  3bb1fc:	e08f1001 	add	r1, pc, r1
  3bb200:	e5c78010 	strb	r8, [r7, #16]
  3bb204:	e5c78011 	strb	r8, [r7, #17]
  3bb208:	e5c78012 	strb	r8, [r7, #18]
  3bb20c:	e5878014 	str	r8, [r7, #20]
  3bb210:	e5878018 	str	r8, [r7, #24]
  3bb214:	e587801c 	str	r8, [r7, #28]
  3bb218:	e5cc4000 	strb	r4, [ip]
  3bb21c:	e5c34000 	strb	r4, [r3]
  3bb220:	eb00e788 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb224:	e59f1f60 	ldr	r1, [pc, #3936]	; 3bc18c <_ZN14GSCashShopMenuC2Ev+0xfec>
  3bb228:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3bb22c:	e28d0f8a 	add	r0, sp, #552	; 0x228
  3bb230:	e2822008 	add	r2, r2, #8	; 0x8
  3bb234:	e08f1001 	add	r1, pc, r1
  3bb238:	eb00e782 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb23c:	e59d022c 	ldr	r0, [sp, #556]
  3bb240:	e28d1fda 	add	r1, sp, #872	; 0x368
  3bb244:	e28d2fdb 	add	r2, sp, #876	; 0x36c
  3bb248:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb24c:	e58d817c 	str	r8, [sp, #380]
  3bb250:	eb012792 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb254:	e28d1e36 	add	r1, sp, #864	; 0x360
  3bb258:	e28d2fd9 	add	r2, sp, #868	; 0x364
  3bb25c:	e58d0180 	str	r0, [sp, #384]
  3bb260:	e59d0228 	ldr	r0, [sp, #552]
  3bb264:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb268:	eb01278c 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb26c:	e59f3f1c 	ldr	r3, [pc, #3868]	; 3bc190 <_ZN14GSCashShopMenuC2Ev+0xff0>
  3bb270:	e28d1f5f 	add	r1, sp, #380	; 0x17c
  3bb274:	e5cd4188 	strb	r4, [sp, #392]
  3bb278:	e5cd8189 	strb	r8, [sp, #393]
  3bb27c:	e7953003 	ldr	r3, [r5, r3]
  3bb280:	e58d318c 	str	r3, [sp, #396]
  3bb284:	e58d0184 	str	r0, [sp, #388]
  3bb288:	e1a00006 	mov	r0, r6
  3bb28c:	eb00efd9 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb290:	e59f3efc 	ldr	r3, [pc, #3836]	; 3bc194 <_ZN14GSCashShopMenuC2Ev+0xff4>
  3bb294:	e59da184 	ldr	sl, [sp, #388]
  3bb298:	e7954003 	ldr	r4, [r5, r3]
  3bb29c:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bb2a0:	e15a0004 	cmp	sl, r4
  3bb2a4:	1a0003ea 	bne	3bc254 <_ZN14GSCashShopMenuC2Ev+0x10b4>
  3bb2a8:	e59d8180 	ldr	r8, [sp, #384]
  3bb2ac:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb2b0:	e1540008 	cmp	r4, r8
  3bb2b4:	1a0006ad 	bne	3bcd70 <_ZN14GSCashShopMenuC2Ev+0x1bd0>
  3bb2b8:	e59d8228 	ldr	r8, [sp, #552]
  3bb2bc:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb2c0:	e1540008 	cmp	r4, r8
  3bb2c4:	1a0006a0 	bne	3bcd4c <_ZN14GSCashShopMenuC2Ev+0x1bac>
  3bb2c8:	e59d822c 	ldr	r8, [sp, #556]
  3bb2cc:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb2d0:	e1540008 	cmp	r4, r8
  3bb2d4:	1a000693 	bne	3bcd28 <_ZN14GSCashShopMenuC2Ev+0x1b88>
  3bb2d8:	e59f8eb8 	ldr	r8, [pc, #3768]	; 3bc198 <_ZN14GSCashShopMenuC2Ev+0xff8>
  3bb2dc:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3bb2e0:	e2822004 	add	r2, r2, #4	; 0x4
  3bb2e4:	e28d0f89 	add	r0, sp, #548	; 0x224
  3bb2e8:	e08f8008 	add	r8, pc, r8
  3bb2ec:	e3a0a001 	mov	sl, #1	; 0x1
  3bb2f0:	e1a01008 	mov	r1, r8
  3bb2f4:	e3a09000 	mov	r9, #0	; 0x0
  3bb2f8:	eb00e752 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb2fc:	e1a01008 	mov	r1, r8
  3bb300:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3bb304:	e28d0e22 	add	r0, sp, #544	; 0x220
  3bb308:	eb00e74e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb30c:	e59d0224 	ldr	r0, [sp, #548]
  3bb310:	e28d1fd6 	add	r1, sp, #856	; 0x358
  3bb314:	e28d2fd7 	add	r2, sp, #860	; 0x35c
  3bb318:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb31c:	e58da168 	str	sl, [sp, #360]
  3bb320:	eb01275e 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb324:	e28d1e35 	add	r1, sp, #848	; 0x350
  3bb328:	e28d2fd5 	add	r2, sp, #852	; 0x354
  3bb32c:	e58d016c 	str	r0, [sp, #364]
  3bb330:	e59d0220 	ldr	r0, [sp, #544]
  3bb334:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb338:	eb012758 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb33c:	e59f3e58 	ldr	r3, [pc, #3672]	; 3bc19c <_ZN14GSCashShopMenuC2Ev+0xffc>
  3bb340:	e28d1f5a 	add	r1, sp, #360	; 0x168
  3bb344:	e5cda174 	strb	sl, [sp, #372]
  3bb348:	e5cd9175 	strb	r9, [sp, #373]
  3bb34c:	e7953003 	ldr	r3, [r5, r3]
  3bb350:	e58d3178 	str	r3, [sp, #376]
  3bb354:	e58d0170 	str	r0, [sp, #368]
  3bb358:	e1a00006 	mov	r0, r6
  3bb35c:	eb00efa5 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb360:	e59d8170 	ldr	r8, [sp, #368]
  3bb364:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb368:	e1540008 	cmp	r4, r8
  3bb36c:	1a000664 	bne	3bcd04 <_ZN14GSCashShopMenuC2Ev+0x1b64>
  3bb370:	e59d816c 	ldr	r8, [sp, #364]
  3bb374:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb378:	e1540008 	cmp	r4, r8
  3bb37c:	1a000657 	bne	3bcce0 <_ZN14GSCashShopMenuC2Ev+0x1b40>
  3bb380:	e59d8220 	ldr	r8, [sp, #544]
  3bb384:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb388:	e1540008 	cmp	r4, r8
  3bb38c:	1a00064a 	bne	3bccbc <_ZN14GSCashShopMenuC2Ev+0x1b1c>
  3bb390:	e59d8224 	ldr	r8, [sp, #548]
  3bb394:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb398:	e1540008 	cmp	r4, r8
  3bb39c:	1a00063d 	bne	3bcc98 <_ZN14GSCashShopMenuC2Ev+0x1af8>
  3bb3a0:	e59f8df8 	ldr	r8, [pc, #3576]	; 3bc1a0 <_ZN14GSCashShopMenuC2Ev+0x1000>
  3bb3a4:	e28d2fff 	add	r2, sp, #1020	; 0x3fc
  3bb3a8:	e28d0f87 	add	r0, sp, #540	; 0x21c
  3bb3ac:	e3a0a000 	mov	sl, #0	; 0x0
  3bb3b0:	e08f8008 	add	r8, pc, r8
  3bb3b4:	e1a01008 	mov	r1, r8
  3bb3b8:	eb00e722 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb3bc:	e1a01008 	mov	r1, r8
  3bb3c0:	e28d2ffe 	add	r2, sp, #1016	; 0x3f8
  3bb3c4:	e28d0f86 	add	r0, sp, #536	; 0x218
  3bb3c8:	eb00e71e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb3cc:	e59d021c 	ldr	r0, [sp, #540]
  3bb3d0:	e28d1fd2 	add	r1, sp, #840	; 0x348
  3bb3d4:	e28d2fd3 	add	r2, sp, #844	; 0x34c
  3bb3d8:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb3dc:	e3a03002 	mov	r3, #2	; 0x2
  3bb3e0:	e58d3154 	str	r3, [sp, #340]
  3bb3e4:	eb01272d 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb3e8:	e28d1d0d 	add	r1, sp, #832	; 0x340
  3bb3ec:	e28d2fd1 	add	r2, sp, #836	; 0x344
  3bb3f0:	e58d0158 	str	r0, [sp, #344]
  3bb3f4:	e59d0218 	ldr	r0, [sp, #536]
  3bb3f8:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb3fc:	eb012727 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb400:	e3a03001 	mov	r3, #1	; 0x1
  3bb404:	e5cd3160 	strb	r3, [sp, #352]
  3bb408:	e28d1f55 	add	r1, sp, #340	; 0x154
  3bb40c:	e59f3d90 	ldr	r3, [pc, #3472]	; 3bc1a4 <_ZN14GSCashShopMenuC2Ev+0x1004>
  3bb410:	e5cda161 	strb	sl, [sp, #353]
  3bb414:	e7953003 	ldr	r3, [r5, r3]
  3bb418:	e58d3164 	str	r3, [sp, #356]
  3bb41c:	e58d015c 	str	r0, [sp, #348]
  3bb420:	e1a00006 	mov	r0, r6
  3bb424:	eb00ef73 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb428:	e59d815c 	ldr	r8, [sp, #348]
  3bb42c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb430:	e1540008 	cmp	r4, r8
  3bb434:	1a00060e 	bne	3bcc74 <_ZN14GSCashShopMenuC2Ev+0x1ad4>
  3bb438:	e59d8158 	ldr	r8, [sp, #344]
  3bb43c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb440:	e1540008 	cmp	r4, r8
  3bb444:	1a000601 	bne	3bcc50 <_ZN14GSCashShopMenuC2Ev+0x1ab0>
  3bb448:	e59d8218 	ldr	r8, [sp, #536]
  3bb44c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb450:	e1540008 	cmp	r4, r8
  3bb454:	1a0005f4 	bne	3bcc2c <_ZN14GSCashShopMenuC2Ev+0x1a8c>
  3bb458:	e59d821c 	ldr	r8, [sp, #540]
  3bb45c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb460:	e1540008 	cmp	r4, r8
  3bb464:	1a0005e7 	bne	3bcc08 <_ZN14GSCashShopMenuC2Ev+0x1a68>
  3bb468:	e59f1d38 	ldr	r1, [pc, #3384]	; 3bc1a8 <_ZN14GSCashShopMenuC2Ev+0x1008>
  3bb46c:	e28d2ffd 	add	r2, sp, #1012	; 0x3f4
  3bb470:	e28d0f85 	add	r0, sp, #532	; 0x214
  3bb474:	e3a08000 	mov	r8, #0	; 0x0
  3bb478:	e08f1001 	add	r1, pc, r1
  3bb47c:	eb00e6f1 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb480:	e59f1d24 	ldr	r1, [pc, #3364]	; 3bc1ac <_ZN14GSCashShopMenuC2Ev+0x100c>
  3bb484:	e28d2e3f 	add	r2, sp, #1008	; 0x3f0
  3bb488:	e28d0e21 	add	r0, sp, #528	; 0x210
  3bb48c:	e08f1001 	add	r1, pc, r1
  3bb490:	eb00e6ec 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb494:	e59d0214 	ldr	r0, [sp, #532]
  3bb498:	e28d1fce 	add	r1, sp, #824	; 0x338
  3bb49c:	e28d2fcf 	add	r2, sp, #828	; 0x33c
  3bb4a0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb4a4:	e3a03004 	mov	r3, #4	; 0x4
  3bb4a8:	e58d3140 	str	r3, [sp, #320]
  3bb4ac:	eb0126fb 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb4b0:	e28d1e33 	add	r1, sp, #816	; 0x330
  3bb4b4:	e28d2fcd 	add	r2, sp, #820	; 0x334
  3bb4b8:	e58d0144 	str	r0, [sp, #324]
  3bb4bc:	e59d0210 	ldr	r0, [sp, #528]
  3bb4c0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb4c4:	eb0126f5 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb4c8:	e59f3ce0 	ldr	r3, [pc, #3296]	; 3bc1b0 <_ZN14GSCashShopMenuC2Ev+0x1010>
  3bb4cc:	e28d1d05 	add	r1, sp, #320	; 0x140
  3bb4d0:	e5cd814c 	strb	r8, [sp, #332]
  3bb4d4:	e5cd814d 	strb	r8, [sp, #333]
  3bb4d8:	e7953003 	ldr	r3, [r5, r3]
  3bb4dc:	e58d3150 	str	r3, [sp, #336]
  3bb4e0:	e58d0148 	str	r0, [sp, #328]
  3bb4e4:	e1a00006 	mov	r0, r6
  3bb4e8:	eb00ef42 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb4ec:	e59da148 	ldr	sl, [sp, #328]
  3bb4f0:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bb4f4:	e154000a 	cmp	r4, sl
  3bb4f8:	1a0005b9 	bne	3bcbe4 <_ZN14GSCashShopMenuC2Ev+0x1a44>
  3bb4fc:	e59d8144 	ldr	r8, [sp, #324]
  3bb500:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb504:	e1540008 	cmp	r4, r8
  3bb508:	1a0005ac 	bne	3bcbc0 <_ZN14GSCashShopMenuC2Ev+0x1a20>
  3bb50c:	e59d8210 	ldr	r8, [sp, #528]
  3bb510:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb514:	e1540008 	cmp	r4, r8
  3bb518:	1a00059f 	bne	3bcb9c <_ZN14GSCashShopMenuC2Ev+0x19fc>
  3bb51c:	e59d8214 	ldr	r8, [sp, #532]
  3bb520:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb524:	e1540008 	cmp	r4, r8
  3bb528:	1a000592 	bne	3bcb78 <_ZN14GSCashShopMenuC2Ev+0x19d8>
  3bb52c:	e59f1c80 	ldr	r1, [pc, #3200]	; 3bc1b4 <_ZN14GSCashShopMenuC2Ev+0x1014>
  3bb530:	e28d2ffb 	add	r2, sp, #1004	; 0x3ec
  3bb534:	e28d0f83 	add	r0, sp, #524	; 0x20c
  3bb538:	e3a08000 	mov	r8, #0	; 0x0
  3bb53c:	e08f1001 	add	r1, pc, r1
  3bb540:	eb00e6c0 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb544:	e59f1c6c 	ldr	r1, [pc, #3180]	; 3bc1b8 <_ZN14GSCashShopMenuC2Ev+0x1018>
  3bb548:	e28d2ffa 	add	r2, sp, #1000	; 0x3e8
  3bb54c:	e28d0f82 	add	r0, sp, #520	; 0x208
  3bb550:	e08f1001 	add	r1, pc, r1
  3bb554:	eb00e6bb 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb558:	e59d020c 	ldr	r0, [sp, #524]
  3bb55c:	e28d1fca 	add	r1, sp, #808	; 0x328
  3bb560:	e28d2fcb 	add	r2, sp, #812	; 0x32c
  3bb564:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb568:	e3a03005 	mov	r3, #5	; 0x5
  3bb56c:	e58d312c 	str	r3, [sp, #300]
  3bb570:	eb0126ca 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb574:	e28d1e32 	add	r1, sp, #800	; 0x320
  3bb578:	e28d2fc9 	add	r2, sp, #804	; 0x324
  3bb57c:	e58d0130 	str	r0, [sp, #304]
  3bb580:	e59d0208 	ldr	r0, [sp, #520]
  3bb584:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb588:	eb0126c4 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb58c:	e59f3c28 	ldr	r3, [pc, #3112]	; 3bc1bc <_ZN14GSCashShopMenuC2Ev+0x101c>
  3bb590:	e28d1f4b 	add	r1, sp, #300	; 0x12c
  3bb594:	e5cd8138 	strb	r8, [sp, #312]
  3bb598:	e5cd8139 	strb	r8, [sp, #313]
  3bb59c:	e7953003 	ldr	r3, [r5, r3]
  3bb5a0:	e58d313c 	str	r3, [sp, #316]
  3bb5a4:	e58d0134 	str	r0, [sp, #308]
  3bb5a8:	e1a00006 	mov	r0, r6
  3bb5ac:	eb00ef11 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb5b0:	e59da134 	ldr	sl, [sp, #308]
  3bb5b4:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bb5b8:	e154000a 	cmp	r4, sl
  3bb5bc:	1a000564 	bne	3bcb54 <_ZN14GSCashShopMenuC2Ev+0x19b4>
  3bb5c0:	e59d8130 	ldr	r8, [sp, #304]
  3bb5c4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb5c8:	e1540008 	cmp	r4, r8
  3bb5cc:	1a000557 	bne	3bcb30 <_ZN14GSCashShopMenuC2Ev+0x1990>
  3bb5d0:	e59d8208 	ldr	r8, [sp, #520]
  3bb5d4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb5d8:	e1540008 	cmp	r4, r8
  3bb5dc:	1a00054a 	bne	3bcb0c <_ZN14GSCashShopMenuC2Ev+0x196c>
  3bb5e0:	e59d820c 	ldr	r8, [sp, #524]
  3bb5e4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb5e8:	e1540008 	cmp	r4, r8
  3bb5ec:	1a00053d 	bne	3bcae8 <_ZN14GSCashShopMenuC2Ev+0x1948>
  3bb5f0:	e59f8bc8 	ldr	r8, [pc, #3016]	; 3bc1c0 <_ZN14GSCashShopMenuC2Ev+0x1020>
  3bb5f4:	e28d2ff9 	add	r2, sp, #996	; 0x3e4
  3bb5f8:	e28d0f81 	add	r0, sp, #516	; 0x204
  3bb5fc:	e3a0a000 	mov	sl, #0	; 0x0
  3bb600:	e08f8008 	add	r8, pc, r8
  3bb604:	e1a01008 	mov	r1, r8
  3bb608:	eb00e68e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb60c:	e1a01008 	mov	r1, r8
  3bb610:	e28d2e3e 	add	r2, sp, #992	; 0x3e0
  3bb614:	e28d0c02 	add	r0, sp, #512	; 0x200
  3bb618:	eb00e68a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb61c:	e59d0204 	ldr	r0, [sp, #516]
  3bb620:	e28d1fc6 	add	r1, sp, #792	; 0x318
  3bb624:	e28d2fc7 	add	r2, sp, #796	; 0x31c
  3bb628:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb62c:	e3a03008 	mov	r3, #8	; 0x8
  3bb630:	e58d3118 	str	r3, [sp, #280]
  3bb634:	eb012699 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb638:	e28d1e31 	add	r1, sp, #784	; 0x310
  3bb63c:	e28d2fc5 	add	r2, sp, #788	; 0x314
  3bb640:	e58d011c 	str	r0, [sp, #284]
  3bb644:	e59d0200 	ldr	r0, [sp, #512]
  3bb648:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb64c:	eb012693 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb650:	e59f3b6c 	ldr	r3, [pc, #2924]	; 3bc1c4 <_ZN14GSCashShopMenuC2Ev+0x1024>
  3bb654:	e28d1f46 	add	r1, sp, #280	; 0x118
  3bb658:	e5cda124 	strb	sl, [sp, #292]
  3bb65c:	e5cda125 	strb	sl, [sp, #293]
  3bb660:	e7953003 	ldr	r3, [r5, r3]
  3bb664:	e58d3128 	str	r3, [sp, #296]
  3bb668:	e58d0120 	str	r0, [sp, #288]
  3bb66c:	e1a00006 	mov	r0, r6
  3bb670:	eb00eee0 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb674:	e59d8120 	ldr	r8, [sp, #288]
  3bb678:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb67c:	e1540008 	cmp	r4, r8
  3bb680:	1a00050f 	bne	3bcac4 <_ZN14GSCashShopMenuC2Ev+0x1924>
  3bb684:	e59d811c 	ldr	r8, [sp, #284]
  3bb688:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb68c:	e1540008 	cmp	r4, r8
  3bb690:	1a000502 	bne	3bcaa0 <_ZN14GSCashShopMenuC2Ev+0x1900>
  3bb694:	e59d8200 	ldr	r8, [sp, #512]
  3bb698:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb69c:	e1540008 	cmp	r4, r8
  3bb6a0:	1a0004f5 	bne	3bca7c <_ZN14GSCashShopMenuC2Ev+0x18dc>
  3bb6a4:	e59d8204 	ldr	r8, [sp, #516]
  3bb6a8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb6ac:	e1540008 	cmp	r4, r8
  3bb6b0:	1a0004e8 	bne	3bca58 <_ZN14GSCashShopMenuC2Ev+0x18b8>
  3bb6b4:	e59f8b0c 	ldr	r8, [pc, #2828]	; 3bc1c8 <_ZN14GSCashShopMenuC2Ev+0x1028>
  3bb6b8:	e28d2ff7 	add	r2, sp, #988	; 0x3dc
  3bb6bc:	e28d0f7f 	add	r0, sp, #508	; 0x1fc
  3bb6c0:	e3a0a000 	mov	sl, #0	; 0x0
  3bb6c4:	e08f8008 	add	r8, pc, r8
  3bb6c8:	e1a01008 	mov	r1, r8
  3bb6cc:	eb00e65d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb6d0:	e1a01008 	mov	r1, r8
  3bb6d4:	e28d2ff6 	add	r2, sp, #984	; 0x3d8
  3bb6d8:	e28d0f7e 	add	r0, sp, #504	; 0x1f8
  3bb6dc:	eb00e659 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb6e0:	e59d01fc 	ldr	r0, [sp, #508]
  3bb6e4:	e28d1fc2 	add	r1, sp, #776	; 0x308
  3bb6e8:	e28d2fc3 	add	r2, sp, #780	; 0x30c
  3bb6ec:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb6f0:	e3a03009 	mov	r3, #9	; 0x9
  3bb6f4:	e58d3104 	str	r3, [sp, #260]
  3bb6f8:	eb012668 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb6fc:	e28d1c03 	add	r1, sp, #768	; 0x300
  3bb700:	e28d2fc1 	add	r2, sp, #772	; 0x304
  3bb704:	e58d0108 	str	r0, [sp, #264]
  3bb708:	e59d01f8 	ldr	r0, [sp, #504]
  3bb70c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb710:	eb012662 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb714:	e59f3ab0 	ldr	r3, [pc, #2736]	; 3bc1cc <_ZN14GSCashShopMenuC2Ev+0x102c>
  3bb718:	e28d1f41 	add	r1, sp, #260	; 0x104
  3bb71c:	e5cda110 	strb	sl, [sp, #272]
  3bb720:	e5cda111 	strb	sl, [sp, #273]
  3bb724:	e7953003 	ldr	r3, [r5, r3]
  3bb728:	e58d3114 	str	r3, [sp, #276]
  3bb72c:	e58d010c 	str	r0, [sp, #268]
  3bb730:	e1a00006 	mov	r0, r6
  3bb734:	eb00eeaf 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb738:	e59d810c 	ldr	r8, [sp, #268]
  3bb73c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb740:	e1540008 	cmp	r4, r8
  3bb744:	1a0004ba 	bne	3bca34 <_ZN14GSCashShopMenuC2Ev+0x1894>
  3bb748:	e59d8108 	ldr	r8, [sp, #264]
  3bb74c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb750:	e1540008 	cmp	r4, r8
  3bb754:	1a0004ad 	bne	3bca10 <_ZN14GSCashShopMenuC2Ev+0x1870>
  3bb758:	e59d81f8 	ldr	r8, [sp, #504]
  3bb75c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb760:	e1540008 	cmp	r4, r8
  3bb764:	1a0004a0 	bne	3bc9ec <_ZN14GSCashShopMenuC2Ev+0x184c>
  3bb768:	e59d81fc 	ldr	r8, [sp, #508]
  3bb76c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb770:	e1540008 	cmp	r4, r8
  3bb774:	1a000493 	bne	3bc9c8 <_ZN14GSCashShopMenuC2Ev+0x1828>
  3bb778:	e59f8a50 	ldr	r8, [pc, #2640]	; 3bc1d0 <_ZN14GSCashShopMenuC2Ev+0x1030>
  3bb77c:	e28d2ff5 	add	r2, sp, #980	; 0x3d4
  3bb780:	e28d0f7d 	add	r0, sp, #500	; 0x1f4
  3bb784:	e3a0a000 	mov	sl, #0	; 0x0
  3bb788:	e08f8008 	add	r8, pc, r8
  3bb78c:	e1a01008 	mov	r1, r8
  3bb790:	eb00e62c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb794:	e1a01008 	mov	r1, r8
  3bb798:	e28d2e3d 	add	r2, sp, #976	; 0x3d0
  3bb79c:	e28d0e1f 	add	r0, sp, #496	; 0x1f0
  3bb7a0:	eb00e628 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb7a4:	e59d01f4 	ldr	r0, [sp, #500]
  3bb7a8:	e28d1fbe 	add	r1, sp, #760	; 0x2f8
  3bb7ac:	e28d2fbf 	add	r2, sp, #764	; 0x2fc
  3bb7b0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb7b4:	e3a0300c 	mov	r3, #12	; 0xc
  3bb7b8:	e58d30f0 	str	r3, [sp, #240]
  3bb7bc:	eb012637 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb7c0:	e28d1e2f 	add	r1, sp, #752	; 0x2f0
  3bb7c4:	e28d2fbd 	add	r2, sp, #756	; 0x2f4
  3bb7c8:	e58d00f4 	str	r0, [sp, #244]
  3bb7cc:	e59d01f0 	ldr	r0, [sp, #496]
  3bb7d0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb7d4:	eb012631 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb7d8:	e59f39f4 	ldr	r3, [pc, #2548]	; 3bc1d4 <_ZN14GSCashShopMenuC2Ev+0x1034>
  3bb7dc:	e28d10f0 	add	r1, sp, #240	; 0xf0
  3bb7e0:	e5cda0fc 	strb	sl, [sp, #252]
  3bb7e4:	e5cda0fd 	strb	sl, [sp, #253]
  3bb7e8:	e7953003 	ldr	r3, [r5, r3]
  3bb7ec:	e58d3100 	str	r3, [sp, #256]
  3bb7f0:	e58d00f8 	str	r0, [sp, #248]
  3bb7f4:	e1a00006 	mov	r0, r6
  3bb7f8:	eb00ee7e 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb7fc:	e59d80f8 	ldr	r8, [sp, #248]
  3bb800:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb804:	e1540008 	cmp	r4, r8
  3bb808:	1a000465 	bne	3bc9a4 <_ZN14GSCashShopMenuC2Ev+0x1804>
  3bb80c:	e59d80f4 	ldr	r8, [sp, #244]
  3bb810:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb814:	e1540008 	cmp	r4, r8
  3bb818:	1a000458 	bne	3bc980 <_ZN14GSCashShopMenuC2Ev+0x17e0>
  3bb81c:	e59d81f0 	ldr	r8, [sp, #496]
  3bb820:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb824:	e1540008 	cmp	r4, r8
  3bb828:	1a00044b 	bne	3bc95c <_ZN14GSCashShopMenuC2Ev+0x17bc>
  3bb82c:	e59d81f4 	ldr	r8, [sp, #500]
  3bb830:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb834:	e1540008 	cmp	r4, r8
  3bb838:	1a00043e 	bne	3bc938 <_ZN14GSCashShopMenuC2Ev+0x1798>
  3bb83c:	e59f1994 	ldr	r1, [pc, #2452]	; 3bc1d8 <_ZN14GSCashShopMenuC2Ev+0x1038>
  3bb840:	e28d2ff3 	add	r2, sp, #972	; 0x3cc
  3bb844:	e28d0f7b 	add	r0, sp, #492	; 0x1ec
  3bb848:	e3a08000 	mov	r8, #0	; 0x0
  3bb84c:	e08f1001 	add	r1, pc, r1
  3bb850:	eb00e5fc 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb854:	e59f1980 	ldr	r1, [pc, #2432]	; 3bc1dc <_ZN14GSCashShopMenuC2Ev+0x103c>
  3bb858:	e28d2ff2 	add	r2, sp, #968	; 0x3c8
  3bb85c:	e28d0f7a 	add	r0, sp, #488	; 0x1e8
  3bb860:	e08f1001 	add	r1, pc, r1
  3bb864:	eb00e5f7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb868:	e59d01ec 	ldr	r0, [sp, #492]
  3bb86c:	e28d1fba 	add	r1, sp, #744	; 0x2e8
  3bb870:	e28d2fbb 	add	r2, sp, #748	; 0x2ec
  3bb874:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb878:	e3a0300d 	mov	r3, #13	; 0xd
  3bb87c:	e58d30dc 	str	r3, [sp, #220]
  3bb880:	eb012606 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb884:	e28d1e2e 	add	r1, sp, #736	; 0x2e0
  3bb888:	e28d2fb9 	add	r2, sp, #740	; 0x2e4
  3bb88c:	e58d00e0 	str	r0, [sp, #224]
  3bb890:	e59d01e8 	ldr	r0, [sp, #488]
  3bb894:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb898:	eb012600 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb89c:	e59f393c 	ldr	r3, [pc, #2364]	; 3bc1e0 <_ZN14GSCashShopMenuC2Ev+0x1040>
  3bb8a0:	e28d10dc 	add	r1, sp, #220	; 0xdc
  3bb8a4:	e5cd80e8 	strb	r8, [sp, #232]
  3bb8a8:	e5cd80e9 	strb	r8, [sp, #233]
  3bb8ac:	e7953003 	ldr	r3, [r5, r3]
  3bb8b0:	e58d30ec 	str	r3, [sp, #236]
  3bb8b4:	e58d00e4 	str	r0, [sp, #228]
  3bb8b8:	e1a00006 	mov	r0, r6
  3bb8bc:	eb00ee4d 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb8c0:	e59da0e4 	ldr	sl, [sp, #228]
  3bb8c4:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bb8c8:	e154000a 	cmp	r4, sl
  3bb8cc:	1a000410 	bne	3bc914 <_ZN14GSCashShopMenuC2Ev+0x1774>
  3bb8d0:	e59d80e0 	ldr	r8, [sp, #224]
  3bb8d4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb8d8:	e1540008 	cmp	r4, r8
  3bb8dc:	1a000403 	bne	3bc8f0 <_ZN14GSCashShopMenuC2Ev+0x1750>
  3bb8e0:	e59d81e8 	ldr	r8, [sp, #488]
  3bb8e4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb8e8:	e1540008 	cmp	r4, r8
  3bb8ec:	1a0003f6 	bne	3bc8cc <_ZN14GSCashShopMenuC2Ev+0x172c>
  3bb8f0:	e59d81ec 	ldr	r8, [sp, #492]
  3bb8f4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb8f8:	e1540008 	cmp	r4, r8
  3bb8fc:	1a0003e9 	bne	3bc8a8 <_ZN14GSCashShopMenuC2Ev+0x1708>
  3bb900:	e59f18dc 	ldr	r1, [pc, #2268]	; 3bc1e4 <_ZN14GSCashShopMenuC2Ev+0x1044>
  3bb904:	e28d2ff1 	add	r2, sp, #964	; 0x3c4
  3bb908:	e28d0f79 	add	r0, sp, #484	; 0x1e4
  3bb90c:	e3a08000 	mov	r8, #0	; 0x0
  3bb910:	e08f1001 	add	r1, pc, r1
  3bb914:	eb00e5cb 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb918:	e59f18c8 	ldr	r1, [pc, #2248]	; 3bc1e8 <_ZN14GSCashShopMenuC2Ev+0x1048>
  3bb91c:	e28d2d0f 	add	r2, sp, #960	; 0x3c0
  3bb920:	e28d0e1e 	add	r0, sp, #480	; 0x1e0
  3bb924:	e08f1001 	add	r1, pc, r1
  3bb928:	eb00e5c6 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb92c:	e59d01e4 	ldr	r0, [sp, #484]
  3bb930:	e28d1fb6 	add	r1, sp, #728	; 0x2d8
  3bb934:	e28d2fb7 	add	r2, sp, #732	; 0x2dc
  3bb938:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb93c:	e3a0300e 	mov	r3, #14	; 0xe
  3bb940:	e58d30c8 	str	r3, [sp, #200]
  3bb944:	eb0125d5 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb948:	e28d1e2d 	add	r1, sp, #720	; 0x2d0
  3bb94c:	e28d2fb5 	add	r2, sp, #724	; 0x2d4
  3bb950:	e58d00cc 	str	r0, [sp, #204]
  3bb954:	e59d01e0 	ldr	r0, [sp, #480]
  3bb958:	e240000c 	sub	r0, r0, #12	; 0xc
  3bb95c:	eb0125cf 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bb960:	e59f3884 	ldr	r3, [pc, #2180]	; 3bc1ec <_ZN14GSCashShopMenuC2Ev+0x104c>
  3bb964:	e28d10c8 	add	r1, sp, #200	; 0xc8
  3bb968:	e5cd80d4 	strb	r8, [sp, #212]
  3bb96c:	e5cd80d5 	strb	r8, [sp, #213]
  3bb970:	e7953003 	ldr	r3, [r5, r3]
  3bb974:	e58d30d8 	str	r3, [sp, #216]
  3bb978:	e58d00d0 	str	r0, [sp, #208]
  3bb97c:	e1a00006 	mov	r0, r6
  3bb980:	eb00ee1c 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bb984:	e59da0d0 	ldr	sl, [sp, #208]
  3bb988:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bb98c:	e154000a 	cmp	r4, sl
  3bb990:	1a0003bb 	bne	3bc884 <_ZN14GSCashShopMenuC2Ev+0x16e4>
  3bb994:	e59d80cc 	ldr	r8, [sp, #204]
  3bb998:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb99c:	e1540008 	cmp	r4, r8
  3bb9a0:	1a0003ae 	bne	3bc860 <_ZN14GSCashShopMenuC2Ev+0x16c0>
  3bb9a4:	e59d81e0 	ldr	r8, [sp, #480]
  3bb9a8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb9ac:	e1540008 	cmp	r4, r8
  3bb9b0:	1a0003a1 	bne	3bc83c <_ZN14GSCashShopMenuC2Ev+0x169c>
  3bb9b4:	e59d81e4 	ldr	r8, [sp, #484]
  3bb9b8:	e248800c 	sub	r8, r8, #12	; 0xc
  3bb9bc:	e1540008 	cmp	r4, r8
  3bb9c0:	1a000394 	bne	3bc818 <_ZN14GSCashShopMenuC2Ev+0x1678>
  3bb9c4:	e59f8824 	ldr	r8, [pc, #2084]	; 3bc1f0 <_ZN14GSCashShopMenuC2Ev+0x1050>
  3bb9c8:	e28d2fef 	add	r2, sp, #956	; 0x3bc
  3bb9cc:	e28d0f77 	add	r0, sp, #476	; 0x1dc
  3bb9d0:	e3a0a000 	mov	sl, #0	; 0x0
  3bb9d4:	e08f8008 	add	r8, pc, r8
  3bb9d8:	e1a01008 	mov	r1, r8
  3bb9dc:	eb00e599 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb9e0:	e1a01008 	mov	r1, r8
  3bb9e4:	e28d2fee 	add	r2, sp, #952	; 0x3b8
  3bb9e8:	e28d0f76 	add	r0, sp, #472	; 0x1d8
  3bb9ec:	eb00e595 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bb9f0:	e59d01dc 	ldr	r0, [sp, #476]
  3bb9f4:	e28d1fb2 	add	r1, sp, #712	; 0x2c8
  3bb9f8:	e28d2fb3 	add	r2, sp, #716	; 0x2cc
  3bb9fc:	e240000c 	sub	r0, r0, #12	; 0xc
  3bba00:	e3a03010 	mov	r3, #16	; 0x10
  3bba04:	e58d30b4 	str	r3, [sp, #180]
  3bba08:	eb0125a4 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bba0c:	e28d1d0b 	add	r1, sp, #704	; 0x2c0
  3bba10:	e28d2fb1 	add	r2, sp, #708	; 0x2c4
  3bba14:	e58d00b8 	str	r0, [sp, #184]
  3bba18:	e59d01d8 	ldr	r0, [sp, #472]
  3bba1c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bba20:	eb01259e 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bba24:	e59f37c8 	ldr	r3, [pc, #1992]	; 3bc1f4 <_ZN14GSCashShopMenuC2Ev+0x1054>
  3bba28:	e28d10b4 	add	r1, sp, #180	; 0xb4
  3bba2c:	e5cda0c0 	strb	sl, [sp, #192]
  3bba30:	e5cda0c1 	strb	sl, [sp, #193]
  3bba34:	e7953003 	ldr	r3, [r5, r3]
  3bba38:	e58d30c4 	str	r3, [sp, #196]
  3bba3c:	e58d00bc 	str	r0, [sp, #188]
  3bba40:	e1a00006 	mov	r0, r6
  3bba44:	eb00edeb 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bba48:	e59d80bc 	ldr	r8, [sp, #188]
  3bba4c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bba50:	e1540008 	cmp	r4, r8
  3bba54:	1a000366 	bne	3bc7f4 <_ZN14GSCashShopMenuC2Ev+0x1654>
  3bba58:	e59d80b8 	ldr	r8, [sp, #184]
  3bba5c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bba60:	e1540008 	cmp	r4, r8
  3bba64:	1a000359 	bne	3bc7d0 <_ZN14GSCashShopMenuC2Ev+0x1630>
  3bba68:	e59d81d8 	ldr	r8, [sp, #472]
  3bba6c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bba70:	e1540008 	cmp	r4, r8
  3bba74:	1a00034c 	bne	3bc7ac <_ZN14GSCashShopMenuC2Ev+0x160c>
  3bba78:	e59d81dc 	ldr	r8, [sp, #476]
  3bba7c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bba80:	e1540008 	cmp	r4, r8
  3bba84:	1a00033f 	bne	3bc788 <_ZN14GSCashShopMenuC2Ev+0x15e8>
  3bba88:	e59f8768 	ldr	r8, [pc, #1896]	; 3bc1f8 <_ZN14GSCashShopMenuC2Ev+0x1058>
  3bba8c:	e28d2fed 	add	r2, sp, #948	; 0x3b4
  3bba90:	e28d0f75 	add	r0, sp, #468	; 0x1d4
  3bba94:	e3a0a000 	mov	sl, #0	; 0x0
  3bba98:	e08f8008 	add	r8, pc, r8
  3bba9c:	e1a01008 	mov	r1, r8
  3bbaa0:	eb00e568 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbaa4:	e1a01008 	mov	r1, r8
  3bbaa8:	e28d2e3b 	add	r2, sp, #944	; 0x3b0
  3bbaac:	e28d0e1d 	add	r0, sp, #464	; 0x1d0
  3bbab0:	eb00e564 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbab4:	e59d01d4 	ldr	r0, [sp, #468]
  3bbab8:	e28d1fae 	add	r1, sp, #696	; 0x2b8
  3bbabc:	e28d2faf 	add	r2, sp, #700	; 0x2bc
  3bbac0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbac4:	e3a03011 	mov	r3, #17	; 0x11
  3bbac8:	e58d30a0 	str	r3, [sp, #160]
  3bbacc:	eb012573 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbad0:	e28d1e2b 	add	r1, sp, #688	; 0x2b0
  3bbad4:	e28d2fad 	add	r2, sp, #692	; 0x2b4
  3bbad8:	e58d00a4 	str	r0, [sp, #164]
  3bbadc:	e59d01d0 	ldr	r0, [sp, #464]
  3bbae0:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbae4:	eb01256d 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbae8:	e59f370c 	ldr	r3, [pc, #1804]	; 3bc1fc <_ZN14GSCashShopMenuC2Ev+0x105c>
  3bbaec:	e28d10a0 	add	r1, sp, #160	; 0xa0
  3bbaf0:	e5cda0ac 	strb	sl, [sp, #172]
  3bbaf4:	e5cda0ad 	strb	sl, [sp, #173]
  3bbaf8:	e7953003 	ldr	r3, [r5, r3]
  3bbafc:	e58d30b0 	str	r3, [sp, #176]
  3bbb00:	e58d00a8 	str	r0, [sp, #168]
  3bbb04:	e1a00006 	mov	r0, r6
  3bbb08:	eb00edba 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bbb0c:	e59d80a8 	ldr	r8, [sp, #168]
  3bbb10:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbb14:	e1540008 	cmp	r4, r8
  3bbb18:	1a000311 	bne	3bc764 <_ZN14GSCashShopMenuC2Ev+0x15c4>
  3bbb1c:	e59d80a4 	ldr	r8, [sp, #164]
  3bbb20:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbb24:	e1540008 	cmp	r4, r8
  3bbb28:	1a000304 	bne	3bc740 <_ZN14GSCashShopMenuC2Ev+0x15a0>
  3bbb2c:	e59d81d0 	ldr	r8, [sp, #464]
  3bbb30:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbb34:	e1540008 	cmp	r4, r8
  3bbb38:	1a0002f7 	bne	3bc71c <_ZN14GSCashShopMenuC2Ev+0x157c>
  3bbb3c:	e59d81d4 	ldr	r8, [sp, #468]
  3bbb40:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbb44:	e1540008 	cmp	r4, r8
  3bbb48:	1a0002ea 	bne	3bc6f8 <_ZN14GSCashShopMenuC2Ev+0x1558>
  3bbb4c:	e59f86ac 	ldr	r8, [pc, #1708]	; 3bc200 <_ZN14GSCashShopMenuC2Ev+0x1060>
  3bbb50:	e28d2feb 	add	r2, sp, #940	; 0x3ac
  3bbb54:	e28d0f73 	add	r0, sp, #460	; 0x1cc
  3bbb58:	e3a0a000 	mov	sl, #0	; 0x0
  3bbb5c:	e08f8008 	add	r8, pc, r8
  3bbb60:	e1a01008 	mov	r1, r8
  3bbb64:	eb00e537 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbb68:	e1a01008 	mov	r1, r8
  3bbb6c:	e28d2fea 	add	r2, sp, #936	; 0x3a8
  3bbb70:	e28d0f72 	add	r0, sp, #456	; 0x1c8
  3bbb74:	eb00e533 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbb78:	e59d01cc 	ldr	r0, [sp, #460]
  3bbb7c:	e28d1faa 	add	r1, sp, #680	; 0x2a8
  3bbb80:	e28d2fab 	add	r2, sp, #684	; 0x2ac
  3bbb84:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbb88:	e3a03012 	mov	r3, #18	; 0x12
  3bbb8c:	e58d308c 	str	r3, [sp, #140]
  3bbb90:	eb012542 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbb94:	e28d1e2a 	add	r1, sp, #672	; 0x2a0
  3bbb98:	e28d2fa9 	add	r2, sp, #676	; 0x2a4
  3bbb9c:	e58d0090 	str	r0, [sp, #144]
  3bbba0:	e59d01c8 	ldr	r0, [sp, #456]
  3bbba4:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbba8:	eb01253c 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbbac:	e59f3650 	ldr	r3, [pc, #1616]	; 3bc204 <_ZN14GSCashShopMenuC2Ev+0x1064>
  3bbbb0:	e28d108c 	add	r1, sp, #140	; 0x8c
  3bbbb4:	e5cda098 	strb	sl, [sp, #152]
  3bbbb8:	e5cda099 	strb	sl, [sp, #153]
  3bbbbc:	e7953003 	ldr	r3, [r5, r3]
  3bbbc0:	e58d309c 	str	r3, [sp, #156]
  3bbbc4:	e58d0094 	str	r0, [sp, #148]
  3bbbc8:	e1a00006 	mov	r0, r6
  3bbbcc:	eb00ed89 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bbbd0:	e59d8094 	ldr	r8, [sp, #148]
  3bbbd4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbbd8:	e1540008 	cmp	r4, r8
  3bbbdc:	1a0002bc 	bne	3bc6d4 <_ZN14GSCashShopMenuC2Ev+0x1534>
  3bbbe0:	e59d8090 	ldr	r8, [sp, #144]
  3bbbe4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbbe8:	e1540008 	cmp	r4, r8
  3bbbec:	1a0002af 	bne	3bc6b0 <_ZN14GSCashShopMenuC2Ev+0x1510>
  3bbbf0:	e59d81c8 	ldr	r8, [sp, #456]
  3bbbf4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbbf8:	e1540008 	cmp	r4, r8
  3bbbfc:	1a0002a2 	bne	3bc68c <_ZN14GSCashShopMenuC2Ev+0x14ec>
  3bbc00:	e59d81cc 	ldr	r8, [sp, #460]
  3bbc04:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbc08:	e1540008 	cmp	r4, r8
  3bbc0c:	1a000295 	bne	3bc668 <_ZN14GSCashShopMenuC2Ev+0x14c8>
  3bbc10:	e59f85f0 	ldr	r8, [pc, #1520]	; 3bc208 <_ZN14GSCashShopMenuC2Ev+0x1068>
  3bbc14:	e28d2fe9 	add	r2, sp, #932	; 0x3a4
  3bbc18:	e28d0f71 	add	r0, sp, #452	; 0x1c4
  3bbc1c:	e3a0a000 	mov	sl, #0	; 0x0
  3bbc20:	e08f8008 	add	r8, pc, r8
  3bbc24:	e1a01008 	mov	r1, r8
  3bbc28:	eb00e506 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbc2c:	e1a01008 	mov	r1, r8
  3bbc30:	e28d2e3a 	add	r2, sp, #928	; 0x3a0
  3bbc34:	e28d0d07 	add	r0, sp, #448	; 0x1c0
  3bbc38:	eb00e502 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbc3c:	e59d01c4 	ldr	r0, [sp, #452]
  3bbc40:	e28d1fa6 	add	r1, sp, #664	; 0x298
  3bbc44:	e28d2fa7 	add	r2, sp, #668	; 0x29c
  3bbc48:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbc4c:	e3a03006 	mov	r3, #6	; 0x6
  3bbc50:	e58d3078 	str	r3, [sp, #120]
  3bbc54:	eb012511 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbc58:	e28d1e29 	add	r1, sp, #656	; 0x290
  3bbc5c:	e28d2fa5 	add	r2, sp, #660	; 0x294
  3bbc60:	e58d007c 	str	r0, [sp, #124]
  3bbc64:	e59d01c0 	ldr	r0, [sp, #448]
  3bbc68:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbc6c:	eb01250b 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbc70:	e3a03001 	mov	r3, #1	; 0x1
  3bbc74:	e5cd3084 	strb	r3, [sp, #132]
  3bbc78:	e28d1078 	add	r1, sp, #120	; 0x78
  3bbc7c:	e59f3588 	ldr	r3, [pc, #1416]	; 3bc20c <_ZN14GSCashShopMenuC2Ev+0x106c>
  3bbc80:	e5cda085 	strb	sl, [sp, #133]
  3bbc84:	e7953003 	ldr	r3, [r5, r3]
  3bbc88:	e58d3088 	str	r3, [sp, #136]
  3bbc8c:	e58d0080 	str	r0, [sp, #128]
  3bbc90:	e1a00006 	mov	r0, r6
  3bbc94:	eb00ed57 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bbc98:	e59d8080 	ldr	r8, [sp, #128]
  3bbc9c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbca0:	e1540008 	cmp	r4, r8
  3bbca4:	1a000266 	bne	3bc644 <_ZN14GSCashShopMenuC2Ev+0x14a4>
  3bbca8:	e59d807c 	ldr	r8, [sp, #124]
  3bbcac:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbcb0:	e1540008 	cmp	r4, r8
  3bbcb4:	1a000259 	bne	3bc620 <_ZN14GSCashShopMenuC2Ev+0x1480>
  3bbcb8:	e59d81c0 	ldr	r8, [sp, #448]
  3bbcbc:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbcc0:	e1540008 	cmp	r4, r8
  3bbcc4:	1a00024c 	bne	3bc5fc <_ZN14GSCashShopMenuC2Ev+0x145c>
  3bbcc8:	e59d81c4 	ldr	r8, [sp, #452]
  3bbccc:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbcd0:	e1540008 	cmp	r4, r8
  3bbcd4:	1a00023f 	bne	3bc5d8 <_ZN14GSCashShopMenuC2Ev+0x1438>
  3bbcd8:	e59f1530 	ldr	r1, [pc, #1328]	; 3bc210 <_ZN14GSCashShopMenuC2Ev+0x1070>
  3bbcdc:	e28d2fe7 	add	r2, sp, #924	; 0x39c
  3bbce0:	e28d0f6f 	add	r0, sp, #444	; 0x1bc
  3bbce4:	e3a08000 	mov	r8, #0	; 0x0
  3bbce8:	e08f1001 	add	r1, pc, r1
  3bbcec:	eb00e4d5 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbcf0:	e59f151c 	ldr	r1, [pc, #1308]	; 3bc214 <_ZN14GSCashShopMenuC2Ev+0x1074>
  3bbcf4:	e28d2fe6 	add	r2, sp, #920	; 0x398
  3bbcf8:	e28d0f6e 	add	r0, sp, #440	; 0x1b8
  3bbcfc:	e08f1001 	add	r1, pc, r1
  3bbd00:	eb00e4d0 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbd04:	e59d01bc 	ldr	r0, [sp, #444]
  3bbd08:	e28d1fa2 	add	r1, sp, #648	; 0x288
  3bbd0c:	e28d2fa3 	add	r2, sp, #652	; 0x28c
  3bbd10:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbd14:	e3a03007 	mov	r3, #7	; 0x7
  3bbd18:	e58d3064 	str	r3, [sp, #100]
  3bbd1c:	eb0124df 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbd20:	e28d1d0a 	add	r1, sp, #640	; 0x280
  3bbd24:	e28d2fa1 	add	r2, sp, #644	; 0x284
  3bbd28:	e58d0068 	str	r0, [sp, #104]
  3bbd2c:	e59d01b8 	ldr	r0, [sp, #440]
  3bbd30:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbd34:	eb0124d9 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbd38:	e3a03001 	mov	r3, #1	; 0x1
  3bbd3c:	e5cd3070 	strb	r3, [sp, #112]
  3bbd40:	e28d1064 	add	r1, sp, #100	; 0x64
  3bbd44:	e59f34cc 	ldr	r3, [pc, #1228]	; 3bc218 <_ZN14GSCashShopMenuC2Ev+0x1078>
  3bbd48:	e5cd8071 	strb	r8, [sp, #113]
  3bbd4c:	e7953003 	ldr	r3, [r5, r3]
  3bbd50:	e58d3074 	str	r3, [sp, #116]
  3bbd54:	e58d006c 	str	r0, [sp, #108]
  3bbd58:	e1a00006 	mov	r0, r6
  3bbd5c:	eb00ed25 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bbd60:	e59da06c 	ldr	sl, [sp, #108]
  3bbd64:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bbd68:	e154000a 	cmp	r4, sl
  3bbd6c:	1a000210 	bne	3bc5b4 <_ZN14GSCashShopMenuC2Ev+0x1414>
  3bbd70:	e59d8068 	ldr	r8, [sp, #104]
  3bbd74:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbd78:	e1540008 	cmp	r4, r8
  3bbd7c:	1a000203 	bne	3bc590 <_ZN14GSCashShopMenuC2Ev+0x13f0>
  3bbd80:	e59d81b8 	ldr	r8, [sp, #440]
  3bbd84:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbd88:	e1540008 	cmp	r4, r8
  3bbd8c:	1a0001f6 	bne	3bc56c <_ZN14GSCashShopMenuC2Ev+0x13cc>
  3bbd90:	e59d81bc 	ldr	r8, [sp, #444]
  3bbd94:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbd98:	e1540008 	cmp	r4, r8
  3bbd9c:	1a0001e9 	bne	3bc548 <_ZN14GSCashShopMenuC2Ev+0x13a8>
  3bbda0:	e59f8474 	ldr	r8, [pc, #1140]	; 3bc21c <_ZN14GSCashShopMenuC2Ev+0x107c>
  3bbda4:	e28d2fe5 	add	r2, sp, #916	; 0x394
  3bbda8:	e28d0f6d 	add	r0, sp, #436	; 0x1b4
  3bbdac:	e3a0a000 	mov	sl, #0	; 0x0
  3bbdb0:	e08f8008 	add	r8, pc, r8
  3bbdb4:	e1a01008 	mov	r1, r8
  3bbdb8:	eb00e4a2 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbdbc:	e1a01008 	mov	r1, r8
  3bbdc0:	e28d2e39 	add	r2, sp, #912	; 0x390
  3bbdc4:	e28d0e1b 	add	r0, sp, #432	; 0x1b0
  3bbdc8:	eb00e49e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbdcc:	e59d01b4 	ldr	r0, [sp, #436]
  3bbdd0:	e28d1f9e 	add	r1, sp, #632	; 0x278
  3bbdd4:	e28d2f9f 	add	r2, sp, #636	; 0x27c
  3bbdd8:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbddc:	e3a0300a 	mov	r3, #10	; 0xa
  3bbde0:	e58d3050 	str	r3, [sp, #80]
  3bbde4:	eb0124ad 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbde8:	e28d1e27 	add	r1, sp, #624	; 0x270
  3bbdec:	e28d2f9d 	add	r2, sp, #628	; 0x274
  3bbdf0:	e58d0054 	str	r0, [sp, #84]
  3bbdf4:	e59d01b0 	ldr	r0, [sp, #432]
  3bbdf8:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbdfc:	eb0124a7 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbe00:	e59f3418 	ldr	r3, [pc, #1048]	; 3bc220 <_ZN14GSCashShopMenuC2Ev+0x1080>
  3bbe04:	e28d1050 	add	r1, sp, #80	; 0x50
  3bbe08:	e5cda05c 	strb	sl, [sp, #92]
  3bbe0c:	e5cda05d 	strb	sl, [sp, #93]
  3bbe10:	e7953003 	ldr	r3, [r5, r3]
  3bbe14:	e58d3060 	str	r3, [sp, #96]
  3bbe18:	e58d0058 	str	r0, [sp, #88]
  3bbe1c:	e1a00006 	mov	r0, r6
  3bbe20:	eb00ecf4 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bbe24:	e59d8058 	ldr	r8, [sp, #88]
  3bbe28:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbe2c:	e1540008 	cmp	r4, r8
  3bbe30:	1a0001bb 	bne	3bc524 <_ZN14GSCashShopMenuC2Ev+0x1384>
  3bbe34:	e59d8054 	ldr	r8, [sp, #84]
  3bbe38:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbe3c:	e1540008 	cmp	r4, r8
  3bbe40:	1a0001ae 	bne	3bc500 <_ZN14GSCashShopMenuC2Ev+0x1360>
  3bbe44:	e59d81b0 	ldr	r8, [sp, #432]
  3bbe48:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbe4c:	e1540008 	cmp	r4, r8
  3bbe50:	1a0001a1 	bne	3bc4dc <_ZN14GSCashShopMenuC2Ev+0x133c>
  3bbe54:	e59d81b4 	ldr	r8, [sp, #436]
  3bbe58:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbe5c:	e1540008 	cmp	r4, r8
  3bbe60:	1a000194 	bne	3bc4b8 <_ZN14GSCashShopMenuC2Ev+0x1318>
  3bbe64:	e59f83b8 	ldr	r8, [pc, #952]	; 3bc224 <_ZN14GSCashShopMenuC2Ev+0x1084>
  3bbe68:	e28d2fe3 	add	r2, sp, #908	; 0x38c
  3bbe6c:	e28d0f6b 	add	r0, sp, #428	; 0x1ac
  3bbe70:	e3a0a000 	mov	sl, #0	; 0x0
  3bbe74:	e08f8008 	add	r8, pc, r8
  3bbe78:	e1a01008 	mov	r1, r8
  3bbe7c:	eb00e471 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbe80:	e1a01008 	mov	r1, r8
  3bbe84:	e28d2fe2 	add	r2, sp, #904	; 0x388
  3bbe88:	e28d0f6a 	add	r0, sp, #424	; 0x1a8
  3bbe8c:	eb00e46d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbe90:	e59d01ac 	ldr	r0, [sp, #428]
  3bbe94:	e28d1f9a 	add	r1, sp, #616	; 0x268
  3bbe98:	e28d2f9b 	add	r2, sp, #620	; 0x26c
  3bbe9c:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbea0:	e3a0300b 	mov	r3, #11	; 0xb
  3bbea4:	e58d303c 	str	r3, [sp, #60]
  3bbea8:	eb01247c 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbeac:	e28d1e26 	add	r1, sp, #608	; 0x260
  3bbeb0:	e28d2f99 	add	r2, sp, #612	; 0x264
  3bbeb4:	e58d0040 	str	r0, [sp, #64]
  3bbeb8:	e59d01a8 	ldr	r0, [sp, #424]
  3bbebc:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbec0:	eb012476 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbec4:	e59f335c 	ldr	r3, [pc, #860]	; 3bc228 <_ZN14GSCashShopMenuC2Ev+0x1088>
  3bbec8:	e28d103c 	add	r1, sp, #60	; 0x3c
  3bbecc:	e5cda048 	strb	sl, [sp, #72]
  3bbed0:	e5cda049 	strb	sl, [sp, #73]
  3bbed4:	e7953003 	ldr	r3, [r5, r3]
  3bbed8:	e58d304c 	str	r3, [sp, #76]
  3bbedc:	e58d0044 	str	r0, [sp, #68]
  3bbee0:	e1a00006 	mov	r0, r6
  3bbee4:	eb00ecc3 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bbee8:	e59d8044 	ldr	r8, [sp, #68]
  3bbeec:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbef0:	e1540008 	cmp	r4, r8
  3bbef4:	1a000166 	bne	3bc494 <_ZN14GSCashShopMenuC2Ev+0x12f4>
  3bbef8:	e59d8040 	ldr	r8, [sp, #64]
  3bbefc:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbf00:	e1540008 	cmp	r4, r8
  3bbf04:	1a000159 	bne	3bc470 <_ZN14GSCashShopMenuC2Ev+0x12d0>
  3bbf08:	e59d81a8 	ldr	r8, [sp, #424]
  3bbf0c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbf10:	e1540008 	cmp	r4, r8
  3bbf14:	1a00014c 	bne	3bc44c <_ZN14GSCashShopMenuC2Ev+0x12ac>
  3bbf18:	e59d81ac 	ldr	r8, [sp, #428]
  3bbf1c:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbf20:	e1540008 	cmp	r4, r8
  3bbf24:	1a00013f 	bne	3bc428 <_ZN14GSCashShopMenuC2Ev+0x1288>
  3bbf28:	e59f12fc 	ldr	r1, [pc, #764]	; 3bc22c <_ZN14GSCashShopMenuC2Ev+0x108c>
  3bbf2c:	e28d2fe1 	add	r2, sp, #900	; 0x384
  3bbf30:	e28d0f69 	add	r0, sp, #420	; 0x1a4
  3bbf34:	e3a08000 	mov	r8, #0	; 0x0
  3bbf38:	e08f1001 	add	r1, pc, r1
  3bbf3c:	eb00e441 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbf40:	e59f12e8 	ldr	r1, [pc, #744]	; 3bc230 <_ZN14GSCashShopMenuC2Ev+0x1090>
  3bbf44:	e28d2d0e 	add	r2, sp, #896	; 0x380
  3bbf48:	e28d0e1a 	add	r0, sp, #416	; 0x1a0
  3bbf4c:	e08f1001 	add	r1, pc, r1
  3bbf50:	eb00e43c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bbf54:	e59d01a4 	ldr	r0, [sp, #420]
  3bbf58:	e28d1f96 	add	r1, sp, #600	; 0x258
  3bbf5c:	e28d2f97 	add	r2, sp, #604	; 0x25c
  3bbf60:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbf64:	e3a0300f 	mov	r3, #15	; 0xf
  3bbf68:	e58d3028 	str	r3, [sp, #40]
  3bbf6c:	eb01244b 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbf70:	e28d1e25 	add	r1, sp, #592	; 0x250
  3bbf74:	e28d2f95 	add	r2, sp, #596	; 0x254
  3bbf78:	e58d002c 	str	r0, [sp, #44]
  3bbf7c:	e59d01a0 	ldr	r0, [sp, #416]
  3bbf80:	e240000c 	sub	r0, r0, #12	; 0xc
  3bbf84:	eb012445 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bbf88:	e59f32a4 	ldr	r3, [pc, #676]	; 3bc234 <_ZN14GSCashShopMenuC2Ev+0x1094>
  3bbf8c:	e28d1028 	add	r1, sp, #40	; 0x28
  3bbf90:	e5cd8034 	strb	r8, [sp, #52]
  3bbf94:	e5cd8035 	strb	r8, [sp, #53]
  3bbf98:	e7953003 	ldr	r3, [r5, r3]
  3bbf9c:	e58d3038 	str	r3, [sp, #56]
  3bbfa0:	e58d0030 	str	r0, [sp, #48]
  3bbfa4:	e1a00006 	mov	r0, r6
  3bbfa8:	eb00ec92 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bbfac:	e59da030 	ldr	sl, [sp, #48]
  3bbfb0:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3bbfb4:	e154000a 	cmp	r4, sl
  3bbfb8:	1a000111 	bne	3bc404 <_ZN14GSCashShopMenuC2Ev+0x1264>
  3bbfbc:	e59d802c 	ldr	r8, [sp, #44]
  3bbfc0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbfc4:	e1540008 	cmp	r4, r8
  3bbfc8:	1a000104 	bne	3bc3e0 <_ZN14GSCashShopMenuC2Ev+0x1240>
  3bbfcc:	e59d81a0 	ldr	r8, [sp, #416]
  3bbfd0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbfd4:	e1540008 	cmp	r4, r8
  3bbfd8:	1a0000f7 	bne	3bc3bc <_ZN14GSCashShopMenuC2Ev+0x121c>
  3bbfdc:	e59d81a4 	ldr	r8, [sp, #420]
  3bbfe0:	e248800c 	sub	r8, r8, #12	; 0xc
  3bbfe4:	e1540008 	cmp	r4, r8
  3bbfe8:	1a0000ea 	bne	3bc398 <_ZN14GSCashShopMenuC2Ev+0x11f8>
  3bbfec:	e59f8244 	ldr	r8, [pc, #580]	; 3bc238 <_ZN14GSCashShopMenuC2Ev+0x1098>
  3bbff0:	e28d2fdf 	add	r2, sp, #892	; 0x37c
  3bbff4:	e28d0f67 	add	r0, sp, #412	; 0x19c
  3bbff8:	e3a0a000 	mov	sl, #0	; 0x0
  3bbffc:	e08f8008 	add	r8, pc, r8
  3bc000:	e1a01008 	mov	r1, r8
  3bc004:	eb00e40f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bc008:	e1a01008 	mov	r1, r8
  3bc00c:	e28d2fde 	add	r2, sp, #888	; 0x378
  3bc010:	e28d0f66 	add	r0, sp, #408	; 0x198
  3bc014:	eb00e40b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bc018:	e59d019c 	ldr	r0, [sp, #412]
  3bc01c:	e28d1f92 	add	r1, sp, #584	; 0x248
  3bc020:	e28d2f93 	add	r2, sp, #588	; 0x24c
  3bc024:	e240000c 	sub	r0, r0, #12	; 0xc
  3bc028:	e3a03013 	mov	r3, #19	; 0x13
  3bc02c:	e58d3014 	str	r3, [sp, #20]
  3bc030:	eb01241a 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bc034:	e28d1d09 	add	r1, sp, #576	; 0x240
  3bc038:	e28d2f91 	add	r2, sp, #580	; 0x244
  3bc03c:	e58d0018 	str	r0, [sp, #24]
  3bc040:	e59d0198 	ldr	r0, [sp, #408]
  3bc044:	e240000c 	sub	r0, r0, #12	; 0xc
  3bc048:	eb012414 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bc04c:	e59f31e8 	ldr	r3, [pc, #488]	; 3bc23c <_ZN14GSCashShopMenuC2Ev+0x109c>
  3bc050:	e28d1014 	add	r1, sp, #20	; 0x14
  3bc054:	e5cda020 	strb	sl, [sp, #32]
  3bc058:	e5cda021 	strb	sl, [sp, #33]
  3bc05c:	e7953003 	ldr	r3, [r5, r3]
  3bc060:	e58d3024 	str	r3, [sp, #36]
  3bc064:	e58d001c 	str	r0, [sp, #28]
  3bc068:	e1a00006 	mov	r0, r6
  3bc06c:	eb00ec61 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bc070:	e59d801c 	ldr	r8, [sp, #28]
  3bc074:	e248800c 	sub	r8, r8, #12	; 0xc
  3bc078:	e1540008 	cmp	r4, r8
  3bc07c:	1a0000bc 	bne	3bc374 <_ZN14GSCashShopMenuC2Ev+0x11d4>
  3bc080:	e59d8018 	ldr	r8, [sp, #24]
  3bc084:	e248800c 	sub	r8, r8, #12	; 0xc
  3bc088:	e1540008 	cmp	r4, r8
  3bc08c:	1a0000af 	bne	3bc350 <_ZN14GSCashShopMenuC2Ev+0x11b0>
  3bc090:	e59d8198 	ldr	r8, [sp, #408]
  3bc094:	e248800c 	sub	r8, r8, #12	; 0xc
  3bc098:	e1540008 	cmp	r4, r8
  3bc09c:	1a0000a2 	bne	3bc32c <_ZN14GSCashShopMenuC2Ev+0x118c>
  3bc0a0:	e59d819c 	ldr	r8, [sp, #412]
  3bc0a4:	e248800c 	sub	r8, r8, #12	; 0xc
  3bc0a8:	e1540008 	cmp	r4, r8
  3bc0ac:	1a000095 	bne	3bc308 <_ZN14GSCashShopMenuC2Ev+0x1168>
  3bc0b0:	e59f8188 	ldr	r8, [pc, #392]	; 3bc240 <_ZN14GSCashShopMenuC2Ev+0x10a0>
  3bc0b4:	e28d2fdd 	add	r2, sp, #884	; 0x374
  3bc0b8:	e28d0f65 	add	r0, sp, #404	; 0x194
  3bc0bc:	e3a0a000 	mov	sl, #0	; 0x0
  3bc0c0:	e08f8008 	add	r8, pc, r8
  3bc0c4:	e1a01008 	mov	r1, r8
  3bc0c8:	eb00e3de 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bc0cc:	e1a01008 	mov	r1, r8
  3bc0d0:	e28d2e37 	add	r2, sp, #880	; 0x370
  3bc0d4:	e28d0e19 	add	r0, sp, #400	; 0x190
  3bc0d8:	eb00e3da 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3bc0dc:	e59d0194 	ldr	r0, [sp, #404]
  3bc0e0:	e28d1f8e 	add	r1, sp, #568	; 0x238
  3bc0e4:	e28d2f8f 	add	r2, sp, #572	; 0x23c
  3bc0e8:	e240000c 	sub	r0, r0, #12	; 0xc
  3bc0ec:	e3a03014 	mov	r3, #20	; 0x14
  3bc0f0:	e58d3000 	str	r3, [sp]
  3bc0f4:	eb0123e9 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bc0f8:	e28d1e23 	add	r1, sp, #560	; 0x230
  3bc0fc:	e28d2f8d 	add	r2, sp, #564	; 0x234
  3bc100:	e58d0004 	str	r0, [sp, #4]
  3bc104:	e59d0190 	ldr	r0, [sp, #400]
  3bc108:	e240000c 	sub	r0, r0, #12	; 0xc
  3bc10c:	eb0123e3 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3bc110:	e59f312c 	ldr	r3, [pc, #300]	; 3bc244 <_ZN14GSCashShopMenuC2Ev+0x10a4>
  3bc114:	e1a0100d 	mov	r1, sp
  3bc118:	e5cda00c 	strb	sl, [sp, #12]
  3bc11c:	e5cda00d 	strb	sl, [sp, #13]
  3bc120:	e7953003 	ldr	r3, [r5, r3]
  3bc124:	e58d3010 	str	r3, [sp, #16]
  3bc128:	e58d0008 	str	r0, [sp, #8]
  3bc12c:	e1a00006 	mov	r0, r6
  3bc130:	eb00ec30 	bl	3f71f8 <_ZNSt6vectorI13DevPayToCheat13GameAllocatorIS0_EE9push_backERKS0_>
  3bc134:	e59d5008 	ldr	r5, [sp, #8]
  3bc138:	e245500c 	sub	r5, r5, #12	; 0xc
  3bc13c:	e1540005 	cmp	r4, r5
  3bc140:	1a000067 	bne	3bc2e4 <_ZN14GSCashShopMenuC2Ev+0x1144>
  3bc144:	e59d5004 	ldr	r5, [sp, #4]
  3bc148:	e245500c 	sub	r5, r5, #12	; 0xc
  3bc14c:	e1540005 	cmp	r4, r5
  3bc150:	1a00005a 	bne	3bc2c0 <_ZN14GSCashShopMenuC2Ev+0x1120>
  3bc154:	e59d5190 	ldr	r5, [sp, #400]
  3bc158:	e245500c 	sub	r5, r5, #12	; 0xc
  3bc15c:	e1540005 	cmp	r4, r5
  3bc160:	1a00004d 	bne	3bc29c <_ZN14GSCashShopMenuC2Ev+0x10fc>
  3bc164:	e59d5194 	ldr	r5, [sp, #404]
  3bc168:	e245500c 	sub	r5, r5, #12	; 0xc
  3bc16c:	e1540005 	cmp	r4, r5
  3bc170:	1a000040 	bne	3bc278 <_ZN14GSCashShopMenuC2Ev+0x10d8>
  3bc174:	ea000033 	b	3bc248 <_ZN14GSCashShopMenuC2Ev+0x10a8>
  3bc178:	00aca2f4 	.word	0x00aca2f4
  3bc17c:	00003e4c 	.word	0x00003e4c
  3bc180:	00001cbc 	.word	0x00001cbc
  3bc184:	00003ee8 	.word	0x00003ee8
  3bc188:	0097219c 	.word	0x0097219c
  3bc18c:	0097216c 	.word	0x0097216c
  3bc190:	00001278 	.word	0x00001278
  3bc194:	000041b8 	.word	0x000041b8
  3bc198:	009720c8 	.word	0x009720c8
  3bc19c:	00003b10 	.word	0x00003b10
  3bc1a0:	00972010 	.word	0x00972010
  3bc1a4:	00003244 	.word	0x00003244
  3bc1a8:	00971f58 	.word	0x00971f58
  3bc1ac:	00971f50 	.word	0x00971f50
  3bc1b0:	000018bc 	.word	0x000018bc
  3bc1b4:	00971eb4 	.word	0x00971eb4
  3bc1b8:	00971eac 	.word	0x00971eac
  3bc1bc:	00001e10 	.word	0x00001e10
  3bc1c0:	00971e10 	.word	0x00971e10
  3bc1c4:	00002be0 	.word	0x00002be0
  3bc1c8:	00971d64 	.word	0x00971d64
  3bc1cc:	00004708 	.word	0x00004708
  3bc1d0:	00971cb8 	.word	0x00971cb8
  3bc1d4:	000018b0 	.word	0x000018b0
  3bc1d8:	00971c0c 	.word	0x00971c0c
  3bc1dc:	00971c04 	.word	0x00971c04
  3bc1e0:	000022ac 	.word	0x000022ac
  3bc1e4:	00971b6c 	.word	0x00971b6c
  3bc1e8:	00971b64 	.word	0x00971b64
  3bc1ec:	00003fbc 	.word	0x00003fbc
  3bc1f0:	00971ac8 	.word	0x00971ac8
  3bc1f4:	00002c44 	.word	0x00002c44
  3bc1f8:	00971a1c 	.word	0x00971a1c
  3bc1fc:	00003000 	.word	0x00003000
  3bc200:	0097196c 	.word	0x0097196c
  3bc204:	000041f4 	.word	0x000041f4
  3bc208:	009718b8 	.word	0x009718b8
  3bc20c:	00000b7c 	.word	0x00000b7c
  3bc210:	00971800 	.word	0x00971800
  3bc214:	009717fc 	.word	0x009717fc
  3bc218:	00003918 	.word	0x00003918
  3bc21c:	00971768 	.word	0x00971768
  3bc220:	00003dc0 	.word	0x00003dc0
  3bc224:	009716bc 	.word	0x009716bc
  3bc228:	00001368 	.word	0x00001368
  3bc22c:	00971610 	.word	0x00971610
  3bc230:	00971610 	.word	0x00971610
  3bc234:	00001e68 	.word	0x00001e68
  3bc238:	00971584 	.word	0x00971584
  3bc23c:	00002cfc 	.word	0x00002cfc
  3bc240:	009714d0 	.word	0x009714d0
  3bc244:	00003ca4 	.word	0x00003ca4
  3bc248:	e1a00007 	mov	r0, r7
  3bc24c:	e28dde41 	add	sp, sp, #1040	; 0x410
  3bc250:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3bc254:	e28a0008 	add	r0, sl, #8	; 0x8
  3bc258:	e3e01000 	mvn	r1, #0	; 0x0
  3bc25c:	eb231f1f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc260:	e1500008 	cmp	r0, r8
  3bc264:	cafffc0f 	bgt	3bb2a8 <_ZN14GSCashShopMenuC2Ev+0x108>
  3bc268:	e1a0000a 	mov	r0, sl
  3bc26c:	e1a01008 	mov	r1, r8
  3bc270:	ebff4042 	bl	38c380 <_Z10CustomFreePvi>
  3bc274:	eafffc0b 	b	3bb2a8 <_ZN14GSCashShopMenuC2Ev+0x108>
  3bc278:	e2850008 	add	r0, r5, #8	; 0x8
  3bc27c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc280:	eb231f16 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc284:	e3500000 	cmp	r0, #0	; 0x0
  3bc288:	caffffee 	bgt	3bc248 <_ZN14GSCashShopMenuC2Ev+0x10a8>
  3bc28c:	e1a00005 	mov	r0, r5
  3bc290:	e3a01000 	mov	r1, #0	; 0x0
  3bc294:	ebff4039 	bl	38c380 <_Z10CustomFreePvi>
  3bc298:	eaffffea 	b	3bc248 <_ZN14GSCashShopMenuC2Ev+0x10a8>
  3bc29c:	e2850008 	add	r0, r5, #8	; 0x8
  3bc2a0:	e3e01000 	mvn	r1, #0	; 0x0
  3bc2a4:	eb231f0d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc2a8:	e3500000 	cmp	r0, #0	; 0x0
  3bc2ac:	caffffac 	bgt	3bc164 <_ZN14GSCashShopMenuC2Ev+0xfc4>
  3bc2b0:	e1a00005 	mov	r0, r5
  3bc2b4:	e3a01000 	mov	r1, #0	; 0x0
  3bc2b8:	ebff4030 	bl	38c380 <_Z10CustomFreePvi>
  3bc2bc:	eaffffa8 	b	3bc164 <_ZN14GSCashShopMenuC2Ev+0xfc4>
  3bc2c0:	e2850008 	add	r0, r5, #8	; 0x8
  3bc2c4:	e3e01000 	mvn	r1, #0	; 0x0
  3bc2c8:	eb231f04 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc2cc:	e3500000 	cmp	r0, #0	; 0x0
  3bc2d0:	caffff9f 	bgt	3bc154 <_ZN14GSCashShopMenuC2Ev+0xfb4>
  3bc2d4:	e1a00005 	mov	r0, r5
  3bc2d8:	e3a01000 	mov	r1, #0	; 0x0
  3bc2dc:	ebff4027 	bl	38c380 <_Z10CustomFreePvi>
  3bc2e0:	eaffff9b 	b	3bc154 <_ZN14GSCashShopMenuC2Ev+0xfb4>
  3bc2e4:	e2850008 	add	r0, r5, #8	; 0x8
  3bc2e8:	e3e01000 	mvn	r1, #0	; 0x0
  3bc2ec:	eb231efb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc2f0:	e150000a 	cmp	r0, sl
  3bc2f4:	caffff92 	bgt	3bc144 <_ZN14GSCashShopMenuC2Ev+0xfa4>
  3bc2f8:	e1a00005 	mov	r0, r5
  3bc2fc:	e1a0100a 	mov	r1, sl
  3bc300:	ebff401e 	bl	38c380 <_Z10CustomFreePvi>
  3bc304:	eaffff8e 	b	3bc144 <_ZN14GSCashShopMenuC2Ev+0xfa4>
  3bc308:	e2880008 	add	r0, r8, #8	; 0x8
  3bc30c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc310:	eb231ef2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc314:	e3500000 	cmp	r0, #0	; 0x0
  3bc318:	caffff64 	bgt	3bc0b0 <_ZN14GSCashShopMenuC2Ev+0xf10>
  3bc31c:	e1a00008 	mov	r0, r8
  3bc320:	e3a01000 	mov	r1, #0	; 0x0
  3bc324:	ebff4015 	bl	38c380 <_Z10CustomFreePvi>
  3bc328:	eaffff60 	b	3bc0b0 <_ZN14GSCashShopMenuC2Ev+0xf10>
  3bc32c:	e2880008 	add	r0, r8, #8	; 0x8
  3bc330:	e3e01000 	mvn	r1, #0	; 0x0
  3bc334:	eb231ee9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc338:	e3500000 	cmp	r0, #0	; 0x0
  3bc33c:	caffff57 	bgt	3bc0a0 <_ZN14GSCashShopMenuC2Ev+0xf00>
  3bc340:	e1a00008 	mov	r0, r8
  3bc344:	e3a01000 	mov	r1, #0	; 0x0
  3bc348:	ebff400c 	bl	38c380 <_Z10CustomFreePvi>
  3bc34c:	eaffff53 	b	3bc0a0 <_ZN14GSCashShopMenuC2Ev+0xf00>
  3bc350:	e2880008 	add	r0, r8, #8	; 0x8
  3bc354:	e3e01000 	mvn	r1, #0	; 0x0
  3bc358:	eb231ee0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc35c:	e3500000 	cmp	r0, #0	; 0x0
  3bc360:	caffff4a 	bgt	3bc090 <_ZN14GSCashShopMenuC2Ev+0xef0>
  3bc364:	e1a00008 	mov	r0, r8
  3bc368:	e3a01000 	mov	r1, #0	; 0x0
  3bc36c:	ebff4003 	bl	38c380 <_Z10CustomFreePvi>
  3bc370:	eaffff46 	b	3bc090 <_ZN14GSCashShopMenuC2Ev+0xef0>
  3bc374:	e2880008 	add	r0, r8, #8	; 0x8
  3bc378:	e3e01000 	mvn	r1, #0	; 0x0
  3bc37c:	eb231ed7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc380:	e150000a 	cmp	r0, sl
  3bc384:	caffff3d 	bgt	3bc080 <_ZN14GSCashShopMenuC2Ev+0xee0>
  3bc388:	e1a00008 	mov	r0, r8
  3bc38c:	e1a0100a 	mov	r1, sl
  3bc390:	ebff3ffa 	bl	38c380 <_Z10CustomFreePvi>
  3bc394:	eaffff39 	b	3bc080 <_ZN14GSCashShopMenuC2Ev+0xee0>
  3bc398:	e2880008 	add	r0, r8, #8	; 0x8
  3bc39c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc3a0:	eb231ece 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc3a4:	e3500000 	cmp	r0, #0	; 0x0
  3bc3a8:	caffff0f 	bgt	3bbfec <_ZN14GSCashShopMenuC2Ev+0xe4c>
  3bc3ac:	e1a00008 	mov	r0, r8
  3bc3b0:	e3a01000 	mov	r1, #0	; 0x0
  3bc3b4:	ebff3ff1 	bl	38c380 <_Z10CustomFreePvi>
  3bc3b8:	eaffff0b 	b	3bbfec <_ZN14GSCashShopMenuC2Ev+0xe4c>
  3bc3bc:	e2880008 	add	r0, r8, #8	; 0x8
  3bc3c0:	e3e01000 	mvn	r1, #0	; 0x0
  3bc3c4:	eb231ec5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc3c8:	e3500000 	cmp	r0, #0	; 0x0
  3bc3cc:	caffff02 	bgt	3bbfdc <_ZN14GSCashShopMenuC2Ev+0xe3c>
  3bc3d0:	e1a00008 	mov	r0, r8
  3bc3d4:	e3a01000 	mov	r1, #0	; 0x0
  3bc3d8:	ebff3fe8 	bl	38c380 <_Z10CustomFreePvi>
  3bc3dc:	eafffefe 	b	3bbfdc <_ZN14GSCashShopMenuC2Ev+0xe3c>
  3bc3e0:	e2880008 	add	r0, r8, #8	; 0x8
  3bc3e4:	e3e01000 	mvn	r1, #0	; 0x0
  3bc3e8:	eb231ebc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc3ec:	e3500000 	cmp	r0, #0	; 0x0
  3bc3f0:	cafffef5 	bgt	3bbfcc <_ZN14GSCashShopMenuC2Ev+0xe2c>
  3bc3f4:	e1a00008 	mov	r0, r8
  3bc3f8:	e3a01000 	mov	r1, #0	; 0x0
  3bc3fc:	ebff3fdf 	bl	38c380 <_Z10CustomFreePvi>
  3bc400:	eafffef1 	b	3bbfcc <_ZN14GSCashShopMenuC2Ev+0xe2c>
  3bc404:	e28a0008 	add	r0, sl, #8	; 0x8
  3bc408:	e3e01000 	mvn	r1, #0	; 0x0
  3bc40c:	eb231eb3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc410:	e1500008 	cmp	r0, r8
  3bc414:	cafffee8 	bgt	3bbfbc <_ZN14GSCashShopMenuC2Ev+0xe1c>
  3bc418:	e1a0000a 	mov	r0, sl
  3bc41c:	e1a01008 	mov	r1, r8
  3bc420:	ebff3fd6 	bl	38c380 <_Z10CustomFreePvi>
  3bc424:	eafffee4 	b	3bbfbc <_ZN14GSCashShopMenuC2Ev+0xe1c>
  3bc428:	e2880008 	add	r0, r8, #8	; 0x8
  3bc42c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc430:	eb231eaa 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc434:	e3500000 	cmp	r0, #0	; 0x0
  3bc438:	cafffeba 	bgt	3bbf28 <_ZN14GSCashShopMenuC2Ev+0xd88>
  3bc43c:	e1a00008 	mov	r0, r8
  3bc440:	e3a01000 	mov	r1, #0	; 0x0
  3bc444:	ebff3fcd 	bl	38c380 <_Z10CustomFreePvi>
  3bc448:	eafffeb6 	b	3bbf28 <_ZN14GSCashShopMenuC2Ev+0xd88>
  3bc44c:	e2880008 	add	r0, r8, #8	; 0x8
  3bc450:	e3e01000 	mvn	r1, #0	; 0x0
  3bc454:	eb231ea1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc458:	e3500000 	cmp	r0, #0	; 0x0
  3bc45c:	cafffead 	bgt	3bbf18 <_ZN14GSCashShopMenuC2Ev+0xd78>
  3bc460:	e1a00008 	mov	r0, r8
  3bc464:	e3a01000 	mov	r1, #0	; 0x0
  3bc468:	ebff3fc4 	bl	38c380 <_Z10CustomFreePvi>
  3bc46c:	eafffea9 	b	3bbf18 <_ZN14GSCashShopMenuC2Ev+0xd78>
  3bc470:	e2880008 	add	r0, r8, #8	; 0x8
  3bc474:	e3e01000 	mvn	r1, #0	; 0x0
  3bc478:	eb231e98 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc47c:	e3500000 	cmp	r0, #0	; 0x0
  3bc480:	cafffea0 	bgt	3bbf08 <_ZN14GSCashShopMenuC2Ev+0xd68>
  3bc484:	e1a00008 	mov	r0, r8
  3bc488:	e3a01000 	mov	r1, #0	; 0x0
  3bc48c:	ebff3fbb 	bl	38c380 <_Z10CustomFreePvi>
  3bc490:	eafffe9c 	b	3bbf08 <_ZN14GSCashShopMenuC2Ev+0xd68>
  3bc494:	e2880008 	add	r0, r8, #8	; 0x8
  3bc498:	e3e01000 	mvn	r1, #0	; 0x0
  3bc49c:	eb231e8f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc4a0:	e150000a 	cmp	r0, sl
  3bc4a4:	cafffe93 	bgt	3bbef8 <_ZN14GSCashShopMenuC2Ev+0xd58>
  3bc4a8:	e1a00008 	mov	r0, r8
  3bc4ac:	e1a0100a 	mov	r1, sl
  3bc4b0:	ebff3fb2 	bl	38c380 <_Z10CustomFreePvi>
  3bc4b4:	eafffe8f 	b	3bbef8 <_ZN14GSCashShopMenuC2Ev+0xd58>
  3bc4b8:	e2880008 	add	r0, r8, #8	; 0x8
  3bc4bc:	e3e01000 	mvn	r1, #0	; 0x0
  3bc4c0:	eb231e86 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc4c4:	e3500000 	cmp	r0, #0	; 0x0
  3bc4c8:	cafffe65 	bgt	3bbe64 <_ZN14GSCashShopMenuC2Ev+0xcc4>
  3bc4cc:	e1a00008 	mov	r0, r8
  3bc4d0:	e3a01000 	mov	r1, #0	; 0x0
  3bc4d4:	ebff3fa9 	bl	38c380 <_Z10CustomFreePvi>
  3bc4d8:	eafffe61 	b	3bbe64 <_ZN14GSCashShopMenuC2Ev+0xcc4>
  3bc4dc:	e2880008 	add	r0, r8, #8	; 0x8
  3bc4e0:	e3e01000 	mvn	r1, #0	; 0x0
  3bc4e4:	eb231e7d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc4e8:	e3500000 	cmp	r0, #0	; 0x0
  3bc4ec:	cafffe58 	bgt	3bbe54 <_ZN14GSCashShopMenuC2Ev+0xcb4>
  3bc4f0:	e1a00008 	mov	r0, r8
  3bc4f4:	e3a01000 	mov	r1, #0	; 0x0
  3bc4f8:	ebff3fa0 	bl	38c380 <_Z10CustomFreePvi>
  3bc4fc:	eafffe54 	b	3bbe54 <_ZN14GSCashShopMenuC2Ev+0xcb4>
  3bc500:	e2880008 	add	r0, r8, #8	; 0x8
  3bc504:	e3e01000 	mvn	r1, #0	; 0x0
  3bc508:	eb231e74 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc50c:	e3500000 	cmp	r0, #0	; 0x0
  3bc510:	cafffe4b 	bgt	3bbe44 <_ZN14GSCashShopMenuC2Ev+0xca4>
  3bc514:	e1a00008 	mov	r0, r8
  3bc518:	e3a01000 	mov	r1, #0	; 0x0
  3bc51c:	ebff3f97 	bl	38c380 <_Z10CustomFreePvi>
  3bc520:	eafffe47 	b	3bbe44 <_ZN14GSCashShopMenuC2Ev+0xca4>
  3bc524:	e2880008 	add	r0, r8, #8	; 0x8
  3bc528:	e3e01000 	mvn	r1, #0	; 0x0
  3bc52c:	eb231e6b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc530:	e150000a 	cmp	r0, sl
  3bc534:	cafffe3e 	bgt	3bbe34 <_ZN14GSCashShopMenuC2Ev+0xc94>
  3bc538:	e1a00008 	mov	r0, r8
  3bc53c:	e1a0100a 	mov	r1, sl
  3bc540:	ebff3f8e 	bl	38c380 <_Z10CustomFreePvi>
  3bc544:	eafffe3a 	b	3bbe34 <_ZN14GSCashShopMenuC2Ev+0xc94>
  3bc548:	e2880008 	add	r0, r8, #8	; 0x8
  3bc54c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc550:	eb231e62 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc554:	e3500000 	cmp	r0, #0	; 0x0
  3bc558:	cafffe10 	bgt	3bbda0 <_ZN14GSCashShopMenuC2Ev+0xc00>
  3bc55c:	e1a00008 	mov	r0, r8
  3bc560:	e3a01000 	mov	r1, #0	; 0x0
  3bc564:	ebff3f85 	bl	38c380 <_Z10CustomFreePvi>
  3bc568:	eafffe0c 	b	3bbda0 <_ZN14GSCashShopMenuC2Ev+0xc00>
  3bc56c:	e2880008 	add	r0, r8, #8	; 0x8
  3bc570:	e3e01000 	mvn	r1, #0	; 0x0
  3bc574:	eb231e59 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc578:	e3500000 	cmp	r0, #0	; 0x0
  3bc57c:	cafffe03 	bgt	3bbd90 <_ZN14GSCashShopMenuC2Ev+0xbf0>
  3bc580:	e1a00008 	mov	r0, r8
  3bc584:	e3a01000 	mov	r1, #0	; 0x0
  3bc588:	ebff3f7c 	bl	38c380 <_Z10CustomFreePvi>
  3bc58c:	eafffdff 	b	3bbd90 <_ZN14GSCashShopMenuC2Ev+0xbf0>
  3bc590:	e2880008 	add	r0, r8, #8	; 0x8
  3bc594:	e3e01000 	mvn	r1, #0	; 0x0
  3bc598:	eb231e50 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc59c:	e3500000 	cmp	r0, #0	; 0x0
  3bc5a0:	cafffdf6 	bgt	3bbd80 <_ZN14GSCashShopMenuC2Ev+0xbe0>
  3bc5a4:	e1a00008 	mov	r0, r8
  3bc5a8:	e3a01000 	mov	r1, #0	; 0x0
  3bc5ac:	ebff3f73 	bl	38c380 <_Z10CustomFreePvi>
  3bc5b0:	eafffdf2 	b	3bbd80 <_ZN14GSCashShopMenuC2Ev+0xbe0>
  3bc5b4:	e28a0008 	add	r0, sl, #8	; 0x8
  3bc5b8:	e3e01000 	mvn	r1, #0	; 0x0
  3bc5bc:	eb231e47 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc5c0:	e1500008 	cmp	r0, r8
  3bc5c4:	cafffde9 	bgt	3bbd70 <_ZN14GSCashShopMenuC2Ev+0xbd0>
  3bc5c8:	e1a0000a 	mov	r0, sl
  3bc5cc:	e1a01008 	mov	r1, r8
  3bc5d0:	ebff3f6a 	bl	38c380 <_Z10CustomFreePvi>
  3bc5d4:	eafffde5 	b	3bbd70 <_ZN14GSCashShopMenuC2Ev+0xbd0>
  3bc5d8:	e2880008 	add	r0, r8, #8	; 0x8
  3bc5dc:	e3e01000 	mvn	r1, #0	; 0x0
  3bc5e0:	eb231e3e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc5e4:	e3500000 	cmp	r0, #0	; 0x0
  3bc5e8:	cafffdba 	bgt	3bbcd8 <_ZN14GSCashShopMenuC2Ev+0xb38>
  3bc5ec:	e1a00008 	mov	r0, r8
  3bc5f0:	e3a01000 	mov	r1, #0	; 0x0
  3bc5f4:	ebff3f61 	bl	38c380 <_Z10CustomFreePvi>
  3bc5f8:	eafffdb6 	b	3bbcd8 <_ZN14GSCashShopMenuC2Ev+0xb38>
  3bc5fc:	e2880008 	add	r0, r8, #8	; 0x8
  3bc600:	e3e01000 	mvn	r1, #0	; 0x0
  3bc604:	eb231e35 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc608:	e3500000 	cmp	r0, #0	; 0x0
  3bc60c:	cafffdad 	bgt	3bbcc8 <_ZN14GSCashShopMenuC2Ev+0xb28>
  3bc610:	e1a00008 	mov	r0, r8
  3bc614:	e3a01000 	mov	r1, #0	; 0x0
  3bc618:	ebff3f58 	bl	38c380 <_Z10CustomFreePvi>
  3bc61c:	eafffda9 	b	3bbcc8 <_ZN14GSCashShopMenuC2Ev+0xb28>
  3bc620:	e2880008 	add	r0, r8, #8	; 0x8
  3bc624:	e3e01000 	mvn	r1, #0	; 0x0
  3bc628:	eb231e2c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc62c:	e3500000 	cmp	r0, #0	; 0x0
  3bc630:	cafffda0 	bgt	3bbcb8 <_ZN14GSCashShopMenuC2Ev+0xb18>
  3bc634:	e1a00008 	mov	r0, r8
  3bc638:	e3a01000 	mov	r1, #0	; 0x0
  3bc63c:	ebff3f4f 	bl	38c380 <_Z10CustomFreePvi>
  3bc640:	eafffd9c 	b	3bbcb8 <_ZN14GSCashShopMenuC2Ev+0xb18>
  3bc644:	e2880008 	add	r0, r8, #8	; 0x8
  3bc648:	e3e01000 	mvn	r1, #0	; 0x0
  3bc64c:	eb231e23 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc650:	e150000a 	cmp	r0, sl
  3bc654:	cafffd93 	bgt	3bbca8 <_ZN14GSCashShopMenuC2Ev+0xb08>
  3bc658:	e1a00008 	mov	r0, r8
  3bc65c:	e1a0100a 	mov	r1, sl
  3bc660:	ebff3f46 	bl	38c380 <_Z10CustomFreePvi>
  3bc664:	eafffd8f 	b	3bbca8 <_ZN14GSCashShopMenuC2Ev+0xb08>
  3bc668:	e2880008 	add	r0, r8, #8	; 0x8
  3bc66c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc670:	eb231e1a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc674:	e3500000 	cmp	r0, #0	; 0x0
  3bc678:	cafffd64 	bgt	3bbc10 <_ZN14GSCashShopMenuC2Ev+0xa70>
  3bc67c:	e1a00008 	mov	r0, r8
  3bc680:	e3a01000 	mov	r1, #0	; 0x0
  3bc684:	ebff3f3d 	bl	38c380 <_Z10CustomFreePvi>
  3bc688:	eafffd60 	b	3bbc10 <_ZN14GSCashShopMenuC2Ev+0xa70>
  3bc68c:	e2880008 	add	r0, r8, #8	; 0x8
  3bc690:	e3e01000 	mvn	r1, #0	; 0x0
  3bc694:	eb231e11 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc698:	e3500000 	cmp	r0, #0	; 0x0
  3bc69c:	cafffd57 	bgt	3bbc00 <_ZN14GSCashShopMenuC2Ev+0xa60>
  3bc6a0:	e1a00008 	mov	r0, r8
  3bc6a4:	e3a01000 	mov	r1, #0	; 0x0
  3bc6a8:	ebff3f34 	bl	38c380 <_Z10CustomFreePvi>
  3bc6ac:	eafffd53 	b	3bbc00 <_ZN14GSCashShopMenuC2Ev+0xa60>
  3bc6b0:	e2880008 	add	r0, r8, #8	; 0x8
  3bc6b4:	e3e01000 	mvn	r1, #0	; 0x0
  3bc6b8:	eb231e08 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc6bc:	e3500000 	cmp	r0, #0	; 0x0
  3bc6c0:	cafffd4a 	bgt	3bbbf0 <_ZN14GSCashShopMenuC2Ev+0xa50>
  3bc6c4:	e1a00008 	mov	r0, r8
  3bc6c8:	e3a01000 	mov	r1, #0	; 0x0
  3bc6cc:	ebff3f2b 	bl	38c380 <_Z10CustomFreePvi>
  3bc6d0:	eafffd46 	b	3bbbf0 <_ZN14GSCashShopMenuC2Ev+0xa50>
  3bc6d4:	e2880008 	add	r0, r8, #8	; 0x8
  3bc6d8:	e3e01000 	mvn	r1, #0	; 0x0
  3bc6dc:	eb231dff 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc6e0:	e150000a 	cmp	r0, sl
  3bc6e4:	cafffd3d 	bgt	3bbbe0 <_ZN14GSCashShopMenuC2Ev+0xa40>
  3bc6e8:	e1a00008 	mov	r0, r8
  3bc6ec:	e1a0100a 	mov	r1, sl
  3bc6f0:	ebff3f22 	bl	38c380 <_Z10CustomFreePvi>
  3bc6f4:	eafffd39 	b	3bbbe0 <_ZN14GSCashShopMenuC2Ev+0xa40>
  3bc6f8:	e2880008 	add	r0, r8, #8	; 0x8
  3bc6fc:	e3e01000 	mvn	r1, #0	; 0x0
  3bc700:	eb231df6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc704:	e3500000 	cmp	r0, #0	; 0x0
  3bc708:	cafffd0f 	bgt	3bbb4c <_ZN14GSCashShopMenuC2Ev+0x9ac>
  3bc70c:	e1a00008 	mov	r0, r8
  3bc710:	e3a01000 	mov	r1, #0	; 0x0
  3bc714:	ebff3f19 	bl	38c380 <_Z10CustomFreePvi>
  3bc718:	eafffd0b 	b	3bbb4c <_ZN14GSCashShopMenuC2Ev+0x9ac>
  3bc71c:	e2880008 	add	r0, r8, #8	; 0x8
  3bc720:	e3e01000 	mvn	r1, #0	; 0x0
  3bc724:	eb231ded 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc728:	e3500000 	cmp	r0, #0	; 0x0
  3bc72c:	cafffd02 	bgt	3bbb3c <_ZN14GSCashShopMenuC2Ev+0x99c>
  3bc730:	e1a00008 	mov	r0, r8
  3bc734:	e3a01000 	mov	r1, #0	; 0x0
  3bc738:	ebff3f10 	bl	38c380 <_Z10CustomFreePvi>
  3bc73c:	eafffcfe 	b	3bbb3c <_ZN14GSCashShopMenuC2Ev+0x99c>
  3bc740:	e2880008 	add	r0, r8, #8	; 0x8
  3bc744:	e3e01000 	mvn	r1, #0	; 0x0
  3bc748:	eb231de4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc74c:	e3500000 	cmp	r0, #0	; 0x0
  3bc750:	cafffcf5 	bgt	3bbb2c <_ZN14GSCashShopMenuC2Ev+0x98c>
  3bc754:	e1a00008 	mov	r0, r8
  3bc758:	e3a01000 	mov	r1, #0	; 0x0
  3bc75c:	ebff3f07 	bl	38c380 <_Z10CustomFreePvi>
  3bc760:	eafffcf1 	b	3bbb2c <_ZN14GSCashShopMenuC2Ev+0x98c>
  3bc764:	e2880008 	add	r0, r8, #8	; 0x8
  3bc768:	e3e01000 	mvn	r1, #0	; 0x0
  3bc76c:	eb231ddb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc770:	e150000a 	cmp	r0, sl
  3bc774:	cafffce8 	bgt	3bbb1c <_ZN14GSCashShopMenuC2Ev+0x97c>
  3bc778:	e1a00008 	mov	r0, r8
  3bc77c:	e1a0100a 	mov	r1, sl
  3bc780:	ebff3efe 	bl	38c380 <_Z10CustomFreePvi>
  3bc784:	eafffce4 	b	3bbb1c <_ZN14GSCashShopMenuC2Ev+0x97c>
  3bc788:	e2880008 	add	r0, r8, #8	; 0x8
  3bc78c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc790:	eb231dd2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc794:	e3500000 	cmp	r0, #0	; 0x0
  3bc798:	cafffcba 	bgt	3bba88 <_ZN14GSCashShopMenuC2Ev+0x8e8>
  3bc79c:	e1a00008 	mov	r0, r8
  3bc7a0:	e3a01000 	mov	r1, #0	; 0x0
  3bc7a4:	ebff3ef5 	bl	38c380 <_Z10CustomFreePvi>
  3bc7a8:	eafffcb6 	b	3bba88 <_ZN14GSCashShopMenuC2Ev+0x8e8>
  3bc7ac:	e2880008 	add	r0, r8, #8	; 0x8
  3bc7b0:	e3e01000 	mvn	r1, #0	; 0x0
  3bc7b4:	eb231dc9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc7b8:	e3500000 	cmp	r0, #0	; 0x0
  3bc7bc:	cafffcad 	bgt	3bba78 <_ZN14GSCashShopMenuC2Ev+0x8d8>
  3bc7c0:	e1a00008 	mov	r0, r8
  3bc7c4:	e3a01000 	mov	r1, #0	; 0x0
  3bc7c8:	ebff3eec 	bl	38c380 <_Z10CustomFreePvi>
  3bc7cc:	eafffca9 	b	3bba78 <_ZN14GSCashShopMenuC2Ev+0x8d8>
  3bc7d0:	e2880008 	add	r0, r8, #8	; 0x8
  3bc7d4:	e3e01000 	mvn	r1, #0	; 0x0
  3bc7d8:	eb231dc0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc7dc:	e3500000 	cmp	r0, #0	; 0x0
  3bc7e0:	cafffca0 	bgt	3bba68 <_ZN14GSCashShopMenuC2Ev+0x8c8>
  3bc7e4:	e1a00008 	mov	r0, r8
  3bc7e8:	e3a01000 	mov	r1, #0	; 0x0
  3bc7ec:	ebff3ee3 	bl	38c380 <_Z10CustomFreePvi>
  3bc7f0:	eafffc9c 	b	3bba68 <_ZN14GSCashShopMenuC2Ev+0x8c8>
  3bc7f4:	e2880008 	add	r0, r8, #8	; 0x8
  3bc7f8:	e3e01000 	mvn	r1, #0	; 0x0
  3bc7fc:	eb231db7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc800:	e150000a 	cmp	r0, sl
  3bc804:	cafffc93 	bgt	3bba58 <_ZN14GSCashShopMenuC2Ev+0x8b8>
  3bc808:	e1a00008 	mov	r0, r8
  3bc80c:	e1a0100a 	mov	r1, sl
  3bc810:	ebff3eda 	bl	38c380 <_Z10CustomFreePvi>
  3bc814:	eafffc8f 	b	3bba58 <_ZN14GSCashShopMenuC2Ev+0x8b8>
  3bc818:	e2880008 	add	r0, r8, #8	; 0x8
  3bc81c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc820:	eb231dae 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc824:	e3500000 	cmp	r0, #0	; 0x0
  3bc828:	cafffc65 	bgt	3bb9c4 <_ZN14GSCashShopMenuC2Ev+0x824>
  3bc82c:	e1a00008 	mov	r0, r8
  3bc830:	e3a01000 	mov	r1, #0	; 0x0
  3bc834:	ebff3ed1 	bl	38c380 <_Z10CustomFreePvi>
  3bc838:	eafffc61 	b	3bb9c4 <_ZN14GSCashShopMenuC2Ev+0x824>
  3bc83c:	e2880008 	add	r0, r8, #8	; 0x8
  3bc840:	e3e01000 	mvn	r1, #0	; 0x0
  3bc844:	eb231da5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc848:	e3500000 	cmp	r0, #0	; 0x0
  3bc84c:	cafffc58 	bgt	3bb9b4 <_ZN14GSCashShopMenuC2Ev+0x814>
  3bc850:	e1a00008 	mov	r0, r8
  3bc854:	e3a01000 	mov	r1, #0	; 0x0
  3bc858:	ebff3ec8 	bl	38c380 <_Z10CustomFreePvi>
  3bc85c:	eafffc54 	b	3bb9b4 <_ZN14GSCashShopMenuC2Ev+0x814>
  3bc860:	e2880008 	add	r0, r8, #8	; 0x8
  3bc864:	e3e01000 	mvn	r1, #0	; 0x0
  3bc868:	eb231d9c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc86c:	e3500000 	cmp	r0, #0	; 0x0
  3bc870:	cafffc4b 	bgt	3bb9a4 <_ZN14GSCashShopMenuC2Ev+0x804>
  3bc874:	e1a00008 	mov	r0, r8
  3bc878:	e3a01000 	mov	r1, #0	; 0x0
  3bc87c:	ebff3ebf 	bl	38c380 <_Z10CustomFreePvi>
  3bc880:	eafffc47 	b	3bb9a4 <_ZN14GSCashShopMenuC2Ev+0x804>
  3bc884:	e28a0008 	add	r0, sl, #8	; 0x8
  3bc888:	e3e01000 	mvn	r1, #0	; 0x0
  3bc88c:	eb231d93 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc890:	e1500008 	cmp	r0, r8
  3bc894:	cafffc3e 	bgt	3bb994 <_ZN14GSCashShopMenuC2Ev+0x7f4>
  3bc898:	e1a0000a 	mov	r0, sl
  3bc89c:	e1a01008 	mov	r1, r8
  3bc8a0:	ebff3eb6 	bl	38c380 <_Z10CustomFreePvi>
  3bc8a4:	eafffc3a 	b	3bb994 <_ZN14GSCashShopMenuC2Ev+0x7f4>
  3bc8a8:	e2880008 	add	r0, r8, #8	; 0x8
  3bc8ac:	e3e01000 	mvn	r1, #0	; 0x0
  3bc8b0:	eb231d8a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc8b4:	e3500000 	cmp	r0, #0	; 0x0
  3bc8b8:	cafffc10 	bgt	3bb900 <_ZN14GSCashShopMenuC2Ev+0x760>
  3bc8bc:	e1a00008 	mov	r0, r8
  3bc8c0:	e3a01000 	mov	r1, #0	; 0x0
  3bc8c4:	ebff3ead 	bl	38c380 <_Z10CustomFreePvi>
  3bc8c8:	eafffc0c 	b	3bb900 <_ZN14GSCashShopMenuC2Ev+0x760>
  3bc8cc:	e2880008 	add	r0, r8, #8	; 0x8
  3bc8d0:	e3e01000 	mvn	r1, #0	; 0x0
  3bc8d4:	eb231d81 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc8d8:	e3500000 	cmp	r0, #0	; 0x0
  3bc8dc:	cafffc03 	bgt	3bb8f0 <_ZN14GSCashShopMenuC2Ev+0x750>
  3bc8e0:	e1a00008 	mov	r0, r8
  3bc8e4:	e3a01000 	mov	r1, #0	; 0x0
  3bc8e8:	ebff3ea4 	bl	38c380 <_Z10CustomFreePvi>
  3bc8ec:	eafffbff 	b	3bb8f0 <_ZN14GSCashShopMenuC2Ev+0x750>
  3bc8f0:	e2880008 	add	r0, r8, #8	; 0x8
  3bc8f4:	e3e01000 	mvn	r1, #0	; 0x0
  3bc8f8:	eb231d78 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc8fc:	e3500000 	cmp	r0, #0	; 0x0
  3bc900:	cafffbf6 	bgt	3bb8e0 <_ZN14GSCashShopMenuC2Ev+0x740>
  3bc904:	e1a00008 	mov	r0, r8
  3bc908:	e3a01000 	mov	r1, #0	; 0x0
  3bc90c:	ebff3e9b 	bl	38c380 <_Z10CustomFreePvi>
  3bc910:	eafffbf2 	b	3bb8e0 <_ZN14GSCashShopMenuC2Ev+0x740>
  3bc914:	e28a0008 	add	r0, sl, #8	; 0x8
  3bc918:	e3e01000 	mvn	r1, #0	; 0x0
  3bc91c:	eb231d6f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc920:	e1500008 	cmp	r0, r8
  3bc924:	cafffbe9 	bgt	3bb8d0 <_ZN14GSCashShopMenuC2Ev+0x730>
  3bc928:	e1a0000a 	mov	r0, sl
  3bc92c:	e1a01008 	mov	r1, r8
  3bc930:	ebff3e92 	bl	38c380 <_Z10CustomFreePvi>
  3bc934:	eafffbe5 	b	3bb8d0 <_ZN14GSCashShopMenuC2Ev+0x730>
  3bc938:	e2880008 	add	r0, r8, #8	; 0x8
  3bc93c:	e3e01000 	mvn	r1, #0	; 0x0
  3bc940:	eb231d66 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc944:	e3500000 	cmp	r0, #0	; 0x0
  3bc948:	cafffbbb 	bgt	3bb83c <_ZN14GSCashShopMenuC2Ev+0x69c>
  3bc94c:	e1a00008 	mov	r0, r8
  3bc950:	e3a01000 	mov	r1, #0	; 0x0
  3bc954:	ebff3e89 	bl	38c380 <_Z10CustomFreePvi>
  3bc958:	eafffbb7 	b	3bb83c <_ZN14GSCashShopMenuC2Ev+0x69c>
  3bc95c:	e2880008 	add	r0, r8, #8	; 0x8
  3bc960:	e3e01000 	mvn	r1, #0	; 0x0
  3bc964:	eb231d5d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc968:	e3500000 	cmp	r0, #0	; 0x0
  3bc96c:	cafffbae 	bgt	3bb82c <_ZN14GSCashShopMenuC2Ev+0x68c>
  3bc970:	e1a00008 	mov	r0, r8
  3bc974:	e3a01000 	mov	r1, #0	; 0x0
  3bc978:	ebff3e80 	bl	38c380 <_Z10CustomFreePvi>
  3bc97c:	eafffbaa 	b	3bb82c <_ZN14GSCashShopMenuC2Ev+0x68c>
  3bc980:	e2880008 	add	r0, r8, #8	; 0x8
  3bc984:	e3e01000 	mvn	r1, #0	; 0x0
  3bc988:	eb231d54 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc98c:	e3500000 	cmp	r0, #0	; 0x0
  3bc990:	cafffba1 	bgt	3bb81c <_ZN14GSCashShopMenuC2Ev+0x67c>
  3bc994:	e1a00008 	mov	r0, r8
  3bc998:	e3a01000 	mov	r1, #0	; 0x0
  3bc99c:	ebff3e77 	bl	38c380 <_Z10CustomFreePvi>
  3bc9a0:	eafffb9d 	b	3bb81c <_ZN14GSCashShopMenuC2Ev+0x67c>
  3bc9a4:	e2880008 	add	r0, r8, #8	; 0x8
  3bc9a8:	e3e01000 	mvn	r1, #0	; 0x0
  3bc9ac:	eb231d4b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc9b0:	e150000a 	cmp	r0, sl
  3bc9b4:	cafffb94 	bgt	3bb80c <_ZN14GSCashShopMenuC2Ev+0x66c>
  3bc9b8:	e1a00008 	mov	r0, r8
  3bc9bc:	e1a0100a 	mov	r1, sl
  3bc9c0:	ebff3e6e 	bl	38c380 <_Z10CustomFreePvi>
  3bc9c4:	eafffb90 	b	3bb80c <_ZN14GSCashShopMenuC2Ev+0x66c>
  3bc9c8:	e2880008 	add	r0, r8, #8	; 0x8
  3bc9cc:	e3e01000 	mvn	r1, #0	; 0x0
  3bc9d0:	eb231d42 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc9d4:	e3500000 	cmp	r0, #0	; 0x0
  3bc9d8:	cafffb66 	bgt	3bb778 <_ZN14GSCashShopMenuC2Ev+0x5d8>
  3bc9dc:	e1a00008 	mov	r0, r8
  3bc9e0:	e3a01000 	mov	r1, #0	; 0x0
  3bc9e4:	ebff3e65 	bl	38c380 <_Z10CustomFreePvi>
  3bc9e8:	eafffb62 	b	3bb778 <_ZN14GSCashShopMenuC2Ev+0x5d8>
  3bc9ec:	e2880008 	add	r0, r8, #8	; 0x8
  3bc9f0:	e3e01000 	mvn	r1, #0	; 0x0
  3bc9f4:	eb231d39 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bc9f8:	e3500000 	cmp	r0, #0	; 0x0
  3bc9fc:	cafffb59 	bgt	3bb768 <_ZN14GSCashShopMenuC2Ev+0x5c8>
  3bca00:	e1a00008 	mov	r0, r8
  3bca04:	e3a01000 	mov	r1, #0	; 0x0
  3bca08:	ebff3e5c 	bl	38c380 <_Z10CustomFreePvi>
  3bca0c:	eafffb55 	b	3bb768 <_ZN14GSCashShopMenuC2Ev+0x5c8>
  3bca10:	e2880008 	add	r0, r8, #8	; 0x8
  3bca14:	e3e01000 	mvn	r1, #0	; 0x0
  3bca18:	eb231d30 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bca1c:	e3500000 	cmp	r0, #0	; 0x0
  3bca20:	cafffb4c 	bgt	3bb758 <_ZN14GSCashShopMenuC2Ev+0x5b8>
  3bca24:	e1a00008 	mov	r0, r8
  3bca28:	e3a01000 	mov	r1, #0	; 0x0
  3bca2c:	ebff3e53 	bl	38c380 <_Z10CustomFreePvi>
  3bca30:	eafffb48 	b	3bb758 <_ZN14GSCashShopMenuC2Ev+0x5b8>
  3bca34:	e2880008 	add	r0, r8, #8	; 0x8
  3bca38:	e3e01000 	mvn	r1, #0	; 0x0
  3bca3c:	eb231d27 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bca40:	e150000a 	cmp	r0, sl
  3bca44:	cafffb3f 	bgt	3bb748 <_ZN14GSCashShopMenuC2Ev+0x5a8>
  3bca48:	e1a00008 	mov	r0, r8
  3bca4c:	e1a0100a 	mov	r1, sl
  3bca50:	ebff3e4a 	bl	38c380 <_Z10CustomFreePvi>
  3bca54:	eafffb3b 	b	3bb748 <_ZN14GSCashShopMenuC2Ev+0x5a8>
  3bca58:	e2880008 	add	r0, r8, #8	; 0x8
  3bca5c:	e3e01000 	mvn	r1, #0	; 0x0
  3bca60:	eb231d1e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bca64:	e3500000 	cmp	r0, #0	; 0x0
  3bca68:	cafffb11 	bgt	3bb6b4 <_ZN14GSCashShopMenuC2Ev+0x514>
  3bca6c:	e1a00008 	mov	r0, r8
  3bca70:	e3a01000 	mov	r1, #0	; 0x0
  3bca74:	ebff3e41 	bl	38c380 <_Z10CustomFreePvi>
  3bca78:	eafffb0d 	b	3bb6b4 <_ZN14GSCashShopMenuC2Ev+0x514>
  3bca7c:	e2880008 	add	r0, r8, #8	; 0x8
  3bca80:	e3e01000 	mvn	r1, #0	; 0x0
  3bca84:	eb231d15 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bca88:	e3500000 	cmp	r0, #0	; 0x0
  3bca8c:	cafffb04 	bgt	3bb6a4 <_ZN14GSCashShopMenuC2Ev+0x504>
  3bca90:	e1a00008 	mov	r0, r8
  3bca94:	e3a01000 	mov	r1, #0	; 0x0
  3bca98:	ebff3e38 	bl	38c380 <_Z10CustomFreePvi>
  3bca9c:	eafffb00 	b	3bb6a4 <_ZN14GSCashShopMenuC2Ev+0x504>
  3bcaa0:	e2880008 	add	r0, r8, #8	; 0x8
  3bcaa4:	e3e01000 	mvn	r1, #0	; 0x0
  3bcaa8:	eb231d0c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcaac:	e3500000 	cmp	r0, #0	; 0x0
  3bcab0:	cafffaf7 	bgt	3bb694 <_ZN14GSCashShopMenuC2Ev+0x4f4>
  3bcab4:	e1a00008 	mov	r0, r8
  3bcab8:	e3a01000 	mov	r1, #0	; 0x0
  3bcabc:	ebff3e2f 	bl	38c380 <_Z10CustomFreePvi>
  3bcac0:	eafffaf3 	b	3bb694 <_ZN14GSCashShopMenuC2Ev+0x4f4>
  3bcac4:	e2880008 	add	r0, r8, #8	; 0x8
  3bcac8:	e3e01000 	mvn	r1, #0	; 0x0
  3bcacc:	eb231d03 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcad0:	e150000a 	cmp	r0, sl
  3bcad4:	cafffaea 	bgt	3bb684 <_ZN14GSCashShopMenuC2Ev+0x4e4>
  3bcad8:	e1a00008 	mov	r0, r8
  3bcadc:	e1a0100a 	mov	r1, sl
  3bcae0:	ebff3e26 	bl	38c380 <_Z10CustomFreePvi>
  3bcae4:	eafffae6 	b	3bb684 <_ZN14GSCashShopMenuC2Ev+0x4e4>
  3bcae8:	e2880008 	add	r0, r8, #8	; 0x8
  3bcaec:	e3e01000 	mvn	r1, #0	; 0x0
  3bcaf0:	eb231cfa 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcaf4:	e3500000 	cmp	r0, #0	; 0x0
  3bcaf8:	cafffabc 	bgt	3bb5f0 <_ZN14GSCashShopMenuC2Ev+0x450>
  3bcafc:	e1a00008 	mov	r0, r8
  3bcb00:	e3a01000 	mov	r1, #0	; 0x0
  3bcb04:	ebff3e1d 	bl	38c380 <_Z10CustomFreePvi>
  3bcb08:	eafffab8 	b	3bb5f0 <_ZN14GSCashShopMenuC2Ev+0x450>
  3bcb0c:	e2880008 	add	r0, r8, #8	; 0x8
  3bcb10:	e3e01000 	mvn	r1, #0	; 0x0
  3bcb14:	eb231cf1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcb18:	e3500000 	cmp	r0, #0	; 0x0
  3bcb1c:	cafffaaf 	bgt	3bb5e0 <_ZN14GSCashShopMenuC2Ev+0x440>
  3bcb20:	e1a00008 	mov	r0, r8
  3bcb24:	e3a01000 	mov	r1, #0	; 0x0
  3bcb28:	ebff3e14 	bl	38c380 <_Z10CustomFreePvi>
  3bcb2c:	eafffaab 	b	3bb5e0 <_ZN14GSCashShopMenuC2Ev+0x440>
  3bcb30:	e2880008 	add	r0, r8, #8	; 0x8
  3bcb34:	e3e01000 	mvn	r1, #0	; 0x0
  3bcb38:	eb231ce8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcb3c:	e3500000 	cmp	r0, #0	; 0x0
  3bcb40:	cafffaa2 	bgt	3bb5d0 <_ZN14GSCashShopMenuC2Ev+0x430>
  3bcb44:	e1a00008 	mov	r0, r8
  3bcb48:	e3a01000 	mov	r1, #0	; 0x0
  3bcb4c:	ebff3e0b 	bl	38c380 <_Z10CustomFreePvi>
  3bcb50:	eafffa9e 	b	3bb5d0 <_ZN14GSCashShopMenuC2Ev+0x430>
  3bcb54:	e28a0008 	add	r0, sl, #8	; 0x8
  3bcb58:	e3e01000 	mvn	r1, #0	; 0x0
  3bcb5c:	eb231cdf 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcb60:	e1500008 	cmp	r0, r8
  3bcb64:	cafffa95 	bgt	3bb5c0 <_ZN14GSCashShopMenuC2Ev+0x420>
  3bcb68:	e1a0000a 	mov	r0, sl
  3bcb6c:	e1a01008 	mov	r1, r8
  3bcb70:	ebff3e02 	bl	38c380 <_Z10CustomFreePvi>
  3bcb74:	eafffa91 	b	3bb5c0 <_ZN14GSCashShopMenuC2Ev+0x420>
  3bcb78:	e2880008 	add	r0, r8, #8	; 0x8
  3bcb7c:	e3e01000 	mvn	r1, #0	; 0x0
  3bcb80:	eb231cd6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcb84:	e3500000 	cmp	r0, #0	; 0x0
  3bcb88:	cafffa67 	bgt	3bb52c <_ZN14GSCashShopMenuC2Ev+0x38c>
  3bcb8c:	e1a00008 	mov	r0, r8
  3bcb90:	e3a01000 	mov	r1, #0	; 0x0
  3bcb94:	ebff3df9 	bl	38c380 <_Z10CustomFreePvi>
  3bcb98:	eafffa63 	b	3bb52c <_ZN14GSCashShopMenuC2Ev+0x38c>
  3bcb9c:	e2880008 	add	r0, r8, #8	; 0x8
  3bcba0:	e3e01000 	mvn	r1, #0	; 0x0
  3bcba4:	eb231ccd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcba8:	e3500000 	cmp	r0, #0	; 0x0
  3bcbac:	cafffa5a 	bgt	3bb51c <_ZN14GSCashShopMenuC2Ev+0x37c>
  3bcbb0:	e1a00008 	mov	r0, r8
  3bcbb4:	e3a01000 	mov	r1, #0	; 0x0
  3bcbb8:	ebff3df0 	bl	38c380 <_Z10CustomFreePvi>
  3bcbbc:	eafffa56 	b	3bb51c <_ZN14GSCashShopMenuC2Ev+0x37c>
  3bcbc0:	e2880008 	add	r0, r8, #8	; 0x8
  3bcbc4:	e3e01000 	mvn	r1, #0	; 0x0
  3bcbc8:	eb231cc4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcbcc:	e3500000 	cmp	r0, #0	; 0x0
  3bcbd0:	cafffa4d 	bgt	3bb50c <_ZN14GSCashShopMenuC2Ev+0x36c>
  3bcbd4:	e1a00008 	mov	r0, r8
  3bcbd8:	e3a01000 	mov	r1, #0	; 0x0
  3bcbdc:	ebff3de7 	bl	38c380 <_Z10CustomFreePvi>
  3bcbe0:	eafffa49 	b	3bb50c <_ZN14GSCashShopMenuC2Ev+0x36c>
  3bcbe4:	e28a0008 	add	r0, sl, #8	; 0x8
  3bcbe8:	e3e01000 	mvn	r1, #0	; 0x0
  3bcbec:	eb231cbb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcbf0:	e1500008 	cmp	r0, r8
  3bcbf4:	cafffa40 	bgt	3bb4fc <_ZN14GSCashShopMenuC2Ev+0x35c>
  3bcbf8:	e1a0000a 	mov	r0, sl
  3bcbfc:	e1a01008 	mov	r1, r8
  3bcc00:	ebff3dde 	bl	38c380 <_Z10CustomFreePvi>
  3bcc04:	eafffa3c 	b	3bb4fc <_ZN14GSCashShopMenuC2Ev+0x35c>
  3bcc08:	e2880008 	add	r0, r8, #8	; 0x8
  3bcc0c:	e3e01000 	mvn	r1, #0	; 0x0
  3bcc10:	eb231cb2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcc14:	e3500000 	cmp	r0, #0	; 0x0
  3bcc18:	cafffa12 	bgt	3bb468 <_ZN14GSCashShopMenuC2Ev+0x2c8>
  3bcc1c:	e1a00008 	mov	r0, r8
  3bcc20:	e3a01000 	mov	r1, #0	; 0x0
  3bcc24:	ebff3dd5 	bl	38c380 <_Z10CustomFreePvi>
  3bcc28:	eafffa0e 	b	3bb468 <_ZN14GSCashShopMenuC2Ev+0x2c8>
  3bcc2c:	e2880008 	add	r0, r8, #8	; 0x8
  3bcc30:	e3e01000 	mvn	r1, #0	; 0x0
  3bcc34:	eb231ca9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcc38:	e3500000 	cmp	r0, #0	; 0x0
  3bcc3c:	cafffa05 	bgt	3bb458 <_ZN14GSCashShopMenuC2Ev+0x2b8>
  3bcc40:	e1a00008 	mov	r0, r8
  3bcc44:	e3a01000 	mov	r1, #0	; 0x0
  3bcc48:	ebff3dcc 	bl	38c380 <_Z10CustomFreePvi>
  3bcc4c:	eafffa01 	b	3bb458 <_ZN14GSCashShopMenuC2Ev+0x2b8>
  3bcc50:	e2880008 	add	r0, r8, #8	; 0x8
  3bcc54:	e3e01000 	mvn	r1, #0	; 0x0
  3bcc58:	eb231ca0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcc5c:	e3500000 	cmp	r0, #0	; 0x0
  3bcc60:	cafff9f8 	bgt	3bb448 <_ZN14GSCashShopMenuC2Ev+0x2a8>
  3bcc64:	e1a00008 	mov	r0, r8
  3bcc68:	e3a01000 	mov	r1, #0	; 0x0
  3bcc6c:	ebff3dc3 	bl	38c380 <_Z10CustomFreePvi>
  3bcc70:	eafff9f4 	b	3bb448 <_ZN14GSCashShopMenuC2Ev+0x2a8>
  3bcc74:	e2880008 	add	r0, r8, #8	; 0x8
  3bcc78:	e3e01000 	mvn	r1, #0	; 0x0
  3bcc7c:	eb231c97 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcc80:	e150000a 	cmp	r0, sl
  3bcc84:	cafff9eb 	bgt	3bb438 <_ZN14GSCashShopMenuC2Ev+0x298>
  3bcc88:	e1a00008 	mov	r0, r8
  3bcc8c:	e1a0100a 	mov	r1, sl
  3bcc90:	ebff3dba 	bl	38c380 <_Z10CustomFreePvi>
  3bcc94:	eafff9e7 	b	3bb438 <_ZN14GSCashShopMenuC2Ev+0x298>
  3bcc98:	e2880008 	add	r0, r8, #8	; 0x8
  3bcc9c:	e3e01000 	mvn	r1, #0	; 0x0
  3bcca0:	eb231c8e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcca4:	e3500000 	cmp	r0, #0	; 0x0
  3bcca8:	cafff9bc 	bgt	3bb3a0 <_ZN14GSCashShopMenuC2Ev+0x200>
  3bccac:	e1a00008 	mov	r0, r8
  3bccb0:	e3a01000 	mov	r1, #0	; 0x0
  3bccb4:	ebff3db1 	bl	38c380 <_Z10CustomFreePvi>
  3bccb8:	eafff9b8 	b	3bb3a0 <_ZN14GSCashShopMenuC2Ev+0x200>
  3bccbc:	e2880008 	add	r0, r8, #8	; 0x8
  3bccc0:	e3e01000 	mvn	r1, #0	; 0x0
  3bccc4:	eb231c85 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bccc8:	e3500000 	cmp	r0, #0	; 0x0
  3bcccc:	cafff9af 	bgt	3bb390 <_ZN14GSCashShopMenuC2Ev+0x1f0>
  3bccd0:	e1a00008 	mov	r0, r8
  3bccd4:	e3a01000 	mov	r1, #0	; 0x0
  3bccd8:	ebff3da8 	bl	38c380 <_Z10CustomFreePvi>
  3bccdc:	eafff9ab 	b	3bb390 <_ZN14GSCashShopMenuC2Ev+0x1f0>
  3bcce0:	e2880008 	add	r0, r8, #8	; 0x8
  3bcce4:	e3e01000 	mvn	r1, #0	; 0x0
  3bcce8:	eb231c7c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bccec:	e3500000 	cmp	r0, #0	; 0x0
  3bccf0:	cafff9a2 	bgt	3bb380 <_ZN14GSCashShopMenuC2Ev+0x1e0>
  3bccf4:	e1a00008 	mov	r0, r8
  3bccf8:	e3a01000 	mov	r1, #0	; 0x0
  3bccfc:	ebff3d9f 	bl	38c380 <_Z10CustomFreePvi>
  3bcd00:	eafff99e 	b	3bb380 <_ZN14GSCashShopMenuC2Ev+0x1e0>
  3bcd04:	e2880008 	add	r0, r8, #8	; 0x8
  3bcd08:	e3e01000 	mvn	r1, #0	; 0x0
  3bcd0c:	eb231c73 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcd10:	e1500009 	cmp	r0, r9
  3bcd14:	cafff995 	bgt	3bb370 <_ZN14GSCashShopMenuC2Ev+0x1d0>
  3bcd18:	e1a00008 	mov	r0, r8
  3bcd1c:	e1a01009 	mov	r1, r9
  3bcd20:	ebff3d96 	bl	38c380 <_Z10CustomFreePvi>
  3bcd24:	eafff991 	b	3bb370 <_ZN14GSCashShopMenuC2Ev+0x1d0>
  3bcd28:	e2880008 	add	r0, r8, #8	; 0x8
  3bcd2c:	e3e01000 	mvn	r1, #0	; 0x0
  3bcd30:	eb231c6a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcd34:	e3500000 	cmp	r0, #0	; 0x0
  3bcd38:	cafff966 	bgt	3bb2d8 <_ZN14GSCashShopMenuC2Ev+0x138>
  3bcd3c:	e1a00008 	mov	r0, r8
  3bcd40:	e3a01000 	mov	r1, #0	; 0x0
  3bcd44:	ebff3d8d 	bl	38c380 <_Z10CustomFreePvi>
  3bcd48:	eafff962 	b	3bb2d8 <_ZN14GSCashShopMenuC2Ev+0x138>
  3bcd4c:	e2880008 	add	r0, r8, #8	; 0x8
  3bcd50:	e3e01000 	mvn	r1, #0	; 0x0
  3bcd54:	eb231c61 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcd58:	e3500000 	cmp	r0, #0	; 0x0
  3bcd5c:	cafff959 	bgt	3bb2c8 <_ZN14GSCashShopMenuC2Ev+0x128>
  3bcd60:	e1a00008 	mov	r0, r8
  3bcd64:	e3a01000 	mov	r1, #0	; 0x0
  3bcd68:	ebff3d84 	bl	38c380 <_Z10CustomFreePvi>
  3bcd6c:	eafff955 	b	3bb2c8 <_ZN14GSCashShopMenuC2Ev+0x128>
  3bcd70:	e2880008 	add	r0, r8, #8	; 0x8
  3bcd74:	e3e01000 	mvn	r1, #0	; 0x0
  3bcd78:	eb231c58 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3bcd7c:	e3500000 	cmp	r0, #0	; 0x0
  3bcd80:	cafff94c 	bgt	3bb2b8 <_ZN14GSCashShopMenuC2Ev+0x118>
  3bcd84:	e1a00008 	mov	r0, r8
  3bcd88:	e3a01000 	mov	r1, #0	; 0x0
  3bcd8c:	ebff3d7b 	bl	38c380 <_Z10CustomFreePvi>
  3bcd90:	eafff948 	b	3bb2b8 <_ZN14GSCashShopMenuC2Ev+0x118>
