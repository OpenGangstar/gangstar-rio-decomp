/* _ZN13ScriptManager9loadPropsEv
 * ScriptManager::loadProps()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3084
 * Address: 0x00554820  Size: 0x5e4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 3084
 * Status: analysis listing
 */

00554820 <_ZN13ScriptManager9loadPropsEv>:
  554820:	e59f15b4 	ldr	r1, [pc, #1460]	; 554ddc <_ZN13ScriptManager9loadPropsEv+0x5bc>
  554824:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  554828:	e24dd064 	sub	sp, sp, #100	; 0x64
  55482c:	e59f65ac 	ldr	r6, [pc, #1452]	; 554de0 <_ZN13ScriptManager9loadPropsEv+0x5c0>
  554830:	e28d5054 	add	r5, sp, #84	; 0x54
  554834:	e58d101c 	str	r1, [sp, #28]
  554838:	e58d0008 	str	r0, [sp, #8]
  55483c:	ebf8f361 	bl	3915c8 <_Z14GetVideoDriverv>
  554840:	e59d101c 	ldr	r1, [sp, #28]
  554844:	e08f6006 	add	r6, pc, r6
  554848:	e59f2594 	ldr	r2, [pc, #1428]	; 554de4 <_ZN13ScriptManager9loadPropsEv+0x5c4>
  55484c:	e59f7594 	ldr	r7, [pc, #1428]	; 554de8 <_ZN13ScriptManager9loadPropsEv+0x5c8>
  554850:	e7963001 	ldr	r3, [r6, r1]
  554854:	e58d2020 	str	r2, [sp, #32]
  554858:	e7964007 	ldr	r4, [r6, r7]
  55485c:	e5933000 	ldr	r3, [r3]
  554860:	e7962002 	ldr	r2, [r6, r2]
  554864:	e284400c 	add	r4, r4, #12	; 0xc
  554868:	e59f157c 	ldr	r1, [pc, #1404]	; 554dec <_ZN13ScriptManager9loadPropsEv+0x5cc>
  55486c:	e1a00003 	mov	r0, r3
  554870:	e2822008 	add	r2, r2, #8	; 0x8
  554874:	e58d4034 	str	r4, [sp, #52]
  554878:	e58d2030 	str	r2, [sp, #48]
  55487c:	e08f1001 	add	r1, pc, r1
  554880:	e58d4038 	str	r4, [sp, #56]
  554884:	e58d403c 	str	r4, [sp, #60]
  554888:	e5933000 	ldr	r3, [r3]
  55488c:	e1a0e00f 	mov	lr, pc
  554890:	e593f01c 	ldr	pc, [r3, #28]
  554894:	e3a03000 	mov	r3, #0	; 0x0
  554898:	e1a01005 	mov	r1, r5
  55489c:	e3a02004 	mov	r2, #4	; 0x4
  5548a0:	e58d0058 	str	r0, [sp, #88]
  5548a4:	e590c000 	ldr	ip, [r0]
  5548a8:	e1a0e00f 	mov	lr, pc
  5548ac:	e59cf014 	ldr	pc, [ip, #20]
  5548b0:	e3a03001 	mov	r3, #1	; 0x1
  5548b4:	e3530000 	cmp	r3, #0	; 0x0
  5548b8:	e58d304c 	str	r3, [sp, #76]
  5548bc:	1a00000f 	bne	554900 <_ZN13ScriptManager9loadPropsEv+0xe0>
  5548c0:	e2853002 	add	r3, r5, #2	; 0x2
  5548c4:	e2855001 	add	r5, r5, #1	; 0x1
  5548c8:	e5d31001 	ldrb	r1, [r3, #1]
  5548cc:	e1550003 	cmp	r5, r3
  5548d0:	e5552001 	ldrb	r2, [r5, #-1]
  5548d4:	e0212002 	eor	r2, r1, r2
  5548d8:	e5452001 	strb	r2, [r5, #-1]
  5548dc:	e5d31001 	ldrb	r1, [r3, #1]
  5548e0:	e0222001 	eor	r2, r2, r1
  5548e4:	e5c32001 	strb	r2, [r3, #1]
  5548e8:	e5551001 	ldrb	r1, [r5, #-1]
  5548ec:	e2433001 	sub	r3, r3, #1	; 0x1
  5548f0:	e0222001 	eor	r2, r2, r1
  5548f4:	e5452001 	strb	r2, [r5, #-1]
  5548f8:	e2855001 	add	r5, r5, #1	; 0x1
  5548fc:	3afffff1 	bcc	5548c8 <_ZN13ScriptManager9loadPropsEv+0xa8>
  554900:	e59d5054 	ldr	r5, [sp, #84]
  554904:	e3a03002 	mov	r3, #2	; 0x2
  554908:	e59f14e0 	ldr	r1, [pc, #1248]	; 554df0 <_ZN13ScriptManager9loadPropsEv+0x5d0>
  55490c:	e30023af 	movw	r2, #943	; 0x3af
  554910:	e0205395 	mla	r0, r5, r3, r5
  554914:	e08f1001 	add	r1, pc, r1
  554918:	e1a00310 	lsl	r0, r0, r3
  55491c:	e2800008 	add	r0, r0, #8	; 0x8
  554920:	ebf8de61 	bl	38c2ac <_Z11CustomAllocjPKcii>
  554924:	e3550000 	cmp	r5, #0	; 0x0
  554928:	e3a0300c 	mov	r3, #12	; 0xc
  55492c:	e2801008 	add	r1, r0, #8	; 0x8
  554930:	e8800028 	stm	r0, {r3, r5}
  554934:	0a000008 	beq	55495c <_ZN13ScriptManager9loadPropsEv+0x13c>
  554938:	e3a03000 	mov	r3, #0	; 0x0
  55493c:	e1a02003 	mov	r2, r3
  554940:	e2833001 	add	r3, r3, #1	; 0x1
  554944:	e5802008 	str	r2, [r0, #8]
  554948:	e1550003 	cmp	r5, r3
  55494c:	e580400c 	str	r4, [r0, #12]
  554950:	e5804010 	str	r4, [r0, #16]
  554954:	e280000c 	add	r0, r0, #12	; 0xc
  554958:	1afffff8 	bne	554940 <_ZN13ScriptManager9loadPropsEv+0x120>
  55495c:	e59d3054 	ldr	r3, [sp, #84]
  554960:	e59d2008 	ldr	r2, [sp, #8]
  554964:	e3530000 	cmp	r3, #0	; 0x0
  554968:	e58214a8 	str	r1, [r2, #1192]
  55496c:	d7965007 	ldrle	r5, [r6, r7]
  554970:	da000096 	ble	554bd0 <_ZN13ScriptManager9loadPropsEv+0x3b0>
  554974:	e59f3478 	ldr	r3, [pc, #1144]	; 554df4 <_ZN13ScriptManager9loadPropsEv+0x5d4>
  554978:	e28d2030 	add	r2, sp, #48	; 0x30
  55497c:	e59f1474 	ldr	r1, [pc, #1140]	; 554df8 <_ZN13ScriptManager9loadPropsEv+0x5d8>
  554980:	e7965007 	ldr	r5, [r6, r7]
  554984:	e3a07000 	mov	r7, #0	; 0x0
  554988:	e58d3018 	str	r3, [sp, #24]
  55498c:	e1a08007 	mov	r8, r7
  554990:	e59f3464 	ldr	r3, [pc, #1124]	; 554dfc <_ZN13ScriptManager9loadPropsEv+0x5dc>
  554994:	e58d2010 	str	r2, [sp, #16]
  554998:	e59f2460 	ldr	r2, [pc, #1120]	; 554e00 <_ZN13ScriptManager9loadPropsEv+0x5e0>
  55499c:	e58d100c 	str	r1, [sp, #12]
  5549a0:	e28d1050 	add	r1, sp, #80	; 0x50
  5549a4:	e58d3028 	str	r3, [sp, #40]
  5549a8:	e28d3040 	add	r3, sp, #64	; 0x40
  5549ac:	e58d1004 	str	r1, [sp, #4]
  5549b0:	e28d105c 	add	r1, sp, #92	; 0x5c
  5549b4:	e58d202c 	str	r2, [sp, #44]
  5549b8:	e58d3014 	str	r3, [sp, #20]
  5549bc:	e58d1024 	str	r1, [sp, #36]
  5549c0:	e59d0010 	ldr	r0, [sp, #16]
  5549c4:	e59d1058 	ldr	r1, [sp, #88]
  5549c8:	ebffe9e4 	bl	54f160 <_ZN4Data4Prop4readEP11IStreamBase>
  5549cc:	e59d2018 	ldr	r2, [sp, #24]
  5549d0:	e59d4038 	ldr	r4, [sp, #56]
  5549d4:	e796a002 	ldr	sl, [r6, r2]
  5549d8:	e59a9000 	ldr	r9, [sl]
  5549dc:	e2199001 	ands	r9, r9, #1	; 0x1
  5549e0:	0a000094 	beq	554c38 <_ZN13ScriptManager9loadPropsEv+0x418>
  5549e4:	e59d300c 	ldr	r3, [sp, #12]
  5549e8:	e1a01004 	mov	r1, r4
  5549ec:	e59d0004 	ldr	r0, [sp, #4]
  5549f0:	e7962003 	ldr	r2, [r6, r3]
  5549f4:	ebf8f23b 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  5549f8:	e59d1008 	ldr	r1, [sp, #8]
  5549fc:	e59d0014 	ldr	r0, [sp, #20]
  554a00:	e59d2034 	ldr	r2, [sp, #52]
  554a04:	e59144a8 	ldr	r4, [r1, #1192]
  554a08:	e59d303c 	ldr	r3, [sp, #60]
  554a0c:	e59d1004 	ldr	r1, [sp, #4]
  554a10:	e0844007 	add	r4, r4, r7
  554a14:	ebffeb2f 	bl	54f6d8 <_ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_>
  554a18:	e59d9040 	ldr	r9, [sp, #64]
  554a1c:	e3590000 	cmp	r9, #0	; 0x0
  554a20:	0a000005 	beq	554a3c <_ZN13ScriptManager9loadPropsEv+0x21c>
  554a24:	e5993000 	ldr	r3, [r9]
  554a28:	e3a01001 	mov	r1, #1	; 0x1
  554a2c:	e513000c 	ldr	r0, [r3, #-12]
  554a30:	e2800004 	add	r0, r0, #4	; 0x4
  554a34:	e0890000 	add	r0, r9, r0
  554a38:	ebf8c880 	bl	386c40 <__aeabi_uwrite8+0x610>
  554a3c:	e594a000 	ldr	sl, [r4]
  554a40:	e5849000 	str	r9, [r4]
  554a44:	e35a0000 	cmp	sl, #0	; 0x0
  554a48:	0a00000f 	beq	554a8c <_ZN13ScriptManager9loadPropsEv+0x26c>
  554a4c:	e59a3000 	ldr	r3, [sl]
  554a50:	e3a01001 	mov	r1, #1	; 0x1
  554a54:	e513b00c 	ldr	fp, [r3, #-12]
  554a58:	e08a900b 	add	r9, sl, fp
  554a5c:	e2890004 	add	r0, r9, #4	; 0x4
  554a60:	ebf8c884 	bl	386c78 <__aeabi_uwrite8+0x648>
  554a64:	e3500000 	cmp	r0, #0	; 0x0
  554a68:	1a000007 	bne	554a8c <_ZN13ScriptManager9loadPropsEv+0x26c>
  554a6c:	e1a00009 	mov	r0, r9
  554a70:	e79a300b 	ldr	r3, [sl, fp]
  554a74:	e1a0e00f 	mov	lr, pc
  554a78:	e593f008 	ldr	pc, [r3, #8]
  554a7c:	e79a300b 	ldr	r3, [sl, fp]
  554a80:	e1a00009 	mov	r0, r9
  554a84:	e1a0e00f 	mov	lr, pc
  554a88:	e593f004 	ldr	pc, [r3, #4]
  554a8c:	e594a004 	ldr	sl, [r4, #4]
  554a90:	e59d9044 	ldr	r9, [sp, #68]
  554a94:	e15a0009 	cmp	sl, r9
  554a98:	0a00000a 	beq	554ac8 <_ZN13ScriptManager9loadPropsEv+0x2a8>
  554a9c:	e249900c 	sub	r9, r9, #12	; 0xc
  554aa0:	e5993008 	ldr	r3, [r9, #8]
  554aa4:	e3530000 	cmp	r3, #0	; 0x0
  554aa8:	ba00007b 	blt	554c9c <_ZN13ScriptManager9loadPropsEv+0x47c>
  554aac:	e1590005 	cmp	r9, r5
  554ab0:	1a000089 	bne	554cdc <_ZN13ScriptManager9loadPropsEv+0x4bc>
  554ab4:	e289900c 	add	r9, r9, #12	; 0xc
  554ab8:	e24aa00c 	sub	sl, sl, #12	; 0xc
  554abc:	e15a0005 	cmp	sl, r5
  554ac0:	1a00007c 	bne	554cb8 <_ZN13ScriptManager9loadPropsEv+0x498>
  554ac4:	e5849004 	str	r9, [r4, #4]
  554ac8:	e594a008 	ldr	sl, [r4, #8]
  554acc:	e59d9048 	ldr	r9, [sp, #72]
  554ad0:	e15a0009 	cmp	sl, r9
  554ad4:	0a00000b 	beq	554b08 <_ZN13ScriptManager9loadPropsEv+0x2e8>
  554ad8:	e249900c 	sub	r9, r9, #12	; 0xc
  554adc:	e5993008 	ldr	r3, [r9, #8]
  554ae0:	e3530000 	cmp	r3, #0	; 0x0
  554ae4:	ba000065 	blt	554c80 <_ZN13ScriptManager9loadPropsEv+0x460>
  554ae8:	e1590005 	cmp	r9, r5
  554aec:	1a00007f 	bne	554cf0 <_ZN13ScriptManager9loadPropsEv+0x4d0>
  554af0:	e289900c 	add	r9, r9, #12	; 0xc
  554af4:	e24aa00c 	sub	sl, sl, #12	; 0xc
  554af8:	e15a0005 	cmp	sl, r5
  554afc:	1a000092 	bne	554d4c <_ZN13ScriptManager9loadPropsEv+0x52c>
  554b00:	e5849008 	str	r9, [r4, #8]
  554b04:	e59da048 	ldr	sl, [sp, #72]
  554b08:	e24aa00c 	sub	sl, sl, #12	; 0xc
  554b0c:	e15a0005 	cmp	sl, r5
  554b10:	1a000084 	bne	554d28 <_ZN13ScriptManager9loadPropsEv+0x508>
  554b14:	e59d4044 	ldr	r4, [sp, #68]
  554b18:	e244400c 	sub	r4, r4, #12	; 0xc
  554b1c:	e1540005 	cmp	r4, r5
  554b20:	1a000077 	bne	554d04 <_ZN13ScriptManager9loadPropsEv+0x4e4>
  554b24:	e59d4040 	ldr	r4, [sp, #64]
  554b28:	e3540000 	cmp	r4, #0	; 0x0
  554b2c:	0a00000f 	beq	554b70 <_ZN13ScriptManager9loadPropsEv+0x350>
  554b30:	e5943000 	ldr	r3, [r4]
  554b34:	e3a01001 	mov	r1, #1	; 0x1
  554b38:	e513900c 	ldr	r9, [r3, #-12]
  554b3c:	e084a009 	add	sl, r4, r9
  554b40:	e28a0004 	add	r0, sl, #4	; 0x4
  554b44:	ebf8c84b 	bl	386c78 <__aeabi_uwrite8+0x648>
  554b48:	e3500000 	cmp	r0, #0	; 0x0
  554b4c:	1a000007 	bne	554b70 <_ZN13ScriptManager9loadPropsEv+0x350>
  554b50:	e1a0000a 	mov	r0, sl
  554b54:	e7943009 	ldr	r3, [r4, r9]
  554b58:	e1a0e00f 	mov	lr, pc
  554b5c:	e593f008 	ldr	pc, [r3, #8]
  554b60:	e7943009 	ldr	r3, [r4, r9]
  554b64:	e1a0000a 	mov	r0, sl
  554b68:	e1a0e00f 	mov	lr, pc
  554b6c:	e593f004 	ldr	pc, [r3, #4]
  554b70:	e59d4050 	ldr	r4, [sp, #80]
  554b74:	e3540000 	cmp	r4, #0	; 0x0
  554b78:	0a00000f 	beq	554bbc <_ZN13ScriptManager9loadPropsEv+0x39c>
  554b7c:	e5943000 	ldr	r3, [r4]
  554b80:	e3a01001 	mov	r1, #1	; 0x1
  554b84:	e513900c 	ldr	r9, [r3, #-12]
  554b88:	e084a009 	add	sl, r4, r9
  554b8c:	e28a0004 	add	r0, sl, #4	; 0x4
  554b90:	ebf8c838 	bl	386c78 <__aeabi_uwrite8+0x648>
  554b94:	e3500000 	cmp	r0, #0	; 0x0
  554b98:	1a000007 	bne	554bbc <_ZN13ScriptManager9loadPropsEv+0x39c>
  554b9c:	e1a0000a 	mov	r0, sl
  554ba0:	e7943009 	ldr	r3, [r4, r9]
  554ba4:	e1a0e00f 	mov	lr, pc
  554ba8:	e593f008 	ldr	pc, [r3, #8]
  554bac:	e7943009 	ldr	r3, [r4, r9]
  554bb0:	e1a0000a 	mov	r0, sl
  554bb4:	e1a0e00f 	mov	lr, pc
  554bb8:	e593f004 	ldr	pc, [r3, #4]
  554bbc:	e59d3054 	ldr	r3, [sp, #84]
  554bc0:	e2888001 	add	r8, r8, #1	; 0x1
  554bc4:	e287700c 	add	r7, r7, #12	; 0xc
  554bc8:	e1530008 	cmp	r3, r8
  554bcc:	caffff7b 	bgt	5549c0 <_ZN13ScriptManager9loadPropsEv+0x1a0>
  554bd0:	e59d201c 	ldr	r2, [sp, #28]
  554bd4:	e28d1058 	add	r1, sp, #88	; 0x58
  554bd8:	e7963002 	ldr	r3, [r6, r2]
  554bdc:	e5933000 	ldr	r3, [r3]
  554be0:	e1a00003 	mov	r0, r3
  554be4:	e5933000 	ldr	r3, [r3]
  554be8:	e1a0e00f 	mov	lr, pc
  554bec:	e593f014 	ldr	pc, [r3, #20]
  554bf0:	e59d1020 	ldr	r1, [sp, #32]
  554bf4:	e59d403c 	ldr	r4, [sp, #60]
  554bf8:	e244400c 	sub	r4, r4, #12	; 0xc
  554bfc:	e7963001 	ldr	r3, [r6, r1]
  554c00:	e1540005 	cmp	r4, r5
  554c04:	e2833008 	add	r3, r3, #8	; 0x8
  554c08:	e58d3030 	str	r3, [sp, #48]
  554c0c:	1a000069 	bne	554db8 <_ZN13ScriptManager9loadPropsEv+0x598>
  554c10:	e59d4038 	ldr	r4, [sp, #56]
  554c14:	e244400c 	sub	r4, r4, #12	; 0xc
  554c18:	e1540005 	cmp	r4, r5
  554c1c:	1a00005c 	bne	554d94 <_ZN13ScriptManager9loadPropsEv+0x574>
  554c20:	e59d4034 	ldr	r4, [sp, #52]
  554c24:	e244400c 	sub	r4, r4, #12	; 0xc
  554c28:	e1540005 	cmp	r4, r5
  554c2c:	1a00004f 	bne	554d70 <_ZN13ScriptManager9loadPropsEv+0x550>
  554c30:	e28dd064 	add	sp, sp, #100	; 0x64
  554c34:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  554c38:	e1a0000a 	mov	r0, sl
  554c3c:	ebf8709d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  554c40:	e3500000 	cmp	r0, #0	; 0x0
  554c44:	0affff66 	beq	5549e4 <_ZN13ScriptManager9loadPropsEv+0x1c4>
  554c48:	e59d300c 	ldr	r3, [sp, #12]
  554c4c:	e1a01009 	mov	r1, r9
  554c50:	e796b003 	ldr	fp, [r6, r3]
  554c54:	e1a0000b 	mov	r0, fp
  554c58:	ebfc5ee5 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  554c5c:	e1a0000a 	mov	r0, sl
  554c60:	ebf87142 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  554c64:	e59d2028 	ldr	r2, [sp, #40]
  554c68:	e59d302c 	ldr	r3, [sp, #44]
  554c6c:	e1a0000b 	mov	r0, fp
  554c70:	e7961002 	ldr	r1, [r6, r2]
  554c74:	e7962003 	ldr	r2, [r6, r3]
  554c78:	ebf86f68 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  554c7c:	eaffff58 	b	5549e4 <_ZN13ScriptManager9loadPropsEv+0x1c4>
  554c80:	e1a00009 	mov	r0, r9
  554c84:	e59d1024 	ldr	r1, [sp, #36]
  554c88:	e3a02000 	mov	r2, #0	; 0x0
  554c8c:	ebfad64b 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  554c90:	e594a008 	ldr	sl, [r4, #8]
  554c94:	e1a09000 	mov	r9, r0
  554c98:	eaffff95 	b	554af4 <_ZN13ScriptManager9loadPropsEv+0x2d4>
  554c9c:	e1a00009 	mov	r0, r9
  554ca0:	e59d1024 	ldr	r1, [sp, #36]
  554ca4:	e3a02000 	mov	r2, #0	; 0x0
  554ca8:	ebfad644 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  554cac:	e594a004 	ldr	sl, [r4, #4]
  554cb0:	e1a09000 	mov	r9, r0
  554cb4:	eaffff7f 	b	554ab8 <_ZN13ScriptManager9loadPropsEv+0x298>
  554cb8:	e28a0008 	add	r0, sl, #8	; 0x8
  554cbc:	e3e01000 	mvn	r1, #0	; 0x0
  554cc0:	eb1cbc86 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554cc4:	e3500000 	cmp	r0, #0	; 0x0
  554cc8:	caffff7d 	bgt	554ac4 <_ZN13ScriptManager9loadPropsEv+0x2a4>
  554ccc:	e1a0000a 	mov	r0, sl
  554cd0:	e3a01000 	mov	r1, #0	; 0x0
  554cd4:	ebf8dda9 	bl	38c380 <_Z10CustomFreePvi>
  554cd8:	eaffff79 	b	554ac4 <_ZN13ScriptManager9loadPropsEv+0x2a4>
  554cdc:	e2890008 	add	r0, r9, #8	; 0x8
  554ce0:	e3a01001 	mov	r1, #1	; 0x1
  554ce4:	eb1cbcc6 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  554ce8:	e594a004 	ldr	sl, [r4, #4]
  554cec:	eaffff70 	b	554ab4 <_ZN13ScriptManager9loadPropsEv+0x294>
  554cf0:	e2890008 	add	r0, r9, #8	; 0x8
  554cf4:	e3a01001 	mov	r1, #1	; 0x1
  554cf8:	eb1cbcc1 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  554cfc:	e594a008 	ldr	sl, [r4, #8]
  554d00:	eaffff7a 	b	554af0 <_ZN13ScriptManager9loadPropsEv+0x2d0>
  554d04:	e2840008 	add	r0, r4, #8	; 0x8
  554d08:	e3e01000 	mvn	r1, #0	; 0x0
  554d0c:	eb1cbc73 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554d10:	e3500000 	cmp	r0, #0	; 0x0
  554d14:	caffff82 	bgt	554b24 <_ZN13ScriptManager9loadPropsEv+0x304>
  554d18:	e1a00004 	mov	r0, r4
  554d1c:	e3a01000 	mov	r1, #0	; 0x0
  554d20:	ebf8dd96 	bl	38c380 <_Z10CustomFreePvi>
  554d24:	eaffff7e 	b	554b24 <_ZN13ScriptManager9loadPropsEv+0x304>
  554d28:	e28a0008 	add	r0, sl, #8	; 0x8
  554d2c:	e3e01000 	mvn	r1, #0	; 0x0
  554d30:	eb1cbc6a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554d34:	e3500000 	cmp	r0, #0	; 0x0
  554d38:	caffff75 	bgt	554b14 <_ZN13ScriptManager9loadPropsEv+0x2f4>
  554d3c:	e1a0000a 	mov	r0, sl
  554d40:	e3a01000 	mov	r1, #0	; 0x0
  554d44:	ebf8dd8d 	bl	38c380 <_Z10CustomFreePvi>
  554d48:	eaffff71 	b	554b14 <_ZN13ScriptManager9loadPropsEv+0x2f4>
  554d4c:	e28a0008 	add	r0, sl, #8	; 0x8
  554d50:	e3e01000 	mvn	r1, #0	; 0x0
  554d54:	eb1cbc61 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554d58:	e3500000 	cmp	r0, #0	; 0x0
  554d5c:	caffff67 	bgt	554b00 <_ZN13ScriptManager9loadPropsEv+0x2e0>
  554d60:	e1a0000a 	mov	r0, sl
  554d64:	e3a01000 	mov	r1, #0	; 0x0
  554d68:	ebf8dd84 	bl	38c380 <_Z10CustomFreePvi>
  554d6c:	eaffff63 	b	554b00 <_ZN13ScriptManager9loadPropsEv+0x2e0>
  554d70:	e2840008 	add	r0, r4, #8	; 0x8
  554d74:	e3e01000 	mvn	r1, #0	; 0x0
  554d78:	eb1cbc58 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554d7c:	e3500000 	cmp	r0, #0	; 0x0
  554d80:	caffffaa 	bgt	554c30 <_ZN13ScriptManager9loadPropsEv+0x410>
  554d84:	e1a00004 	mov	r0, r4
  554d88:	e3a01000 	mov	r1, #0	; 0x0
  554d8c:	ebf8dd7b 	bl	38c380 <_Z10CustomFreePvi>
  554d90:	eaffffa6 	b	554c30 <_ZN13ScriptManager9loadPropsEv+0x410>
  554d94:	e2840008 	add	r0, r4, #8	; 0x8
  554d98:	e3e01000 	mvn	r1, #0	; 0x0
  554d9c:	eb1cbc4f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554da0:	e3500000 	cmp	r0, #0	; 0x0
  554da4:	caffff9d 	bgt	554c20 <_ZN13ScriptManager9loadPropsEv+0x400>
  554da8:	e1a00004 	mov	r0, r4
  554dac:	e3a01000 	mov	r1, #0	; 0x0
  554db0:	ebf8dd72 	bl	38c380 <_Z10CustomFreePvi>
  554db4:	eaffff99 	b	554c20 <_ZN13ScriptManager9loadPropsEv+0x400>
  554db8:	e2840008 	add	r0, r4, #8	; 0x8
  554dbc:	e3e01000 	mvn	r1, #0	; 0x0
  554dc0:	eb1cbc46 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554dc4:	e3500000 	cmp	r0, #0	; 0x0
  554dc8:	caffff90 	bgt	554c10 <_ZN13ScriptManager9loadPropsEv+0x3f0>
  554dcc:	e1a00004 	mov	r0, r4
  554dd0:	e3a01000 	mov	r1, #0	; 0x0
  554dd4:	ebf8dd69 	bl	38c380 <_Z10CustomFreePvi>
  554dd8:	eaffff8c 	b	554c10 <_ZN13ScriptManager9loadPropsEv+0x3f0>
  554ddc:	00000dcc 	.word	0x00000dcc
  554de0:	00930c60 	.word	0x00930c60
  554de4:	00001260 	.word	0x00001260
  554de8:	000041b8 	.word	0x000041b8
  554dec:	007f7504 	.word	0x007f7504
  554df0:	007f7288 	.word	0x007f7288
  554df4:	00000f54 	.word	0x00000f54
  554df8:	00004470 	.word	0x00004470
  554dfc:	000045e4 	.word	0x000045e4
  554e00:	00001838 	.word	0x00001838
