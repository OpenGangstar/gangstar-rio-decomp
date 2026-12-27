/* _ZN7Jetpack24UpdateSoundsAndParticlesEf
 * Jetpack::UpdateSoundsAndParticles(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6369
 * Address: 0x004ed660  Size: 0x540
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 6369
 * Status: analysis listing
 */

004ed660 <_ZN7Jetpack24UpdateSoundsAndParticlesEf>:
  4ed660:	e59f34e4 	ldr	r3, [pc, #1252]	; 4edb4c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x4ec>
  4ed664:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ed668:	e79f6003 	ldr	r6, [pc, r3]
  4ed66c:	e24dd074 	sub	sp, sp, #116	; 0x74
  4ed670:	e1a04000 	mov	r4, r0
  4ed674:	e5965000 	ldr	r5, [r6]
  4ed678:	e3550000 	cmp	r5, #0	; 0x0
  4ed67c:	0a0000ec 	beq	4eda34 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x3d4>
  4ed680:	e28d6064 	add	r6, sp, #100	; 0x64
  4ed684:	e5943000 	ldr	r3, [r4]
  4ed688:	e1a00006 	mov	r0, r6
  4ed68c:	e1a01004 	mov	r1, r4
  4ed690:	e1a0e00f 	mov	lr, pc
  4ed694:	e593f06c 	ldr	pc, [r3, #108]
  4ed698:	e59437d0 	ldr	r3, [r4, #2000]
  4ed69c:	e3530000 	cmp	r3, #0	; 0x0
  4ed6a0:	da00006d 	ble	4ed85c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1fc>
  4ed6a4:	e59437dc 	ldr	r3, [r4, #2012]
  4ed6a8:	e5933000 	ldr	r3, [r3]
  4ed6ac:	e3530000 	cmp	r3, #0	; 0x0
  4ed6b0:	0a000069 	beq	4ed85c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1fc>
  4ed6b4:	e5d434f4 	ldrb	r3, [r4, #1268]
  4ed6b8:	e3530000 	cmp	r3, #0	; 0x0
  4ed6bc:	1a000021 	bne	4ed748 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xe8>
  4ed6c0:	e5d4356d 	ldrb	r3, [r4, #1389]
  4ed6c4:	e3530000 	cmp	r3, #0	; 0x0
  4ed6c8:	1a00001e 	bne	4ed748 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xe8>
  4ed6cc:	e59435dc 	ldr	r3, [r4, #1500]
  4ed6d0:	e3530000 	cmp	r3, #0	; 0x0
  4ed6d4:	da00001b 	ble	4ed748 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xe8>
  4ed6d8:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ed6dc:	e2833008 	add	r3, r3, #8	; 0x8
  4ed6e0:	ed937a00 	flds	s14, [r3]
  4ed6e4:	eeb57a40 	fcmpzs	s14
  4ed6e8:	eef1fa10 	fmstat
  4ed6ec:	0a000082 	beq	4ed8fc <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x29c>
  4ed6f0:	e5d438e4 	ldrb	r3, [r4, #2276]
  4ed6f4:	e3530000 	cmp	r3, #0	; 0x0
  4ed6f8:	0a000097 	beq	4ed95c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x2fc>
  4ed6fc:	eeb57a40 	fcmpzs	s14
  4ed700:	eef1fa10 	fmstat
  4ed704:	0a0000dd 	beq	4eda80 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x420>
  4ed708:	e5d438e5 	ldrb	r3, [r4, #2277]
  4ed70c:	e3530000 	cmp	r3, #0	; 0x0
  4ed710:	0a0000b5 	beq	4ed9ec <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x38c>
  4ed714:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ed718:	e2833004 	add	r3, r3, #4	; 0x4
  4ed71c:	edd37a00 	flds	s15, [r3]
  4ed720:	eef57a40 	fcmpzs	s15
  4ed724:	eef1fa10 	fmstat
  4ed728:	0a0000ce 	beq	4eda68 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x408>
  4ed72c:	e59437d0 	ldr	r3, [r4, #2000]
  4ed730:	e3530000 	cmp	r3, #0	; 0x0
  4ed734:	da000048 	ble	4ed85c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1fc>
  4ed738:	e59437dc 	ldr	r3, [r4, #2012]
  4ed73c:	e5933000 	ldr	r3, [r3]
  4ed740:	e3530000 	cmp	r3, #0	; 0x0
  4ed744:	0a000044 	beq	4ed85c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1fc>
  4ed748:	e5d43793 	ldrb	r3, [r4, #1939]
  4ed74c:	e3530000 	cmp	r3, #0	; 0x0
  4ed750:	0a000041 	beq	4ed85c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1fc>
  4ed754:	e59435dc 	ldr	r3, [r4, #1500]
  4ed758:	e3530000 	cmp	r3, #0	; 0x0
  4ed75c:	da00003e 	ble	4ed85c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1fc>
  4ed760:	e5d43870 	ldrb	r3, [r4, #2160]
  4ed764:	e3530000 	cmp	r3, #0	; 0x0
  4ed768:	1a0000ab 	bne	4eda1c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x3bc>
  4ed76c:	e59f23dc 	ldr	r2, [pc, #988]	; 4edb50 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x4f0>
  4ed770:	e28d8010 	add	r8, sp, #16	; 0x10
  4ed774:	e2847d21 	add	r7, r4, #2112	; 0x840
  4ed778:	e1a03006 	mov	r3, r6
  4ed77c:	e08f2002 	add	r2, pc, r2
  4ed780:	e2877008 	add	r7, r7, #8	; 0x8
  4ed784:	e1a00008 	mov	r0, r8
  4ed788:	e1a01005 	mov	r1, r5
  4ed78c:	e3a0c001 	mov	ip, #1	; 0x1
  4ed790:	eddf7aea 	flds	s15, [pc, #936]
  4ed794:	e58dc004 	str	ip, [sp, #4]
  4ed798:	edcd7a02 	fsts	s15, [sp, #8]
  4ed79c:	e58dc000 	str	ip, [sp]
  4ed7a0:	eb00beb0 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4ed7a4:	e1a01008 	mov	r1, r8
  4ed7a8:	e1a00007 	mov	r0, r7
  4ed7ac:	eb10ac74 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4ed7b0:	e1a00008 	mov	r0, r8
  4ed7b4:	eb10ac0f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4ed7b8:	e1a00005 	mov	r0, r5
  4ed7bc:	e1a01007 	mov	r1, r7
  4ed7c0:	eb015306 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4ed7c4:	e5c40870 	strb	r0, [r4, #2160]
  4ed7c8:	e5947824 	ldr	r7, [r4, #2084]
  4ed7cc:	ea000000 	b	4ed7d4 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x174>
  4ed7d0:	eb01540a 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4ed7d4:	e594c828 	ldr	ip, [r4, #2088]
  4ed7d8:	e1a03007 	mov	r3, r7
  4ed7dc:	e1a01007 	mov	r1, r7
  4ed7e0:	e1a00005 	mov	r0, r5
  4ed7e4:	e15c0003 	cmp	ip, r3
  4ed7e8:	e1a02006 	mov	r2, r6
  4ed7ec:	e2877028 	add	r7, r7, #40	; 0x28
  4ed7f0:	1afffff6 	bne	4ed7d0 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x170>
  4ed7f4:	e5d42840 	ldrb	r2, [r4, #2112]
  4ed7f8:	e3520000 	cmp	r2, #0	; 0x0
  4ed7fc:	0a000014 	beq	4ed854 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1f4>
  4ed800:	e5946824 	ldr	r6, [r4, #2084]
  4ed804:	e5947830 	ldr	r7, [r4, #2096]
  4ed808:	ea00000a 	b	4ed838 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1d8>
  4ed80c:	e5943834 	ldr	r3, [r4, #2100]
  4ed810:	e1570003 	cmp	r7, r3
  4ed814:	0a00000c 	beq	4ed84c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1ec>
  4ed818:	e2843e83 	add	r3, r4, #2096	; 0x830
  4ed81c:	ecb77a01 	fldmias	r7!, {s14}
  4ed820:	e283300c 	add	r3, r3, #12	; 0xc
  4ed824:	edd37a00 	flds	s15, [r3]
  4ed828:	ee676a27 	fmuls	s13, s14, s15
  4ed82c:	ee162a90 	fmrs	r2, s13
  4ed830:	eb0152f9 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4ed834:	e5943828 	ldr	r3, [r4, #2088]
  4ed838:	e1530006 	cmp	r3, r6
  4ed83c:	e1a01006 	mov	r1, r6
  4ed840:	e1a00005 	mov	r0, r5
  4ed844:	e2866028 	add	r6, r6, #40	; 0x28
  4ed848:	1affffef 	bne	4ed80c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x1ac>
  4ed84c:	e3a03000 	mov	r3, #0	; 0x0
  4ed850:	e5c43840 	strb	r3, [r4, #2112]
  4ed854:	e28dd074 	add	sp, sp, #116	; 0x74
  4ed858:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ed85c:	e5d43870 	ldrb	r3, [r4, #2160]
  4ed860:	e3530000 	cmp	r3, #0	; 0x0
  4ed864:	0affffd7 	beq	4ed7c8 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x168>
  4ed868:	e2847d21 	add	r7, r4, #2112	; 0x840
  4ed86c:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4ed870:	e2877008 	add	r7, r7, #8	; 0x8
  4ed874:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  4ed878:	e1a00005 	mov	r0, r5
  4ed87c:	e1a01007 	mov	r1, r7
  4ed880:	eb014f0f 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4ed884:	e1a01007 	mov	r1, r7
  4ed888:	e1a00005 	mov	r0, r5
  4ed88c:	eb014e6f 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4ed890:	e59435dc 	ldr	r3, [r4, #1500]
  4ed894:	ee073a90 	fmsr	s15, r3
  4ed898:	eef87ae7 	fsitos	s15, s15
  4ed89c:	e3a01000 	mov	r1, #0	; 0x0
  4ed8a0:	e5c41870 	strb	r1, [r4, #2160]
  4ed8a4:	eef57ac0 	fcmpezs	s15
  4ed8a8:	eef1fa10 	fmstat
  4ed8ac:	8affffc5 	bhi	4ed7c8 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x168>
  4ed8b0:	e5943000 	ldr	r3, [r4]
  4ed8b4:	e1a00004 	mov	r0, r4
  4ed8b8:	e1a0e00f 	mov	lr, pc
  4ed8bc:	e593f180 	ldr	pc, [r3, #384]
  4ed8c0:	e59437d0 	ldr	r3, [r4, #2000]
  4ed8c4:	e3530000 	cmp	r3, #0	; 0x0
  4ed8c8:	daffffbe 	ble	4ed7c8 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x168>
  4ed8cc:	e59437dc 	ldr	r3, [r4, #2012]
  4ed8d0:	e5933000 	ldr	r3, [r3]
  4ed8d4:	e3530000 	cmp	r3, #0	; 0x0
  4ed8d8:	0affffba 	beq	4ed7c8 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x168>
  4ed8dc:	e30028b8 	movw	r2, #2232	; 0x8b8
  4ed8e0:	e3e08502 	mvn	r8, #8388608	; 0x800000
  4ed8e4:	e3e09000 	mvn	r9, #0	; 0x0
  4ed8e8:	e183a0d2 	ldrd	sl, [r3, r2]
  4ed8ec:	e00a0008 	and	r0, sl, r8
  4ed8f0:	e00b1009 	and	r1, fp, r9
  4ed8f4:	e18300f2 	strd	r0, [r3, r2]
  4ed8f8:	eaffffb2 	b	4ed7c8 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x168>
  4ed8fc:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ed900:	ed9f6a8f 	flds	s12, [pc, #572]
  4ed904:	e2833004 	add	r3, r3, #4	; 0x4
  4ed908:	eddf7a8e 	flds	s15, [pc, #568]
  4ed90c:	edd35a00 	flds	s11, [r3]
  4ed910:	ee457a86 	fmacs	s15, s11, s12
  4ed914:	e59f2238 	ldr	r2, [pc, #568]	; 4edb54 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x4f4>
  4ed918:	e5943830 	ldr	r3, [r4, #2096]
  4ed91c:	edd36a01 	flds	s13, [r3, #4]
  4ed920:	e79f2002 	ldr	r2, [pc, r2]
  4ed924:	ed926a00 	flds	s12, [r2]
  4ed928:	ee677a86 	fmuls	s15, s15, s12
  4ed92c:	eef47a66 	fcmps	s15, s13
  4ed930:	eef1fa10 	fmstat
  4ed934:	0affff6d 	beq	4ed6f0 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x90>
  4ed938:	e3a02001 	mov	r2, #1	; 0x1
  4ed93c:	e5c42840 	strb	r2, [r4, #2112]
  4ed940:	edc37a01 	fsts	s15, [r3, #4]
  4ed944:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ed948:	e2833008 	add	r3, r3, #8	; 0x8
  4ed94c:	ed937a00 	flds	s14, [r3]
  4ed950:	e5d438e4 	ldrb	r3, [r4, #2276]
  4ed954:	e3530000 	cmp	r3, #0	; 0x0
  4ed958:	1affff67 	bne	4ed6fc <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x9c>
  4ed95c:	eeb57ac0 	fcmpezs	s14
  4ed960:	eef1fa10 	fmstat
  4ed964:	daffff67 	ble	4ed708 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xa8>
  4ed968:	e3a03096 	mov	r3, #150	; 0x96
  4ed96c:	e5843874 	str	r3, [r4, #2164]
  4ed970:	e3a03e32 	mov	r3, #800	; 0x320
  4ed974:	e5843878 	str	r3, [r4, #2168]
  4ed978:	e59f31d8 	ldr	r3, [pc, #472]	; 4edb58 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x4f8>
  4ed97c:	e1a00005 	mov	r0, r5
  4ed980:	e79f3003 	ldr	r3, [pc, r3]
  4ed984:	edd37a00 	flds	s15, [r3]
  4ed988:	e5943830 	ldr	r3, [r4, #2096]
  4ed98c:	ed937a01 	flds	s14, [r3, #4]
  4ed990:	eef47a47 	fcmps	s15, s14
  4ed994:	eef1fa10 	fmstat
  4ed998:	13a02001 	movne	r2, #1	; 0x1
  4ed99c:	15c42840 	strbne	r2, [r4, #2112]
  4ed9a0:	1dc37a01 	fstsne	s15, [r3, #4]
  4ed9a4:	e59f21b0 	ldr	r2, [pc, #432]	; 4edb5c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x4fc>
  4ed9a8:	e5941824 	ldr	r1, [r4, #2084]
  4ed9ac:	e08f2002 	add	r2, pc, r2
  4ed9b0:	eb015092 	bl	541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>
  4ed9b4:	e5941824 	ldr	r1, [r4, #2084]
  4ed9b8:	e1a00005 	mov	r0, r5
  4ed9bc:	e2811078 	add	r1, r1, #120	; 0x78
  4ed9c0:	eb015286 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4ed9c4:	e3500000 	cmp	r0, #0	; 0x0
  4ed9c8:	1a00006d 	bne	4edb84 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x524>
  4ed9cc:	e1a00004 	mov	r0, r4
  4ed9d0:	e3a01001 	mov	r1, #1	; 0x1
  4ed9d4:	ebfffe30 	bl	4ed29c <_ZN7Jetpack12setBoostAnimEb>
  4ed9d8:	e3a03001 	mov	r3, #1	; 0x1
  4ed9dc:	e5c438e4 	strb	r3, [r4, #2276]
  4ed9e0:	e5d438e5 	ldrb	r3, [r4, #2277]
  4ed9e4:	e3530000 	cmp	r3, #0	; 0x0
  4ed9e8:	1affff49 	bne	4ed714 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xb4>
  4ed9ec:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ed9f0:	e2833004 	add	r3, r3, #4	; 0x4
  4ed9f4:	edd37a00 	flds	s15, [r3]
  4ed9f8:	eef57ac0 	fcmpezs	s15
  4ed9fc:	eef1fa10 	fmstat
  4eda00:	daffff49 	ble	4ed72c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xcc>
  4eda04:	e1a00004 	mov	r0, r4
  4eda08:	e3a01001 	mov	r1, #1	; 0x1
  4eda0c:	ebfffe77 	bl	4ed3f0 <_ZN7Jetpack11setIdleAnimEb>
  4eda10:	e3a03001 	mov	r3, #1	; 0x1
  4eda14:	e5c438e5 	strb	r3, [r4, #2277]
  4eda18:	eaffff43 	b	4ed72c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xcc>
  4eda1c:	e2841d21 	add	r1, r4, #2112	; 0x840
  4eda20:	e1a00005 	mov	r0, r5
  4eda24:	e2811008 	add	r1, r1, #8	; 0x8
  4eda28:	e1a02006 	mov	r2, r6
  4eda2c:	eb015373 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4eda30:	eaffff64 	b	4ed7c8 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x168>
  4eda34:	eb108b27 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4eda38:	e59f1120 	ldr	r1, [pc, #288]	; 4edb60 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x500>
  4eda3c:	e30021df 	movw	r2, #479	; 0x1df
  4eda40:	e3a03001 	mov	r3, #1	; 0x1
  4eda44:	e08f1001 	add	r1, pc, r1
  4eda48:	e1a07000 	mov	r7, r0
  4eda4c:	e3a00f56 	mov	r0, #344	; 0x158
  4eda50:	ebfa7a15 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4eda54:	e1a01007 	mov	r1, r7
  4eda58:	e1a05000 	mov	r5, r0
  4eda5c:	eb014aeb 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4eda60:	e5865000 	str	r5, [r6]
  4eda64:	eaffff05 	b	4ed680 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x20>
  4eda68:	e1a00004 	mov	r0, r4
  4eda6c:	e3a01000 	mov	r1, #0	; 0x0
  4eda70:	ebfffe5e 	bl	4ed3f0 <_ZN7Jetpack11setIdleAnimEb>
  4eda74:	e3a03000 	mov	r3, #0	; 0x0
  4eda78:	e5c438e5 	strb	r3, [r4, #2277]
  4eda7c:	eaffff2a 	b	4ed72c <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xcc>
  4eda80:	e59f20dc 	ldr	r2, [pc, #220]	; 4edb64 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x504>
  4eda84:	e3e03000 	mvn	r3, #0	; 0x0
  4eda88:	e1a00005 	mov	r0, r5
  4eda8c:	e5941824 	ldr	r1, [r4, #2084]
  4eda90:	e5843874 	str	r3, [r4, #2164]
  4eda94:	e08f2002 	add	r2, pc, r2
  4eda98:	eb015058 	bl	541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>
  4eda9c:	e5941824 	ldr	r1, [r4, #2084]
  4edaa0:	e1a00005 	mov	r0, r5
  4edaa4:	e2811050 	add	r1, r1, #80	; 0x50
  4edaa8:	eb01524c 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4edaac:	e3500000 	cmp	r0, #0	; 0x0
  4edab0:	1a00002c 	bne	4edb68 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x508>
  4edab4:	e5943878 	ldr	r3, [r4, #2168]
  4edab8:	ee073a90 	fmsr	s15, r3
  4edabc:	eef87ae7 	fsitos	s15, s15
  4edac0:	eef57ac0 	fcmpezs	s15
  4edac4:	eef1fa10 	fmstat
  4edac8:	4a000005 	bmi	4edae4 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x484>
  4edacc:	e1a00004 	mov	r0, r4
  4edad0:	e3a01000 	mov	r1, #0	; 0x0
  4edad4:	ebfffdf0 	bl	4ed29c <_ZN7Jetpack12setBoostAnimEb>
  4edad8:	e3a03000 	mov	r3, #0	; 0x0
  4edadc:	e5c438e4 	strb	r3, [r4, #2276]
  4edae0:	eaffff08 	b	4ed708 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0xa8>
  4edae4:	e5941824 	ldr	r1, [r4, #2084]
  4edae8:	e28d7038 	add	r7, sp, #56	; 0x38
  4edaec:	e1a00007 	mov	r0, r7
  4edaf0:	e2811078 	add	r1, r1, #120	; 0x78
  4edaf4:	eb10ab7e 	bl	9188f4 <_ZN3vox13EmitterHandleC1ERKS0_>
  4edaf8:	eb0152f6 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  4edafc:	e2508000 	subs	r8, r0, #0	; 0x0
  4edb00:	1a00000b 	bne	4edb34 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x4d4>
  4edb04:	e3a03001 	mov	r3, #1	; 0x1
  4edb08:	e5c5313c 	strb	r3, [r5, #316]
  4edb0c:	eb108af1 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4edb10:	e1a01007 	mov	r1, r7
  4edb14:	e1a02008 	mov	r2, r8
  4edb18:	e3a03000 	mov	r3, #0	; 0x0
  4edb1c:	eb108dbb 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  4edb20:	e1a00005 	mov	r0, r5
  4edb24:	e1a01007 	mov	r1, r7
  4edb28:	e1a02006 	mov	r2, r6
  4edb2c:	eb015333 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4edb30:	e5c5813c 	strb	r8, [r5, #316]
  4edb34:	e1a00007 	mov	r0, r7
  4edb38:	eb10ab2e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4edb3c:	eaffffe2 	b	4edacc <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x46c>
  4edb40:	3e4ccccd 	.word	0x3e4ccccd
  4edb44:	3f333333 	.word	0x3f333333
  4edb48:	3e99999a 	.word	0x3e99999a
  4edb4c:	00999910 	.word	0x00999910
  4edb50:	00856128 	.word	0x00856128
  4edb54:	0099b9a8 	.word	0x0099b9a8
  4edb58:	00999ff4 	.word	0x00999ff4
  4edb5c:	00856174 	.word	0x00856174
  4edb60:	0083c4f4 	.word	0x0083c4f4
  4edb64:	0084d480 	.word	0x0084d480
  4edb68:	e5941824 	ldr	r1, [r4, #2084]
  4edb6c:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4edb70:	e1a00005 	mov	r0, r5
  4edb74:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  4edb78:	e2811050 	add	r1, r1, #80	; 0x50
  4edb7c:	eb014e50 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4edb80:	eaffffcb 	b	4edab4 <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x454>
  4edb84:	e5941824 	ldr	r1, [r4, #2084]
  4edb88:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4edb8c:	e1a00005 	mov	r0, r5
  4edb90:	e3432dcc 	movt	r2, #15820	; 0x3dcc
  4edb94:	e2811078 	add	r1, r1, #120	; 0x78
  4edb98:	eb014e49 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4edb9c:	eaffff8a 	b	4ed9cc <_ZN7Jetpack24UpdateSoundsAndParticlesEf+0x36c>
