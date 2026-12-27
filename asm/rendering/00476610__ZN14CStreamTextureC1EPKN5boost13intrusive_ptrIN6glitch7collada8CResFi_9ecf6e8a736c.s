/* _ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb
 * CStreamTexture::CStreamTexture(boost::intrusive_ptr<glitch::collada::CResFile> const*, std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&, boost::intrusive_ptr<glitch::io::IReadFile> const*, CompressedTextureFormat, glitch::video::CTextureManager*, glitch::collada::SImage*, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1817
 * Address: 0x00476610  Size: 0x784
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 1817
 * Status: analysis listing
 */

00476610 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb>:
  476610:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  476614:	e59f572c 	ldr	r5, [pc, #1836]	; 476d48 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x738>
  476618:	e59f672c 	ldr	r6, [pc, #1836]	; 476d4c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x73c>
  47661c:	e24ddf47 	sub	sp, sp, #284	; 0x11c
  476620:	e08f5005 	add	r5, pc, r5
  476624:	e280900c 	add	r9, r0, #12	; 0xc
  476628:	e280c024 	add	ip, r0, #36	; 0x24
  47662c:	e1a04000 	mov	r4, r0
  476630:	e7953006 	ldr	r3, [r5, r6]
  476634:	e1a0a002 	mov	sl, r2
  476638:	e58dc01c 	str	ip, [sp, #28]
  47663c:	e2802018 	add	r2, r0, #24	; 0x18
  476640:	e59db148 	ldr	fp, [sp, #328]
  476644:	e5933000 	ldr	r3, [r3]
  476648:	e58d2018 	str	r2, [sp, #24]
  47664c:	e59d714c 	ldr	r7, [sp, #332]
  476650:	e58d3114 	str	r3, [sp, #276]
  476654:	e5dd8150 	ldrb	r8, [sp, #336]
  476658:	ebfc5911 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  47665c:	e1a00009 	mov	r0, r9
  476660:	ebfc590f 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  476664:	e59d0018 	ldr	r0, [sp, #24]
  476668:	ebfc590d 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  47666c:	e59d001c 	ldr	r0, [sp, #28]
  476670:	ebfc590b 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  476674:	e2840030 	add	r0, r4, #48	; 0x30
  476678:	ebfc5909 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  47667c:	e284003c 	add	r0, r4, #60	; 0x3c
  476680:	ebfc5907 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  476684:	e3a01000 	mov	r1, #0	; 0x0
  476688:	e2840048 	add	r0, r4, #72	; 0x48
  47668c:	eb1212c7 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  476690:	e59f36b8 	ldr	r3, [pc, #1720]	; 476d50 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x740>
  476694:	e7953003 	ldr	r3, [r5, r3]
  476698:	e283300c 	add	r3, r3, #12	; 0xc
  47669c:	e5843078 	str	r3, [r4, #120]
  4766a0:	e59bb008 	ldr	fp, [fp, #8]
  4766a4:	e35b0000 	cmp	fp, #0	; 0x0
  4766a8:	03e01000 	mvneq	r1, #0	; 0x0
  4766ac:	0a000002 	beq	4766bc <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0xac>
  4766b0:	e1a0000b 	mov	r0, fp
  4766b4:	ebfbe7aa 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  4766b8:	e08b1000 	add	r1, fp, r0
  4766bc:	e28d2f41 	add	r2, sp, #260	; 0x104
  4766c0:	e1a0000b 	mov	r0, fp
  4766c4:	eb006c84 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  4766c8:	e59d3140 	ldr	r3, [sp, #320]
  4766cc:	e3570000 	cmp	r7, #0	; 0x0
  4766d0:	e28420b0 	add	r2, r4, #176	; 0xb0
  4766d4:	e3a0c031 	mov	ip, #49	; 0x31
  4766d8:	e3e01000 	mvn	r1, #0	; 0x0
  4766dc:	e58430b8 	str	r3, [r4, #184]
  4766e0:	e3a03000 	mov	r3, #0	; 0x0
  4766e4:	e584c0c4 	str	ip, [r4, #196]
  4766e8:	e3a0c0ff 	mov	ip, #255	; 0xff
  4766ec:	e58430c0 	str	r3, [r4, #192]
  4766f0:	e58420b4 	str	r2, [r4, #180]
  4766f4:	e1c438b0 	strh	r3, [r4, #128]
  4766f8:	e584c0c8 	str	ip, [r4, #200]
  4766fc:	e5841084 	str	r1, [r4, #132]
  476700:	e5843088 	str	r3, [r4, #136]
  476704:	e5843090 	str	r3, [r4, #144]
  476708:	e5843098 	str	r3, [r4, #152]
  47670c:	e584309c 	str	r3, [r4, #156]
  476710:	e58430a0 	str	r3, [r4, #160]
  476714:	e58430a4 	str	r3, [r4, #164]
  476718:	e58430a8 	str	r3, [r4, #168]
  47671c:	e58430ac 	str	r3, [r4, #172]
  476720:	e58420b0 	str	r2, [r4, #176]
  476724:	e58430bc 	str	r3, [r4, #188]
  476728:	e5c480cc 	strb	r8, [r4, #204]
  47672c:	e584007c 	str	r0, [r4, #124]
  476730:	0a000002 	beq	476740 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x130>
  476734:	e1a00007 	mov	r0, r7
  476738:	ebfbe789 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  47673c:	e0871000 	add	r1, r7, r0
  476740:	e28d2c01 	add	r2, sp, #256	; 0x100
  476744:	e1a00007 	mov	r0, r7
  476748:	eb006c63 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  47674c:	e28d1f46 	add	r1, sp, #280	; 0x118
  476750:	e1a0200a 	mov	r2, sl
  476754:	e5210044 	str	r0, [r1, #-68]!
  476758:	e1a00004 	mov	r0, r4
  47675c:	eb000258 	bl	4770c4 <_ZN14CStreamTexture15findTexturePathERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSbIcS1_N6glitch4core10SAllocatorIcLNS7_6memory13E_MEMORY_HINTE0EEEE>
  476760:	e59d00d4 	ldr	r0, [sp, #212]
  476764:	e28d10f0 	add	r1, sp, #240	; 0xf0
  476768:	e240000c 	sub	r0, r0, #12	; 0xc
  47676c:	ebfe3a3b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476770:	e1a00004 	mov	r0, r4
  476774:	e5941078 	ldr	r1, [r4, #120]
  476778:	ebfc58e0 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  47677c:	e59430b8 	ldr	r3, [r4, #184]
  476780:	e3530004 	cmp	r3, #4	; 0x4
  476784:	908ff103 	addls	pc, pc, r3, lsl #2
  476788:	ea000014 	b	4767e0 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x1d0>
  47678c:	ea000047 	b	4768b0 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x2a0>
  476790:	ea000046 	b	4768b0 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x2a0>
  476794:	ea000001 	b	4767a0 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x190>
  476798:	ea000000 	b	4767a0 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x190>
  47679c:	eaffffff 	b	4767a0 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x190>
  4767a0:	e59f25ac 	ldr	r2, [pc, #1452]	; 476d54 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x744>
  4767a4:	e28d7038 	add	r7, sp, #56	; 0x38
  4767a8:	e5941000 	ldr	r1, [r4]
  4767ac:	e1a00007 	mov	r0, r7
  4767b0:	e08f2002 	add	r2, pc, r2
  4767b4:	e7922103 	ldr	r2, [r2, r3, lsl #2]
  4767b8:	ebfbe9fd 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4767bc:	e59d3044 	ldr	r3, [sp, #68]
  4767c0:	e59d2048 	ldr	r2, [sp, #72]
  4767c4:	e287004c 	add	r0, r7, #76	; 0x4c
  4767c8:	e58430c0 	str	r3, [r4, #192]
  4767cc:	e58420bc 	str	r2, [r4, #188]
  4767d0:	ebfffae5 	bl	47536c <_Z30updateWaitingToBeBoundTexturesv+0x89c>
  4767d4:	e3a03000 	mov	r3, #0	; 0x0
  4767d8:	e58430c8 	str	r3, [r4, #200]
  4767dc:	e58400c4 	str	r0, [r4, #196]
  4767e0:	e59430bc 	ldr	r3, [r4, #188]
  4767e4:	e3a02000 	mov	r2, #0	; 0x0
  4767e8:	e5842088 	str	r2, [r4, #136]
  4767ec:	e1b030c3 	asrs	r3, r3, #1
  4767f0:	0a000005 	beq	47680c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x1fc>
  4767f4:	e3a02001 	mov	r2, #1	; 0x1
  4767f8:	e1b030c3 	asrs	r3, r3, #1
  4767fc:	e2822001 	add	r2, r2, #1	; 0x1
  476800:	1afffffc 	bne	4767f8 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x1e8>
  476804:	e2422001 	sub	r2, r2, #1	; 0x1
  476808:	e5842088 	str	r2, [r4, #136]
  47680c:	e3580000 	cmp	r8, #0	; 0x0
  476810:	1a000038 	bne	4768f8 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x2e8>
  476814:	e59f153c 	ldr	r1, [pc, #1340]	; 476d58 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x748>
  476818:	e28d80bc 	add	r8, sp, #188	; 0xbc
  47681c:	e28d20f4 	add	r2, sp, #244	; 0xf4
  476820:	e1a00008 	mov	r0, r8
  476824:	e08f1001 	add	r1, pc, r1
  476828:	e28d70b8 	add	r7, sp, #184	; 0xb8
  47682c:	ebfdfa05 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  476830:	e59f1524 	ldr	r1, [pc, #1316]	; 476d5c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x74c>
  476834:	e2843078 	add	r3, r4, #120	; 0x78
  476838:	e58d3000 	str	r3, [sp]
  47683c:	e1a02004 	mov	r2, r4
  476840:	e1a03008 	mov	r3, r8
  476844:	e795c001 	ldr	ip, [r5, r1]
  476848:	e1a00007 	mov	r0, r7
  47684c:	e1a01004 	mov	r1, r4
  476850:	e2848098 	add	r8, r4, #152	; 0x98
  476854:	e59cc000 	ldr	ip, [ip]
  476858:	e59ce074 	ldr	lr, [ip, #116]
  47685c:	e3a0c001 	mov	ip, #1	; 0x1
  476860:	e58dc008 	str	ip, [sp, #8]
  476864:	e58de004 	str	lr, [sp, #4]
  476868:	eb00063b 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  47686c:	e1a01007 	mov	r1, r7
  476870:	e1a00008 	mov	r0, r8
  476874:	eb0056d0 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  476878:	e1a00007 	mov	r0, r7
  47687c:	ebfdf84a 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476880:	e59d00bc 	ldr	r0, [sp, #188]
  476884:	e28d10e0 	add	r1, sp, #224	; 0xe0
  476888:	e240000c 	sub	r0, r0, #12	; 0xc
  47688c:	ebfe39f3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476890:	e7953006 	ldr	r3, [r5, r6]
  476894:	e1a00004 	mov	r0, r4
  476898:	e59d2114 	ldr	r2, [sp, #276]
  47689c:	e5933000 	ldr	r3, [r3]
  4768a0:	e1520003 	cmp	r2, r3
  4768a4:	1a000126 	bne	476d44 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x734>
  4768a8:	e28ddf47 	add	sp, sp, #284	; 0x11c
  4768ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4768b0:	e59f24a8 	ldr	r2, [pc, #1192]	; 476d60 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x750>
  4768b4:	e28d0038 	add	r0, sp, #56	; 0x38
  4768b8:	e5941000 	ldr	r1, [r4]
  4768bc:	e08f2002 	add	r2, pc, r2
  4768c0:	e7922103 	ldr	r2, [r2, r3, lsl #2]
  4768c4:	ebfbe9ba 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4768c8:	e59d303c 	ldr	r3, [sp, #60]
  4768cc:	e59d2040 	ldr	r2, [sp, #64]
  4768d0:	e59d7048 	ldr	r7, [sp, #72]
  4768d4:	e58430c0 	str	r3, [r4, #192]
  4768d8:	e1a00007 	mov	r0, r7
  4768dc:	e58420bc 	str	r2, [r4, #188]
  4768e0:	ebfffa42 	bl	4751f0 <_Z30updateWaitingToBeBoundTexturesv+0x720>
  4768e4:	e2177c02 	ands	r7, r7, #512	; 0x200
  4768e8:	13a07003 	movne	r7, #3	; 0x3
  4768ec:	e58470c8 	str	r7, [r4, #200]
  4768f0:	e58400c4 	str	r0, [r4, #196]
  4768f4:	eaffffb9 	b	4767e0 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x1d0>
  4768f8:	eb00080d 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  4768fc:	e59fe458 	ldr	lr, [pc, #1112]	; 476d5c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x74c>
  476900:	e284c078 	add	ip, r4, #120	; 0x78
  476904:	e59fb458 	ldr	fp, [pc, #1112]	; 476d64 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x754>
  476908:	e58dc020 	str	ip, [sp, #32]
  47690c:	e28dc0d8 	add	ip, sp, #216	; 0xd8
  476910:	e58de030 	str	lr, [sp, #48]
  476914:	e284e0a4 	add	lr, r4, #164	; 0xa4
  476918:	e58dc028 	str	ip, [sp, #40]
  47691c:	e28d30d0 	add	r3, sp, #208	; 0xd0
  476920:	e58de024 	str	lr, [sp, #36]
  476924:	e28de0dc 	add	lr, sp, #220	; 0xdc
  476928:	e58de02c 	str	lr, [sp, #44]
  47692c:	e08fb00b 	add	fp, pc, fp
  476930:	e1a0100b 	mov	r1, fp
  476934:	e3a0c000 	mov	ip, #0	; 0x0
  476938:	e28d20fc 	add	r2, sp, #252	; 0xfc
  47693c:	e28da0cc 	add	sl, sp, #204	; 0xcc
  476940:	e59f7420 	ldr	r7, [pc, #1056]	; 476d68 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x758>
  476944:	e28d8f42 	add	r8, sp, #264	; 0x108
  476948:	e08f7007 	add	r7, pc, r7
  47694c:	e5d0e001 	ldrb	lr, [r0, #1]
  476950:	e1a00003 	mov	r0, r3
  476954:	e5c4c095 	strb	ip, [r4, #149]
  476958:	e5c4e094 	strb	lr, [r4, #148]
  47695c:	e58d3014 	str	r3, [sp, #20]
  476960:	ebfdf9b8 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  476964:	e59d2030 	ldr	r2, [sp, #48]
  476968:	e795c002 	ldr	ip, [r5, r2]
  47696c:	e59c2000 	ldr	r2, [ip]
  476970:	e5922074 	ldr	r2, [r2, #116]
  476974:	e58dc010 	str	ip, [sp, #16]
  476978:	e58d2034 	str	r2, [sp, #52]
  47697c:	eb12113d 	bl	8fae78 <_ZN3glf6Thread7sIsMainEv>
  476980:	e59de020 	ldr	lr, [sp, #32]
  476984:	e1a02004 	mov	r2, r4
  476988:	e59d3014 	ldr	r3, [sp, #20]
  47698c:	e1a01004 	mov	r1, r4
  476990:	e58de000 	str	lr, [sp]
  476994:	e59de034 	ldr	lr, [sp, #52]
  476998:	e58de004 	str	lr, [sp, #4]
  47699c:	e58d0008 	str	r0, [sp, #8]
  4769a0:	e1a0000a 	mov	r0, sl
  4769a4:	eb0005ec 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  4769a8:	e59d00d0 	ldr	r0, [sp, #208]
  4769ac:	e28d10ec 	add	r1, sp, #236	; 0xec
  4769b0:	e240000c 	sub	r0, r0, #12	; 0xc
  4769b4:	ebfe39a9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4769b8:	e59d0024 	ldr	r0, [sp, #36]
  4769bc:	e1a0100a 	mov	r1, sl
  4769c0:	eb0066f2 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  4769c4:	e1a01007 	mov	r1, r7
  4769c8:	e59d0020 	ldr	r0, [sp, #32]
  4769cc:	eb00aad6 	bl	4a152c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3a8c>
  4769d0:	e59f1394 	ldr	r1, [pc, #916]	; 476d6c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x75c>
  4769d4:	e1a02007 	mov	r2, r7
  4769d8:	e3a03001 	mov	r3, #1	; 0x1
  4769dc:	e08f1001 	add	r1, pc, r1
  4769e0:	e28d7f46 	add	r7, sp, #280	; 0x118
  4769e4:	e58d0020 	str	r0, [sp, #32]
  4769e8:	e1a00008 	mov	r0, r8
  4769ec:	ebfbea06 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4769f0:	e5940078 	ldr	r0, [r4, #120]
  4769f4:	e59d1028 	ldr	r1, [sp, #40]
  4769f8:	e59d202c 	ldr	r2, [sp, #44]
  4769fc:	e240000c 	sub	r0, r0, #12	; 0xc
  476a00:	ebfe39a6 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  476a04:	e59d1020 	ldr	r1, [sp, #32]
  476a08:	e3a0200a 	mov	r2, #10	; 0xa
  476a0c:	e1a03008 	mov	r3, r8
  476a10:	e5270050 	str	r0, [r7, #-80]!
  476a14:	e1a00007 	mov	r0, r7
  476a18:	eb006748 	bl	490740 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7replaceEjjPKc>
  476a1c:	e1a00009 	mov	r0, r9
  476a20:	e59d10c8 	ldr	r1, [sp, #200]
  476a24:	ebfc5835 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  476a28:	e59dc010 	ldr	ip, [sp, #16]
  476a2c:	e3500000 	cmp	r0, #0	; 0x0
  476a30:	1a000078 	bne	476c18 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x608>
  476a34:	e59d0024 	ldr	r0, [sp, #36]
  476a38:	e1a0100a 	mov	r1, sl
  476a3c:	eb0066d3 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476a40:	e59d00c8 	ldr	r0, [sp, #200]
  476a44:	e28d90e4 	add	r9, sp, #228	; 0xe4
  476a48:	e1a01009 	mov	r1, r9
  476a4c:	e240000c 	sub	r0, r0, #12	; 0xc
  476a50:	ebfe3982 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476a54:	e59f1314 	ldr	r1, [pc, #788]	; 476d70 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x760>
  476a58:	e59f2314 	ldr	r2, [pc, #788]	; 476d74 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x764>
  476a5c:	e3a03002 	mov	r3, #2	; 0x2
  476a60:	e08f1001 	add	r1, pc, r1
  476a64:	e1a00008 	mov	r0, r8
  476a68:	e08f2002 	add	r2, pc, r2
  476a6c:	ebfbe9e6 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  476a70:	e5940078 	ldr	r0, [r4, #120]
  476a74:	e59d1028 	ldr	r1, [sp, #40]
  476a78:	e59d202c 	ldr	r2, [sp, #44]
  476a7c:	e240000c 	sub	r0, r0, #12	; 0xc
  476a80:	ebfe3986 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  476a84:	e59d1020 	ldr	r1, [sp, #32]
  476a88:	e3a0200a 	mov	r2, #10	; 0xa
  476a8c:	e1a03008 	mov	r3, r8
  476a90:	e58d00c8 	str	r0, [sp, #200]
  476a94:	e1a00007 	mov	r0, r7
  476a98:	eb006728 	bl	490740 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7replaceEjjPKc>
  476a9c:	e59d0018 	ldr	r0, [sp, #24]
  476aa0:	e59d10c8 	ldr	r1, [sp, #200]
  476aa4:	ebfc5815 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  476aa8:	e3500000 	cmp	r0, #0	; 0x0
  476aac:	1a00007b 	bne	476ca0 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x690>
  476ab0:	e59d0024 	ldr	r0, [sp, #36]
  476ab4:	e1a0100a 	mov	r1, sl
  476ab8:	eb0066b4 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476abc:	e59d00c8 	ldr	r0, [sp, #200]
  476ac0:	e1a01009 	mov	r1, r9
  476ac4:	e240000c 	sub	r0, r0, #12	; 0xc
  476ac8:	ebfe3964 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476acc:	e59f12a4 	ldr	r1, [pc, #676]	; 476d78 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x768>
  476ad0:	e59f22a4 	ldr	r2, [pc, #676]	; 476d7c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x76c>
  476ad4:	e3a03003 	mov	r3, #3	; 0x3
  476ad8:	e08f1001 	add	r1, pc, r1
  476adc:	e1a00008 	mov	r0, r8
  476ae0:	e08f2002 	add	r2, pc, r2
  476ae4:	ebfbe9c8 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  476ae8:	e5940078 	ldr	r0, [r4, #120]
  476aec:	e59d1028 	ldr	r1, [sp, #40]
  476af0:	e59d202c 	ldr	r2, [sp, #44]
  476af4:	e240000c 	sub	r0, r0, #12	; 0xc
  476af8:	ebfe3968 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  476afc:	e59d1020 	ldr	r1, [sp, #32]
  476b00:	e1a03008 	mov	r3, r8
  476b04:	e3a0200a 	mov	r2, #10	; 0xa
  476b08:	e58d00c8 	str	r0, [sp, #200]
  476b0c:	e1a00007 	mov	r0, r7
  476b10:	eb00670a 	bl	490740 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7replaceEjjPKc>
  476b14:	e59d001c 	ldr	r0, [sp, #28]
  476b18:	e59d10c8 	ldr	r1, [sp, #200]
  476b1c:	ebfc57f7 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  476b20:	e3500000 	cmp	r0, #0	; 0x0
  476b24:	0a000059 	beq	476c90 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x680>
  476b28:	e59f1250 	ldr	r1, [pc, #592]	; 476d80 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x770>
  476b2c:	e28db0c4 	add	fp, sp, #196	; 0xc4
  476b30:	e28d20f8 	add	r2, sp, #248	; 0xf8
  476b34:	e1a0000b 	mov	r0, fp
  476b38:	e08f1001 	add	r1, pc, r1
  476b3c:	e28d8038 	add	r8, sp, #56	; 0x38
  476b40:	ebfdf940 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  476b44:	e59d3030 	ldr	r3, [sp, #48]
  476b48:	e58d7000 	str	r7, [sp]
  476b4c:	e1a00008 	mov	r0, r8
  476b50:	e59d201c 	ldr	r2, [sp, #28]
  476b54:	e7951003 	ldr	r1, [r5, r3]
  476b58:	e1a0300b 	mov	r3, fp
  476b5c:	e591c000 	ldr	ip, [r1]
  476b60:	e1a01004 	mov	r1, r4
  476b64:	e59ce074 	ldr	lr, [ip, #116]
  476b68:	e3a0c001 	mov	ip, #1	; 0x1
  476b6c:	e58dc008 	str	ip, [sp, #8]
  476b70:	e58de004 	str	lr, [sp, #4]
  476b74:	eb000578 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  476b78:	e59d00c4 	ldr	r0, [sp, #196]
  476b7c:	e28d10e8 	add	r1, sp, #232	; 0xe8
  476b80:	e240000c 	sub	r0, r0, #12	; 0xc
  476b84:	ebfe3935 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476b88:	e59d0024 	ldr	r0, [sp, #36]
  476b8c:	e1a01008 	mov	r1, r8
  476b90:	eb00667e 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476b94:	e1a00008 	mov	r0, r8
  476b98:	ebfdf783 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476b9c:	e59d00c8 	ldr	r0, [sp, #200]
  476ba0:	e1a01009 	mov	r1, r9
  476ba4:	e240000c 	sub	r0, r0, #12	; 0xc
  476ba8:	ebfe392c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476bac:	e5d41094 	ldrb	r1, [r4, #148]
  476bb0:	e59430a4 	ldr	r3, [r4, #164]
  476bb4:	e2840098 	add	r0, r4, #152	; 0x98
  476bb8:	e0831101 	add	r1, r3, r1, lsl #2
  476bbc:	eb0055fe 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  476bc0:	e5948098 	ldr	r8, [r4, #152]
  476bc4:	e3580000 	cmp	r8, #0	; 0x0
  476bc8:	0a000053 	beq	476d1c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x70c>
  476bcc:	e5d43094 	ldrb	r3, [r4, #148]
  476bd0:	e28d70c0 	add	r7, sp, #192	; 0xc0
  476bd4:	e1a00007 	mov	r0, r7
  476bd8:	e3530000 	cmp	r3, #0	; 0x0
  476bdc:	12433001 	subne	r3, r3, #1	; 0x1
  476be0:	03a0200c 	moveq	r2, #12	; 0xc
  476be4:	11a02103 	lslne	r2, r3, #2
  476be8:	e59430a4 	ldr	r3, [r4, #164]
  476bec:	e7931002 	ldr	r1, [r3, r2]
  476bf0:	eb00a01a 	bl	49ec60 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11c0>
  476bf4:	e1a01007 	mov	r1, r7
  476bf8:	e3a02000 	mov	r2, #0	; 0x0
  476bfc:	e1a00008 	mov	r0, r8
  476c00:	eb0b9e88 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  476c04:	e1a00007 	mov	r0, r7
  476c08:	ebfdf767 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476c0c:	e1a0000a 	mov	r0, sl
  476c10:	ebfdf765 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476c14:	eaffff1d 	b	476890 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x280>
  476c18:	e28d30c4 	add	r3, sp, #196	; 0xc4
  476c1c:	e1a0100b 	mov	r1, fp
  476c20:	e28d20f8 	add	r2, sp, #248	; 0xf8
  476c24:	e1a00003 	mov	r0, r3
  476c28:	e58d3014 	str	r3, [sp, #20]
  476c2c:	e28db038 	add	fp, sp, #56	; 0x38
  476c30:	e58dc010 	str	ip, [sp, #16]
  476c34:	ebfdf903 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  476c38:	e59dc010 	ldr	ip, [sp, #16]
  476c3c:	e1a02009 	mov	r2, r9
  476c40:	e59d3014 	ldr	r3, [sp, #20]
  476c44:	e1a0000b 	mov	r0, fp
  476c48:	e59c1000 	ldr	r1, [ip]
  476c4c:	e3a0c001 	mov	ip, #1	; 0x1
  476c50:	e58d7000 	str	r7, [sp]
  476c54:	e591e074 	ldr	lr, [r1, #116]
  476c58:	e1a01004 	mov	r1, r4
  476c5c:	e58dc008 	str	ip, [sp, #8]
  476c60:	e58de004 	str	lr, [sp, #4]
  476c64:	eb00053c 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  476c68:	e59d00c4 	ldr	r0, [sp, #196]
  476c6c:	e28d10e8 	add	r1, sp, #232	; 0xe8
  476c70:	e240000c 	sub	r0, r0, #12	; 0xc
  476c74:	ebfe38f9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476c78:	e59d0024 	ldr	r0, [sp, #36]
  476c7c:	e1a0100b 	mov	r1, fp
  476c80:	eb006642 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476c84:	e1a0000b 	mov	r0, fp
  476c88:	ebfdf747 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476c8c:	eaffff6b 	b	476a40 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x430>
  476c90:	e59d0024 	ldr	r0, [sp, #36]
  476c94:	e1a0100a 	mov	r1, sl
  476c98:	eb00663c 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476c9c:	eaffffbe 	b	476b9c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x58c>
  476ca0:	e59f10dc 	ldr	r1, [pc, #220]	; 476d84 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x774>
  476ca4:	e28d30c4 	add	r3, sp, #196	; 0xc4
  476ca8:	e28d20f8 	add	r2, sp, #248	; 0xf8
  476cac:	e1a00003 	mov	r0, r3
  476cb0:	e08f1001 	add	r1, pc, r1
  476cb4:	e58d3014 	str	r3, [sp, #20]
  476cb8:	ebfdf8e2 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  476cbc:	e59d2030 	ldr	r2, [sp, #48]
  476cc0:	e58d7000 	str	r7, [sp]
  476cc4:	e28db038 	add	fp, sp, #56	; 0x38
  476cc8:	e59d3014 	ldr	r3, [sp, #20]
  476ccc:	e1a0000b 	mov	r0, fp
  476cd0:	e7951002 	ldr	r1, [r5, r2]
  476cd4:	e59d2018 	ldr	r2, [sp, #24]
  476cd8:	e591c000 	ldr	ip, [r1]
  476cdc:	e1a01004 	mov	r1, r4
  476ce0:	e59ce074 	ldr	lr, [ip, #116]
  476ce4:	e3a0c001 	mov	ip, #1	; 0x1
  476ce8:	e58dc008 	str	ip, [sp, #8]
  476cec:	e58de004 	str	lr, [sp, #4]
  476cf0:	eb000519 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  476cf4:	e59d00c4 	ldr	r0, [sp, #196]
  476cf8:	e28d10e8 	add	r1, sp, #232	; 0xe8
  476cfc:	e240000c 	sub	r0, r0, #12	; 0xc
  476d00:	ebfe38d6 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476d04:	e59d0024 	ldr	r0, [sp, #36]
  476d08:	e1a0100b 	mov	r1, fp
  476d0c:	eb00661f 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476d10:	e1a0000b 	mov	r0, fp
  476d14:	ebfdf724 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476d18:	eaffff67 	b	476abc <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x4ac>
  476d1c:	e59f0064 	ldr	r0, [pc, #100]	; 476d88 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x778>
  476d20:	e3a010a6 	mov	r1, #166	; 0xa6
  476d24:	e59f2060 	ldr	r2, [pc, #96]	; 476d8c <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x77c>
  476d28:	e59f3060 	ldr	r3, [pc, #96]	; 476d90 <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x780>
  476d2c:	e08f0000 	add	r0, pc, r0
  476d30:	e08f2002 	add	r2, pc, r2
  476d34:	e08f3003 	add	r3, pc, r3
  476d38:	ebfbe990 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  476d3c:	e5948098 	ldr	r8, [r4, #152]
  476d40:	eaffffa1 	b	476bcc <_ZN14CStreamTextureC1EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x5bc>
  476d44:	ebfbe738 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  476d48:	00a0ee84 	.word	0x00a0ee84
  476d4c:	00004038 	.word	0x00004038
  476d50:	000041b8 	.word	0x000041b8
  476d54:	008c2b18 	.word	0x008c2b18
  476d58:	008c1e48 	.word	0x008c1e48
  476d5c:	000019f8 	.word	0x000019f8
  476d60:	008c2a0c 	.word	0x008c2a0c
  476d64:	008c1d40 	.word	0x008c1d40
  476d68:	008c1d30 	.word	0x008c1d30
  476d6c:	008c28cc 	.word	0x008c28cc
  476d70:	008c2848 	.word	0x008c2848
  476d74:	008c1c10 	.word	0x008c1c10
  476d78:	008c27d0 	.word	0x008c27d0
  476d7c:	008c1b98 	.word	0x008c1b98
  476d80:	008c1b34 	.word	0x008c1b34
  476d84:	008c19bc 	.word	0x008c19bc
  476d88:	008b3068 	.word	0x008b3068
  476d8c:	008c2ad0 	.word	0x008c2ad0
  476d90:	008b309c 	.word	0x008b309c
