/* _ZN22RadioStationControllerC2EPKcS1_
 * RadioStationController::RadioStationController(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32817
 * Address: 0x0053d710  Size: 0x6d0
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 32817
 * Status: analysis listing
 */

0053d710 <_ZN22RadioStationControllerC2EPKcS1_>:
  53d710:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  53d714:	e24dde8d 	sub	sp, sp, #2256	; 0x8d0
  53d718:	e24dd004 	sub	sp, sp, #4	; 0x4
  53d71c:	e59f36a0 	ldr	r3, [pc, #1696]	; 53ddc4 <_ZN22RadioStationControllerC2EPKcS1_+0x6b4>
  53d720:	e1a07001 	mov	r7, r1
  53d724:	e59f169c 	ldr	r1, [pc, #1692]	; 53ddc8 <_ZN22RadioStationControllerC2EPKcS1_+0x6b8>
  53d728:	e08f3003 	add	r3, pc, r3
  53d72c:	e58d3010 	str	r3, [sp, #16]
  53d730:	e58d201c 	str	r2, [sp, #28]
  53d734:	e1a04000 	mov	r4, r0
  53d738:	e59d2010 	ldr	r2, [sp, #16]
  53d73c:	e3a05000 	mov	r5, #0	; 0x0
  53d740:	e59f3684 	ldr	r3, [pc, #1668]	; 53ddcc <_ZN22RadioStationControllerC2EPKcS1_+0x6bc>
  53d744:	e28d6030 	add	r6, sp, #48	; 0x30
  53d748:	e58d1018 	str	r1, [sp, #24]
  53d74c:	e246a00c 	sub	sl, r6, #12	; 0xc
  53d750:	e7920001 	ldr	r0, [r2, r1]
  53d754:	e792c003 	ldr	ip, [r2, r3]
  53d758:	e3a03002 	mov	r3, #2	; 0x2
  53d75c:	e59f166c 	ldr	r1, [pc, #1644]	; 53ddd0 <_ZN22RadioStationControllerC2EPKcS1_+0x6c0>
  53d760:	e3a02014 	mov	r2, #20	; 0x14
  53d764:	e59ce004 	ldr	lr, [ip, #4]
  53d768:	e08f1001 	add	r1, pc, r1
  53d76c:	e59c8000 	ldr	r8, [ip]
  53d770:	e59c9008 	ldr	r9, [ip, #8]
  53d774:	e08ec008 	add	ip, lr, r8
  53d778:	e590e000 	ldr	lr, [r0]
  53d77c:	e08cc009 	add	ip, ip, r9
  53d780:	e5845000 	str	r5, [r4]
  53d784:	e584c03c 	str	ip, [r4, #60]
  53d788:	e1a0031c 	lsl	r0, ip, r3
  53d78c:	e5845004 	str	r5, [r4, #4]
  53d790:	e5845008 	str	r5, [r4, #8]
  53d794:	e584500c 	str	r5, [r4, #12]
  53d798:	e5845010 	str	r5, [r4, #16]
  53d79c:	e5845014 	str	r5, [r4, #20]
  53d7a0:	e5845018 	str	r5, [r4, #24]
  53d7a4:	e5845020 	str	r5, [r4, #32]
  53d7a8:	e5845024 	str	r5, [r4, #36]
  53d7ac:	e5845028 	str	r5, [r4, #40]
  53d7b0:	e584502c 	str	r5, [r4, #44]
  53d7b4:	e5845030 	str	r5, [r4, #48]
  53d7b8:	e5845034 	str	r5, [r4, #52]
  53d7bc:	e58de8cc 	str	lr, [sp, #2252]
  53d7c0:	ebf93ab9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53d7c4:	e594303c 	ldr	r3, [r4, #60]
  53d7c8:	e28d2e4b 	add	r2, sp, #1200	; 0x4b0
  53d7cc:	e1a01007 	mov	r1, r7
  53d7d0:	e2422004 	sub	r2, r2, #4	; 0x4
  53d7d4:	e28d7070 	add	r7, sp, #112	; 0x70
  53d7d8:	e58d2014 	str	r2, [sp, #20]
  53d7dc:	e5843044 	str	r3, [r4, #68]
  53d7e0:	e3a02001 	mov	r2, #1	; 0x1
  53d7e4:	e5845048 	str	r5, [r4, #72]
  53d7e8:	e2477004 	sub	r7, r7, #4	; 0x4
  53d7ec:	e5c4504c 	strb	r5, [r4, #76]
  53d7f0:	e59f85dc 	ldr	r8, [pc, #1500]	; 53ddd4 <_ZN22RadioStationControllerC2EPKcS1_+0x6c4>
  53d7f4:	e5840040 	str	r0, [r4, #64]
  53d7f8:	e59d0014 	ldr	r0, [sp, #20]
  53d7fc:	ebffe28d 	bl	536238 <_ZN9ResStreamC1EPKci>
  53d800:	e59d1014 	ldr	r1, [sp, #20]
  53d804:	e1a02005 	mov	r2, r5
  53d808:	e1a00007 	mov	r0, r7
  53d80c:	ebffde96 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  53d810:	e1a00007 	mov	r0, r7
  53d814:	ebffdef3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53d818:	e59d3010 	ldr	r3, [sp, #16]
  53d81c:	e1a0200a 	mov	r2, sl
  53d820:	e7938008 	ldr	r8, [r3, r8]
  53d824:	e288900c 	add	r9, r8, #12	; 0xc
  53d828:	e5840038 	str	r0, [r4, #56]
  53d82c:	e1a01000 	mov	r1, r0
  53d830:	e284002c 	add	r0, r4, #44	; 0x2c
  53d834:	e58d8004 	str	r8, [sp, #4]
  53d838:	e58d5024 	str	r5, [sp, #36]
  53d83c:	e58d5028 	str	r5, [sp, #40]
  53d840:	e58d502c 	str	r5, [sp, #44]
  53d844:	e58d5030 	str	r5, [sp, #48]
  53d848:	e58d5034 	str	r5, [sp, #52]
  53d84c:	e58d5038 	str	r5, [sp, #56]
  53d850:	e58d903c 	str	r9, [sp, #60]
  53d854:	eb002cc7 	bl	548b78 <_ZNSt6vectorIN7Structs12RadioStationE13GameAllocatorIS1_EE6resizeEjS1_>
  53d858:	e59d803c 	ldr	r8, [sp, #60]
  53d85c:	e59d1004 	ldr	r1, [sp, #4]
  53d860:	e248800c 	sub	r8, r8, #12	; 0xc
  53d864:	e1580001 	cmp	r8, r1
  53d868:	1a00014b 	bne	53dd9c <_ZN22RadioStationControllerC2EPKcS1_+0x68c>
  53d86c:	e1a00006 	mov	r0, r6
  53d870:	e3a05000 	mov	r5, #0	; 0x0
  53d874:	ebfae137 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  53d878:	e1a0000a 	mov	r0, sl
  53d87c:	ebfae135 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  53d880:	e28d2050 	add	r2, sp, #80	; 0x50
  53d884:	e5941038 	ldr	r1, [r4, #56]
  53d888:	e2840020 	add	r0, r4, #32	; 0x20
  53d88c:	e242200c 	sub	r2, r2, #12	; 0xc
  53d890:	e58d5044 	str	r5, [sp, #68]
  53d894:	e58d5048 	str	r5, [sp, #72]
  53d898:	e58d504c 	str	r5, [sp, #76]
  53d89c:	e58d5050 	str	r5, [sp, #80]
  53d8a0:	e58d5054 	str	r5, [sp, #84]
  53d8a4:	e58d5058 	str	r5, [sp, #88]
  53d8a8:	eb002d0d 	bl	548ce4 <_ZNSt6vectorIN22RadioStationController8RadioUseE13GameAllocatorIS1_EE6resizeEjS1_>
  53d8ac:	e59d0050 	ldr	r0, [sp, #80]
  53d8b0:	e1500005 	cmp	r0, r5
  53d8b4:	0a000001 	beq	53d8c0 <_ZN22RadioStationControllerC2EPKcS1_+0x1b0>
  53d8b8:	e1a01005 	mov	r1, r5
  53d8bc:	ebf93aaf 	bl	38c380 <_Z10CustomFreePvi>
  53d8c0:	e59d0044 	ldr	r0, [sp, #68]
  53d8c4:	e3500000 	cmp	r0, #0	; 0x0
  53d8c8:	0a000001 	beq	53d8d4 <_ZN22RadioStationControllerC2EPKcS1_+0x1c4>
  53d8cc:	e3a01000 	mov	r1, #0	; 0x0
  53d8d0:	ebf93aaa 	bl	38c380 <_Z10CustomFreePvi>
  53d8d4:	e5943038 	ldr	r3, [r4, #56]
  53d8d8:	e3530000 	cmp	r3, #0	; 0x0
  53d8dc:	da00008a 	ble	53db0c <_ZN22RadioStationControllerC2EPKcS1_+0x3fc>
  53d8e0:	e3a08000 	mov	r8, #0	; 0x0
  53d8e4:	e28d2080 	add	r2, sp, #128	; 0x80
  53d8e8:	e1a0a008 	mov	sl, r8
  53d8ec:	e594502c 	ldr	r5, [r4, #44]
  53d8f0:	e2422004 	sub	r2, r2, #4	; 0x4
  53d8f4:	e28d3080 	add	r3, sp, #128	; 0x80
  53d8f8:	e58d2008 	str	r2, [sp, #8]
  53d8fc:	e58d300c 	str	r3, [sp, #12]
  53d900:	e1a00007 	mov	r0, r7
  53d904:	e1a0628a 	lsl	r6, sl, #5
  53d908:	ebffdeb6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53d90c:	e0855006 	add	r5, r5, r6
  53d910:	e59d2008 	ldr	r2, [sp, #8]
  53d914:	e58d907c 	str	r9, [sp, #124]
  53d918:	e1a01000 	mov	r1, r0
  53d91c:	e1a00005 	mov	r0, r5
  53d920:	ebfadf9f 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  53d924:	e59db07c 	ldr	fp, [sp, #124]
  53d928:	e59d1004 	ldr	r1, [sp, #4]
  53d92c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  53d930:	e151000b 	cmp	r1, fp
  53d934:	1a00010f 	bne	53dd78 <_ZN22RadioStationControllerC2EPKcS1_+0x668>
  53d938:	e5953000 	ldr	r3, [r5]
  53d93c:	e5952004 	ldr	r2, [r5, #4]
  53d940:	e0632002 	rsb	r2, r3, r2
  53d944:	e1b02122 	lsrs	r2, r2, #2
  53d948:	0a00000b 	beq	53d97c <_ZN22RadioStationControllerC2EPKcS1_+0x26c>
  53d94c:	e3a01000 	mov	r1, #0	; 0x0
  53d950:	e1a0b001 	mov	fp, r1
  53d954:	e0831101 	add	r1, r3, r1, lsl #2
  53d958:	e1a00007 	mov	r0, r7
  53d95c:	ebffdf3c 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53d960:	e5953000 	ldr	r3, [r5]
  53d964:	e5952004 	ldr	r2, [r5, #4]
  53d968:	e28bb001 	add	fp, fp, #1	; 0x1
  53d96c:	e1a0100b 	mov	r1, fp
  53d970:	e0632002 	rsb	r2, r3, r2
  53d974:	e15b0142 	cmp	fp, r2, asr #2
  53d978:	3afffff5 	bcc	53d954 <_ZN22RadioStationControllerC2EPKcS1_+0x244>
  53d97c:	e1a00007 	mov	r0, r7
  53d980:	e285b00c 	add	fp, r5, #12	; 0xc
  53d984:	ebffde97 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53d988:	e59d200c 	ldr	r2, [sp, #12]
  53d98c:	e58d9080 	str	r9, [sp, #128]
  53d990:	e1a01000 	mov	r1, r0
  53d994:	e1a0000b 	mov	r0, fp
  53d998:	ebfadf81 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  53d99c:	e59db080 	ldr	fp, [sp, #128]
  53d9a0:	e59d2004 	ldr	r2, [sp, #4]
  53d9a4:	e24bb00c 	sub	fp, fp, #12	; 0xc
  53d9a8:	e152000b 	cmp	r2, fp
  53d9ac:	1a0000e8 	bne	53dd54 <_ZN22RadioStationControllerC2EPKcS1_+0x644>
  53d9b0:	e595300c 	ldr	r3, [r5, #12]
  53d9b4:	e5952010 	ldr	r2, [r5, #16]
  53d9b8:	e0632002 	rsb	r2, r3, r2
  53d9bc:	e1b02122 	lsrs	r2, r2, #2
  53d9c0:	0a00000b 	beq	53d9f4 <_ZN22RadioStationControllerC2EPKcS1_+0x2e4>
  53d9c4:	e3a01000 	mov	r1, #0	; 0x0
  53d9c8:	e1a0b001 	mov	fp, r1
  53d9cc:	e0831101 	add	r1, r3, r1, lsl #2
  53d9d0:	e1a00007 	mov	r0, r7
  53d9d4:	ebffdf1e 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53d9d8:	e595300c 	ldr	r3, [r5, #12]
  53d9dc:	e5952010 	ldr	r2, [r5, #16]
  53d9e0:	e28bb001 	add	fp, fp, #1	; 0x1
  53d9e4:	e1a0100b 	mov	r1, fp
  53d9e8:	e0632002 	rsb	r2, r3, r2
  53d9ec:	e15b0142 	cmp	fp, r2, asr #2
  53d9f0:	3afffff5 	bcc	53d9cc <_ZN22RadioStationControllerC2EPKcS1_+0x2bc>
  53d9f4:	e2851018 	add	r1, r5, #24	; 0x18
  53d9f8:	e1a00007 	mov	r0, r7
  53d9fc:	ebffdf14 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53da00:	e1a00007 	mov	r0, r7
  53da04:	ebffde77 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53da08:	e585001c 	str	r0, [r5, #28]
  53da0c:	e594302c 	ldr	r3, [r4, #44]
  53da10:	e5940020 	ldr	r0, [r4, #32]
  53da14:	e0833006 	add	r3, r3, r6
  53da18:	e0800008 	add	r0, r0, r8
  53da1c:	e593200c 	ldr	r2, [r3, #12]
  53da20:	e5933010 	ldr	r3, [r3, #16]
  53da24:	e0622003 	rsb	r2, r2, r3
  53da28:	e1a01142 	asr	r1, r2, #2
  53da2c:	eb004333 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53da30:	e594202c 	ldr	r2, [r4, #44]
  53da34:	e0822006 	add	r2, r2, r6
  53da38:	e5921010 	ldr	r1, [r2, #16]
  53da3c:	e592300c 	ldr	r3, [r2, #12]
  53da40:	e0633001 	rsb	r3, r3, r1
  53da44:	e1b03123 	lsrs	r3, r3, #2
  53da48:	0a00000d 	beq	53da84 <_ZN22RadioStationControllerC2EPKcS1_+0x374>
  53da4c:	e3a01000 	mov	r1, #0	; 0x0
  53da50:	e1a03001 	mov	r3, r1
  53da54:	e5942020 	ldr	r2, [r4, #32]
  53da58:	e7922008 	ldr	r2, [r2, r8]
  53da5c:	e7823101 	str	r3, [r2, r1, lsl #2]
  53da60:	e2833001 	add	r3, r3, #1	; 0x1
  53da64:	e594202c 	ldr	r2, [r4, #44]
  53da68:	e1a01003 	mov	r1, r3
  53da6c:	e0822006 	add	r2, r2, r6
  53da70:	e592c010 	ldr	ip, [r2, #16]
  53da74:	e592000c 	ldr	r0, [r2, #12]
  53da78:	e060000c 	rsb	r0, r0, ip
  53da7c:	e1530140 	cmp	r3, r0, asr #2
  53da80:	3afffff3 	bcc	53da54 <_ZN22RadioStationControllerC2EPKcS1_+0x344>
  53da84:	e8920006 	ldm	r2, {r1, r2}
  53da88:	e5943020 	ldr	r3, [r4, #32]
  53da8c:	e0611002 	rsb	r1, r1, r2
  53da90:	e0833008 	add	r3, r3, r8
  53da94:	e283000c 	add	r0, r3, #12	; 0xc
  53da98:	e1a01141 	asr	r1, r1, #2
  53da9c:	eb004317 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53daa0:	e594502c 	ldr	r5, [r4, #44]
  53daa4:	e0852006 	add	r2, r5, r6
  53daa8:	e7953006 	ldr	r3, [r5, r6]
  53daac:	e5922004 	ldr	r2, [r2, #4]
  53dab0:	e0633002 	rsb	r3, r3, r2
  53dab4:	e1b03123 	lsrs	r3, r3, #2
  53dab8:	0a00000e 	beq	53daf8 <_ZN22RadioStationControllerC2EPKcS1_+0x3e8>
  53dabc:	e3a02000 	mov	r2, #0	; 0x0
  53dac0:	e1a03002 	mov	r3, r2
  53dac4:	e5941020 	ldr	r1, [r4, #32]
  53dac8:	e0811008 	add	r1, r1, r8
  53dacc:	e591100c 	ldr	r1, [r1, #12]
  53dad0:	e7813102 	str	r3, [r1, r2, lsl #2]
  53dad4:	e2833001 	add	r3, r3, #1	; 0x1
  53dad8:	e594502c 	ldr	r5, [r4, #44]
  53dadc:	e1a02003 	mov	r2, r3
  53dae0:	e0850006 	add	r0, r5, r6
  53dae4:	e7951006 	ldr	r1, [r5, r6]
  53dae8:	e5900004 	ldr	r0, [r0, #4]
  53daec:	e0611000 	rsb	r1, r1, r0
  53daf0:	e1530141 	cmp	r3, r1, asr #2
  53daf4:	3afffff2 	bcc	53dac4 <_ZN22RadioStationControllerC2EPKcS1_+0x3b4>
  53daf8:	e5943038 	ldr	r3, [r4, #56]
  53dafc:	e28aa001 	add	sl, sl, #1	; 0x1
  53db00:	e2888018 	add	r8, r8, #24	; 0x18
  53db04:	e153000a 	cmp	r3, sl
  53db08:	caffff7c 	bgt	53d900 <_ZN22RadioStationControllerC2EPKcS1_+0x1f0>
  53db0c:	e1a00007 	mov	r0, r7
  53db10:	e28d5090 	add	r5, sp, #144	; 0x90
  53db14:	ebffe22a 	bl	5363c4 <_ZN6Stream5CloseEv>
  53db18:	e28db060 	add	fp, sp, #96	; 0x60
  53db1c:	e59d0014 	ldr	r0, [sp, #20]
  53db20:	e2453004 	sub	r3, r5, #4	; 0x4
  53db24:	e24bb004 	sub	fp, fp, #4	; 0x4
  53db28:	e58d3004 	str	r3, [sp, #4]
  53db2c:	ebffd302 	bl	53273c <_ZN12BufferStream5CloseEv>
  53db30:	e59d101c 	ldr	r1, [sp, #28]
  53db34:	e3a02001 	mov	r2, #1	; 0x1
  53db38:	e59d0004 	ldr	r0, [sp, #4]
  53db3c:	ebffe1bd 	bl	536238 <_ZN9ResStreamC1EPKci>
  53db40:	e59d1004 	ldr	r1, [sp, #4]
  53db44:	e3a02000 	mov	r2, #0	; 0x0
  53db48:	e1a0000b 	mov	r0, fp
  53db4c:	ebffddc6 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  53db50:	e1a0000b 	mov	r0, fp
  53db54:	ebffde23 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53db58:	e245200c 	sub	r2, r5, #12	; 0xc
  53db5c:	e1a01000 	mov	r1, r0
  53db60:	e584001c 	str	r0, [r4, #28]
  53db64:	e2840010 	add	r0, r4, #16	; 0x10
  53db68:	e58d9084 	str	r9, [sp, #132]
  53db6c:	ebfadf0c 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  53db70:	e59d0084 	ldr	r0, [sp, #132]
  53db74:	e2451008 	sub	r1, r5, #8	; 0x8
  53db78:	e240000c 	sub	r0, r0, #12	; 0xc
  53db7c:	ebfb1d37 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53db80:	e2840004 	add	r0, r4, #4	; 0x4
  53db84:	e594101c 	ldr	r1, [r4, #28]
  53db88:	eb0042dc 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53db8c:	e594301c 	ldr	r3, [r4, #28]
  53db90:	e3530000 	cmp	r3, #0	; 0x0
  53db94:	da00004d 	ble	53dcd0 <_ZN22RadioStationControllerC2EPKcS1_+0x5c0>
  53db98:	e3a05000 	mov	r5, #0	; 0x0
  53db9c:	e1a09005 	mov	r9, r5
  53dba0:	ea000009 	b	53dbcc <_ZN22RadioStationControllerC2EPKcS1_+0x4bc>
  53dba4:	e5943004 	ldr	r3, [r4, #4]
  53dba8:	e3570000 	cmp	r7, #0	; 0x0
  53dbac:	e783500a 	str	r5, [r3, sl]
  53dbb0:	0a000001 	beq	53dbbc <_ZN22RadioStationControllerC2EPKcS1_+0x4ac>
  53dbb4:	e1a00007 	mov	r0, r7
  53dbb8:	ebf93aab 	bl	38c66c <_ZdaPv>
  53dbbc:	e594301c 	ldr	r3, [r4, #28]
  53dbc0:	e2855001 	add	r5, r5, #1	; 0x1
  53dbc4:	e1530005 	cmp	r3, r5
  53dbc8:	da000040 	ble	53dcd0 <_ZN22RadioStationControllerC2EPKcS1_+0x5c0>
  53dbcc:	e1a0000b 	mov	r0, fp
  53dbd0:	e1a0a105 	lsl	sl, r5, #2
  53dbd4:	ebffdec3 	bl	5356e8 <_ZN10DataStream21ReadAndAllocateStringEv>
  53dbd8:	e5948010 	ldr	r8, [r4, #16]
  53dbdc:	e1a07000 	mov	r7, r0
  53dbe0:	ebf8ca5f 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  53dbe4:	e7983105 	ldr	r3, [r8, r5, lsl #2]
  53dbe8:	e243100c 	sub	r1, r3, #12	; 0xc
  53dbec:	e513200c 	ldr	r2, [r3, #-12]
  53dbf0:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  53dbf4:	e1a06000 	mov	r6, r0
  53dbf8:	e088000a 	add	r0, r8, sl
  53dbfc:	8a000051 	bhi	53dd48 <_ZN22RadioStationControllerC2EPKcS1_+0x638>
  53dc00:	e1570003 	cmp	r7, r3
  53dc04:	3a000005 	bcc	53dc20 <_ZN22RadioStationControllerC2EPKcS1_+0x510>
  53dc08:	e083c002 	add	ip, r3, r2
  53dc0c:	e157000c 	cmp	r7, ip
  53dc10:	8a000002 	bhi	53dc20 <_ZN22RadioStationControllerC2EPKcS1_+0x510>
  53dc14:	e591c008 	ldr	ip, [r1, #8]
  53dc18:	e35c0000 	cmp	ip, #0	; 0x0
  53dc1c:	da00000b 	ble	53dc50 <_ZN22RadioStationControllerC2EPKcS1_+0x540>
  53dc20:	e3a01000 	mov	r1, #0	; 0x0
  53dc24:	e1a03006 	mov	r3, r6
  53dc28:	ebfc58d4 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  53dc2c:	e3560000 	cmp	r6, #0	; 0x0
  53dc30:	0affffdb 	beq	53dba4 <_ZN22RadioStationControllerC2EPKcS1_+0x494>
  53dc34:	e3560001 	cmp	r6, #1	; 0x1
  53dc38:	e798000a 	ldr	r0, [r8, sl]
  53dc3c:	0a00003e 	beq	53dd3c <_ZN22RadioStationControllerC2EPKcS1_+0x62c>
  53dc40:	e1a02006 	mov	r2, r6
  53dc44:	e1a01007 	mov	r1, r7
  53dc48:	ebf8ccd9 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  53dc4c:	eaffffd4 	b	53dba4 <_ZN22RadioStationControllerC2EPKcS1_+0x494>
  53dc50:	e0632007 	rsb	r2, r3, r7
  53dc54:	e1520006 	cmp	r2, r6
  53dc58:	2a00000e 	bcs	53dc98 <_ZN22RadioStationControllerC2EPKcS1_+0x588>
  53dc5c:	e3520000 	cmp	r2, #0	; 0x0
  53dc60:	0a000007 	beq	53dc84 <_ZN22RadioStationControllerC2EPKcS1_+0x574>
  53dc64:	e3560001 	cmp	r6, #1	; 0x1
  53dc68:	0a000013 	beq	53dcbc <_ZN22RadioStationControllerC2EPKcS1_+0x5ac>
  53dc6c:	e1a01007 	mov	r1, r7
  53dc70:	e1a00003 	mov	r0, r3
  53dc74:	e1a02006 	mov	r2, r6
  53dc78:	ebf8ca6c 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  53dc7c:	e798100a 	ldr	r1, [r8, sl]
  53dc80:	e241100c 	sub	r1, r1, #12	; 0xc
  53dc84:	e1a03001 	mov	r3, r1
  53dc88:	e5819008 	str	r9, [r1, #8]
  53dc8c:	e6836006 	str	r6, [r3], r6
  53dc90:	e5c3900c 	strb	r9, [r3, #12]
  53dc94:	eaffffc2 	b	53dba4 <_ZN22RadioStationControllerC2EPKcS1_+0x494>
  53dc98:	e3560001 	cmp	r6, #1	; 0x1
  53dc9c:	0a000006 	beq	53dcbc <_ZN22RadioStationControllerC2EPKcS1_+0x5ac>
  53dca0:	e1a01007 	mov	r1, r7
  53dca4:	e1a00003 	mov	r0, r3
  53dca8:	e1a02006 	mov	r2, r6
  53dcac:	ebf8ccc0 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  53dcb0:	e798100a 	ldr	r1, [r8, sl]
  53dcb4:	e241100c 	sub	r1, r1, #12	; 0xc
  53dcb8:	eafffff1 	b	53dc84 <_ZN22RadioStationControllerC2EPKcS1_+0x574>
  53dcbc:	e5d72000 	ldrb	r2, [r7]
  53dcc0:	e5c32000 	strb	r2, [r3]
  53dcc4:	e798100a 	ldr	r1, [r8, sl]
  53dcc8:	e241100c 	sub	r1, r1, #12	; 0xc
  53dccc:	eaffffec 	b	53dc84 <_ZN22RadioStationControllerC2EPKcS1_+0x574>
  53dcd0:	e1a0000b 	mov	r0, fp
  53dcd4:	e59f50fc 	ldr	r5, [pc, #252]	; 53ddd8 <_ZN22RadioStationControllerC2EPKcS1_+0x6c8>
  53dcd8:	ebffe1b9 	bl	5363c4 <_ZN6Stream5CloseEv>
  53dcdc:	e59d0004 	ldr	r0, [sp, #4]
  53dce0:	ebffd295 	bl	53273c <_ZN12BufferStream5CloseEv>
  53dce4:	e1a00004 	mov	r0, r4
  53dce8:	eb0005b7 	bl	53f3cc <_ZN22RadioStationController17_resetFrequenciesEv>
  53dcec:	e59d1010 	ldr	r1, [sp, #16]
  53dcf0:	e59d0004 	ldr	r0, [sp, #4]
  53dcf4:	e7915005 	ldr	r5, [r1, r5]
  53dcf8:	e2855008 	add	r5, r5, #8	; 0x8
  53dcfc:	e58d505c 	str	r5, [sp, #92]
  53dd00:	ebffe17f 	bl	536304 <_ZN9ResStreamD1Ev>
  53dd04:	e59d0014 	ldr	r0, [sp, #20]
  53dd08:	e58d506c 	str	r5, [sp, #108]
  53dd0c:	ebffe17c 	bl	536304 <_ZN9ResStreamD1Ev>
  53dd10:	e59d2018 	ldr	r2, [sp, #24]
  53dd14:	e1a00004 	mov	r0, r4
  53dd18:	e59d1010 	ldr	r1, [sp, #16]
  53dd1c:	e7913002 	ldr	r3, [r1, r2]
  53dd20:	e59d28cc 	ldr	r2, [sp, #2252]
  53dd24:	e5933000 	ldr	r3, [r3]
  53dd28:	e1520003 	cmp	r2, r3
  53dd2c:	1a000023 	bne	53ddc0 <_ZN22RadioStationControllerC2EPKcS1_+0x6b0>
  53dd30:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  53dd34:	e28ddb02 	add	sp, sp, #2048	; 0x800
  53dd38:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  53dd3c:	e5d73000 	ldrb	r3, [r7]
  53dd40:	e5c03000 	strb	r3, [r0]
  53dd44:	eaffff96 	b	53dba4 <_ZN22RadioStationControllerC2EPKcS1_+0x494>
  53dd48:	e59f008c 	ldr	r0, [pc, #140]	; 53dddc <_ZN22RadioStationControllerC2EPKcS1_+0x6cc>
  53dd4c:	e08f0000 	add	r0, pc, r0
  53dd50:	eb1bedf6 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  53dd54:	e28b0008 	add	r0, fp, #8	; 0x8
  53dd58:	e3e01000 	mvn	r1, #0	; 0x0
  53dd5c:	eb1d185f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53dd60:	e3500000 	cmp	r0, #0	; 0x0
  53dd64:	caffff11 	bgt	53d9b0 <_ZN22RadioStationControllerC2EPKcS1_+0x2a0>
  53dd68:	e1a0000b 	mov	r0, fp
  53dd6c:	e3a01000 	mov	r1, #0	; 0x0
  53dd70:	ebf93982 	bl	38c380 <_Z10CustomFreePvi>
  53dd74:	eaffff0d 	b	53d9b0 <_ZN22RadioStationControllerC2EPKcS1_+0x2a0>
  53dd78:	e28b0008 	add	r0, fp, #8	; 0x8
  53dd7c:	e3e01000 	mvn	r1, #0	; 0x0
  53dd80:	eb1d1856 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53dd84:	e3500000 	cmp	r0, #0	; 0x0
  53dd88:	cafffeea 	bgt	53d938 <_ZN22RadioStationControllerC2EPKcS1_+0x228>
  53dd8c:	e1a0000b 	mov	r0, fp
  53dd90:	e3a01000 	mov	r1, #0	; 0x0
  53dd94:	ebf93979 	bl	38c380 <_Z10CustomFreePvi>
  53dd98:	eafffee6 	b	53d938 <_ZN22RadioStationControllerC2EPKcS1_+0x228>
  53dd9c:	e2880008 	add	r0, r8, #8	; 0x8
  53dda0:	e3e01000 	mvn	r1, #0	; 0x0
  53dda4:	eb1d184d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53dda8:	e1500005 	cmp	r0, r5
  53ddac:	cafffeae 	bgt	53d86c <_ZN22RadioStationControllerC2EPKcS1_+0x15c>
  53ddb0:	e1a00008 	mov	r0, r8
  53ddb4:	e1a01005 	mov	r1, r5
  53ddb8:	ebf93970 	bl	38c380 <_Z10CustomFreePvi>
  53ddbc:	eafffeaa 	b	53d86c <_ZN22RadioStationControllerC2EPKcS1_+0x15c>
  53ddc0:	ebf8cb19 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  53ddc4:	00947d7c 	.word	0x00947d7c
  53ddc8:	00004038 	.word	0x00004038
  53ddcc:	00000af4 	.word	0x00000af4
  53ddd0:	00808ed8 	.word	0x00808ed8
  53ddd4:	000041b8 	.word	0x000041b8
  53ddd8:	00003058 	.word	0x00003058
  53dddc:	007f0770 	.word	0x007f0770
