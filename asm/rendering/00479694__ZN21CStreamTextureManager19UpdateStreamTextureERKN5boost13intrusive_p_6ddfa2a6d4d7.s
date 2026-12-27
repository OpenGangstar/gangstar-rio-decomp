/* _ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi
 * CStreamTextureManager::UpdateStreamTexture(boost::intrusive_ptr<glitch::video::CMaterial> const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14117
 * Address: 0x00479694  Size: 0x5ac
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 14117
 * Status: analysis listing
 */

00479694 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi>:
  479694:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  479698:	e1a06001 	mov	r6, r1
  47969c:	e24dd034 	sub	sp, sp, #52	; 0x34
  4796a0:	e3a03000 	mov	r3, #0	; 0x0
  4796a4:	e59f152c 	ldr	r1, [pc, #1324]	; 479bd8 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x544>
  4796a8:	e1a09000 	mov	r9, r0
  4796ac:	e58d2014 	str	r2, [sp, #20]
  4796b0:	e5964000 	ldr	r4, [r6]
  4796b4:	e08f1001 	add	r1, pc, r1
  4796b8:	e58d302c 	str	r3, [sp, #44]
  4796bc:	e1540003 	cmp	r4, r3
  4796c0:	e58d1004 	str	r1, [sp, #4]
  4796c4:	0a000122 	beq	479b54 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x4c0>
  4796c8:	e5940004 	ldr	r0, [r4, #4]
  4796cc:	e3500000 	cmp	r0, #0	; 0x0
  4796d0:	0a000129 	beq	479b7c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x4e8>
  4796d4:	e3a03001 	mov	r3, #1	; 0x1
  4796d8:	e3a01002 	mov	r1, #2	; 0x2
  4796dc:	e3a02000 	mov	r2, #0	; 0x0
  4796e0:	eb0b52ae 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  4796e4:	e5963000 	ldr	r3, [r6]
  4796e8:	e3530000 	cmp	r3, #0	; 0x0
  4796ec:	e6ef4070 	uxtb	r4, r0
  4796f0:	0a00012b 	beq	479ba4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x510>
  4796f4:	e28d702c 	add	r7, sp, #44	; 0x2c
  4796f8:	e1a00003 	mov	r0, r3
  4796fc:	e3a02000 	mov	r2, #0	; 0x0
  479700:	e1a03007 	mov	r3, r7
  479704:	e1a01004 	mov	r1, r4
  479708:	e289c094 	add	ip, r9, #148	; 0x94
  47970c:	e58dc010 	str	ip, [sp, #16]
  479710:	eb0c3312 	bl	786360 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  479714:	e59f34c0 	ldr	r3, [pc, #1216]	; 479bdc <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x548>
  479718:	e59f24c0 	ldr	r2, [pc, #1216]	; 479be0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x54c>
  47971c:	e08f3003 	add	r3, pc, r3
  479720:	e2833001 	add	r3, r3, #1	; 0x1
  479724:	e58d3018 	str	r3, [sp, #24]
  479728:	e59f34b4 	ldr	r3, [pc, #1204]	; 479be4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x550>
  47972c:	e08f2002 	add	r2, pc, r2
  479730:	e58d201c 	str	r2, [sp, #28]
  479734:	e08f3003 	add	r3, pc, r3
  479738:	e58d3008 	str	r3, [sp, #8]
  47973c:	e59f34a4 	ldr	r3, [pc, #1188]	; 479be8 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x554>
  479740:	e08f3003 	add	r3, pc, r3
  479744:	e58d300c 	str	r3, [sp, #12]
  479748:	e59d302c 	ldr	r3, [sp, #44]
  47974c:	e3530000 	cmp	r3, #0	; 0x0
  479750:	0a0000f2 	beq	479b20 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x48c>
  479754:	e1d353b4 	ldrh	r5, [r3, #52]
  479758:	ebfc5f9a 	bl	3915c8 <_Z14GetVideoDriverv>
  47975c:	e1a01005 	mov	r1, r5
  479760:	e59000c8 	ldr	r0, [r0, #200]
  479764:	eb0b8311 	bl	75a3b0 <_ZNK6glitch5video15CTextureManager18getTextureFileNameEt>
  479768:	e250b000 	subs	fp, r0, #0	; 0x0
  47976c:	0a0000f5 	beq	479b48 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x4b4>
  479770:	ebfbdb7b 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  479774:	e08b0000 	add	r0, fp, r0
  479778:	e15b0000 	cmp	fp, r0
  47977c:	0a0000eb 	beq	479b30 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x49c>
  479780:	e06b5000 	rsb	r5, fp, r0
  479784:	e3750113 	cmn	r5, #-1073741820	; 0xc0000004
  479788:	8a00010f 	bhi	479bcc <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x538>
  47978c:	e285301d 	add	r3, r5, #29	; 0x1d
  479790:	e285000d 	add	r0, r5, #13	; 0xd
  479794:	e3550000 	cmp	r5, #0	; 0x0
  479798:	13530a01 	cmpne	r3, #4096	; 0x1000
  47979c:	91a08005 	movls	r8, r5
  4797a0:	9a000008 	bls	4797c8 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x134>
  4797a4:	e1a03a03 	lsl	r3, r3, #20
  4797a8:	e2858a01 	add	r8, r5, #4096	; 0x1000
  4797ac:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  4797b0:	e1a03a23 	lsr	r3, r3, #20
  4797b4:	e0633008 	rsb	r3, r3, r8
  4797b8:	e1530002 	cmp	r3, r2
  4797bc:	31a08003 	movcc	r8, r3
  4797c0:	21a08002 	movcs	r8, r2
  4797c4:	e288000d 	add	r0, r8, #13	; 0xd
  4797c8:	ebfc4ae6 	bl	38c368 <_Z11CustomAllocj>
  4797cc:	e3550001 	cmp	r5, #1	; 0x1
  4797d0:	e3a03000 	mov	r3, #0	; 0x0
  4797d4:	e5808004 	str	r8, [r0, #4]
  4797d8:	e1a0a000 	mov	sl, r0
  4797dc:	e280800c 	add	r8, r0, #12	; 0xc
  4797e0:	e5803008 	str	r3, [r0, #8]
  4797e4:	0a0000af 	beq	479aa8 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x414>
  4797e8:	e1a0100b 	mov	r1, fp
  4797ec:	e1a00008 	mov	r0, r8
  4797f0:	e1a02005 	mov	r2, r5
  4797f4:	ebfbddee 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4797f8:	e59f33ec 	ldr	r3, [pc, #1004]	; 479bec <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x558>
  4797fc:	e58d3000 	str	r3, [sp]
  479800:	e3a03000 	mov	r3, #0	; 0x0
  479804:	e58a5000 	str	r5, [sl]
  479808:	e58a3008 	str	r3, [sl, #8]
  47980c:	e7c83005 	strb	r3, [r8, r5]
  479810:	e58d8028 	str	r8, [sp, #40]
  479814:	e518a00c 	ldr	sl, [r8, #-12]
  479818:	e35a0004 	cmp	sl, #4	; 0x4
  47981c:	9a0000ac 	bls	479ad4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x440>
  479820:	e24aa005 	sub	sl, sl, #5	; 0x5
  479824:	e3a05000 	mov	r5, #0	; 0x0
  479828:	ea000001 	b	479834 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x1a0>
  47982c:	e15a0005 	cmp	sl, r5
  479830:	3a0000a7 	bcc	479ad4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x440>
  479834:	e0d830d1 	ldrsb	r3, [r8], #1
  479838:	e2855001 	add	r5, r5, #1	; 0x1
  47983c:	e3530061 	cmp	r3, #97	; 0x61
  479840:	1afffff9 	bne	47982c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x198>
  479844:	e1a00008 	mov	r0, r8
  479848:	e59d1018 	ldr	r1, [sp, #24]
  47984c:	e3a02004 	mov	r2, #4	; 0x4
  479850:	ebfbdd2f 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  479854:	e3500000 	cmp	r0, #0	; 0x0
  479858:	1afffff3 	bne	47982c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x198>
  47985c:	e59d0010 	ldr	r0, [sp, #16]
  479860:	eb120677 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  479864:	e59900c4 	ldr	r0, [r9, #196]
  479868:	e59910c8 	ldr	r1, [r9, #200]
  47986c:	e59d202c 	ldr	r2, [sp, #44]
  479870:	eb005c23 	bl	490904 <_ZSt7find_ifIN9__gnu_cxx17__normal_iteratorIPP14CStreamTextureSt6vectorIS3_13GameAllocatorIS3_EEEE12correspondToET_SB_SB_T0_>
  479874:	e59930c8 	ldr	r3, [r9, #200]
  479878:	e1530000 	cmp	r3, r0
  47987c:	0a000007 	beq	4798a0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x20c>
  479880:	e59dc014 	ldr	ip, [sp, #20]
  479884:	e35c0000 	cmp	ip, #0	; 0x0
  479888:	1a000089 	bne	479ab4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x420>
  47988c:	e5901000 	ldr	r1, [r0]
  479890:	e1a02006 	mov	r2, r6
  479894:	e1a00009 	mov	r0, r9
  479898:	e1a03004 	mov	r3, r4
  47989c:	eb0003aa 	bl	47a74c <_ZN21CStreamTextureManager24AddHighResTexturesToLoadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh>
  4798a0:	e59d0010 	ldr	r0, [sp, #16]
  4798a4:	eb12066e 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  4798a8:	e59d502c 	ldr	r5, [sp, #44]
  4798ac:	e3a03000 	mov	r3, #0	; 0x0
  4798b0:	e58d302c 	str	r3, [sp, #44]
  4798b4:	e1550003 	cmp	r5, r3
  4798b8:	0a000008 	beq	4798e0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x24c>
  4798bc:	e2850004 	add	r0, r5, #4	; 0x4
  4798c0:	e3a01001 	mov	r1, #1	; 0x1
  4798c4:	ebfc34eb 	bl	386c78 <__aeabi_uwrite8+0x648>
  4798c8:	e3500000 	cmp	r0, #0	; 0x0
  4798cc:	1a000067 	bne	479a70 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x3dc>
  4798d0:	e1a00005 	mov	r0, r5
  4798d4:	e5953000 	ldr	r3, [r5]
  4798d8:	e1a0e00f 	mov	lr, pc
  4798dc:	e593f004 	ldr	pc, [r3, #4]
  4798e0:	e35400ff 	cmp	r4, #255	; 0xff
  4798e4:	0a000007 	beq	479908 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x274>
  4798e8:	e59fa300 	ldr	sl, [pc, #768]	; 479bf0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x55c>
  4798ec:	e59fb300 	ldr	fp, [pc, #768]	; 479bf4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x560>
  4798f0:	e59f8300 	ldr	r8, [pc, #768]	; 479bf8 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x564>
  4798f4:	e08fa00a 	add	sl, pc, sl
  4798f8:	e08fb00b 	add	fp, pc, fp
  4798fc:	e59d302c 	ldr	r3, [sp, #44]
  479900:	e3530000 	cmp	r3, #0	; 0x0
  479904:	0a00000e 	beq	479944 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x2b0>
  479908:	e89d0006 	ldm	sp, {r1, r2}
  47990c:	e59d5028 	ldr	r5, [sp, #40]
  479910:	e7923001 	ldr	r3, [r2, r1]
  479914:	e245500c 	sub	r5, r5, #12	; 0xc
  479918:	e1550003 	cmp	r5, r3
  47991c:	0affff89 	beq	479748 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0xb4>
  479920:	e2850008 	add	r0, r5, #8	; 0x8
  479924:	e3e01000 	mvn	r1, #0	; 0x0
  479928:	eb20296c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  47992c:	e3500000 	cmp	r0, #0	; 0x0
  479930:	caffff84 	bgt	479748 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0xb4>
  479934:	e1a00005 	mov	r0, r5
  479938:	e3a01000 	mov	r1, #0	; 0x0
  47993c:	ebfc4a8f 	bl	38c380 <_Z10CustomFreePvi>
  479940:	eaffff80 	b	479748 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0xb4>
  479944:	e5965000 	ldr	r5, [r6]
  479948:	e3550000 	cmp	r5, #0	; 0x0
  47994c:	1a000005 	bne	479968 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x2d4>
  479950:	e59d0008 	ldr	r0, [sp, #8]
  479954:	e3a010a6 	mov	r1, #166	; 0xa6
  479958:	e1a0200a 	mov	r2, sl
  47995c:	e1a0300b 	mov	r3, fp
  479960:	ebfbde86 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  479964:	e5965000 	ldr	r5, [r6]
  479968:	e5950004 	ldr	r0, [r5, #4]
  47996c:	e2844001 	add	r4, r4, #1	; 0x1
  479970:	e3500000 	cmp	r0, #0	; 0x0
  479974:	0a00002b 	beq	479a28 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x394>
  479978:	e1a02004 	mov	r2, r4
  47997c:	e3a01002 	mov	r1, #2	; 0x2
  479980:	e3a03001 	mov	r3, #1	; 0x1
  479984:	eb0b5205 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  479988:	e6ef4070 	uxtb	r4, r0
  47998c:	e35400ff 	cmp	r4, #255	; 0xff
  479990:	0a000007 	beq	4799b4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x320>
  479994:	e5960000 	ldr	r0, [r6]
  479998:	e3500000 	cmp	r0, #0	; 0x0
  47999c:	0a000029 	beq	479a48 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x3b4>
  4799a0:	e1a01004 	mov	r1, r4
  4799a4:	e3a02000 	mov	r2, #0	; 0x0
  4799a8:	e1a03007 	mov	r3, r7
  4799ac:	eb0c326b 	bl	786360 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  4799b0:	eaffffd1 	b	4798fc <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x268>
  4799b4:	e59d502c 	ldr	r5, [sp, #44]
  4799b8:	e3a03000 	mov	r3, #0	; 0x0
  4799bc:	e58d302c 	str	r3, [sp, #44]
  4799c0:	e1550003 	cmp	r5, r3
  4799c4:	0affffcf 	beq	479908 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x274>
  4799c8:	e2850004 	add	r0, r5, #4	; 0x4
  4799cc:	e3a01001 	mov	r1, #1	; 0x1
  4799d0:	ebfc34a8 	bl	386c78 <__aeabi_uwrite8+0x648>
  4799d4:	e3500000 	cmp	r0, #0	; 0x0
  4799d8:	1a000004 	bne	4799f0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x35c>
  4799dc:	e1a00005 	mov	r0, r5
  4799e0:	e5953000 	ldr	r3, [r5]
  4799e4:	e1a0e00f 	mov	lr, pc
  4799e8:	e593f004 	ldr	pc, [r3, #4]
  4799ec:	eaffffc5 	b	479908 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x274>
  4799f0:	e5951004 	ldr	r1, [r5, #4]
  4799f4:	e3510001 	cmp	r1, #1	; 0x1
  4799f8:	1affffc2 	bne	479908 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x274>
  4799fc:	e5950050 	ldr	r0, [r5, #80]
  479a00:	e3500000 	cmp	r0, #0	; 0x0
  479a04:	e58d0024 	str	r0, [sp, #36]
  479a08:	0a000001 	beq	479a14 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x380>
  479a0c:	e2800004 	add	r0, r0, #4	; 0x4
  479a10:	ebfc348a 	bl	386c40 <__aeabi_uwrite8+0x610>
  479a14:	e1a00005 	mov	r0, r5
  479a18:	eb0b97c8 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  479a1c:	e28d0024 	add	r0, sp, #36	; 0x24
  479a20:	ebfdebe1 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  479a24:	eaffffb7 	b	479908 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x274>
  479a28:	e59f31cc 	ldr	r3, [pc, #460]	; 479bfc <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x568>
  479a2c:	e3a010a6 	mov	r1, #166	; 0xa6
  479a30:	e59d000c 	ldr	r0, [sp, #12]
  479a34:	e08f2008 	add	r2, pc, r8
  479a38:	e08f3003 	add	r3, pc, r3
  479a3c:	ebfbde4f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  479a40:	e5950004 	ldr	r0, [r5, #4]
  479a44:	eaffffcb 	b	479978 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x2e4>
  479a48:	e59f01b0 	ldr	r0, [pc, #432]	; 479c00 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x56c>
  479a4c:	e3a010a6 	mov	r1, #166	; 0xa6
  479a50:	e59f21ac 	ldr	r2, [pc, #428]	; 479c04 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x570>
  479a54:	e59f31ac 	ldr	r3, [pc, #428]	; 479c08 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x574>
  479a58:	e08f0000 	add	r0, pc, r0
  479a5c:	e08f2002 	add	r2, pc, r2
  479a60:	e08f3003 	add	r3, pc, r3
  479a64:	ebfbde45 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  479a68:	e5960000 	ldr	r0, [r6]
  479a6c:	eaffffcb 	b	4799a0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x30c>
  479a70:	e5951004 	ldr	r1, [r5, #4]
  479a74:	e3510001 	cmp	r1, #1	; 0x1
  479a78:	1affff98 	bne	4798e0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x24c>
  479a7c:	e5950050 	ldr	r0, [r5, #80]
  479a80:	e3500000 	cmp	r0, #0	; 0x0
  479a84:	e58d0024 	str	r0, [sp, #36]
  479a88:	0a000001 	beq	479a94 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x400>
  479a8c:	e2800004 	add	r0, r0, #4	; 0x4
  479a90:	ebfc346a 	bl	386c40 <__aeabi_uwrite8+0x610>
  479a94:	e1a00005 	mov	r0, r5
  479a98:	eb0b97a8 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  479a9c:	e28d0024 	add	r0, sp, #36	; 0x24
  479aa0:	ebfdebc1 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  479aa4:	eaffff8d 	b	4798e0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x24c>
  479aa8:	e5db3000 	ldrb	r3, [fp]
  479aac:	e5c0300c 	strb	r3, [r0, #12]
  479ab0:	eaffff50 	b	4797f8 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x164>
  479ab4:	e35c0001 	cmp	ip, #1	; 0x1
  479ab8:	1affff78 	bne	4798a0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x20c>
  479abc:	e5901000 	ldr	r1, [r0]
  479ac0:	e1a02006 	mov	r2, r6
  479ac4:	e1a00009 	mov	r0, r9
  479ac8:	e1a03004 	mov	r3, r4
  479acc:	eb00036f 	bl	47a890 <_ZN21CStreamTextureManager26AddHighResTexturesToUnloadER14CStreamTextureRKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh>
  479ad0:	eaffff72 	b	4798a0 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x20c>
  479ad4:	e28d5028 	add	r5, sp, #40	; 0x28
  479ad8:	e59d101c 	ldr	r1, [sp, #28]
  479adc:	e1a00005 	mov	r0, r5
  479ae0:	eb009f57 	bl	4a1844 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3da4>
  479ae4:	e3700001 	cmn	r0, #1	; 0x1
  479ae8:	1affff5b 	bne	47985c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x1c8>
  479aec:	e59f1118 	ldr	r1, [pc, #280]	; 479c0c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x578>
  479af0:	e1a00005 	mov	r0, r5
  479af4:	e08f1001 	add	r1, pc, r1
  479af8:	eb009f51 	bl	4a1844 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3da4>
  479afc:	e3700001 	cmn	r0, #1	; 0x1
  479b00:	1affff55 	bne	47985c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x1c8>
  479b04:	e59f1104 	ldr	r1, [pc, #260]	; 479c10 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x57c>
  479b08:	e1a00005 	mov	r0, r5
  479b0c:	e08f1001 	add	r1, pc, r1
  479b10:	eb009f4b 	bl	4a1844 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3da4>
  479b14:	e3700001 	cmn	r0, #1	; 0x1
  479b18:	1affff4f 	bne	47985c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x1c8>
  479b1c:	eaffff61 	b	4798a8 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x214>
  479b20:	e1a00007 	mov	r0, r7
  479b24:	ebfdeba0 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  479b28:	e28dd034 	add	sp, sp, #52	; 0x34
  479b2c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  479b30:	e59f10b4 	ldr	r1, [pc, #180]	; 479bec <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x558>
  479b34:	e59d2004 	ldr	r2, [sp, #4]
  479b38:	e58d1000 	str	r1, [sp]
  479b3c:	e7928001 	ldr	r8, [r2, r1]
  479b40:	e288800c 	add	r8, r8, #12	; 0xc
  479b44:	eaffff31 	b	479810 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x17c>
  479b48:	e59f00c4 	ldr	r0, [pc, #196]	; 479c14 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x580>
  479b4c:	e08f0000 	add	r0, pc, r0
  479b50:	eb1eff0f 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  479b54:	e59f00bc 	ldr	r0, [pc, #188]	; 479c18 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x584>
  479b58:	e3a010a6 	mov	r1, #166	; 0xa6
  479b5c:	e59f20b8 	ldr	r2, [pc, #184]	; 479c1c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x588>
  479b60:	e59f30b8 	ldr	r3, [pc, #184]	; 479c20 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x58c>
  479b64:	e08f0000 	add	r0, pc, r0
  479b68:	e08f2002 	add	r2, pc, r2
  479b6c:	e08f3003 	add	r3, pc, r3
  479b70:	ebfbde02 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  479b74:	e5964000 	ldr	r4, [r6]
  479b78:	eafffed2 	b	4796c8 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x34>
  479b7c:	e59f00a0 	ldr	r0, [pc, #160]	; 479c24 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x590>
  479b80:	e3a010a6 	mov	r1, #166	; 0xa6
  479b84:	e59f209c 	ldr	r2, [pc, #156]	; 479c28 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x594>
  479b88:	e59f309c 	ldr	r3, [pc, #156]	; 479c2c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x598>
  479b8c:	e08f0000 	add	r0, pc, r0
  479b90:	e08f2002 	add	r2, pc, r2
  479b94:	e08f3003 	add	r3, pc, r3
  479b98:	ebfbddf8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  479b9c:	e5940004 	ldr	r0, [r4, #4]
  479ba0:	eafffecb 	b	4796d4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x40>
  479ba4:	e59f0084 	ldr	r0, [pc, #132]	; 479c30 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x59c>
  479ba8:	e3a010a6 	mov	r1, #166	; 0xa6
  479bac:	e59f2080 	ldr	r2, [pc, #128]	; 479c34 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x5a0>
  479bb0:	e59f3080 	ldr	r3, [pc, #128]	; 479c38 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x5a4>
  479bb4:	e08f0000 	add	r0, pc, r0
  479bb8:	e08f2002 	add	r2, pc, r2
  479bbc:	e08f3003 	add	r3, pc, r3
  479bc0:	ebfbddee 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  479bc4:	e5963000 	ldr	r3, [r6]
  479bc8:	eafffec9 	b	4796f4 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x60>
  479bcc:	e59f0068 	ldr	r0, [pc, #104]	; 479c3c <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi+0x5a8>
  479bd0:	e08f0000 	add	r0, pc, r0
  479bd4:	eb1efe55 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  479bd8:	00a0bdf0 	.word	0x00a0bdf0
  479bdc:	008bf0e0 	.word	0x008bf0e0
  479be0:	008bf0d8 	.word	0x008bf0d8
  479be4:	008b0660 	.word	0x008b0660
  479be8:	008b0654 	.word	0x008b0654
  479bec:	000041b8 	.word	0x000041b8
  479bf0:	008bfe40 	.word	0x008bfe40
  479bf4:	008b04d8 	.word	0x008b04d8
  479bf8:	008bfb20 	.word	0x008bfb20
  479bfc:	008b0398 	.word	0x008b0398
  479c00:	008b033c 	.word	0x008b033c
  479c04:	008bfcd8 	.word	0x008bfcd8
  479c08:	008b0370 	.word	0x008b0370
  479c0c:	008beb84 	.word	0x008beb84
  479c10:	008bed00 	.word	0x008bed00
  479c14:	008b47b4 	.word	0x008b47b4
  479c18:	008b0230 	.word	0x008b0230
  479c1c:	008bfbcc 	.word	0x008bfbcc
  479c20:	008b0264 	.word	0x008b0264
  479c24:	008b0208 	.word	0x008b0208
  479c28:	008bf9c4 	.word	0x008bf9c4
  479c2c:	008b023c 	.word	0x008b023c
  479c30:	008b01e0 	.word	0x008b01e0
  479c34:	008bfb7c 	.word	0x008bfb7c
  479c38:	008b0214 	.word	0x008b0214
  479c3c:	008b470c 	.word	0x008b470c
