/* _Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE
 * NativeSetControlSensitivity(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25264
 * Address: 0x005ad59c  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25264
 * Status: analysis listing
 */

005ad59c <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE>:
  5ad59c:	e92d4030 	push	{r4, r5, lr}
  5ad5a0:	ed2d8b02 	vstmdb	sp!, {d8}
  5ad5a4:	e5903014 	ldr	r3, [r0, #20]
  5ad5a8:	e590200c 	ldr	r2, [r0, #12]
  5ad5ac:	e24dd034 	sub	sp, sp, #52	; 0x34
  5ad5b0:	e59f4118 	ldr	r4, [pc, #280]	; 5ad6d0 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x134>
  5ad5b4:	e0833083 	add	r3, r3, r3, lsl #1
  5ad5b8:	e5922000 	ldr	r2, [r2]
  5ad5bc:	e08f4004 	add	r4, pc, r4
  5ad5c0:	e0820103 	add	r0, r2, r3, lsl #2
  5ad5c4:	eb11ab3b 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5ad5c8:	ec410b17 	vmov	d7, r0, r1
  5ad5cc:	eeb78bc7 	fcvtsd	s16, d7
  5ad5d0:	ebf78d0d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ad5d4:	eddf7a3c 	flds	s15, [pc, #240]
  5ad5d8:	eeb48a67 	fcmps	s16, s15
  5ad5dc:	eef1fa10 	fmstat
  5ad5e0:	4eb08a67 	fcpysmi	s16, s15
  5ad5e4:	ee388a08 	fadds	s16, s16, s16
  5ad5e8:	ed808a18 	fsts	s16, [r0, #96]
  5ad5ec:	e5943000 	ldr	r3, [r4]
  5ad5f0:	e3130001 	tst	r3, #1	; 0x1
  5ad5f4:	0a000023 	beq	5ad688 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0xec>
  5ad5f8:	e59f40d4 	ldr	r4, [pc, #212]	; 5ad6d4 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x138>
  5ad5fc:	ebf78dcb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5ad600:	e08f4004 	add	r4, pc, r4
  5ad604:	e1a01004 	mov	r1, r4
  5ad608:	ebfe5374 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  5ad60c:	e3500000 	cmp	r0, #0	; 0x0
  5ad610:	0a000003 	beq	5ad624 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x88>
  5ad614:	ebf78dc5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5ad618:	e1a01004 	mov	r1, r4
  5ad61c:	e3a02000 	mov	r2, #0	; 0x0
  5ad620:	ebfe4fa7 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  5ad624:	ebf78dc1 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5ad628:	e59f20a8 	ldr	r2, [pc, #168]	; 5ad6d8 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x13c>
  5ad62c:	e28d4028 	add	r4, sp, #40	; 0x28
  5ad630:	e1a0500d 	mov	r5, sp
  5ad634:	e08f2002 	add	r2, pc, r2
  5ad638:	e1a01000 	mov	r1, r0
  5ad63c:	e1a0000d 	mov	r0, sp
  5ad640:	eb00212c 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5ad644:	e59f0090 	ldr	r0, [pc, #144]	; 5ad6dc <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x140>
  5ad648:	e1a0100d 	mov	r1, sp
  5ad64c:	e08f0000 	add	r0, pc, r0
  5ad650:	eb0daccb 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5ad654:	e1a0000d 	mov	r0, sp
  5ad658:	eb0dac66 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5ad65c:	e1a00004 	mov	r0, r4
  5ad660:	ebfaa0ee 	bl	455a20 <_ZN11PreferencesC1Ev>
  5ad664:	ebfaa717 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5ad668:	e1a01000 	mov	r1, r0
  5ad66c:	e1a00004 	mov	r0, r4
  5ad670:	ebfaa118 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5ad674:	e1a00004 	mov	r0, r4
  5ad678:	ebfaa102 	bl	455a88 <_ZN11PreferencesD1Ev>
  5ad67c:	e28dd034 	add	sp, sp, #52	; 0x34
  5ad680:	ecbd8b02 	vldmia	sp!, {d8}
  5ad684:	e8bd8030 	pop	{r4, r5, pc}
  5ad688:	e1a00004 	mov	r0, r4
  5ad68c:	ebf70e09 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5ad690:	e3500000 	cmp	r0, #0	; 0x0
  5ad694:	0affffd7 	beq	5ad5f8 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x5c>
  5ad698:	e59f5040 	ldr	r5, [pc, #64]	; 5ad6e0 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x144>
  5ad69c:	e08f5005 	add	r5, pc, r5
  5ad6a0:	e1a00005 	mov	r0, r5
  5ad6a4:	ebfdcad9 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  5ad6a8:	e1a00004 	mov	r0, r4
  5ad6ac:	ebf70eaf 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5ad6b0:	e59f302c 	ldr	r3, [pc, #44]	; 5ad6e4 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x148>
  5ad6b4:	e1a00005 	mov	r0, r5
  5ad6b8:	e79f1003 	ldr	r1, [pc, r3]
  5ad6bc:	e59f3024 	ldr	r3, [pc, #36]	; 5ad6e8 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x14c>
  5ad6c0:	e79f2003 	ldr	r2, [pc, r3]
  5ad6c4:	ebf70cd5 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5ad6c8:	eaffffca 	b	5ad5f8 <_Z27NativeSetControlSensitivityRKN7gameswf12FunctionCallE+0x5c>
  5ad6cc:	3dcccccd 	.word	0x3dcccccd
  5ad6d0:	00a83018 	.word	0x00a83018
  5ad6d4:	00a83018 	.word	0x00a83018
  5ad6d8:	00788f8c 	.word	0x00788f8c
  5ad6dc:	00a82fcc 	.word	0x00a82fcc
  5ad6e0:	00a82f7c 	.word	0x00a82f7c
  5ad6e4:	008d9094 	.word	0x008d9094
  5ad6e8:	008d961c 	.word	0x008d961c
