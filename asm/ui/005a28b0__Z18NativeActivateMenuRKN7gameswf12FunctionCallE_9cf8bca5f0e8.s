/* _Z18NativeActivateMenuRKN7gameswf12FunctionCallE
 * NativeActivateMenu(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22765
 * Address: 0x005a28b0  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22765
 * Status: analysis listing
 */

005a28b0 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE>:
  5a28b0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5a28b4:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5a28b8:	ebf94d55 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  5a28bc:	e59f419c 	ldr	r4, [pc, #412]	; 5a2a60 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1b0>
  5a28c0:	e08f4004 	add	r4, pc, r4
  5a28c4:	e5d03014 	ldrb	r3, [r0, #20]
  5a28c8:	e3530000 	cmp	r3, #0	; 0x0
  5a28cc:	0a000001 	beq	5a28d8 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x28>
  5a28d0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5a28d4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5a28d8:	ebfe92fe 	bl	5474d8 <_Z13setDisableKeyv>
  5a28dc:	ebf7b913 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a28e0:	e59f217c 	ldr	r2, [pc, #380]	; 5a2a64 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1b4>
  5a28e4:	e08f2002 	add	r2, pc, r2
  5a28e8:	e1a01000 	mov	r1, r0
  5a28ec:	e1a0000d 	mov	r0, sp
  5a28f0:	eb004c80 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a28f4:	e1a0000d 	mov	r0, sp
  5a28f8:	eb0dd7be 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a28fc:	ebf7b976 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a2900:	ebf7b96f 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a2904:	ebf98b33 	bl	4055d8 <_ZN3glf11DynamicCastI6GSMain9StateBaseEEPT_PT0_>
  5a2908:	e3a02001 	mov	r2, #1	; 0x1
  5a290c:	e5903008 	ldr	r3, [r0, #8]
  5a2910:	e5c320b7 	strb	r2, [r3, #183]
  5a2914:	ebf7b970 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a2918:	ebf7b969 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a291c:	ebf98b2d 	bl	4055d8 <_ZN3glf11DynamicCastI6GSMain9StateBaseEEPT_PT0_>
  5a2920:	e5903004 	ldr	r3, [r0, #4]
  5a2924:	e1a05000 	mov	r5, r0
  5a2928:	e3530000 	cmp	r3, #0	; 0x0
  5a292c:	0a000003 	beq	5a2940 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x90>
  5a2930:	e1a00003 	mov	r0, r3
  5a2934:	e5933000 	ldr	r3, [r3]
  5a2938:	e1a0e00f 	mov	lr, pc
  5a293c:	e593f004 	ldr	pc, [r3, #4]
  5a2940:	e3a0001c 	mov	r0, #28	; 0x1c
  5a2944:	e3a06001 	mov	r6, #1	; 0x1
  5a2948:	ebf7a743 	bl	38c65c <_Znwj>
  5a294c:	e1a07000 	mov	r7, r0
  5a2950:	ebf89123 	bl	3c6de4 <_ZN6GSMain8MainMenuC1Ev>
  5a2954:	e59f210c 	ldr	r2, [pc, #268]	; 5a2a68 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1b8>
  5a2958:	e3073ad4 	movw	r3, #31444	; 0x7ad4
  5a295c:	e59f1108 	ldr	r1, [pc, #264]	; 5a2a6c <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1bc>
  5a2960:	e3403001 	movt	r3, #1	; 0x1
  5a2964:	e5857004 	str	r7, [r5, #4]
  5a2968:	e7942002 	ldr	r2, [r4, r2]
  5a296c:	e7941001 	ldr	r1, [r4, r1]
  5a2970:	e5922000 	ldr	r2, [r2]
  5a2974:	e5c16000 	strb	r6, [r1]
  5a2978:	e7920003 	ldr	r0, [r2, r3]
  5a297c:	ebfe3bb8 	bl	531864 <_ZN15TouchScreenBase7disableEv>
  5a2980:	ebf7b821 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a2984:	e5903004 	ldr	r3, [r0, #4]
  5a2988:	e3530000 	cmp	r3, #0	; 0x0
  5a298c:	0a000024 	beq	5a2a24 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x174>
  5a2990:	ebf7b81d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a2994:	e590300c 	ldr	r3, [r0, #12]
  5a2998:	e3530000 	cmp	r3, #0	; 0x0
  5a299c:	0a000011 	beq	5a29e8 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x138>
  5a29a0:	e59f20c8 	ldr	r2, [pc, #200]	; 5a2a70 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1c0>
  5a29a4:	e3a03000 	mov	r3, #0	; 0x0
  5a29a8:	e7941002 	ldr	r1, [r4, r2]
  5a29ac:	e59f20c0 	ldr	r2, [pc, #192]	; 5a2a74 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1c4>
  5a29b0:	e5c13000 	strb	r3, [r1]
  5a29b4:	e7942002 	ldr	r2, [r4, r2]
  5a29b8:	e5c23000 	strb	r3, [r2]
  5a29bc:	ebf73d7a 	bl	371fac <_ZN3glf20AndroidCheckAcceptPPEv>
  5a29c0:	e3500000 	cmp	r0, #0	; 0x0
  5a29c4:	1affffc1 	bne	5a28d0 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x20>
  5a29c8:	e59f30a8 	ldr	r3, [pc, #168]	; 5a2a78 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1c8>
  5a29cc:	e3a02001 	mov	r2, #1	; 0x1
  5a29d0:	e7943003 	ldr	r3, [r4, r3]
  5a29d4:	e5c32000 	strb	r2, [r3]
  5a29d8:	ebf7b80b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a29dc:	e5900010 	ldr	r0, [r0, #16]
  5a29e0:	eb0070ed 	bl	5bed9c <_ZN14MainMenuLayout17showPopDisclaimerEv>
  5a29e4:	eaffffb9 	b	5a28d0 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x20>
  5a29e8:	ebf7b807 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a29ec:	e590300c 	ldr	r3, [r0, #12]
  5a29f0:	e1a05000 	mov	r5, r0
  5a29f4:	e3530000 	cmp	r3, #0	; 0x0
  5a29f8:	1affffe8 	bne	5a29a0 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0xf0>
  5a29fc:	e59f1078 	ldr	r1, [pc, #120]	; 5a2a7c <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1cc>
  5a2a00:	e30023fe 	movw	r2, #1022	; 0x3fe
  5a2a04:	e3a03001 	mov	r3, #1	; 0x1
  5a2a08:	e3a0000c 	mov	r0, #12	; 0xc
  5a2a0c:	e08f1001 	add	r1, pc, r1
  5a2a10:	ebf7a625 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5a2a14:	e1a06000 	mov	r6, r0
  5a2a18:	eb0073ae 	bl	5bf8d8 <_ZN14UnderlayLayoutC1Ev>
  5a2a1c:	e585600c 	str	r6, [r5, #12]
  5a2a20:	eaffffde 	b	5a29a0 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0xf0>
  5a2a24:	ebf7b7f8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a2a28:	e5903004 	ldr	r3, [r0, #4]
  5a2a2c:	e1a05000 	mov	r5, r0
  5a2a30:	e3530000 	cmp	r3, #0	; 0x0
  5a2a34:	1affffd5 	bne	5a2990 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0xe0>
  5a2a38:	e59f1040 	ldr	r1, [pc, #64]	; 5a2a80 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0x1d0>
  5a2a3c:	e1a03006 	mov	r3, r6
  5a2a40:	e3a02e41 	mov	r2, #1040	; 0x410
  5a2a44:	e3a0002c 	mov	r0, #44	; 0x2c
  5a2a48:	e08f1001 	add	r1, pc, r1
  5a2a4c:	ebf7a616 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5a2a50:	e1a06000 	mov	r6, r0
  5a2a54:	eb006590 	bl	5bc09c <_ZN16InGameTextLayoutC1Ev>
  5a2a58:	e5856004 	str	r6, [r5, #4]
  5a2a5c:	eaffffcb 	b	5a2990 <_Z18NativeActivateMenuRKN7gameswf12FunctionCallE+0xe0>
  5a2a60:	008e2be4 	.word	0x008e2be4
  5a2a64:	0078aa20 	.word	0x0078aa20
  5a2a68:	000047e0 	.word	0x000047e0
  5a2a6c:	00001f0c 	.word	0x00001f0c
  5a2a70:	0000227c 	.word	0x0000227c
  5a2a74:	00000c08 	.word	0x00000c08
  5a2a78:	000019dc 	.word	0x000019dc
  5a2a7c:	007ad280 	.word	0x007ad280
  5a2a80:	007ad244 	.word	0x007ad244
