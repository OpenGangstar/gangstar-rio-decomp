/* _ZN9Character10debugStateEv
 * Character::debugState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9315
 * Address: 0x00591594  Size: 0x380
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 9315
 * Status: analysis listing
 */

00591594 <_ZN9Character10debugStateEv>:
  591594:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  591598:	e5903000 	ldr	r3, [r0]
  59159c:	e1a04000 	mov	r4, r0
  5915a0:	e1a0e00f 	mov	lr, pc
  5915a4:	e593f094 	ldr	pc, [r3, #148]
  5915a8:	e59f52e0 	ldr	r5, [pc, #736]	; 591890 <_ZN9Character10debugStateEv+0x2fc>
  5915ac:	e5943000 	ldr	r3, [r4]
  5915b0:	e08f5005 	add	r5, pc, r5
  5915b4:	e1a06000 	mov	r6, r0
  5915b8:	e1a00004 	mov	r0, r4
  5915bc:	e1a0e00f 	mov	lr, pc
  5915c0:	e593f090 	ldr	pc, [r3, #144]
  5915c4:	e1a01006 	mov	r1, r6
  5915c8:	e1a02000 	mov	r2, r0
  5915cc:	e59f02c0 	ldr	r0, [pc, #704]	; 591894 <_ZN9Character10debugStateEv+0x300>
  5915d0:	e08f0000 	add	r0, pc, r0
  5915d4:	eb0dce4b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5915d8:	e59f32b8 	ldr	r3, [pc, #696]	; 591898 <_ZN9Character10debugStateEv+0x304>
  5915dc:	e7956003 	ldr	r6, [r5, r3]
  5915e0:	e5960000 	ldr	r0, [r6]
  5915e4:	e3500000 	cmp	r0, #0	; 0x0
  5915e8:	0a00009b 	beq	59185c <_ZN9Character10debugStateEv+0x2c8>
  5915ec:	e59418d0 	ldr	r1, [r4, #2256]
  5915f0:	ebfbe2fa 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  5915f4:	e1a01000 	mov	r1, r0
  5915f8:	e59f029c 	ldr	r0, [pc, #668]	; 59189c <_ZN9Character10debugStateEv+0x308>
  5915fc:	e08f0000 	add	r0, pc, r0
  591600:	eb0dce40 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591604:	e3a01061 	mov	r1, #97	; 0x61
  591608:	e5943000 	ldr	r3, [r4]
  59160c:	e1a00004 	mov	r0, r4
  591610:	e1a0e00f 	mov	lr, pc
  591614:	e593f024 	ldr	pc, [r3, #36]
  591618:	e1a00004 	mov	r0, r4
  59161c:	eb0009ce 	bl	593d5c <_ZNK9Character14hasDestinationEv>
  591620:	e3500000 	cmp	r0, #0	; 0x0
  591624:	1a000063 	bne	5917b8 <_ZN9Character10debugStateEv+0x224>
  591628:	e59f1270 	ldr	r1, [pc, #624]	; 5918a0 <_ZN9Character10debugStateEv+0x30c>
  59162c:	e08f1001 	add	r1, pc, r1
  591630:	e59f026c 	ldr	r0, [pc, #620]	; 5918a4 <_ZN9Character10debugStateEv+0x310>
  591634:	e3a06c01 	mov	r6, #256	; 0x100
  591638:	e3a07000 	mov	r7, #0	; 0x0
  59163c:	e08f0000 	add	r0, pc, r0
  591640:	eb0dce30 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591644:	e30038b8 	movw	r3, #2232	; 0x8b8
  591648:	e18400d3 	ldrd	r0, [r4, r3]
  59164c:	e0002006 	and	r2, r0, r6
  591650:	e0013007 	and	r3, r1, r7
  591654:	e3520c01 	cmp	r2, #256	; 0x100
  591658:	0a00006c 	beq	591810 <_ZN9Character10debugStateEv+0x27c>
  59165c:	e59f1244 	ldr	r1, [pc, #580]	; 5918a8 <_ZN9Character10debugStateEv+0x314>
  591660:	e08f1001 	add	r1, pc, r1
  591664:	e59f0240 	ldr	r0, [pc, #576]	; 5918ac <_ZN9Character10debugStateEv+0x318>
  591668:	e08f0000 	add	r0, pc, r0
  59166c:	eb0dce25 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591670:	e30038b8 	movw	r3, #2232	; 0x8b8
  591674:	e3a00c01 	mov	r0, #256	; 0x100
  591678:	e3a01000 	mov	r1, #0	; 0x0
  59167c:	e18460d3 	ldrd	r6, [r4, r3]
  591680:	e0062000 	and	r2, r6, r0
  591684:	e0073001 	and	r3, r7, r1
  591688:	e3520c01 	cmp	r2, #256	; 0x100
  59168c:	0a00005a 	beq	5917fc <_ZN9Character10debugStateEv+0x268>
  591690:	e59f1218 	ldr	r1, [pc, #536]	; 5918b0 <_ZN9Character10debugStateEv+0x31c>
  591694:	e08f1001 	add	r1, pc, r1
  591698:	e59f0214 	ldr	r0, [pc, #532]	; 5918b4 <_ZN9Character10debugStateEv+0x320>
  59169c:	e08f0000 	add	r0, pc, r0
  5916a0:	eb0dce18 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5916a4:	e5943000 	ldr	r3, [r4]
  5916a8:	e1a00004 	mov	r0, r4
  5916ac:	e1a0e00f 	mov	lr, pc
  5916b0:	e593f140 	ldr	pc, [r3, #320]
  5916b4:	e3500000 	cmp	r0, #0	; 0x0
  5916b8:	0a000061 	beq	591844 <_ZN9Character10debugStateEv+0x2b0>
  5916bc:	e59f11f4 	ldr	r1, [pc, #500]	; 5918b8 <_ZN9Character10debugStateEv+0x324>
  5916c0:	e08f1001 	add	r1, pc, r1
  5916c4:	e59f01f0 	ldr	r0, [pc, #496]	; 5918bc <_ZN9Character10debugStateEv+0x328>
  5916c8:	e08f0000 	add	r0, pc, r0
  5916cc:	eb0dce0d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5916d0:	e5943914 	ldr	r3, [r4, #2324]
  5916d4:	e3530000 	cmp	r3, #0	; 0x0
  5916d8:	0a00005c 	beq	591850 <_ZN9Character10debugStateEv+0x2bc>
  5916dc:	e59f11dc 	ldr	r1, [pc, #476]	; 5918c0 <_ZN9Character10debugStateEv+0x32c>
  5916e0:	e08f1001 	add	r1, pc, r1
  5916e4:	e59f01d8 	ldr	r0, [pc, #472]	; 5918c4 <_ZN9Character10debugStateEv+0x330>
  5916e8:	e08f0000 	add	r0, pc, r0
  5916ec:	eb0dce05 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5916f0:	e5d43621 	ldrb	r3, [r4, #1569]
  5916f4:	e3530000 	cmp	r3, #0	; 0x0
  5916f8:	1a000034 	bne	5917d0 <_ZN9Character10debugStateEv+0x23c>
  5916fc:	e59f11c4 	ldr	r1, [pc, #452]	; 5918c8 <_ZN9Character10debugStateEv+0x334>
  591700:	e08f1001 	add	r1, pc, r1
  591704:	e59f01c0 	ldr	r0, [pc, #448]	; 5918cc <_ZN9Character10debugStateEv+0x338>
  591708:	e08f0000 	add	r0, pc, r0
  59170c:	eb0dcdfd 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591710:	e5d43622 	ldrb	r3, [r4, #1570]
  591714:	e3530000 	cmp	r3, #0	; 0x0
  591718:	1a000029 	bne	5917c4 <_ZN9Character10debugStateEv+0x230>
  59171c:	e59f11ac 	ldr	r1, [pc, #428]	; 5918d0 <_ZN9Character10debugStateEv+0x33c>
  591720:	e08f1001 	add	r1, pc, r1
  591724:	e59f01a8 	ldr	r0, [pc, #424]	; 5918d4 <_ZN9Character10debugStateEv+0x340>
  591728:	e08f0000 	add	r0, pc, r0
  59172c:	eb0dcdf5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591730:	e5943000 	ldr	r3, [r4]
  591734:	e1a00004 	mov	r0, r4
  591738:	e1a0e00f 	mov	lr, pc
  59173c:	e593f164 	ldr	pc, [r3, #356]
  591740:	ebfae175 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  591744:	e1a01000 	mov	r1, r0
  591748:	e59f0188 	ldr	r0, [pc, #392]	; 5918d8 <_ZN9Character10debugStateEv+0x344>
  59174c:	e08f0000 	add	r0, pc, r0
  591750:	eb0dcdec 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591754:	e59f0180 	ldr	r0, [pc, #384]	; 5918dc <_ZN9Character10debugStateEv+0x348>
  591758:	e5941678 	ldr	r1, [r4, #1656]
  59175c:	e08f0000 	add	r0, pc, r0
  591760:	eb0dcde8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591764:	e59f0174 	ldr	r0, [pc, #372]	; 5918e0 <_ZN9Character10debugStateEv+0x34c>
  591768:	e594167c 	ldr	r1, [r4, #1660]
  59176c:	e08f0000 	add	r0, pc, r0
  591770:	eb0dcde4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591774:	e5940488 	ldr	r0, [r4, #1160]
  591778:	eb015146 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  59177c:	e3500000 	cmp	r0, #0	; 0x0
  591780:	1a000015 	bne	5917dc <_ZN9Character10debugStateEv+0x248>
  591784:	e59f3158 	ldr	r3, [pc, #344]	; 5918e4 <_ZN9Character10debugStateEv+0x350>
  591788:	e5941494 	ldr	r1, [r4, #1172]
  59178c:	e59f0154 	ldr	r0, [pc, #340]	; 5918e8 <_ZN9Character10debugStateEv+0x354>
  591790:	e7955003 	ldr	r5, [r5, r3]
  591794:	e08f0000 	add	r0, pc, r0
  591798:	e7952101 	ldr	r2, [r5, r1, lsl #2]
  59179c:	eb0dcdd9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5917a0:	e59414bc 	ldr	r1, [r4, #1212]
  5917a4:	e59f0140 	ldr	r0, [pc, #320]	; 5918ec <_ZN9Character10debugStateEv+0x358>
  5917a8:	e7952101 	ldr	r2, [r5, r1, lsl #2]
  5917ac:	e08f0000 	add	r0, pc, r0
  5917b0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5917b4:	ea0dcdd3 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5917b8:	e59f1130 	ldr	r1, [pc, #304]	; 5918f0 <_ZN9Character10debugStateEv+0x35c>
  5917bc:	e08f1001 	add	r1, pc, r1
  5917c0:	eaffff9a 	b	591630 <_ZN9Character10debugStateEv+0x9c>
  5917c4:	e59f1128 	ldr	r1, [pc, #296]	; 5918f4 <_ZN9Character10debugStateEv+0x360>
  5917c8:	e08f1001 	add	r1, pc, r1
  5917cc:	eaffffd4 	b	591724 <_ZN9Character10debugStateEv+0x190>
  5917d0:	e59f1120 	ldr	r1, [pc, #288]	; 5918f8 <_ZN9Character10debugStateEv+0x364>
  5917d4:	e08f1001 	add	r1, pc, r1
  5917d8:	eaffffc9 	b	591704 <_ZN9Character10debugStateEv+0x170>
  5917dc:	e59f3100 	ldr	r3, [pc, #256]	; 5918e4 <_ZN9Character10debugStateEv+0x350>
  5917e0:	e5941494 	ldr	r1, [r4, #1172]
  5917e4:	e59f0110 	ldr	r0, [pc, #272]	; 5918fc <_ZN9Character10debugStateEv+0x368>
  5917e8:	e7953003 	ldr	r3, [r5, r3]
  5917ec:	e08f0000 	add	r0, pc, r0
  5917f0:	e7932101 	ldr	r2, [r3, r1, lsl #2]
  5917f4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5917f8:	ea0dcdc2 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5917fc:	e3530000 	cmp	r3, #0	; 0x0
  591800:	1affffa2 	bne	591690 <_ZN9Character10debugStateEv+0xfc>
  591804:	e59f10f4 	ldr	r1, [pc, #244]	; 591900 <_ZN9Character10debugStateEv+0x36c>
  591808:	e08f1001 	add	r1, pc, r1
  59180c:	eaffffa1 	b	591698 <_ZN9Character10debugStateEv+0x104>
  591810:	e3530000 	cmp	r3, #0	; 0x0
  591814:	1affff90 	bne	59165c <_ZN9Character10debugStateEv+0xc8>
  591818:	e3a06502 	mov	r6, #8388608	; 0x800000
  59181c:	e3a07000 	mov	r7, #0	; 0x0
  591820:	e0002006 	and	r2, r0, r6
  591824:	e0013007 	and	r3, r1, r7
  591828:	e3520502 	cmp	r2, #8388608	; 0x800000
  59182c:	1affff8a 	bne	59165c <_ZN9Character10debugStateEv+0xc8>
  591830:	e3530000 	cmp	r3, #0	; 0x0
  591834:	1affff88 	bne	59165c <_ZN9Character10debugStateEv+0xc8>
  591838:	e59f10c4 	ldr	r1, [pc, #196]	; 591904 <_ZN9Character10debugStateEv+0x370>
  59183c:	e08f1001 	add	r1, pc, r1
  591840:	eaffff87 	b	591664 <_ZN9Character10debugStateEv+0xd0>
  591844:	e59f10bc 	ldr	r1, [pc, #188]	; 591908 <_ZN9Character10debugStateEv+0x374>
  591848:	e08f1001 	add	r1, pc, r1
  59184c:	eaffff9c 	b	5916c4 <_ZN9Character10debugStateEv+0x130>
  591850:	e59f10b4 	ldr	r1, [pc, #180]	; 59190c <_ZN9Character10debugStateEv+0x378>
  591854:	e08f1001 	add	r1, pc, r1
  591858:	eaffffa1 	b	5916e4 <_ZN9Character10debugStateEv+0x150>
  59185c:	e59f10ac 	ldr	r1, [pc, #172]	; 591910 <_ZN9Character10debugStateEv+0x37c>
  591860:	e3a00001 	mov	r0, #1	; 0x1
  591864:	e3a02036 	mov	r2, #54	; 0x36
  591868:	e1a03000 	mov	r3, r0
  59186c:	e08f1001 	add	r1, pc, r1
  591870:	ebf7ea8d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  591874:	e1a07000 	mov	r7, r0
  591878:	ebfbe12a 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  59187c:	e1a00007 	mov	r0, r7
  591880:	e5867000 	str	r7, [r6]
  591884:	ebfbe12a 	bl	489d34 <_ZN15FactionsManager4initEv>
  591888:	e5960000 	ldr	r0, [r6]
  59188c:	eaffff56 	b	5915ec <_ZN9Character10debugStateEv+0x58>
  591890:	008f3ef4 	.word	0x008f3ef4
  591894:	007bdf00 	.word	0x007bdf00
  591898:	00002ee4 	.word	0x00002ee4
  59189c:	007bdee8 	.word	0x007bdee8
  5918a0:	007ff584 	.word	0x007ff584
  5918a4:	007bdeb8 	.word	0x007bdeb8
  5918a8:	007ff550 	.word	0x007ff550
  5918ac:	007bdea4 	.word	0x007bdea4
  5918b0:	007ff51c 	.word	0x007ff51c
  5918b4:	007bde84 	.word	0x007bde84
  5918b8:	007ff4e4 	.word	0x007ff4e4
  5918bc:	007bde70 	.word	0x007bde70
  5918c0:	007ff4c4 	.word	0x007ff4c4
  5918c4:	007bde64 	.word	0x007bde64
  5918c8:	007ff4b0 	.word	0x007ff4b0
  5918cc:	007bde5c 	.word	0x007bde5c
  5918d0:	007ff490 	.word	0x007ff490
  5918d4:	007bde54 	.word	0x007bde54
  5918d8:	007bde54 	.word	0x007bde54
  5918dc:	007bde5c 	.word	0x007bde5c
  5918e0:	007bde68 	.word	0x007bde68
  5918e4:	00002454 	.word	0x00002454
  5918e8:	007bde68 	.word	0x007bde68
  5918ec:	007bde68 	.word	0x007bde68
  5918f0:	007ff3e8 	.word	0x007ff3e8
  5918f4:	007ff3dc 	.word	0x007ff3dc
  5918f8:	007ff3d0 	.word	0x007ff3d0
  5918fc:	007bddf8 	.word	0x007bddf8
  591900:	007ff39c 	.word	0x007ff39c
  591904:	007ff368 	.word	0x007ff368
  591908:	007ff368 	.word	0x007ff368
  59190c:	007ff35c 	.word	0x007ff35c
  591910:	0079869c 	.word	0x0079869c
