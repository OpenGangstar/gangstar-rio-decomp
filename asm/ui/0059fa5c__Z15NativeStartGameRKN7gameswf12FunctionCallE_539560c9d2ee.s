/* _Z15NativeStartGameRKN7gameswf12FunctionCallE
 * NativeStartGame(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5668
 * Address: 0x0059fa5c  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5668
 * Status: analysis listing
 */

0059fa5c <_Z15NativeStartGameRKN7gameswf12FunctionCallE>:
  59fa5c:	e92d4070 	push	{r4, r5, r6, lr}
  59fa60:	e59f412c 	ldr	r4, [pc, #300]	; 59fb94 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x138>
  59fa64:	e59f312c 	ldr	r3, [pc, #300]	; 59fb98 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x13c>
  59fa68:	e08f4004 	add	r4, pc, r4
  59fa6c:	e7945003 	ldr	r5, [r4, r3]
  59fa70:	e5950000 	ldr	r0, [r5]
  59fa74:	ebf7c6fe 	bl	391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>
  59fa78:	e59f311c 	ldr	r3, [pc, #284]	; 59fb9c <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x140>
  59fa7c:	e5950000 	ldr	r0, [r5]
  59fa80:	e7941003 	ldr	r1, [r4, r3]
  59fa84:	e59f3114 	ldr	r3, [pc, #276]	; 59fba0 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x144>
  59fa88:	e7942003 	ldr	r2, [r4, r3]
  59fa8c:	ebf7e4f5 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  59fa90:	ebf958df 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  59fa94:	e5d06014 	ldrb	r6, [r0, #20]
  59fa98:	e3560000 	cmp	r6, #0	; 0x0
  59fa9c:	18bd8070 	popne	{r4, r5, r6, pc}
  59faa0:	e59f30fc 	ldr	r3, [pc, #252]	; 59fba4 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x148>
  59faa4:	e3a05001 	mov	r5, #1	; 0x1
  59faa8:	e7942003 	ldr	r2, [r4, r3]
  59faac:	e59f30f4 	ldr	r3, [pc, #244]	; 59fba8 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x14c>
  59fab0:	e5920000 	ldr	r0, [r2]
  59fab4:	e7943003 	ldr	r3, [r4, r3]
  59fab8:	e5c35000 	strb	r5, [r3]
  59fabc:	ebfc65a2 	bl	4b914c <_ZN6Player16resetConsumablesEv>
  59fac0:	e59f30e4 	ldr	r3, [pc, #228]	; 59fbac <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x150>
  59fac4:	e7943003 	ldr	r3, [r4, r3]
  59fac8:	e5c36000 	strb	r6, [r3]
  59facc:	ebfb04f2 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  59fad0:	e1a01005 	mov	r1, r5
  59fad4:	ebfb07b7 	bl	4619b8 <_ZN12StoryManager8gameLoadEb>
  59fad8:	ebf7c494 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59fadc:	ebfe8510 	bl	540f24 <_ZN12SoundManager15stopLowFpsMusicEv>
  59fae0:	e3a00002 	mov	r0, #2	; 0x2
  59fae4:	ebf86200 	bl	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
  59fae8:	ebf8619c 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  59faec:	eb1a444b 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  59faf0:	e59f30b8 	ldr	r3, [pc, #184]	; 59fbb0 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x154>
  59faf4:	e30212eb 	movw	r1, #8939	; 0x22eb
  59faf8:	e7943003 	ldr	r3, [r4, r3]
  59fafc:	e5932000 	ldr	r2, [r3]
  59fb00:	eb004e0e 	bl	5b3340 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x41c>
  59fb04:	ebf7c3c0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59fb08:	e5903004 	ldr	r3, [r0, #4]
  59fb0c:	e1a04000 	mov	r4, r0
  59fb10:	e3530000 	cmp	r3, #0	; 0x0
  59fb14:	0a00000a 	beq	59fb44 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0xe8>
  59fb18:	ebf7c3bb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59fb1c:	e590300c 	ldr	r3, [r0, #12]
  59fb20:	e1a04000 	mov	r4, r0
  59fb24:	e3530000 	cmp	r3, #0	; 0x0
  59fb28:	0a00000f 	beq	59fb6c <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x110>
  59fb2c:	ebf7c3b6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59fb30:	e3a03001 	mov	r3, #1	; 0x1
  59fb34:	e5c030b4 	strb	r3, [r0, #180]
  59fb38:	ebf7c438 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  59fb3c:	e8bd4070 	pop	{r4, r5, r6, lr}
  59fb40:	eafedb81 	b	55694c <_ZN13ScriptManager11showLoadingEv>
  59fb44:	e59f1068 	ldr	r1, [pc, #104]	; 59fbb4 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x158>
  59fb48:	e1a03005 	mov	r3, r5
  59fb4c:	e3a02e41 	mov	r2, #1040	; 0x410
  59fb50:	e3a0002c 	mov	r0, #44	; 0x2c
  59fb54:	e08f1001 	add	r1, pc, r1
  59fb58:	ebf7b1d3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  59fb5c:	e1a05000 	mov	r5, r0
  59fb60:	eb00714d 	bl	5bc09c <_ZN16InGameTextLayoutC1Ev>
  59fb64:	e5845004 	str	r5, [r4, #4]
  59fb68:	eaffffea 	b	59fb18 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0xbc>
  59fb6c:	e59f1044 	ldr	r1, [pc, #68]	; 59fbb8 <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0x15c>
  59fb70:	e30023fe 	movw	r2, #1022	; 0x3fe
  59fb74:	e3a03001 	mov	r3, #1	; 0x1
  59fb78:	e3a0000c 	mov	r0, #12	; 0xc
  59fb7c:	e08f1001 	add	r1, pc, r1
  59fb80:	ebf7b1c9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  59fb84:	e1a05000 	mov	r5, r0
  59fb88:	eb007f52 	bl	5bf8d8 <_ZN14UnderlayLayoutC1Ev>
  59fb8c:	e584500c 	str	r5, [r4, #12]
  59fb90:	eaffffe5 	b	59fb2c <_Z15NativeStartGameRKN7gameswf12FunctionCallE+0xd0>
  59fb94:	008e5a3c 	.word	0x008e5a3c
  59fb98:	000047e0 	.word	0x000047e0
  59fb9c:	000039b0 	.word	0x000039b0
  59fba0:	000006d4 	.word	0x000006d4
  59fba4:	00003748 	.word	0x00003748
  59fba8:	00003fd8 	.word	0x00003fd8
  59fbac:	0000469c 	.word	0x0000469c
  59fbb0:	00001304 	.word	0x00001304
  59fbb4:	007b0138 	.word	0x007b0138
  59fbb8:	007b0110 	.word	0x007b0110
