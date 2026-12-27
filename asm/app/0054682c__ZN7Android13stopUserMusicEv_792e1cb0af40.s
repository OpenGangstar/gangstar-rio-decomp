/* _ZN7Android13stopUserMusicEv
 * Android::stopUserMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25631
 * Address: 0x0054682c  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Android
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25631
 * Status: analysis listing
 */

0054682c <_ZN7Android13stopUserMusicEv>:
  54682c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  546830:	e59f4108 	ldr	r4, [pc, #264]	; 546940 <_ZN7Android13stopUserMusicEv+0x114>
  546834:	e59f6108 	ldr	r6, [pc, #264]	; 546944 <_ZN7Android13stopUserMusicEv+0x118>
  546838:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  54683c:	e08f4004 	add	r4, pc, r4
  546840:	e59f7100 	ldr	r7, [pc, #256]	; 546948 <_ZN7Android13stopUserMusicEv+0x11c>
  546844:	e28d5004 	add	r5, sp, #4	; 0x4
  546848:	e7943006 	ldr	r3, [r4, r6]
  54684c:	e08f7007 	add	r7, pc, r7
  546850:	e1a00007 	mov	r0, r7
  546854:	e5933000 	ldr	r3, [r3]
  546858:	e58d3044 	str	r3, [sp, #68]
  54685c:	eb0ef9a9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546860:	e59f30e4 	ldr	r3, [pc, #228]	; 54694c <_ZN7Android13stopUserMusicEv+0x120>
  546864:	e1a0100d 	mov	r1, sp
  546868:	e3a02000 	mov	r2, #0	; 0x0
  54686c:	e7943003 	ldr	r3, [r4, r3]
  546870:	e5933000 	ldr	r3, [r3]
  546874:	e1a00003 	mov	r0, r3
  546878:	e5933000 	ldr	r3, [r3]
  54687c:	e1a0e00f 	mov	lr, pc
  546880:	e593f010 	ldr	pc, [r3, #16]
  546884:	e59f10c4 	ldr	r1, [pc, #196]	; 546950 <_ZN7Android13stopUserMusicEv+0x124>
  546888:	e59f20c4 	ldr	r2, [pc, #196]	; 546954 <_ZN7Android13stopUserMusicEv+0x128>
  54688c:	e1a00005 	mov	r0, r5
  546890:	e08f1001 	add	r1, pc, r1
  546894:	e08f2002 	add	r2, pc, r2
  546898:	ebf8aa5b 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  54689c:	e59d3000 	ldr	r3, [sp]
  5468a0:	e1a01005 	mov	r1, r5
  5468a4:	e1a00003 	mov	r0, r3
  5468a8:	e5933000 	ldr	r3, [r3]
  5468ac:	e1a0e00f 	mov	lr, pc
  5468b0:	e593f018 	ldr	pc, [r3, #24]
  5468b4:	e1a05000 	mov	r5, r0
  5468b8:	e1a01000 	mov	r1, r0
  5468bc:	e59f0094 	ldr	r0, [pc, #148]	; 546958 <_ZN7Android13stopUserMusicEv+0x12c>
  5468c0:	e08f0000 	add	r0, pc, r0
  5468c4:	eb0ef98f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5468c8:	e3550000 	cmp	r5, #0	; 0x0
  5468cc:	0a000013 	beq	546920 <_ZN7Android13stopUserMusicEv+0xf4>
  5468d0:	e59dc000 	ldr	ip, [sp]
  5468d4:	e1a02007 	mov	r2, r7
  5468d8:	e59f307c 	ldr	r3, [pc, #124]	; 54695c <_ZN7Android13stopUserMusicEv+0x130>
  5468dc:	e1a01005 	mov	r1, r5
  5468e0:	e1a0000c 	mov	r0, ip
  5468e4:	e08f3003 	add	r3, pc, r3
  5468e8:	e59cc000 	ldr	ip, [ip]
  5468ec:	e1a0e00f 	mov	lr, pc
  5468f0:	e59cf1c4 	ldr	pc, [ip, #452]
  5468f4:	e1a07000 	mov	r7, r0
  5468f8:	e1a01000 	mov	r1, r0
  5468fc:	e59f005c 	ldr	r0, [pc, #92]	; 546960 <_ZN7Android13stopUserMusicEv+0x134>
  546900:	e08f0000 	add	r0, pc, r0
  546904:	eb0ef97f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546908:	e3570000 	cmp	r7, #0	; 0x0
  54690c:	0a000003 	beq	546920 <_ZN7Android13stopUserMusicEv+0xf4>
  546910:	e1a01005 	mov	r1, r5
  546914:	e1a02007 	mov	r2, r7
  546918:	e59d0000 	ldr	r0, [sp]
  54691c:	ebf8abc1 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  546920:	e7943006 	ldr	r3, [r4, r6]
  546924:	e59d2044 	ldr	r2, [sp, #68]
  546928:	e5933000 	ldr	r3, [r3]
  54692c:	e1520003 	cmp	r2, r3
  546930:	1a000001 	bne	54693c <_ZN7Android13stopUserMusicEv+0x110>
  546934:	e28dd04c 	add	sp, sp, #76	; 0x4c
  546938:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  54693c:	ebf8a83a 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  546940:	0093ec68 	.word	0x0093ec68
  546944:	00004038 	.word	0x00004038
  546948:	00800408 	.word	0x00800408
  54694c:	00001cfc 	.word	0x00001cfc
  546950:	008002c4 	.word	0x008002c4
  546954:	007e3024 	.word	0x007e3024
  546958:	008003a4 	.word	0x008003a4
  54695c:	00748fc4 	.word	0x00748fc4
  546960:	00800374 	.word	0x00800374
