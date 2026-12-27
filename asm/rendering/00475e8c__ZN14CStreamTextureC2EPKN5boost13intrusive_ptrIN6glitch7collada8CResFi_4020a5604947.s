/* _ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb
 * CStreamTexture::CStreamTexture(boost::intrusive_ptr<glitch::collada::CResFile> const*, std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&, boost::intrusive_ptr<glitch::io::IReadFile> const*, CompressedTextureFormat, glitch::video::CTextureManager*, glitch::collada::SImage*, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3035
 * Address: 0x00475e8c  Size: 0x784
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 3035
 * Status: analysis listing
 */

00475e8c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb>:
  475e8c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  475e90:	e59f572c 	ldr	r5, [pc, #1836]	; 4765c4 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x738>
  475e94:	e59f672c 	ldr	r6, [pc, #1836]	; 4765c8 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x73c>
  475e98:	e24ddf47 	sub	sp, sp, #284	; 0x11c
  475e9c:	e08f5005 	add	r5, pc, r5
  475ea0:	e280900c 	add	r9, r0, #12	; 0xc
  475ea4:	e280c024 	add	ip, r0, #36	; 0x24
  475ea8:	e1a04000 	mov	r4, r0
  475eac:	e7953006 	ldr	r3, [r5, r6]
  475eb0:	e1a0a002 	mov	sl, r2
  475eb4:	e58dc01c 	str	ip, [sp, #28]
  475eb8:	e2802018 	add	r2, r0, #24	; 0x18
  475ebc:	e59db148 	ldr	fp, [sp, #328]
  475ec0:	e5933000 	ldr	r3, [r3]
  475ec4:	e58d2018 	str	r2, [sp, #24]
  475ec8:	e59d714c 	ldr	r7, [sp, #332]
  475ecc:	e58d3114 	str	r3, [sp, #276]
  475ed0:	e5dd8150 	ldrb	r8, [sp, #336]
  475ed4:	ebfc5af2 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  475ed8:	e1a00009 	mov	r0, r9
  475edc:	ebfc5af0 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  475ee0:	e59d0018 	ldr	r0, [sp, #24]
  475ee4:	ebfc5aee 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  475ee8:	e59d001c 	ldr	r0, [sp, #28]
  475eec:	ebfc5aec 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  475ef0:	e2840030 	add	r0, r4, #48	; 0x30
  475ef4:	ebfc5aea 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  475ef8:	e284003c 	add	r0, r4, #60	; 0x3c
  475efc:	ebfc5ae8 	bl	38caa4 <_ZN20MemoryMappedFileReadC1Ev>
  475f00:	e3a01000 	mov	r1, #0	; 0x0
  475f04:	e2840048 	add	r0, r4, #72	; 0x48
  475f08:	eb1214a8 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  475f0c:	e59f36b8 	ldr	r3, [pc, #1720]	; 4765cc <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x740>
  475f10:	e7953003 	ldr	r3, [r5, r3]
  475f14:	e283300c 	add	r3, r3, #12	; 0xc
  475f18:	e5843078 	str	r3, [r4, #120]
  475f1c:	e59bb008 	ldr	fp, [fp, #8]
  475f20:	e35b0000 	cmp	fp, #0	; 0x0
  475f24:	03e01000 	mvneq	r1, #0	; 0x0
  475f28:	0a000002 	beq	475f38 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0xac>
  475f2c:	e1a0000b 	mov	r0, fp
  475f30:	ebfbe98b 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  475f34:	e08b1000 	add	r1, fp, r0
  475f38:	e28d2f41 	add	r2, sp, #260	; 0x104
  475f3c:	e1a0000b 	mov	r0, fp
  475f40:	eb006e65 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  475f44:	e59d3140 	ldr	r3, [sp, #320]
  475f48:	e3570000 	cmp	r7, #0	; 0x0
  475f4c:	e28420b0 	add	r2, r4, #176	; 0xb0
  475f50:	e3a0c031 	mov	ip, #49	; 0x31
  475f54:	e3e01000 	mvn	r1, #0	; 0x0
  475f58:	e58430b8 	str	r3, [r4, #184]
  475f5c:	e3a03000 	mov	r3, #0	; 0x0
  475f60:	e584c0c4 	str	ip, [r4, #196]
  475f64:	e3a0c0ff 	mov	ip, #255	; 0xff
  475f68:	e58430c0 	str	r3, [r4, #192]
  475f6c:	e58420b4 	str	r2, [r4, #180]
  475f70:	e1c438b0 	strh	r3, [r4, #128]
  475f74:	e584c0c8 	str	ip, [r4, #200]
  475f78:	e5841084 	str	r1, [r4, #132]
  475f7c:	e5843088 	str	r3, [r4, #136]
  475f80:	e5843090 	str	r3, [r4, #144]
  475f84:	e5843098 	str	r3, [r4, #152]
  475f88:	e584309c 	str	r3, [r4, #156]
  475f8c:	e58430a0 	str	r3, [r4, #160]
  475f90:	e58430a4 	str	r3, [r4, #164]
  475f94:	e58430a8 	str	r3, [r4, #168]
  475f98:	e58430ac 	str	r3, [r4, #172]
  475f9c:	e58420b0 	str	r2, [r4, #176]
  475fa0:	e58430bc 	str	r3, [r4, #188]
  475fa4:	e5c480cc 	strb	r8, [r4, #204]
  475fa8:	e584007c 	str	r0, [r4, #124]
  475fac:	0a000002 	beq	475fbc <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x130>
  475fb0:	e1a00007 	mov	r0, r7
  475fb4:	ebfbe96a 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  475fb8:	e0871000 	add	r1, r7, r0
  475fbc:	e28d2c01 	add	r2, sp, #256	; 0x100
  475fc0:	e1a00007 	mov	r0, r7
  475fc4:	eb006e44 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  475fc8:	e28d1f46 	add	r1, sp, #280	; 0x118
  475fcc:	e1a0200a 	mov	r2, sl
  475fd0:	e5210044 	str	r0, [r1, #-68]!
  475fd4:	e1a00004 	mov	r0, r4
  475fd8:	eb000439 	bl	4770c4 <_ZN14CStreamTexture15findTexturePathERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSbIcS1_N6glitch4core10SAllocatorIcLNS7_6memory13E_MEMORY_HINTE0EEEE>
  475fdc:	e59d00d4 	ldr	r0, [sp, #212]
  475fe0:	e28d10f0 	add	r1, sp, #240	; 0xf0
  475fe4:	e240000c 	sub	r0, r0, #12	; 0xc
  475fe8:	ebfe3c1c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  475fec:	e1a00004 	mov	r0, r4
  475ff0:	e5941078 	ldr	r1, [r4, #120]
  475ff4:	ebfc5ac1 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  475ff8:	e59430b8 	ldr	r3, [r4, #184]
  475ffc:	e3530004 	cmp	r3, #4	; 0x4
  476000:	908ff103 	addls	pc, pc, r3, lsl #2
  476004:	ea000014 	b	47605c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x1d0>
  476008:	ea000047 	b	47612c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x2a0>
  47600c:	ea000046 	b	47612c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x2a0>
  476010:	ea000001 	b	47601c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x190>
  476014:	ea000000 	b	47601c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x190>
  476018:	eaffffff 	b	47601c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x190>
  47601c:	e59f25ac 	ldr	r2, [pc, #1452]	; 4765d0 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x744>
  476020:	e28d7038 	add	r7, sp, #56	; 0x38
  476024:	e5941000 	ldr	r1, [r4]
  476028:	e1a00007 	mov	r0, r7
  47602c:	e08f2002 	add	r2, pc, r2
  476030:	e7922103 	ldr	r2, [r2, r3, lsl #2]
  476034:	ebfbebde 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  476038:	e59d3044 	ldr	r3, [sp, #68]
  47603c:	e59d2048 	ldr	r2, [sp, #72]
  476040:	e287004c 	add	r0, r7, #76	; 0x4c
  476044:	e58430c0 	str	r3, [r4, #192]
  476048:	e58420bc 	str	r2, [r4, #188]
  47604c:	ebfffcc6 	bl	47536c <_Z30updateWaitingToBeBoundTexturesv+0x89c>
  476050:	e3a03000 	mov	r3, #0	; 0x0
  476054:	e58430c8 	str	r3, [r4, #200]
  476058:	e58400c4 	str	r0, [r4, #196]
  47605c:	e59430bc 	ldr	r3, [r4, #188]
  476060:	e3a02000 	mov	r2, #0	; 0x0
  476064:	e5842088 	str	r2, [r4, #136]
  476068:	e1b030c3 	asrs	r3, r3, #1
  47606c:	0a000005 	beq	476088 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x1fc>
  476070:	e3a02001 	mov	r2, #1	; 0x1
  476074:	e1b030c3 	asrs	r3, r3, #1
  476078:	e2822001 	add	r2, r2, #1	; 0x1
  47607c:	1afffffc 	bne	476074 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x1e8>
  476080:	e2422001 	sub	r2, r2, #1	; 0x1
  476084:	e5842088 	str	r2, [r4, #136]
  476088:	e3580000 	cmp	r8, #0	; 0x0
  47608c:	1a000038 	bne	476174 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x2e8>
  476090:	e59f153c 	ldr	r1, [pc, #1340]	; 4765d4 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x748>
  476094:	e28d80bc 	add	r8, sp, #188	; 0xbc
  476098:	e28d20f4 	add	r2, sp, #244	; 0xf4
  47609c:	e1a00008 	mov	r0, r8
  4760a0:	e08f1001 	add	r1, pc, r1
  4760a4:	e28d70b8 	add	r7, sp, #184	; 0xb8
  4760a8:	ebfdfbe6 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4760ac:	e59f1524 	ldr	r1, [pc, #1316]	; 4765d8 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x74c>
  4760b0:	e2843078 	add	r3, r4, #120	; 0x78
  4760b4:	e58d3000 	str	r3, [sp]
  4760b8:	e1a02004 	mov	r2, r4
  4760bc:	e1a03008 	mov	r3, r8
  4760c0:	e795c001 	ldr	ip, [r5, r1]
  4760c4:	e1a00007 	mov	r0, r7
  4760c8:	e1a01004 	mov	r1, r4
  4760cc:	e2848098 	add	r8, r4, #152	; 0x98
  4760d0:	e59cc000 	ldr	ip, [ip]
  4760d4:	e59ce074 	ldr	lr, [ip, #116]
  4760d8:	e3a0c001 	mov	ip, #1	; 0x1
  4760dc:	e58dc008 	str	ip, [sp, #8]
  4760e0:	e58de004 	str	lr, [sp, #4]
  4760e4:	eb00081c 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  4760e8:	e1a01007 	mov	r1, r7
  4760ec:	e1a00008 	mov	r0, r8
  4760f0:	eb0058b1 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  4760f4:	e1a00007 	mov	r0, r7
  4760f8:	ebfdfa2b 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  4760fc:	e59d00bc 	ldr	r0, [sp, #188]
  476100:	e28d10e0 	add	r1, sp, #224	; 0xe0
  476104:	e240000c 	sub	r0, r0, #12	; 0xc
  476108:	ebfe3bd4 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47610c:	e7953006 	ldr	r3, [r5, r6]
  476110:	e1a00004 	mov	r0, r4
  476114:	e59d2114 	ldr	r2, [sp, #276]
  476118:	e5933000 	ldr	r3, [r3]
  47611c:	e1520003 	cmp	r2, r3
  476120:	1a000126 	bne	4765c0 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x734>
  476124:	e28ddf47 	add	sp, sp, #284	; 0x11c
  476128:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47612c:	e59f24a8 	ldr	r2, [pc, #1192]	; 4765dc <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x750>
  476130:	e28d0038 	add	r0, sp, #56	; 0x38
  476134:	e5941000 	ldr	r1, [r4]
  476138:	e08f2002 	add	r2, pc, r2
  47613c:	e7922103 	ldr	r2, [r2, r3, lsl #2]
  476140:	ebfbeb9b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  476144:	e59d303c 	ldr	r3, [sp, #60]
  476148:	e59d2040 	ldr	r2, [sp, #64]
  47614c:	e59d7048 	ldr	r7, [sp, #72]
  476150:	e58430c0 	str	r3, [r4, #192]
  476154:	e1a00007 	mov	r0, r7
  476158:	e58420bc 	str	r2, [r4, #188]
  47615c:	ebfffc23 	bl	4751f0 <_Z30updateWaitingToBeBoundTexturesv+0x720>
  476160:	e2177c02 	ands	r7, r7, #512	; 0x200
  476164:	13a07003 	movne	r7, #3	; 0x3
  476168:	e58470c8 	str	r7, [r4, #200]
  47616c:	e58400c4 	str	r0, [r4, #196]
  476170:	eaffffb9 	b	47605c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x1d0>
  476174:	eb0009ee 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  476178:	e59fe458 	ldr	lr, [pc, #1112]	; 4765d8 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x74c>
  47617c:	e284c078 	add	ip, r4, #120	; 0x78
  476180:	e59fb458 	ldr	fp, [pc, #1112]	; 4765e0 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x754>
  476184:	e58dc020 	str	ip, [sp, #32]
  476188:	e28dc0d8 	add	ip, sp, #216	; 0xd8
  47618c:	e58de030 	str	lr, [sp, #48]
  476190:	e284e0a4 	add	lr, r4, #164	; 0xa4
  476194:	e58dc028 	str	ip, [sp, #40]
  476198:	e28d30d0 	add	r3, sp, #208	; 0xd0
  47619c:	e58de024 	str	lr, [sp, #36]
  4761a0:	e28de0dc 	add	lr, sp, #220	; 0xdc
  4761a4:	e58de02c 	str	lr, [sp, #44]
  4761a8:	e08fb00b 	add	fp, pc, fp
  4761ac:	e1a0100b 	mov	r1, fp
  4761b0:	e3a0c000 	mov	ip, #0	; 0x0
  4761b4:	e28d20fc 	add	r2, sp, #252	; 0xfc
  4761b8:	e28da0cc 	add	sl, sp, #204	; 0xcc
  4761bc:	e59f7420 	ldr	r7, [pc, #1056]	; 4765e4 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x758>
  4761c0:	e28d8f42 	add	r8, sp, #264	; 0x108
  4761c4:	e08f7007 	add	r7, pc, r7
  4761c8:	e5d0e001 	ldrb	lr, [r0, #1]
  4761cc:	e1a00003 	mov	r0, r3
  4761d0:	e5c4c095 	strb	ip, [r4, #149]
  4761d4:	e5c4e094 	strb	lr, [r4, #148]
  4761d8:	e58d3014 	str	r3, [sp, #20]
  4761dc:	ebfdfb99 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4761e0:	e59d2030 	ldr	r2, [sp, #48]
  4761e4:	e795c002 	ldr	ip, [r5, r2]
  4761e8:	e59c2000 	ldr	r2, [ip]
  4761ec:	e5922074 	ldr	r2, [r2, #116]
  4761f0:	e58dc010 	str	ip, [sp, #16]
  4761f4:	e58d2034 	str	r2, [sp, #52]
  4761f8:	eb12131e 	bl	8fae78 <_ZN3glf6Thread7sIsMainEv>
  4761fc:	e59de020 	ldr	lr, [sp, #32]
  476200:	e1a02004 	mov	r2, r4
  476204:	e59d3014 	ldr	r3, [sp, #20]
  476208:	e1a01004 	mov	r1, r4
  47620c:	e58de000 	str	lr, [sp]
  476210:	e59de034 	ldr	lr, [sp, #52]
  476214:	e58de004 	str	lr, [sp, #4]
  476218:	e58d0008 	str	r0, [sp, #8]
  47621c:	e1a0000a 	mov	r0, sl
  476220:	eb0007cd 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  476224:	e59d00d0 	ldr	r0, [sp, #208]
  476228:	e28d10ec 	add	r1, sp, #236	; 0xec
  47622c:	e240000c 	sub	r0, r0, #12	; 0xc
  476230:	ebfe3b8a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476234:	e59d0024 	ldr	r0, [sp, #36]
  476238:	e1a0100a 	mov	r1, sl
  47623c:	eb0068d3 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476240:	e1a01007 	mov	r1, r7
  476244:	e59d0020 	ldr	r0, [sp, #32]
  476248:	eb00acb7 	bl	4a152c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3a8c>
  47624c:	e59f1394 	ldr	r1, [pc, #916]	; 4765e8 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x75c>
  476250:	e1a02007 	mov	r2, r7
  476254:	e3a03001 	mov	r3, #1	; 0x1
  476258:	e08f1001 	add	r1, pc, r1
  47625c:	e28d7f46 	add	r7, sp, #280	; 0x118
  476260:	e58d0020 	str	r0, [sp, #32]
  476264:	e1a00008 	mov	r0, r8
  476268:	ebfbebe7 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  47626c:	e5940078 	ldr	r0, [r4, #120]
  476270:	e59d1028 	ldr	r1, [sp, #40]
  476274:	e59d202c 	ldr	r2, [sp, #44]
  476278:	e240000c 	sub	r0, r0, #12	; 0xc
  47627c:	ebfe3b87 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  476280:	e59d1020 	ldr	r1, [sp, #32]
  476284:	e3a0200a 	mov	r2, #10	; 0xa
  476288:	e1a03008 	mov	r3, r8
  47628c:	e5270050 	str	r0, [r7, #-80]!
  476290:	e1a00007 	mov	r0, r7
  476294:	eb006929 	bl	490740 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7replaceEjjPKc>
  476298:	e1a00009 	mov	r0, r9
  47629c:	e59d10c8 	ldr	r1, [sp, #200]
  4762a0:	ebfc5a16 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  4762a4:	e59dc010 	ldr	ip, [sp, #16]
  4762a8:	e3500000 	cmp	r0, #0	; 0x0
  4762ac:	1a000078 	bne	476494 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x608>
  4762b0:	e59d0024 	ldr	r0, [sp, #36]
  4762b4:	e1a0100a 	mov	r1, sl
  4762b8:	eb0068b4 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  4762bc:	e59d00c8 	ldr	r0, [sp, #200]
  4762c0:	e28d90e4 	add	r9, sp, #228	; 0xe4
  4762c4:	e1a01009 	mov	r1, r9
  4762c8:	e240000c 	sub	r0, r0, #12	; 0xc
  4762cc:	ebfe3b63 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4762d0:	e59f1314 	ldr	r1, [pc, #788]	; 4765ec <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x760>
  4762d4:	e59f2314 	ldr	r2, [pc, #788]	; 4765f0 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x764>
  4762d8:	e3a03002 	mov	r3, #2	; 0x2
  4762dc:	e08f1001 	add	r1, pc, r1
  4762e0:	e1a00008 	mov	r0, r8
  4762e4:	e08f2002 	add	r2, pc, r2
  4762e8:	ebfbebc7 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4762ec:	e5940078 	ldr	r0, [r4, #120]
  4762f0:	e59d1028 	ldr	r1, [sp, #40]
  4762f4:	e59d202c 	ldr	r2, [sp, #44]
  4762f8:	e240000c 	sub	r0, r0, #12	; 0xc
  4762fc:	ebfe3b67 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  476300:	e59d1020 	ldr	r1, [sp, #32]
  476304:	e3a0200a 	mov	r2, #10	; 0xa
  476308:	e1a03008 	mov	r3, r8
  47630c:	e58d00c8 	str	r0, [sp, #200]
  476310:	e1a00007 	mov	r0, r7
  476314:	eb006909 	bl	490740 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7replaceEjjPKc>
  476318:	e59d0018 	ldr	r0, [sp, #24]
  47631c:	e59d10c8 	ldr	r1, [sp, #200]
  476320:	ebfc59f6 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  476324:	e3500000 	cmp	r0, #0	; 0x0
  476328:	1a00007b 	bne	47651c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x690>
  47632c:	e59d0024 	ldr	r0, [sp, #36]
  476330:	e1a0100a 	mov	r1, sl
  476334:	eb006895 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476338:	e59d00c8 	ldr	r0, [sp, #200]
  47633c:	e1a01009 	mov	r1, r9
  476340:	e240000c 	sub	r0, r0, #12	; 0xc
  476344:	ebfe3b45 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476348:	e59f12a4 	ldr	r1, [pc, #676]	; 4765f4 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x768>
  47634c:	e59f22a4 	ldr	r2, [pc, #676]	; 4765f8 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x76c>
  476350:	e3a03003 	mov	r3, #3	; 0x3
  476354:	e08f1001 	add	r1, pc, r1
  476358:	e1a00008 	mov	r0, r8
  47635c:	e08f2002 	add	r2, pc, r2
  476360:	ebfbeba9 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  476364:	e5940078 	ldr	r0, [r4, #120]
  476368:	e59d1028 	ldr	r1, [sp, #40]
  47636c:	e59d202c 	ldr	r2, [sp, #44]
  476370:	e240000c 	sub	r0, r0, #12	; 0xc
  476374:	ebfe3b49 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  476378:	e59d1020 	ldr	r1, [sp, #32]
  47637c:	e1a03008 	mov	r3, r8
  476380:	e3a0200a 	mov	r2, #10	; 0xa
  476384:	e58d00c8 	str	r0, [sp, #200]
  476388:	e1a00007 	mov	r0, r7
  47638c:	eb0068eb 	bl	490740 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7replaceEjjPKc>
  476390:	e59d001c 	ldr	r0, [sp, #28]
  476394:	e59d10c8 	ldr	r1, [sp, #200]
  476398:	ebfc59d8 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  47639c:	e3500000 	cmp	r0, #0	; 0x0
  4763a0:	0a000059 	beq	47650c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x680>
  4763a4:	e59f1250 	ldr	r1, [pc, #592]	; 4765fc <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x770>
  4763a8:	e28db0c4 	add	fp, sp, #196	; 0xc4
  4763ac:	e28d20f8 	add	r2, sp, #248	; 0xf8
  4763b0:	e1a0000b 	mov	r0, fp
  4763b4:	e08f1001 	add	r1, pc, r1
  4763b8:	e28d8038 	add	r8, sp, #56	; 0x38
  4763bc:	ebfdfb21 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4763c0:	e59d3030 	ldr	r3, [sp, #48]
  4763c4:	e58d7000 	str	r7, [sp]
  4763c8:	e1a00008 	mov	r0, r8
  4763cc:	e59d201c 	ldr	r2, [sp, #28]
  4763d0:	e7951003 	ldr	r1, [r5, r3]
  4763d4:	e1a0300b 	mov	r3, fp
  4763d8:	e591c000 	ldr	ip, [r1]
  4763dc:	e1a01004 	mov	r1, r4
  4763e0:	e59ce074 	ldr	lr, [ip, #116]
  4763e4:	e3a0c001 	mov	ip, #1	; 0x1
  4763e8:	e58dc008 	str	ip, [sp, #8]
  4763ec:	e58de004 	str	lr, [sp, #4]
  4763f0:	eb000759 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  4763f4:	e59d00c4 	ldr	r0, [sp, #196]
  4763f8:	e28d10e8 	add	r1, sp, #232	; 0xe8
  4763fc:	e240000c 	sub	r0, r0, #12	; 0xc
  476400:	ebfe3b16 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476404:	e59d0024 	ldr	r0, [sp, #36]
  476408:	e1a01008 	mov	r1, r8
  47640c:	eb00685f 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476410:	e1a00008 	mov	r0, r8
  476414:	ebfdf964 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476418:	e59d00c8 	ldr	r0, [sp, #200]
  47641c:	e1a01009 	mov	r1, r9
  476420:	e240000c 	sub	r0, r0, #12	; 0xc
  476424:	ebfe3b0d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476428:	e5d41094 	ldrb	r1, [r4, #148]
  47642c:	e59430a4 	ldr	r3, [r4, #164]
  476430:	e2840098 	add	r0, r4, #152	; 0x98
  476434:	e0831101 	add	r1, r3, r1, lsl #2
  476438:	eb0057df 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  47643c:	e5948098 	ldr	r8, [r4, #152]
  476440:	e3580000 	cmp	r8, #0	; 0x0
  476444:	0a000053 	beq	476598 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x70c>
  476448:	e5d43094 	ldrb	r3, [r4, #148]
  47644c:	e28d70c0 	add	r7, sp, #192	; 0xc0
  476450:	e1a00007 	mov	r0, r7
  476454:	e3530000 	cmp	r3, #0	; 0x0
  476458:	12433001 	subne	r3, r3, #1	; 0x1
  47645c:	03a0200c 	moveq	r2, #12	; 0xc
  476460:	11a02103 	lslne	r2, r3, #2
  476464:	e59430a4 	ldr	r3, [r4, #164]
  476468:	e7931002 	ldr	r1, [r3, r2]
  47646c:	eb00a1fb 	bl	49ec60 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11c0>
  476470:	e1a01007 	mov	r1, r7
  476474:	e3a02000 	mov	r2, #0	; 0x0
  476478:	e1a00008 	mov	r0, r8
  47647c:	eb0ba069 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  476480:	e1a00007 	mov	r0, r7
  476484:	ebfdf948 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476488:	e1a0000a 	mov	r0, sl
  47648c:	ebfdf946 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476490:	eaffff1d 	b	47610c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x280>
  476494:	e28d30c4 	add	r3, sp, #196	; 0xc4
  476498:	e1a0100b 	mov	r1, fp
  47649c:	e28d20f8 	add	r2, sp, #248	; 0xf8
  4764a0:	e1a00003 	mov	r0, r3
  4764a4:	e58d3014 	str	r3, [sp, #20]
  4764a8:	e28db038 	add	fp, sp, #56	; 0x38
  4764ac:	e58dc010 	str	ip, [sp, #16]
  4764b0:	ebfdfae4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4764b4:	e59dc010 	ldr	ip, [sp, #16]
  4764b8:	e1a02009 	mov	r2, r9
  4764bc:	e59d3014 	ldr	r3, [sp, #20]
  4764c0:	e1a0000b 	mov	r0, fp
  4764c4:	e59c1000 	ldr	r1, [ip]
  4764c8:	e3a0c001 	mov	ip, #1	; 0x1
  4764cc:	e58d7000 	str	r7, [sp]
  4764d0:	e591e074 	ldr	lr, [r1, #116]
  4764d4:	e1a01004 	mov	r1, r4
  4764d8:	e58dc008 	str	ip, [sp, #8]
  4764dc:	e58de004 	str	lr, [sp, #4]
  4764e0:	eb00071d 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  4764e4:	e59d00c4 	ldr	r0, [sp, #196]
  4764e8:	e28d10e8 	add	r1, sp, #232	; 0xe8
  4764ec:	e240000c 	sub	r0, r0, #12	; 0xc
  4764f0:	ebfe3ada 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4764f4:	e59d0024 	ldr	r0, [sp, #36]
  4764f8:	e1a0100b 	mov	r1, fp
  4764fc:	eb006823 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476500:	e1a0000b 	mov	r0, fp
  476504:	ebfdf928 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476508:	eaffff6b 	b	4762bc <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x430>
  47650c:	e59d0024 	ldr	r0, [sp, #36]
  476510:	e1a0100a 	mov	r1, sl
  476514:	eb00681d 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  476518:	eaffffbe 	b	476418 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x58c>
  47651c:	e59f10dc 	ldr	r1, [pc, #220]	; 476600 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x774>
  476520:	e28d30c4 	add	r3, sp, #196	; 0xc4
  476524:	e28d20f8 	add	r2, sp, #248	; 0xf8
  476528:	e1a00003 	mov	r0, r3
  47652c:	e08f1001 	add	r1, pc, r1
  476530:	e58d3014 	str	r3, [sp, #20]
  476534:	ebfdfac3 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  476538:	e59d2030 	ldr	r2, [sp, #48]
  47653c:	e58d7000 	str	r7, [sp]
  476540:	e28db038 	add	fp, sp, #56	; 0x38
  476544:	e59d3014 	ldr	r3, [sp, #20]
  476548:	e1a0000b 	mov	r0, fp
  47654c:	e7951002 	ldr	r1, [r5, r2]
  476550:	e59d2018 	ldr	r2, [sp, #24]
  476554:	e591c000 	ldr	ip, [r1]
  476558:	e1a01004 	mov	r1, r4
  47655c:	e59ce074 	ldr	lr, [ip, #116]
  476560:	e3a0c001 	mov	ip, #1	; 0x1
  476564:	e58dc008 	str	ip, [sp, #8]
  476568:	e58de004 	str	lr, [sp, #4]
  47656c:	eb0006fa 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  476570:	e59d00c4 	ldr	r0, [sp, #196]
  476574:	e28d10e8 	add	r1, sp, #232	; 0xe8
  476578:	e240000c 	sub	r0, r0, #12	; 0xc
  47657c:	ebfe3ab7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476580:	e59d0024 	ldr	r0, [sp, #36]
  476584:	e1a0100b 	mov	r1, fp
  476588:	eb006800 	bl	490590 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5video8ITextureEEESaIS5_EE9push_backERKS5_>
  47658c:	e1a0000b 	mov	r0, fp
  476590:	ebfdf905 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476594:	eaffff67 	b	476338 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x4ac>
  476598:	e59f0064 	ldr	r0, [pc, #100]	; 476604 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x778>
  47659c:	e3a010a6 	mov	r1, #166	; 0xa6
  4765a0:	e59f2060 	ldr	r2, [pc, #96]	; 476608 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x77c>
  4765a4:	e59f3060 	ldr	r3, [pc, #96]	; 47660c <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x780>
  4765a8:	e08f0000 	add	r0, pc, r0
  4765ac:	e08f2002 	add	r2, pc, r2
  4765b0:	e08f3003 	add	r3, pc, r3
  4765b4:	ebfbeb71 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4765b8:	e5948098 	ldr	r8, [r4, #152]
  4765bc:	eaffffa1 	b	476448 <_ZN14CStreamTextureC2EPKN5boost13intrusive_ptrIN6glitch7collada8CResFileEEERKSbIcSt11char_traitsIcENS2_4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEPKNS1_INS2_2io9IReadFileEEE23CompressedTextureFormatPNS2_5video15CTextureManagerEPNS3_6SImageEPKcb+0x5bc>
  4765c0:	ebfbe919 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4765c4:	00a0f608 	.word	0x00a0f608
  4765c8:	00004038 	.word	0x00004038
  4765cc:	000041b8 	.word	0x000041b8
  4765d0:	008c329c 	.word	0x008c329c
  4765d4:	008c25cc 	.word	0x008c25cc
  4765d8:	000019f8 	.word	0x000019f8
  4765dc:	008c3190 	.word	0x008c3190
  4765e0:	008c24c4 	.word	0x008c24c4
  4765e4:	008c24b4 	.word	0x008c24b4
  4765e8:	008c3050 	.word	0x008c3050
  4765ec:	008c2fcc 	.word	0x008c2fcc
  4765f0:	008c2394 	.word	0x008c2394
  4765f4:	008c2f54 	.word	0x008c2f54
  4765f8:	008c231c 	.word	0x008c231c
  4765fc:	008c22b8 	.word	0x008c22b8
  476600:	008c2140 	.word	0x008c2140
  476604:	008b37ec 	.word	0x008b37ec
  476608:	008c3254 	.word	0x008c3254
  47660c:	008b3820 	.word	0x008b3820
