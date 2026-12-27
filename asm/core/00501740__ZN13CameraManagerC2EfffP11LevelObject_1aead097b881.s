/* _ZN13CameraManagerC2EfffP11LevelObject
 * CameraManager::CameraManager(float, float, float, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17036
 * Address: 0x00501740  Size: 0x2e8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 17036
 * Status: analysis listing
 */

00501740 <_ZN13CameraManagerC2EfffP11LevelObject>:
  501740:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  501744:	e59f62c8 	ldr	r6, [pc, #712]	; 501a14 <_ZN13CameraManagerC2EfffP11LevelObject+0x2d4>
  501748:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  50174c:	e1a04000 	mov	r4, r0
  501750:	e08f6006 	add	r6, pc, r6
  501754:	e3a05000 	mov	r5, #0	; 0x0
  501758:	e59d8040 	ldr	r8, [sp, #64]
  50175c:	e2807030 	add	r7, r0, #48	; 0x30
  501760:	e58d3004 	str	r3, [sp, #4]
  501764:	e1a09001 	mov	r9, r1
  501768:	e5c05000 	strb	r5, [r0]
  50176c:	e3a03001 	mov	r3, #1	; 0x1
  501770:	e5805008 	str	r5, [r0, #8]
  501774:	e1a01006 	mov	r1, r6
  501778:	e1a0b002 	mov	fp, r2
  50177c:	e3a00070 	mov	r0, #112	; 0x70
  501780:	e3a02058 	mov	r2, #88	; 0x58
  501784:	ebfa2ac8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501788:	e1a02007 	mov	r2, r7
  50178c:	e1a01008 	mov	r1, r8
  501790:	e1a0a000 	mov	sl, r0
  501794:	eb001138 	bl	505c7c <_ZN12FollowCameraC1EP9CharacterPN6Camera6LookAtE>
  501798:	e3a03001 	mov	r3, #1	; 0x1
  50179c:	e1a01006 	mov	r1, r6
  5017a0:	e584a00c 	str	sl, [r4, #12]
  5017a4:	e3a02059 	mov	r2, #89	; 0x59
  5017a8:	e3a00074 	mov	r0, #116	; 0x74
  5017ac:	ebfa2abe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5017b0:	e1a02007 	mov	r2, r7
  5017b4:	e1a01008 	mov	r1, r8
  5017b8:	e1a0a000 	mov	sl, r0
  5017bc:	eb002019 	bl	509828 <_ZN13VehicleCameraC1EP11LevelObjectPN6Camera6LookAtE>
  5017c0:	e3a03001 	mov	r3, #1	; 0x1
  5017c4:	e1a01006 	mov	r1, r6
  5017c8:	e584a010 	str	sl, [r4, #16]
  5017cc:	e3a0205a 	mov	r2, #90	; 0x5a
  5017d0:	e3a00074 	mov	r0, #116	; 0x74
  5017d4:	ebfa2ab4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5017d8:	e1a02007 	mov	r2, r7
  5017dc:	e1a01008 	mov	r1, r8
  5017e0:	e1a0a000 	mov	sl, r0
  5017e4:	eb000e0e 	bl	505024 <_ZN12FlyingCameraC1EP11LevelObjectPN6Camera6LookAtE>
  5017e8:	e3a03001 	mov	r3, #1	; 0x1
  5017ec:	e1a01006 	mov	r1, r6
  5017f0:	e584a014 	str	sl, [r4, #20]
  5017f4:	e3a0205b 	mov	r2, #91	; 0x5b
  5017f8:	e3a00078 	mov	r0, #120	; 0x78
  5017fc:	ebfa2aaa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501800:	e1a02007 	mov	r2, r7
  501804:	e1a01008 	mov	r1, r8
  501808:	e1a0a000 	mov	sl, r0
  50180c:	eb001a07 	bl	508030 <_ZN16JetpackingCameraC1EP11LevelObjectPN6Camera6LookAtE>
  501810:	e1a01006 	mov	r1, r6
  501814:	e3a0205c 	mov	r2, #92	; 0x5c
  501818:	e3a03001 	mov	r3, #1	; 0x1
  50181c:	e584a018 	str	sl, [r4, #24]
  501820:	e3a0007c 	mov	r0, #124	; 0x7c
  501824:	ebfa2aa0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501828:	e1a07000 	mov	r7, r0
  50182c:	eb001534 	bl	506d04 <_ZN9FPSCameraC1Ev>
  501830:	e1a01006 	mov	r1, r6
  501834:	e3a0205d 	mov	r2, #93	; 0x5d
  501838:	e3a03001 	mov	r3, #1	; 0x1
  50183c:	e5847020 	str	r7, [r4, #32]
  501840:	e3a00074 	mov	r0, #116	; 0x74
  501844:	ebfa2a98 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501848:	e1a07000 	mov	r7, r0
  50184c:	eb000b1d 	bl	5044c8 <_ZN11DebugCameraC1Ev>
  501850:	e1a01006 	mov	r1, r6
  501854:	e3a02063 	mov	r2, #99	; 0x63
  501858:	e3a03001 	mov	r3, #1	; 0x1
  50185c:	e5845028 	str	r5, [r4, #40]
  501860:	e5847024 	str	r7, [r4, #36]
  501864:	e3a00f41 	mov	r0, #260	; 0x104
  501868:	ebfa2a8f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  50186c:	e1a01005 	mov	r1, r5
  501870:	e1a06000 	mov	r6, r0
  501874:	eb000a7e 	bl	504274 <_ZN15CinematicCameraC1Eb>
  501878:	e59f1198 	ldr	r1, [pc, #408]	; 501a18 <_ZN13CameraManagerC2EfffP11LevelObject+0x2d8>
  50187c:	e3a02012 	mov	r2, #18	; 0x12
  501880:	e3a03001 	mov	r3, #1	; 0x1
  501884:	e584602c 	str	r6, [r4, #44]
  501888:	e08f1001 	add	r1, pc, r1
  50188c:	e3a00f4a 	mov	r0, #296	; 0x128
  501890:	ebfa2a85 	bl	38c2ac <_Z11CustomAllocjPKcii>
  501894:	e1a01005 	mov	r1, r5
  501898:	e1a06000 	mov	r6, r0
  50189c:	eb06023d 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  5018a0:	e59f2174 	ldr	r2, [pc, #372]	; 501a1c <_ZN13CameraManagerC2EfffP11LevelObject+0x2dc>
  5018a4:	eddf7a59 	flds	s15, [pc, #356]
  5018a8:	e5846030 	str	r6, [r4, #48]
  5018ac:	edc47a2a 	fsts	s15, [r4, #168]
  5018b0:	e79f2002 	ldr	r2, [pc, r2]
  5018b4:	edc47a0e 	fsts	s15, [r4, #56]
  5018b8:	edc47a0f 	fsts	s15, [r4, #60]
  5018bc:	edc47a10 	fsts	s15, [r4, #64]
  5018c0:	edc47a11 	fsts	s15, [r4, #68]
  5018c4:	edc47a12 	fsts	s15, [r4, #72]
  5018c8:	edc47a13 	fsts	s15, [r4, #76]
  5018cc:	edc47a14 	fsts	s15, [r4, #80]
  5018d0:	edc47a15 	fsts	s15, [r4, #84]
  5018d4:	edc47a16 	fsts	s15, [r4, #88]
  5018d8:	edc47a1b 	fsts	s15, [r4, #108]
  5018dc:	edc47a1c 	fsts	s15, [r4, #112]
  5018e0:	edc47a1d 	fsts	s15, [r4, #116]
  5018e4:	edc47a1e 	fsts	s15, [r4, #120]
  5018e8:	edc47a1f 	fsts	s15, [r4, #124]
  5018ec:	edc47a20 	fsts	s15, [r4, #128]
  5018f0:	edc47a21 	fsts	s15, [r4, #132]
  5018f4:	edc47a22 	fsts	s15, [r4, #136]
  5018f8:	edc47a23 	fsts	s15, [r4, #140]
  5018fc:	edc47a28 	fsts	s15, [r4, #160]
  501900:	edc47a29 	fsts	s15, [r4, #164]
  501904:	e5845094 	str	r5, [r4, #148]
  501908:	e5c45034 	strb	r5, [r4, #52]
  50190c:	e3a03001 	mov	r3, #1	; 0x1
  501910:	e5c45035 	strb	r5, [r4, #53]
  501914:	e5c43098 	strb	r3, [r4, #152]
  501918:	e5c43064 	strb	r3, [r4, #100]
  50191c:	e3073abc 	movw	r3, #31420	; 0x7abc
  501920:	e5c45036 	strb	r5, [r4, #54]
  501924:	e3403001 	movt	r3, #1	; 0x1
  501928:	e5c45037 	strb	r5, [r4, #55]
  50192c:	e5845060 	str	r5, [r4, #96]
  501930:	e5922000 	ldr	r2, [r2]
  501934:	e7923003 	ldr	r3, [r2, r3]
  501938:	e59f20e0 	ldr	r2, [pc, #224]	; 501a20 <_ZN13CameraManagerC2EfffP11LevelObject+0x2e0>
  50193c:	e5935018 	ldr	r5, [r3, #24]
  501940:	e79f0002 	ldr	r0, [pc, r2]
  501944:	e5953000 	ldr	r3, [r5]
  501948:	e5936060 	ldr	r6, [r3, #96]
  50194c:	ebfbb229 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  501950:	e59f20cc 	ldr	r2, [pc, #204]	; 501a24 <_ZN13CameraManagerC2EfffP11LevelObject+0x2e4>
  501954:	e1a01005 	mov	r1, r5
  501958:	e08f2002 	add	r2, pc, r2
  50195c:	e1a03000 	mov	r3, r0
  501960:	e28d0014 	add	r0, sp, #20	; 0x14
  501964:	e12fff36 	blx	r6
  501968:	e59d3014 	ldr	r3, [sp, #20]
  50196c:	e3530000 	cmp	r3, #0	; 0x0
  501970:	0a000003 	beq	501984 <_ZN13CameraManagerC2EfffP11LevelObject+0x244>
  501974:	e5932000 	ldr	r2, [r3]
  501978:	e512000c 	ldr	r0, [r2, #-12]
  50197c:	e0830000 	add	r0, r3, r0
  501980:	ebfa1f15 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  501984:	e59530d8 	ldr	r3, [r5, #216]
  501988:	e1a01009 	mov	r1, r9
  50198c:	e1a00003 	mov	r0, r3
  501990:	e5843004 	str	r3, [r4, #4]
  501994:	e5933000 	ldr	r3, [r3]
  501998:	e1a0e00f 	mov	lr, pc
  50199c:	e593f128 	ldr	pc, [r3, #296]
  5019a0:	e5943004 	ldr	r3, [r4, #4]
  5019a4:	e1a0100b 	mov	r1, fp
  5019a8:	e1a00003 	mov	r0, r3
  5019ac:	e5933000 	ldr	r3, [r3]
  5019b0:	e1a0e00f 	mov	lr, pc
  5019b4:	e593f12c 	ldr	pc, [r3, #300]
  5019b8:	e5943004 	ldr	r3, [r4, #4]
  5019bc:	e59d1004 	ldr	r1, [sp, #4]
  5019c0:	e1a00003 	mov	r0, r3
  5019c4:	e5933000 	ldr	r3, [r3]
  5019c8:	e1a0e00f 	mov	lr, pc
  5019cc:	e593f134 	ldr	pc, [r3, #308]
  5019d0:	e5943004 	ldr	r3, [r4, #4]
  5019d4:	eddf7a0d 	flds	s15, [pc, #52]
  5019d8:	e28d1008 	add	r1, sp, #8	; 0x8
  5019dc:	e1a00003 	mov	r0, r3
  5019e0:	e5933000 	ldr	r3, [r3]
  5019e4:	e593310c 	ldr	r3, [r3, #268]
  5019e8:	edcd7a03 	fsts	s15, [sp, #12]
  5019ec:	edcd7a02 	fsts	s15, [sp, #8]
  5019f0:	eef77a00 	fconsts	s15, #112
  5019f4:	edcd7a04 	fsts	s15, [sp, #16]
  5019f8:	e12fff33 	blx	r3
  5019fc:	e3a03000 	mov	r3, #0	; 0x0
  501a00:	e1a00004 	mov	r0, r4
  501a04:	e584301c 	str	r3, [r4, #28]
  501a08:	e28dd01c 	add	sp, sp, #28	; 0x1c
  501a0c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  501a10:	00000000 	.word	0x00000000
  501a14:	008427dc 	.word	0x008427dc
  501a18:	008426f0 	.word	0x008426f0
  501a1c:	009883d4 	.word	0x009883d4
  501a20:	00986118 	.word	0x00986118
  501a24:	00842644 	.word	0x00842644
