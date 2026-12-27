/* _ZN20SniperControlHandler10deactivateEv
 * SniperControlHandler::deactivate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34831
 * Address: 0x004425a0  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34831
 * Status: analysis listing
 */

004425a0 <_ZN20SniperControlHandler10deactivateEv>:
  4425a0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4425a4:	e59f4184 	ldr	r4, [pc, #388]	; 442730 <_ZN20SniperControlHandler10deactivateEv+0x190>
  4425a8:	e59f3184 	ldr	r3, [pc, #388]	; 442734 <_ZN20SniperControlHandler10deactivateEv+0x194>
  4425ac:	e24dd040 	sub	sp, sp, #64	; 0x40
  4425b0:	e08f4004 	add	r4, pc, r4
  4425b4:	e1a07000 	mov	r7, r0
  4425b8:	e7946003 	ldr	r6, [r4, r3]
  4425bc:	e5965000 	ldr	r5, [r6]
  4425c0:	e3550000 	cmp	r5, #0	; 0x0
  4425c4:	0a00004b 	beq	4426f8 <_ZN20SniperControlHandler10deactivateEv+0x158>
  4425c8:	eb040042 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  4425cc:	e2506000 	subs	r6, r0, #0	; 0x0
  4425d0:	1a000039 	bne	4426bc <_ZN20SniperControlHandler10deactivateEv+0x11c>
  4425d4:	eef77a00 	fconsts	s15, #112
  4425d8:	e59f2158 	ldr	r2, [pc, #344]	; 442738 <_ZN20SniperControlHandler10deactivateEv+0x198>
  4425dc:	e28d8018 	add	r8, sp, #24	; 0x18
  4425e0:	e3a0c001 	mov	ip, #1	; 0x1
  4425e4:	e08f2002 	add	r2, pc, r2
  4425e8:	e5c5c13c 	strb	ip, [r5, #316]
  4425ec:	e1a00008 	mov	r0, r8
  4425f0:	e1a01005 	mov	r1, r5
  4425f4:	e1a03006 	mov	r3, r6
  4425f8:	ed9f7a4b 	flds	s14, [pc, #300]
  4425fc:	e58dc00c 	str	ip, [sp, #12]
  442600:	ed8d7a02 	fsts	s14, [sp, #8]
  442604:	e58d6000 	str	r6, [sp]
  442608:	e58d6014 	str	r6, [sp, #20]
  44260c:	edcd7a04 	fsts	s15, [sp, #16]
  442610:	edcd7a01 	fsts	s15, [sp, #4]
  442614:	eb03fa88 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  442618:	e5c5613c 	strb	r6, [r5, #316]
  44261c:	e1a00008 	mov	r0, r8
  442620:	eb135874 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  442624:	e59f3110 	ldr	r3, [pc, #272]	; 44273c <_ZN20SniperControlHandler10deactivateEv+0x19c>
  442628:	e7946003 	ldr	r6, [r4, r3]
  44262c:	e5963000 	ldr	r3, [r6]
  442630:	e3130001 	tst	r3, #1	; 0x1
  442634:	0a00000f 	beq	442678 <_ZN20SniperControlHandler10deactivateEv+0xd8>
  442638:	e59f5100 	ldr	r5, [pc, #256]	; 442740 <_ZN20SniperControlHandler10deactivateEv+0x1a0>
  44263c:	e7944005 	ldr	r4, [r4, r5]
  442640:	e1a02007 	mov	r2, r7
  442644:	e3a01007 	mov	r1, #7	; 0x7
  442648:	e1a00004 	mov	r0, r4
  44264c:	eb061a02 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  442650:	e1a02007 	mov	r2, r7
  442654:	e1a00004 	mov	r0, r4
  442658:	e3a01008 	mov	r1, #8	; 0x8
  44265c:	eb0619fe 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  442660:	e1a00004 	mov	r0, r4
  442664:	e1a02007 	mov	r2, r7
  442668:	e3a0100d 	mov	r1, #13	; 0xd
  44266c:	eb0619fa 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  442670:	e28dd040 	add	sp, sp, #64	; 0x40
  442674:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  442678:	e1a00006 	mov	r0, r6
  44267c:	ebfcba0d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  442680:	e3500000 	cmp	r0, #0	; 0x0
  442684:	0affffeb 	beq	442638 <_ZN20SniperControlHandler10deactivateEv+0x98>
  442688:	e59f50b0 	ldr	r5, [pc, #176]	; 442740 <_ZN20SniperControlHandler10deactivateEv+0x1a0>
  44268c:	e7948005 	ldr	r8, [r4, r5]
  442690:	e1a00008 	mov	r0, r8
  442694:	eb0616b6 	bl	5c8174 <_ZN12EventManagerC1Ev>
  442698:	e1a00006 	mov	r0, r6
  44269c:	ebfcbab3 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4426a0:	e59f309c 	ldr	r3, [pc, #156]	; 442744 <_ZN20SniperControlHandler10deactivateEv+0x1a4>
  4426a4:	e1a00008 	mov	r0, r8
  4426a8:	e7941003 	ldr	r1, [r4, r3]
  4426ac:	e59f3094 	ldr	r3, [pc, #148]	; 442748 <_ZN20SniperControlHandler10deactivateEv+0x1a8>
  4426b0:	e7942003 	ldr	r2, [r4, r3]
  4426b4:	ebfcb8d9 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4426b8:	eaffffdf 	b	44263c <_ZN20SniperControlHandler10deactivateEv+0x9c>
  4426bc:	e59f2088 	ldr	r2, [pc, #136]	; 44274c <_ZN20SniperControlHandler10deactivateEv+0x1ac>
  4426c0:	e28d8040 	add	r8, sp, #64	; 0x40
  4426c4:	e3a03000 	mov	r3, #0	; 0x0
  4426c8:	e3e00000 	mvn	r0, #0	; 0x0
  4426cc:	e3e01000 	mvn	r1, #0	; 0x0
  4426d0:	e58d3038 	str	r3, [sp, #56]
  4426d4:	e7942002 	ldr	r2, [r4, r2]
  4426d8:	e58d3028 	str	r3, [sp, #40]
  4426dc:	e2822008 	add	r2, r2, #8	; 0x8
  4426e0:	e1cd02f0 	strd	r0, [sp, #32]
  4426e4:	e5282028 	str	r2, [r8, #-40]!
  4426e8:	e58d302c 	str	r3, [sp, #44]
  4426ec:	e58d3030 	str	r3, [sp, #48]
  4426f0:	e58d3034 	str	r3, [sp, #52]
  4426f4:	eaffffc8 	b	44261c <_ZN20SniperControlHandler10deactivateEv+0x7c>
  4426f8:	eb1337f6 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4426fc:	e59f104c 	ldr	r1, [pc, #76]	; 442750 <_ZN20SniperControlHandler10deactivateEv+0x1b0>
  442700:	e30021df 	movw	r2, #479	; 0x1df
  442704:	e3a03001 	mov	r3, #1	; 0x1
  442708:	e08f1001 	add	r1, pc, r1
  44270c:	e1a08000 	mov	r8, r0
  442710:	e3a00f56 	mov	r0, #344	; 0x158
  442714:	ebfd26e4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  442718:	e1a01008 	mov	r1, r8
  44271c:	e1a05000 	mov	r5, r0
  442720:	eb03f7ba 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  442724:	e5865000 	str	r5, [r6]
  442728:	eaffffa6 	b	4425c8 <_ZN20SniperControlHandler10deactivateEv+0x28>
  44272c:	00000000 	.word	0x00000000
  442730:	00a42ef4 	.word	0x00a42ef4
  442734:	00001ad4 	.word	0x00001ad4
  442738:	008f4208 	.word	0x008f4208
  44273c:	000045cc 	.word	0x000045cc
  442740:	000007b0 	.word	0x000007b0
  442744:	000039e0 	.word	0x000039e0
  442748:	00001838 	.word	0x00001838
  44274c:	00002e28 	.word	0x00002e28
  442750:	008e7830 	.word	0x008e7830
