/* _ZN6Weapon12stopVxnSoundEv
 * Weapon::stopVxnSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25664
 * Address: 0x004466f4  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25664
 * Status: analysis listing
 */

004466f4 <_ZN6Weapon12stopVxnSoundEv>:
  4466f4:	e59f3064 	ldr	r3, [pc, #100]	; 446760 <_ZN6Weapon12stopVxnSoundEv+0x6c>
  4466f8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4466fc:	e79f5003 	ldr	r5, [pc, r3]
  446700:	e1a04000 	mov	r4, r0
  446704:	e5957000 	ldr	r7, [r5]
  446708:	e3570000 	cmp	r7, #0	; 0x0
  44670c:	0a000006 	beq	44672c <_ZN6Weapon12stopVxnSoundEv+0x38>
  446710:	e1a00007 	mov	r0, r7
  446714:	e2841e12 	add	r1, r4, #288	; 0x120
  446718:	e3a02000 	mov	r2, #0	; 0x0
  44671c:	eb03eb68 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  446720:	e3a03000 	mov	r3, #0	; 0x0
  446724:	e5c43159 	strb	r3, [r4, #345]
  446728:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  44672c:	eb1327e9 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  446730:	e59f102c 	ldr	r1, [pc, #44]	; 446764 <_ZN6Weapon12stopVxnSoundEv+0x70>
  446734:	e30021df 	movw	r2, #479	; 0x1df
  446738:	e3a03001 	mov	r3, #1	; 0x1
  44673c:	e08f1001 	add	r1, pc, r1
  446740:	e1a06000 	mov	r6, r0
  446744:	e3a00f56 	mov	r0, #344	; 0x158
  446748:	ebfd16d7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44674c:	e1a01006 	mov	r1, r6
  446750:	e1a07000 	mov	r7, r0
  446754:	eb03e7ad 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  446758:	e5857000 	str	r7, [r5]
  44675c:	eaffffeb 	b	446710 <_ZN6Weapon12stopVxnSoundEv+0x1c>
  446760:	00a4087c 	.word	0x00a4087c
  446764:	008e37fc 	.word	0x008e37fc
