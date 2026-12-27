/* _ZN21JetpackControlHandler8activateEv
 * JetpackControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4402
 * Address: 0x004407ac  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4402
 * Status: analysis listing
 */

004407ac <_ZN21JetpackControlHandler8activateEv>:
  4407ac:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4407b0:	e59f4140 	ldr	r4, [pc, #320]	; 4408f8 <_ZN21JetpackControlHandler8activateEv+0x14c>
  4407b4:	e59f3140 	ldr	r3, [pc, #320]	; 4408fc <_ZN21JetpackControlHandler8activateEv+0x150>
  4407b8:	e1a05000 	mov	r5, r0
  4407bc:	e08f4004 	add	r4, pc, r4
  4407c0:	e7947003 	ldr	r7, [r4, r3]
  4407c4:	e5973000 	ldr	r3, [r7]
  4407c8:	e3130001 	tst	r3, #1	; 0x1
  4407cc:	0a000038 	beq	4408b4 <_ZN21JetpackControlHandler8activateEv+0x108>
  4407d0:	e59f6128 	ldr	r6, [pc, #296]	; 440900 <_ZN21JetpackControlHandler8activateEv+0x154>
  4407d4:	e59f3128 	ldr	r3, [pc, #296]	; 440904 <_ZN21JetpackControlHandler8activateEv+0x158>
  4407d8:	e7948003 	ldr	r8, [r4, r3]
  4407dc:	e5983000 	ldr	r3, [r8]
  4407e0:	e3130001 	tst	r3, #1	; 0x1
  4407e4:	0a000021 	beq	440870 <_ZN21JetpackControlHandler8activateEv+0xc4>
  4407e8:	e59f7118 	ldr	r7, [pc, #280]	; 440908 <_ZN21JetpackControlHandler8activateEv+0x15c>
  4407ec:	e7940007 	ldr	r0, [r4, r7]
  4407f0:	ebff86bf 	bl	4222f4 <_ZN11CHudManager10jetpackingEv>
  4407f4:	e7946006 	ldr	r6, [r4, r6]
  4407f8:	e1a02005 	mov	r2, r5
  4407fc:	e3a01007 	mov	r1, #7	; 0x7
  440800:	e1a00006 	mov	r0, r6
  440804:	eb062185 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  440808:	e1a02005 	mov	r2, r5
  44080c:	e1a00006 	mov	r0, r6
  440810:	e3a01008 	mov	r1, #8	; 0x8
  440814:	eb062181 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  440818:	e1a02005 	mov	r2, r5
  44081c:	e1a00006 	mov	r0, r6
  440820:	e3a0100d 	mov	r1, #13	; 0xd
  440824:	eb06217d 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  440828:	e1a02005 	mov	r2, r5
  44082c:	e1a00006 	mov	r0, r6
  440830:	e3a01006 	mov	r1, #6	; 0x6
  440834:	eb062179 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  440838:	e59f20cc 	ldr	r2, [pc, #204]	; 44090c <_ZN21JetpackControlHandler8activateEv+0x160>
  44083c:	e30038b8 	movw	r3, #2232	; 0x8b8
  440840:	e3a05000 	mov	r5, #0	; 0x0
  440844:	e7942002 	ldr	r2, [r4, r2]
  440848:	e3a04b02 	mov	r4, #2048	; 0x800
  44084c:	e5922000 	ldr	r2, [r2]
  440850:	e18260d3 	ldrd	r6, [r2, r3]
  440854:	e1871005 	orr	r1, r7, r5
  440858:	e1860004 	orr	r0, r6, r4
  44085c:	e18200f3 	strd	r0, [r2, r3]
  440860:	eb03a19c 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  440864:	e3a01005 	mov	r1, #5	; 0x5
  440868:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  44086c:	ea03a2e9 	b	529418 <_ZN12DebugConsole15activateProfileEi>
  440870:	e1a00008 	mov	r0, r8
  440874:	ebfcc18f 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  440878:	e3500000 	cmp	r0, #0	; 0x0
  44087c:	0affffd9 	beq	4407e8 <_ZN21JetpackControlHandler8activateEv+0x3c>
  440880:	e59f7080 	ldr	r7, [pc, #128]	; 440908 <_ZN21JetpackControlHandler8activateEv+0x15c>
  440884:	e794a007 	ldr	sl, [r4, r7]
  440888:	e1a0000a 	mov	r0, sl
  44088c:	ebff7e99 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  440890:	e1a00008 	mov	r0, r8
  440894:	ebfcc235 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  440898:	e59f3070 	ldr	r3, [pc, #112]	; 440910 <_ZN21JetpackControlHandler8activateEv+0x164>
  44089c:	e1a0000a 	mov	r0, sl
  4408a0:	e7941003 	ldr	r1, [r4, r3]
  4408a4:	e59f3068 	ldr	r3, [pc, #104]	; 440914 <_ZN21JetpackControlHandler8activateEv+0x168>
  4408a8:	e7942003 	ldr	r2, [r4, r3]
  4408ac:	ebfcc05b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4408b0:	eaffffcd 	b	4407ec <_ZN21JetpackControlHandler8activateEv+0x40>
  4408b4:	e1a00007 	mov	r0, r7
  4408b8:	ebfcc17e 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4408bc:	e3500000 	cmp	r0, #0	; 0x0
  4408c0:	0affffc2 	beq	4407d0 <_ZN21JetpackControlHandler8activateEv+0x24>
  4408c4:	e59f6034 	ldr	r6, [pc, #52]	; 440900 <_ZN21JetpackControlHandler8activateEv+0x154>
  4408c8:	e7948006 	ldr	r8, [r4, r6]
  4408cc:	e1a00008 	mov	r0, r8
  4408d0:	eb061e27 	bl	5c8174 <_ZN12EventManagerC1Ev>
  4408d4:	e1a00007 	mov	r0, r7
  4408d8:	ebfcc224 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4408dc:	e59f3034 	ldr	r3, [pc, #52]	; 440918 <_ZN21JetpackControlHandler8activateEv+0x16c>
  4408e0:	e1a00008 	mov	r0, r8
  4408e4:	e7941003 	ldr	r1, [r4, r3]
  4408e8:	e59f3024 	ldr	r3, [pc, #36]	; 440914 <_ZN21JetpackControlHandler8activateEv+0x168>
  4408ec:	e7942003 	ldr	r2, [r4, r3]
  4408f0:	ebfcc04a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4408f4:	eaffffb6 	b	4407d4 <_ZN21JetpackControlHandler8activateEv+0x28>
  4408f8:	00a44ce8 	.word	0x00a44ce8
  4408fc:	000045cc 	.word	0x000045cc
  440900:	000007b0 	.word	0x000007b0
  440904:	00002200 	.word	0x00002200
  440908:	00002558 	.word	0x00002558
  44090c:	00003748 	.word	0x00003748
  440910:	00002714 	.word	0x00002714
  440914:	00001838 	.word	0x00001838
  440918:	000039e0 	.word	0x000039e0
