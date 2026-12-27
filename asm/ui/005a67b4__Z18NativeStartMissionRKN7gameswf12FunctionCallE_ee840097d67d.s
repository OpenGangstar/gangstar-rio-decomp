/* _Z18NativeStartMissionRKN7gameswf12FunctionCallE
 * NativeStartMission(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29308
 * Address: 0x005a67b4  Size: 0x480
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29308
 * Status: analysis listing
 */

005a67b4 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE>:
  5a67b4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a67b8:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  5a67bc:	e1a04000 	mov	r4, r0
  5a67c0:	ebf7a9c5 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a67c4:	e59f944c 	ldr	r9, [pc, #1100]	; 5a6c18 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x464>
  5a67c8:	e08f9009 	add	r9, pc, r9
  5a67cc:	e5903014 	ldr	r3, [r0, #20]
  5a67d0:	e5902010 	ldr	r2, [r0, #16]
  5a67d4:	e0620003 	rsb	r0, r2, r3
  5a67d8:	e1b00140 	asrs	r0, r0, #2
  5a67dc:	15130004 	ldrne	r0, [r3, #-4]
  5a67e0:	ebf97b61 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a67e4:	e5903030 	ldr	r3, [r0, #48]
  5a67e8:	e3530002 	cmp	r3, #2	; 0x2
  5a67ec:	0a00005e 	beq	5a696c <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x1b8>
  5a67f0:	ebf7a94e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a67f4:	e59f2420 	ldr	r2, [pc, #1056]	; 5a6c1c <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x468>
  5a67f8:	e28d5020 	add	r5, sp, #32	; 0x20
  5a67fc:	e28d604c 	add	r6, sp, #76	; 0x4c
  5a6800:	e08f2002 	add	r2, pc, r2
  5a6804:	e1a01000 	mov	r1, r0
  5a6808:	e1a00005 	mov	r0, r5
  5a680c:	eb003cb9 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a6810:	e1a00005 	mov	r0, r5
  5a6814:	eb0dc7f7 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a6818:	e3a00002 	mov	r0, #2	; 0x2
  5a681c:	ebf846b2 	bl	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
  5a6820:	e5943014 	ldr	r3, [r4, #20]
  5a6824:	e594200c 	ldr	r2, [r4, #12]
  5a6828:	e0833083 	add	r3, r3, r3, lsl #1
  5a682c:	e5922000 	ldr	r2, [r2]
  5a6830:	e0820103 	add	r0, r2, r3, lsl #2
  5a6834:	eb11c69f 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a6838:	e58d604c 	str	r6, [sp, #76]
  5a683c:	e58d6050 	str	r6, [sp, #80]
  5a6840:	ec410b17 	vmov	d7, r0, r1
  5a6844:	eefd7bc7 	ftosizd	s15, d7
  5a6848:	edcd7a03 	fsts	s15, [sp, #12]
  5a684c:	ebf7a86e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a6850:	e1a05000 	mov	r5, r0
  5a6854:	e5b540fc 	ldr	r4, [r5, #252]!
  5a6858:	e1540005 	cmp	r4, r5
  5a685c:	0a000005 	beq	5a6878 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0xc4>
  5a6860:	e594300c 	ldr	r3, [r4, #12]
  5a6864:	e3530024 	cmp	r3, #36	; 0x24
  5a6868:	0a000041 	beq	5a6974 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x1c0>
  5a686c:	e5944000 	ldr	r4, [r4]
  5a6870:	e1540005 	cmp	r4, r5
  5a6874:	1afffff9 	bne	5a6860 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0xac>
  5a6878:	ebf7a863 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a687c:	e1a05000 	mov	r5, r0
  5a6880:	e5b540fc 	ldr	r4, [r5, #252]!
  5a6884:	e1540005 	cmp	r4, r5
  5a6888:	0a000005 	beq	5a68a4 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0xf0>
  5a688c:	e594300c 	ldr	r3, [r4, #12]
  5a6890:	e3530029 	cmp	r3, #41	; 0x29
  5a6894:	0a00003f 	beq	5a6998 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x1e4>
  5a6898:	e5944000 	ldr	r4, [r4]
  5a689c:	e1540005 	cmp	r4, r5
  5a68a0:	1afffff9 	bne	5a688c <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0xd8>
  5a68a4:	ebf7a858 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a68a8:	e1a05000 	mov	r5, r0
  5a68ac:	e5b540fc 	ldr	r4, [r5, #252]!
  5a68b0:	e1540005 	cmp	r4, r5
  5a68b4:	0a000005 	beq	5a68d0 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x11c>
  5a68b8:	e594300c 	ldr	r3, [r4, #12]
  5a68bc:	e3530023 	cmp	r3, #35	; 0x23
  5a68c0:	0a00003d 	beq	5a69bc <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x208>
  5a68c4:	e5944000 	ldr	r4, [r4]
  5a68c8:	e1540005 	cmp	r4, r5
  5a68cc:	1afffff9 	bne	5a68b8 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x104>
  5a68d0:	e59f1348 	ldr	r1, [pc, #840]	; 5a6c20 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x46c>
  5a68d4:	e1a0a006 	mov	sl, r6
  5a68d8:	e59d504c 	ldr	r5, [sp, #76]
  5a68dc:	e28d2054 	add	r2, sp, #84	; 0x54
  5a68e0:	e59f333c 	ldr	r3, [pc, #828]	; 5a6c24 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x470>
  5a68e4:	e58d1010 	str	r1, [sp, #16]
  5a68e8:	e155000a 	cmp	r5, sl
  5a68ec:	e59f1334 	ldr	r1, [pc, #820]	; 5a6c28 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x474>
  5a68f0:	e58d2018 	str	r2, [sp, #24]
  5a68f4:	e58d3014 	str	r3, [sp, #20]
  5a68f8:	e58d101c 	str	r1, [sp, #28]
  5a68fc:	0a000007 	beq	5a6920 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x16c>
  5a6900:	e5953008 	ldr	r3, [r5, #8]
  5a6904:	e59d100c 	ldr	r1, [sp, #12]
  5a6908:	e5932008 	ldr	r2, [r3, #8]
  5a690c:	e1510002 	cmp	r1, r2
  5a6910:	0a000032 	beq	5a69e0 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x22c>
  5a6914:	e5955000 	ldr	r5, [r5]
  5a6918:	e155000a 	cmp	r5, sl
  5a691c:	1afffff7 	bne	5a6900 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x14c>
  5a6920:	ebf7a96d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a6924:	e1a0600a 	mov	r6, sl
  5a6928:	e5903014 	ldr	r3, [r0, #20]
  5a692c:	e5902010 	ldr	r2, [r0, #16]
  5a6930:	e0620003 	rsb	r0, r2, r3
  5a6934:	e1b00140 	asrs	r0, r0, #2
  5a6938:	15130004 	ldrne	r0, [r3, #-4]
  5a693c:	ebf97b0a 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a6940:	ebf86f7a 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  5a6944:	e59d004c 	ldr	r0, [sp, #76]
  5a6948:	e150000a 	cmp	r0, sl
  5a694c:	1a000001 	bne	5a6958 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x1a4>
  5a6950:	ea000005 	b	5a696c <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x1b8>
  5a6954:	e1a00004 	mov	r0, r4
  5a6958:	e5904000 	ldr	r4, [r0]
  5a695c:	e3a01000 	mov	r1, #0	; 0x0
  5a6960:	ebf79686 	bl	38c380 <_Z10CustomFreePvi>
  5a6964:	e1540006 	cmp	r4, r6
  5a6968:	1afffff9 	bne	5a6954 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x1a0>
  5a696c:	e28dd05c 	add	sp, sp, #92	; 0x5c
  5a6970:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a6974:	e3a0000c 	mov	r0, #12	; 0xc
  5a6978:	ebf7967a 	bl	38c368 <_Z11CustomAllocj>
  5a697c:	e1a01006 	mov	r1, r6
  5a6980:	e3700008 	cmn	r0, #8	; 0x8
  5a6984:	12843008 	addne	r3, r4, #8	; 0x8
  5a6988:	15803008 	strne	r3, [r0, #8]
  5a698c:	eb1a52a3 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5a6990:	e5944000 	ldr	r4, [r4]
  5a6994:	eaffffb5 	b	5a6870 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0xbc>
  5a6998:	e3a0000c 	mov	r0, #12	; 0xc
  5a699c:	ebf79671 	bl	38c368 <_Z11CustomAllocj>
  5a69a0:	e1a01006 	mov	r1, r6
  5a69a4:	e3700008 	cmn	r0, #8	; 0x8
  5a69a8:	12843008 	addne	r3, r4, #8	; 0x8
  5a69ac:	15803008 	strne	r3, [r0, #8]
  5a69b0:	eb1a529a 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5a69b4:	e5944000 	ldr	r4, [r4]
  5a69b8:	eaffffb7 	b	5a689c <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0xe8>
  5a69bc:	e3a0000c 	mov	r0, #12	; 0xc
  5a69c0:	ebf79668 	bl	38c368 <_Z11CustomAllocj>
  5a69c4:	e1a01006 	mov	r1, r6
  5a69c8:	e3700008 	cmn	r0, #8	; 0x8
  5a69cc:	12843008 	addne	r3, r4, #8	; 0x8
  5a69d0:	15803008 	strne	r3, [r0, #8]
  5a69d4:	eb1a5291 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5a69d8:	e5944000 	ldr	r4, [r4]
  5a69dc:	eaffffb9 	b	5a68c8 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x114>
  5a69e0:	e59d2010 	ldr	r2, [sp, #16]
  5a69e4:	e3a07000 	mov	r7, #0	; 0x0
  5a69e8:	e593000c 	ldr	r0, [r3, #12]
  5a69ec:	e1a0b005 	mov	fp, r5
  5a69f0:	e7993002 	ldr	r3, [r9, r2]
  5a69f4:	e5830000 	str	r0, [r3]
  5a69f8:	e1a01007 	mov	r1, r7
  5a69fc:	e2877001 	add	r7, r7, #1	; 0x1
  5a6a00:	ebfb72f5 	bl	4835dc <_ZNK6Script11peekCommandEi>
  5a6a04:	e5903000 	ldr	r3, [r0]
  5a6a08:	e1a04000 	mov	r4, r0
  5a6a0c:	e1a0e00f 	mov	lr, pc
  5a6a10:	e593f020 	ldr	pc, [r3, #32]
  5a6a14:	e35000cf 	cmp	r0, #207	; 0xcf
  5a6a18:	0a00001f 	beq	5a6a9c <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x2e8>
  5a6a1c:	e5943000 	ldr	r3, [r4]
  5a6a20:	e1a00004 	mov	r0, r4
  5a6a24:	e1a0e00f 	mov	lr, pc
  5a6a28:	e593f020 	ldr	pc, [r3, #32]
  5a6a2c:	e35000cf 	cmp	r0, #207	; 0xcf
  5a6a30:	1a000003 	bne	5a6a44 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x290>
  5a6a34:	e59d2010 	ldr	r2, [sp, #16]
  5a6a38:	e7993002 	ldr	r3, [r9, r2]
  5a6a3c:	e5930000 	ldr	r0, [r3]
  5a6a40:	eaffffec 	b	5a69f8 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x244>
  5a6a44:	e5943000 	ldr	r3, [r4]
  5a6a48:	e1a00004 	mov	r0, r4
  5a6a4c:	e1a0e00f 	mov	lr, pc
  5a6a50:	e593f020 	ldr	pc, [r3, #32]
  5a6a54:	e3001105 	movw	r1, #261	; 0x105
  5a6a58:	e1500001 	cmp	r0, r1
  5a6a5c:	0afffff4 	beq	5a6a34 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x280>
  5a6a60:	e5943000 	ldr	r3, [r4]
  5a6a64:	e1a00004 	mov	r0, r4
  5a6a68:	e1a0e00f 	mov	lr, pc
  5a6a6c:	e593f020 	ldr	pc, [r3, #32]
  5a6a70:	e35000d4 	cmp	r0, #212	; 0xd4
  5a6a74:	0affffee 	beq	5a6a34 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x280>
  5a6a78:	e1a00004 	mov	r0, r4
  5a6a7c:	e5943000 	ldr	r3, [r4]
  5a6a80:	e1a0e00f 	mov	lr, pc
  5a6a84:	e593f020 	ldr	pc, [r3, #32]
  5a6a88:	e35000be 	cmp	r0, #190	; 0xbe
  5a6a8c:	0affffe8 	beq	5a6a34 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x280>
  5a6a90:	e1a0500b 	mov	r5, fp
  5a6a94:	e5955000 	ldr	r5, [r5]
  5a6a98:	eaffff9e 	b	5a6918 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x164>
  5a6a9c:	e1a00004 	mov	r0, r4
  5a6aa0:	eb01a6fb 	bl	610694 <_ZNK14ScriptCommands19StoryWaitCheckpoint17getCheckpointNameEv>
  5a6aa4:	e2501000 	subs	r1, r0, #0	; 0x0
  5a6aa8:	0a00004b 	beq	5a6bdc <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x428>
  5a6aac:	e58d1004 	str	r1, [sp, #4]
  5a6ab0:	ebf726ab 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5a6ab4:	e59d1004 	ldr	r1, [sp, #4]
  5a6ab8:	e0810000 	add	r0, r1, r0
  5a6abc:	e1510000 	cmp	r1, r0
  5a6ac0:	0a000041 	beq	5a6bcc <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x418>
  5a6ac4:	e0615000 	rsb	r5, r1, r0
  5a6ac8:	e3750113 	cmn	r5, #-1073741820	; 0xc0000004
  5a6acc:	8a000045 	bhi	5a6be8 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x434>
  5a6ad0:	e285301d 	add	r3, r5, #29	; 0x1d
  5a6ad4:	e285000d 	add	r0, r5, #13	; 0xd
  5a6ad8:	e3550000 	cmp	r5, #0	; 0x0
  5a6adc:	13530a01 	cmpne	r3, #4096	; 0x1000
  5a6ae0:	91a03005 	movls	r3, r5
  5a6ae4:	9a000007 	bls	5a6b08 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x354>
  5a6ae8:	e1a03a03 	lsl	r3, r3, #20
  5a6aec:	e2852a01 	add	r2, r5, #4096	; 0x1000
  5a6af0:	e1a03a23 	lsr	r3, r3, #20
  5a6af4:	e0633002 	rsb	r3, r3, r2
  5a6af8:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  5a6afc:	e1530002 	cmp	r3, r2
  5a6b00:	21a03002 	movcs	r3, r2
  5a6b04:	e283000d 	add	r0, r3, #13	; 0xd
  5a6b08:	e98d000a 	stmib	sp, {r1, r3}
  5a6b0c:	ebf79615 	bl	38c368 <_Z11CustomAllocj>
  5a6b10:	e59d3008 	ldr	r3, [sp, #8]
  5a6b14:	e3550001 	cmp	r5, #1	; 0x1
  5a6b18:	e5803004 	str	r3, [r0, #4]
  5a6b1c:	e3a03000 	mov	r3, #0	; 0x0
  5a6b20:	e5803008 	str	r3, [r0, #8]
  5a6b24:	e1a06000 	mov	r6, r0
  5a6b28:	e280800c 	add	r8, r0, #12	; 0xc
  5a6b2c:	e59d1004 	ldr	r1, [sp, #4]
  5a6b30:	0a000022 	beq	5a6bc0 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x40c>
  5a6b34:	e1a00008 	mov	r0, r8
  5a6b38:	e1a02005 	mov	r2, r5
  5a6b3c:	ebf7291c 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5a6b40:	e3a01000 	mov	r1, #0	; 0x0
  5a6b44:	e5865000 	str	r5, [r6]
  5a6b48:	e5861008 	str	r1, [r6, #8]
  5a6b4c:	e7c81005 	strb	r1, [r8, r5]
  5a6b50:	e59d0018 	ldr	r0, [sp, #24]
  5a6b54:	e58d8054 	str	r8, [sp, #84]
  5a6b58:	ebfebe9c 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a6b5c:	e59d2014 	ldr	r2, [sp, #20]
  5a6b60:	e59d5054 	ldr	r5, [sp, #84]
  5a6b64:	e7993002 	ldr	r3, [r9, r2]
  5a6b68:	e245500c 	sub	r5, r5, #12	; 0xc
  5a6b6c:	e1550003 	cmp	r5, r3
  5a6b70:	e1a06000 	mov	r6, r0
  5a6b74:	1a00001e 	bne	5a6bf4 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x440>
  5a6b78:	e3560000 	cmp	r6, #0	; 0x0
  5a6b7c:	0affffa6 	beq	5a6a1c <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x268>
  5a6b80:	e59d301c 	ldr	r3, [sp, #28]
  5a6b84:	e1a0500b 	mov	r5, fp
  5a6b88:	e7994003 	ldr	r4, [r9, r3]
  5a6b8c:	e5940000 	ldr	r0, [r4]
  5a6b90:	ebfc497e 	bl	4b9190 <_ZN6Player9miniResetEv>
  5a6b94:	e5943000 	ldr	r3, [r4]
  5a6b98:	e1a01006 	mov	r1, r6
  5a6b9c:	e1a00003 	mov	r0, r3
  5a6ba0:	e5933000 	ldr	r3, [r3]
  5a6ba4:	e1a0e00f 	mov	lr, pc
  5a6ba8:	e593f088 	ldr	pc, [r3, #136]
  5a6bac:	ebf86ed4 	bl	3c2704 <_ZN12GSInGameMenu10skipFadeInEv>
  5a6bb0:	ebfae8b9 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a6bb4:	ebfaec4c 	bl	461cec <_ZN12StoryManager18missionSkipFadeOutEv>
  5a6bb8:	e5955000 	ldr	r5, [r5]
  5a6bbc:	eaffff55 	b	5a6918 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x164>
  5a6bc0:	e5d13000 	ldrb	r3, [r1]
  5a6bc4:	e5c0300c 	strb	r3, [r0, #12]
  5a6bc8:	eaffffdc 	b	5a6b40 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x38c>
  5a6bcc:	e59d3014 	ldr	r3, [sp, #20]
  5a6bd0:	e7998003 	ldr	r8, [r9, r3]
  5a6bd4:	e288800c 	add	r8, r8, #12	; 0xc
  5a6bd8:	eaffffdc 	b	5a6b50 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x39c>
  5a6bdc:	e59f0048 	ldr	r0, [pc, #72]	; 5a6c2c <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x478>
  5a6be0:	e08f0000 	add	r0, pc, r0
  5a6be4:	eb1a4aea 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  5a6be8:	e59f0040 	ldr	r0, [pc, #64]	; 5a6c30 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x47c>
  5a6bec:	e08f0000 	add	r0, pc, r0
  5a6bf0:	eb1a4a4e 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5a6bf4:	e2850008 	add	r0, r5, #8	; 0x8
  5a6bf8:	e3e01000 	mvn	r1, #0	; 0x0
  5a6bfc:	eb1b74b7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a6c00:	e3500000 	cmp	r0, #0	; 0x0
  5a6c04:	caffffdb 	bgt	5a6b78 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x3c4>
  5a6c08:	e1a00005 	mov	r0, r5
  5a6c0c:	e3a01000 	mov	r1, #0	; 0x0
  5a6c10:	ebf795da 	bl	38c380 <_Z10CustomFreePvi>
  5a6c14:	eaffffd7 	b	5a6b78 <_Z18NativeStartMissionRKN7gameswf12FunctionCallE+0x3c4>
  5a6c18:	008decdc 	.word	0x008decdc
  5a6c1c:	00786b04 	.word	0x00786b04
  5a6c20:	00003d24 	.word	0x00003d24
  5a6c24:	000041b8 	.word	0x000041b8
  5a6c28:	00003748 	.word	0x00003748
  5a6c2c:	00787720 	.word	0x00787720
  5a6c30:	007876f0 	.word	0x007876f0
