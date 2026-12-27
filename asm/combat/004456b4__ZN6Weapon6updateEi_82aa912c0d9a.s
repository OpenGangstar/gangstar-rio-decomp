/* _ZN6Weapon6updateEi
 * Weapon::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25153
 * Address: 0x004456b4  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25153
 * Status: analysis listing
 */

004456b4 <_ZN6Weapon6updateEi>:
  4456b4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4456b8:	e1a04000 	mov	r4, r0
  4456bc:	e24dd014 	sub	sp, sp, #20	; 0x14
  4456c0:	e1a05001 	mov	r5, r1
  4456c4:	ebfe19d1 	bl	3cbe10 <_ZN11LevelObject6UpdateEi>
  4456c8:	e5d430bc 	ldrb	r3, [r4, #188]
  4456cc:	e3530000 	cmp	r3, #0	; 0x0
  4456d0:	0a00001e 	beq	445750 <_ZN6Weapon6updateEi+0x9c>
  4456d4:	ed947a2a 	flds	s14, [r4, #168]
  4456d8:	edd47a2d 	flds	s15, [r4, #180]
  4456dc:	ee777a27 	fadds	s15, s14, s15
  4456e0:	eeb77a00 	fconsts	s14, #112
  4456e4:	edc47a2a 	fsts	s15, [r4, #168]
  4456e8:	eef47ac7 	fcmpes	s15, s14
  4456ec:	eef1fa10 	fmstat
  4456f0:	ad847a2a 	fstsge	s14, [r4, #168]
  4456f4:	e5943024 	ldr	r3, [r4, #36]
  4456f8:	e3a02000 	mov	r2, #0	; 0x0
  4456fc:	e5c420bc 	strb	r2, [r4, #188]
  445700:	e1530002 	cmp	r3, r2
  445704:	0a00000c 	beq	44573c <_ZN6Weapon6updateEi+0x88>
  445708:	e59f30c0 	ldr	r3, [pc, #192]	; 4457d0 <_ZN6Weapon6updateEi+0x11c>
  44570c:	e79f5003 	ldr	r5, [pc, r3]
  445710:	e5957000 	ldr	r7, [r5]
  445714:	e1570002 	cmp	r7, r2
  445718:	0a00001e 	beq	445798 <_ZN6Weapon6updateEi+0xe4>
  44571c:	e28d5004 	add	r5, sp, #4	; 0x4
  445720:	e1a01004 	mov	r1, r4
  445724:	e1a00005 	mov	r0, r5
  445728:	ebfe1fc7 	bl	3cd64c <_ZNK11LevelObject11GetPositionEv>
  44572c:	e1a00007 	mov	r0, r7
  445730:	e1a02005 	mov	r2, r5
  445734:	e2841e12 	add	r1, r4, #288	; 0x120
  445738:	eb03f430 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  44573c:	e5943050 	ldr	r3, [r4, #80]
  445740:	e3530050 	cmp	r3, #80	; 0x50
  445744:	0a00000c 	beq	44577c <_ZN6Weapon6updateEi+0xc8>
  445748:	e28dd014 	add	sp, sp, #20	; 0x14
  44574c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  445750:	ee075a90 	fmsr	s15, r5
  445754:	eef86ae7 	fsitos	s13, s15
  445758:	ed947a2e 	flds	s14, [r4, #184]
  44575c:	edd47a2a 	flds	s15, [r4, #168]
  445760:	ee467ac7 	fnmacs	s15, s13, s14
  445764:	eef57ac0 	fcmpezs	s15
  445768:	edc47a2a 	fsts	s15, [r4, #168]
  44576c:	eef1fa10 	fmstat
  445770:	4ddf7a15 	fldsmi	s15, [pc, #84]
  445774:	4dc47a2a 	fstsmi	s15, [r4, #168]
  445778:	eaffffdd 	b	4456f4 <_ZN6Weapon6updateEi+0x40>
  44577c:	e1a00004 	mov	r0, r4
  445780:	eb0003d9 	bl	4466ec <_ZN6Weapon12isVxnPlayingEv>
  445784:	e3500000 	cmp	r0, #0	; 0x0
  445788:	1affffee 	bne	445748 <_ZN6Weapon6updateEi+0x94>
  44578c:	e1a00004 	mov	r0, r4
  445790:	eb0003a1 	bl	44661c <_ZN6Weapon12playVxnSoundEv>
  445794:	eaffffeb 	b	445748 <_ZN6Weapon6updateEi+0x94>
  445798:	eb132bce 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  44579c:	e59f1030 	ldr	r1, [pc, #48]	; 4457d4 <_ZN6Weapon6updateEi+0x120>
  4457a0:	e30021df 	movw	r2, #479	; 0x1df
  4457a4:	e3a03001 	mov	r3, #1	; 0x1
  4457a8:	e08f1001 	add	r1, pc, r1
  4457ac:	e1a06000 	mov	r6, r0
  4457b0:	e3a00f56 	mov	r0, #344	; 0x158
  4457b4:	ebfd1abc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4457b8:	e1a01006 	mov	r1, r6
  4457bc:	e1a07000 	mov	r7, r0
  4457c0:	eb03eb92 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4457c4:	e5857000 	str	r7, [r5]
  4457c8:	eaffffd3 	b	44571c <_ZN6Weapon6updateEi+0x68>
  4457cc:	00000000 	.word	0x00000000
  4457d0:	00a4186c 	.word	0x00a4186c
  4457d4:	008e4790 	.word	0x008e4790
