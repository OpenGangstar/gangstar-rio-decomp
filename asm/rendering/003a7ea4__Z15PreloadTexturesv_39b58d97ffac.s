/* _Z15PreloadTexturesv
 * PreloadTextures()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4594
 * Address: 0x003a7ea4  Size: 0xa40
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PreloadTextures
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4594
 * Status: analysis listing
 */

003a7ea4 <_Z15PreloadTexturesv>:
  3a7ea4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a7ea8:	e24dd064 	sub	sp, sp, #100	; 0x64
  3a7eac:	ebffa5c5 	bl	3915c8 <_Z14GetVideoDriverv>
  3a7eb0:	e59f3928 	ldr	r3, [pc, #2344]	; 3a87e0 <_Z15PreloadTexturesv+0x93c>
  3a7eb4:	e59fc928 	ldr	ip, [pc, #2344]	; 3a87e4 <_Z15PreloadTexturesv+0x940>
  3a7eb8:	e28de018 	add	lr, sp, #24	; 0x18
  3a7ebc:	e08f3003 	add	r3, pc, r3
  3a7ec0:	e58d3004 	str	r3, [sp, #4]
  3a7ec4:	e59f391c 	ldr	r3, [pc, #2332]	; 3a87e8 <_Z15PreloadTexturesv+0x944>
  3a7ec8:	e08fc00c 	add	ip, pc, ip
  3a7ecc:	e59f2918 	ldr	r2, [pc, #2328]	; 3a87ec <_Z15PreloadTexturesv+0x948>
  3a7ed0:	e28eb028 	add	fp, lr, #40	; 0x28
  3a7ed4:	e08f3003 	add	r3, pc, r3
  3a7ed8:	e58d3008 	str	r3, [sp, #8]
  3a7edc:	e59f390c 	ldr	r3, [pc, #2316]	; 3a87f0 <_Z15PreloadTexturesv+0x94c>
  3a7ee0:	e24e7004 	sub	r7, lr, #4	; 0x4
  3a7ee4:	e58d2014 	str	r2, [sp, #20]
  3a7ee8:	e28da05c 	add	sl, sp, #92	; 0x5c
  3a7eec:	e08f3003 	add	r3, pc, r3
  3a7ef0:	e58d300c 	str	r3, [sp, #12]
  3a7ef4:	e59f38f8 	ldr	r3, [pc, #2296]	; 3a87f4 <_Z15PreloadTexturesv+0x950>
  3a7ef8:	e59f48f8 	ldr	r4, [pc, #2296]	; 3a87f8 <_Z15PreloadTexturesv+0x954>
  3a7efc:	e08f3003 	add	r3, pc, r3
  3a7f00:	e58d3010 	str	r3, [sp, #16]
  3a7f04:	e08f4004 	add	r4, pc, r4
  3a7f08:	e59f58ec 	ldr	r5, [pc, #2284]	; 3a87fc <_Z15PreloadTexturesv+0x958>
  3a7f0c:	e59090c8 	ldr	r9, [r0, #200]
  3a7f10:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  3a7f14:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  3a7f18:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  3a7f1c:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  3a7f20:	e89c0007 	ldm	ip, {r0, r1, r2}
  3a7f24:	e88e0007 	stm	lr, {r0, r1, r2}
  3a7f28:	ea000024 	b	3a7fc0 <_Z15PreloadTexturesv+0x11c>
  3a7f2c:	e1a00006 	mov	r0, r6
  3a7f30:	e5963000 	ldr	r3, [r6]
  3a7f34:	e1a0e00f 	mov	lr, pc
  3a7f38:	e593f004 	ldr	pc, [r3, #4]
  3a7f3c:	e7943005 	ldr	r3, [r4, r5]
  3a7f40:	e5936004 	ldr	r6, [r3, #4]
  3a7f44:	e5160004 	ldr	r0, [r6, #-4]
  3a7f48:	e3500000 	cmp	r0, #0	; 0x0
  3a7f4c:	0a00003c 	beq	3a8044 <_Z15PreloadTexturesv+0x1a0>
  3a7f50:	e3001000 	movw	r1, #0	; 0x0
  3a7f54:	e3441080 	movt	r1, #16512	; 0x4080
  3a7f58:	eb0edb2d 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  3a7f5c:	e7943005 	ldr	r3, [r4, r5]
  3a7f60:	e5936004 	ldr	r6, [r3, #4]
  3a7f64:	e5160004 	ldr	r0, [r6, #-4]
  3a7f68:	e3500000 	cmp	r0, #0	; 0x0
  3a7f6c:	0a000041 	beq	3a8078 <_Z15PreloadTexturesv+0x1d4>
  3a7f70:	e3a01001 	mov	r1, #1	; 0x1
  3a7f74:	eb0edacf 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a7f78:	e7948005 	ldr	r8, [r4, r5]
  3a7f7c:	e5986004 	ldr	r6, [r8, #4]
  3a7f80:	e2462004 	sub	r2, r6, #4	; 0x4
  3a7f84:	e5163004 	ldr	r3, [r6, #-4]
  3a7f88:	e3530000 	cmp	r3, #0	; 0x0
  3a7f8c:	11a08002 	movne	r8, r2
  3a7f90:	11a06003 	movne	r6, r3
  3a7f94:	0a000058 	beq	3a80fc <_Z15PreloadTexturesv+0x258>
  3a7f98:	e3530000 	cmp	r3, #0	; 0x0
  3a7f9c:	0a00003e 	beq	3a809c <_Z15PreloadTexturesv+0x1f8>
  3a7fa0:	e5d3103b 	ldrb	r1, [r3, #59]
  3a7fa4:	e1a00006 	mov	r0, r6
  3a7fa8:	e3510001 	cmp	r1, #1	; 0x1
  3a7fac:	83a01005 	movhi	r1, #5	; 0x5
  3a7fb0:	93a01001 	movls	r1, #1	; 0x1
  3a7fb4:	eb0edaad 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a7fb8:	e157000b 	cmp	r7, fp
  3a7fbc:	0a000047 	beq	3a80e0 <_Z15PreloadTexturesv+0x23c>
  3a7fc0:	e1a01009 	mov	r1, r9
  3a7fc4:	e5b72004 	ldr	r2, [r7, #4]!
  3a7fc8:	e3a03000 	mov	r3, #0	; 0x0
  3a7fcc:	e1a0000a 	mov	r0, sl
  3a7fd0:	eb0ec0bb 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3a7fd4:	e1a0000a 	mov	r0, sl
  3a7fd8:	eb01c89f 	bl	41a25c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1a44>
  3a7fdc:	e59d605c 	ldr	r6, [sp, #92]
  3a7fe0:	e3560000 	cmp	r6, #0	; 0x0
  3a7fe4:	0affffd4 	beq	3a7f3c <_Z15PreloadTexturesv+0x98>
  3a7fe8:	e2860004 	add	r0, r6, #4	; 0x4
  3a7fec:	e3a01001 	mov	r1, #1	; 0x1
  3a7ff0:	ebff7b20 	bl	386c78 <__aeabi_uwrite8+0x648>
  3a7ff4:	e3500000 	cmp	r0, #0	; 0x0
  3a7ff8:	0affffcb 	beq	3a7f2c <_Z15PreloadTexturesv+0x88>
  3a7ffc:	e5961004 	ldr	r1, [r6, #4]
  3a8000:	e3510001 	cmp	r1, #1	; 0x1
  3a8004:	1affffcc 	bne	3a7f3c <_Z15PreloadTexturesv+0x98>
  3a8008:	e5960050 	ldr	r0, [r6, #80]
  3a800c:	e3500000 	cmp	r0, #0	; 0x0
  3a8010:	e58d0044 	str	r0, [sp, #68]
  3a8014:	0a000001 	beq	3a8020 <_Z15PreloadTexturesv+0x17c>
  3a8018:	e2800004 	add	r0, r0, #4	; 0x4
  3a801c:	ebff7b07 	bl	386c40 <__aeabi_uwrite8+0x610>
  3a8020:	e1a00006 	mov	r0, r6
  3a8024:	eb0ede45 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  3a8028:	e28d0044 	add	r0, sp, #68	; 0x44
  3a802c:	eb01325e 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a8030:	e7943005 	ldr	r3, [r4, r5]
  3a8034:	e5936004 	ldr	r6, [r3, #4]
  3a8038:	e5160004 	ldr	r0, [r6, #-4]
  3a803c:	e3500000 	cmp	r0, #0	; 0x0
  3a8040:	1affffc2 	bne	3a7f50 <_Z15PreloadTexturesv+0xac>
  3a8044:	e59d300c 	ldr	r3, [sp, #12]
  3a8048:	e3a010a6 	mov	r1, #166	; 0xa6
  3a804c:	e99d0005 	ldmib	sp, {r0, r2}
  3a8050:	ebff24ca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8054:	e3001000 	movw	r1, #0	; 0x0
  3a8058:	e5160004 	ldr	r0, [r6, #-4]
  3a805c:	e3441080 	movt	r1, #16512	; 0x4080
  3a8060:	eb0edaeb 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  3a8064:	e7943005 	ldr	r3, [r4, r5]
  3a8068:	e5936004 	ldr	r6, [r3, #4]
  3a806c:	e5160004 	ldr	r0, [r6, #-4]
  3a8070:	e3500000 	cmp	r0, #0	; 0x0
  3a8074:	1affffbd 	bne	3a7f70 <_Z15PreloadTexturesv+0xcc>
  3a8078:	e59d3014 	ldr	r3, [sp, #20]
  3a807c:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8080:	e59d0010 	ldr	r0, [sp, #16]
  3a8084:	e08f2003 	add	r2, pc, r3
  3a8088:	e59f3770 	ldr	r3, [pc, #1904]	; 3a8800 <_Z15PreloadTexturesv+0x95c>
  3a808c:	e08f3003 	add	r3, pc, r3
  3a8090:	ebff24ba 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8094:	e5160004 	ldr	r0, [r6, #-4]
  3a8098:	eaffffb4 	b	3a7f70 <_Z15PreloadTexturesv+0xcc>
  3a809c:	e59f0760 	ldr	r0, [pc, #1888]	; 3a8804 <_Z15PreloadTexturesv+0x960>
  3a80a0:	e3a010a6 	mov	r1, #166	; 0xa6
  3a80a4:	e59f275c 	ldr	r2, [pc, #1884]	; 3a8808 <_Z15PreloadTexturesv+0x964>
  3a80a8:	e59f375c 	ldr	r3, [pc, #1884]	; 3a880c <_Z15PreloadTexturesv+0x968>
  3a80ac:	e08f0000 	add	r0, pc, r0
  3a80b0:	e08f2002 	add	r2, pc, r2
  3a80b4:	e08f3003 	add	r3, pc, r3
  3a80b8:	ebff24b0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a80bc:	e5983000 	ldr	r3, [r8]
  3a80c0:	e1a00006 	mov	r0, r6
  3a80c4:	e5d3103b 	ldrb	r1, [r3, #59]
  3a80c8:	e3510001 	cmp	r1, #1	; 0x1
  3a80cc:	83a01005 	movhi	r1, #5	; 0x5
  3a80d0:	93a01001 	movls	r1, #1	; 0x1
  3a80d4:	eb0eda65 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a80d8:	e157000b 	cmp	r7, fp
  3a80dc:	1affffb7 	bne	3a7fc0 <_Z15PreloadTexturesv+0x11c>
  3a80e0:	e59f3728 	ldr	r3, [pc, #1832]	; 3a8810 <_Z15PreloadTexturesv+0x96c>
  3a80e4:	e7943003 	ldr	r3, [r4, r3]
  3a80e8:	e5933000 	ldr	r3, [r3]
  3a80ec:	e3530003 	cmp	r3, #3	; 0x3
  3a80f0:	0a00000e 	beq	3a8130 <_Z15PreloadTexturesv+0x28c>
  3a80f4:	e28dd064 	add	sp, sp, #100	; 0x64
  3a80f8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a80fc:	e59f0710 	ldr	r0, [pc, #1808]	; 3a8814 <_Z15PreloadTexturesv+0x970>
  3a8100:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8104:	e59f270c 	ldr	r2, [pc, #1804]	; 3a8818 <_Z15PreloadTexturesv+0x974>
  3a8108:	e59f370c 	ldr	r3, [pc, #1804]	; 3a881c <_Z15PreloadTexturesv+0x978>
  3a810c:	e08f0000 	add	r0, pc, r0
  3a8110:	e08f2002 	add	r2, pc, r2
  3a8114:	e08f3003 	add	r3, pc, r3
  3a8118:	ebff2498 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a811c:	e5983004 	ldr	r3, [r8, #4]
  3a8120:	e5166004 	ldr	r6, [r6, #-4]
  3a8124:	e2438004 	sub	r8, r3, #4	; 0x4
  3a8128:	e5133004 	ldr	r3, [r3, #-4]
  3a812c:	eaffff99 	b	3a7f98 <_Z15PreloadTexturesv+0xf4>
  3a8130:	e59fe6e8 	ldr	lr, [pc, #1768]	; 3a8820 <_Z15PreloadTexturesv+0x97c>
  3a8134:	e28dc044 	add	ip, sp, #68	; 0x44
  3a8138:	e28d6058 	add	r6, sp, #88	; 0x58
  3a813c:	e08fe00e 	add	lr, pc, lr
  3a8140:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  3a8144:	e59ee000 	ldr	lr, [lr]
  3a8148:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  3a814c:	e1a02000 	mov	r2, r0
  3a8150:	e3a03000 	mov	r3, #0	; 0x0
  3a8154:	e1a01009 	mov	r1, r9
  3a8158:	e58ce000 	str	lr, [ip]
  3a815c:	e1a00006 	mov	r0, r6
  3a8160:	eb0ec057 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3a8164:	e1a00006 	mov	r0, r6
  3a8168:	eb01c83b 	bl	41a25c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1a44>
  3a816c:	e1a00006 	mov	r0, r6
  3a8170:	eb01320d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a8174:	e7943005 	ldr	r3, [r4, r5]
  3a8178:	e5937004 	ldr	r7, [r3, #4]
  3a817c:	e5170004 	ldr	r0, [r7, #-4]
  3a8180:	e3500000 	cmp	r0, #0	; 0x0
  3a8184:	0a0000aa 	beq	3a8434 <_Z15PreloadTexturesv+0x590>
  3a8188:	e3001000 	movw	r1, #0	; 0x0
  3a818c:	e3441080 	movt	r1, #16512	; 0x4080
  3a8190:	eb0eda9f 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  3a8194:	e7943005 	ldr	r3, [r4, r5]
  3a8198:	e5937004 	ldr	r7, [r3, #4]
  3a819c:	e5170004 	ldr	r0, [r7, #-4]
  3a81a0:	e3500000 	cmp	r0, #0	; 0x0
  3a81a4:	0a0000ac 	beq	3a845c <_Z15PreloadTexturesv+0x5b8>
  3a81a8:	e3a01001 	mov	r1, #1	; 0x1
  3a81ac:	eb0eda41 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a81b0:	e7947005 	ldr	r7, [r4, r5]
  3a81b4:	e5978004 	ldr	r8, [r7, #4]
  3a81b8:	e5183004 	ldr	r3, [r8, #-4]
  3a81bc:	e3530000 	cmp	r3, #0	; 0x0
  3a81c0:	11a07003 	movne	r7, r3
  3a81c4:	0a0000ae 	beq	3a8484 <_Z15PreloadTexturesv+0x5e0>
  3a81c8:	e5d3103b 	ldrb	r1, [r3, #59]
  3a81cc:	e1a00007 	mov	r0, r7
  3a81d0:	e3510001 	cmp	r1, #1	; 0x1
  3a81d4:	83a01005 	movhi	r1, #5	; 0x5
  3a81d8:	93a01001 	movls	r1, #1	; 0x1
  3a81dc:	eb0eda23 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a81e0:	e3a03000 	mov	r3, #0	; 0x0
  3a81e4:	e1a01009 	mov	r1, r9
  3a81e8:	e59d2048 	ldr	r2, [sp, #72]
  3a81ec:	e1a00006 	mov	r0, r6
  3a81f0:	eb0ec033 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3a81f4:	e1a00006 	mov	r0, r6
  3a81f8:	eb01c817 	bl	41a25c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1a44>
  3a81fc:	e1a00006 	mov	r0, r6
  3a8200:	eb0131e9 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a8204:	e7943005 	ldr	r3, [r4, r5]
  3a8208:	e5937004 	ldr	r7, [r3, #4]
  3a820c:	e5170004 	ldr	r0, [r7, #-4]
  3a8210:	e3500000 	cmp	r0, #0	; 0x0
  3a8214:	0a0000b6 	beq	3a84f4 <_Z15PreloadTexturesv+0x650>
  3a8218:	e3001000 	movw	r1, #0	; 0x0
  3a821c:	e3441080 	movt	r1, #16512	; 0x4080
  3a8220:	eb0eda7b 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  3a8224:	e7943005 	ldr	r3, [r4, r5]
  3a8228:	e5937004 	ldr	r7, [r3, #4]
  3a822c:	e5170004 	ldr	r0, [r7, #-4]
  3a8230:	e3500000 	cmp	r0, #0	; 0x0
  3a8234:	0a0000b8 	beq	3a851c <_Z15PreloadTexturesv+0x678>
  3a8238:	e3a01001 	mov	r1, #1	; 0x1
  3a823c:	eb0eda1d 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a8240:	e7947005 	ldr	r7, [r4, r5]
  3a8244:	e5978004 	ldr	r8, [r7, #4]
  3a8248:	e5183004 	ldr	r3, [r8, #-4]
  3a824c:	e3530000 	cmp	r3, #0	; 0x0
  3a8250:	11a07003 	movne	r7, r3
  3a8254:	0a0000ba 	beq	3a8544 <_Z15PreloadTexturesv+0x6a0>
  3a8258:	e5d3103b 	ldrb	r1, [r3, #59]
  3a825c:	e1a00007 	mov	r0, r7
  3a8260:	e3510001 	cmp	r1, #1	; 0x1
  3a8264:	83a01005 	movhi	r1, #5	; 0x5
  3a8268:	93a01001 	movls	r1, #1	; 0x1
  3a826c:	eb0ed9ff 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a8270:	e3a03000 	mov	r3, #0	; 0x0
  3a8274:	e1a01009 	mov	r1, r9
  3a8278:	e59d204c 	ldr	r2, [sp, #76]
  3a827c:	e1a00006 	mov	r0, r6
  3a8280:	eb0ec00f 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3a8284:	e1a00006 	mov	r0, r6
  3a8288:	eb01c7f3 	bl	41a25c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1a44>
  3a828c:	e1a00006 	mov	r0, r6
  3a8290:	eb0131c5 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a8294:	e7943005 	ldr	r3, [r4, r5]
  3a8298:	e5937004 	ldr	r7, [r3, #4]
  3a829c:	e5170004 	ldr	r0, [r7, #-4]
  3a82a0:	e3500000 	cmp	r0, #0	; 0x0
  3a82a4:	0a0000c2 	beq	3a85b4 <_Z15PreloadTexturesv+0x710>
  3a82a8:	e3001000 	movw	r1, #0	; 0x0
  3a82ac:	e3441080 	movt	r1, #16512	; 0x4080
  3a82b0:	eb0eda57 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  3a82b4:	e7943005 	ldr	r3, [r4, r5]
  3a82b8:	e5937004 	ldr	r7, [r3, #4]
  3a82bc:	e5170004 	ldr	r0, [r7, #-4]
  3a82c0:	e3500000 	cmp	r0, #0	; 0x0
  3a82c4:	0a0000c4 	beq	3a85dc <_Z15PreloadTexturesv+0x738>
  3a82c8:	e3a01001 	mov	r1, #1	; 0x1
  3a82cc:	eb0ed9f9 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a82d0:	e7947005 	ldr	r7, [r4, r5]
  3a82d4:	e5978004 	ldr	r8, [r7, #4]
  3a82d8:	e5183004 	ldr	r3, [r8, #-4]
  3a82dc:	e3530000 	cmp	r3, #0	; 0x0
  3a82e0:	11a07003 	movne	r7, r3
  3a82e4:	0a0000c6 	beq	3a8604 <_Z15PreloadTexturesv+0x760>
  3a82e8:	e5d3103b 	ldrb	r1, [r3, #59]
  3a82ec:	e1a00007 	mov	r0, r7
  3a82f0:	e3510001 	cmp	r1, #1	; 0x1
  3a82f4:	83a01005 	movhi	r1, #5	; 0x5
  3a82f8:	93a01001 	movls	r1, #1	; 0x1
  3a82fc:	eb0ed9db 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a8300:	e3a03000 	mov	r3, #0	; 0x0
  3a8304:	e1a01009 	mov	r1, r9
  3a8308:	e59d2050 	ldr	r2, [sp, #80]
  3a830c:	e1a00006 	mov	r0, r6
  3a8310:	eb0ebfeb 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3a8314:	e1a00006 	mov	r0, r6
  3a8318:	eb01c7cf 	bl	41a25c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1a44>
  3a831c:	e1a00006 	mov	r0, r6
  3a8320:	eb0131a1 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a8324:	e7943005 	ldr	r3, [r4, r5]
  3a8328:	e5937004 	ldr	r7, [r3, #4]
  3a832c:	e5170004 	ldr	r0, [r7, #-4]
  3a8330:	e3500000 	cmp	r0, #0	; 0x0
  3a8334:	0a0000ce 	beq	3a8674 <_Z15PreloadTexturesv+0x7d0>
  3a8338:	e3001000 	movw	r1, #0	; 0x0
  3a833c:	e3441080 	movt	r1, #16512	; 0x4080
  3a8340:	eb0eda33 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  3a8344:	e7943005 	ldr	r3, [r4, r5]
  3a8348:	e5937004 	ldr	r7, [r3, #4]
  3a834c:	e5170004 	ldr	r0, [r7, #-4]
  3a8350:	e3500000 	cmp	r0, #0	; 0x0
  3a8354:	0a0000d0 	beq	3a869c <_Z15PreloadTexturesv+0x7f8>
  3a8358:	e3a01001 	mov	r1, #1	; 0x1
  3a835c:	eb0ed9d5 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a8360:	e7947005 	ldr	r7, [r4, r5]
  3a8364:	e5978004 	ldr	r8, [r7, #4]
  3a8368:	e5183004 	ldr	r3, [r8, #-4]
  3a836c:	e3530000 	cmp	r3, #0	; 0x0
  3a8370:	11a07003 	movne	r7, r3
  3a8374:	0a0000d2 	beq	3a86c4 <_Z15PreloadTexturesv+0x820>
  3a8378:	e5d3103b 	ldrb	r1, [r3, #59]
  3a837c:	e1a00007 	mov	r0, r7
  3a8380:	e3510001 	cmp	r1, #1	; 0x1
  3a8384:	83a01005 	movhi	r1, #5	; 0x5
  3a8388:	93a01001 	movls	r1, #1	; 0x1
  3a838c:	eb0ed9b7 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a8390:	e3a03000 	mov	r3, #0	; 0x0
  3a8394:	e1a00006 	mov	r0, r6
  3a8398:	e1a01009 	mov	r1, r9
  3a839c:	e59d2054 	ldr	r2, [sp, #84]
  3a83a0:	eb0ebfc7 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3a83a4:	e1a00006 	mov	r0, r6
  3a83a8:	eb01c7ab 	bl	41a25c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1a44>
  3a83ac:	e1a00006 	mov	r0, r6
  3a83b0:	eb01317d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a83b4:	e7943005 	ldr	r3, [r4, r5]
  3a83b8:	e5936004 	ldr	r6, [r3, #4]
  3a83bc:	e5160004 	ldr	r0, [r6, #-4]
  3a83c0:	e3500000 	cmp	r0, #0	; 0x0
  3a83c4:	0a0000da 	beq	3a8734 <_Z15PreloadTexturesv+0x890>
  3a83c8:	e3001000 	movw	r1, #0	; 0x0
  3a83cc:	e3441080 	movt	r1, #16512	; 0x4080
  3a83d0:	eb0eda0f 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  3a83d4:	e7943005 	ldr	r3, [r4, r5]
  3a83d8:	e5936004 	ldr	r6, [r3, #4]
  3a83dc:	e5160004 	ldr	r0, [r6, #-4]
  3a83e0:	e3500000 	cmp	r0, #0	; 0x0
  3a83e4:	0a0000dc 	beq	3a875c <_Z15PreloadTexturesv+0x8b8>
  3a83e8:	e3a01001 	mov	r1, #1	; 0x1
  3a83ec:	eb0ed9b1 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a83f0:	e7946005 	ldr	r6, [r4, r5]
  3a83f4:	e5965004 	ldr	r5, [r6, #4]
  3a83f8:	e2453004 	sub	r3, r5, #4	; 0x4
  3a83fc:	e5154004 	ldr	r4, [r5, #-4]
  3a8400:	e3540000 	cmp	r4, #0	; 0x0
  3a8404:	11a05003 	movne	r5, r3
  3a8408:	11a03004 	movne	r3, r4
  3a840c:	0a0000dc 	beq	3a8784 <_Z15PreloadTexturesv+0x8e0>
  3a8410:	e3530000 	cmp	r3, #0	; 0x0
  3a8414:	0a0000e7 	beq	3a87b8 <_Z15PreloadTexturesv+0x914>
  3a8418:	e5d3103b 	ldrb	r1, [r3, #59]
  3a841c:	e1a00004 	mov	r0, r4
  3a8420:	e3510001 	cmp	r1, #1	; 0x1
  3a8424:	83a01005 	movhi	r1, #5	; 0x5
  3a8428:	93a01001 	movls	r1, #1	; 0x1
  3a842c:	eb0ed98f 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3a8430:	eaffff2f 	b	3a80f4 <_Z15PreloadTexturesv+0x250>
  3a8434:	e59f03e8 	ldr	r0, [pc, #1000]	; 3a8824 <_Z15PreloadTexturesv+0x980>
  3a8438:	e3a010a6 	mov	r1, #166	; 0xa6
  3a843c:	e59f23e4 	ldr	r2, [pc, #996]	; 3a8828 <_Z15PreloadTexturesv+0x984>
  3a8440:	e59f33e4 	ldr	r3, [pc, #996]	; 3a882c <_Z15PreloadTexturesv+0x988>
  3a8444:	e08f0000 	add	r0, pc, r0
  3a8448:	e08f2002 	add	r2, pc, r2
  3a844c:	e08f3003 	add	r3, pc, r3
  3a8450:	ebff23ca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8454:	e5170004 	ldr	r0, [r7, #-4]
  3a8458:	eaffff4a 	b	3a8188 <_Z15PreloadTexturesv+0x2e4>
  3a845c:	e59f03cc 	ldr	r0, [pc, #972]	; 3a8830 <_Z15PreloadTexturesv+0x98c>
  3a8460:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8464:	e59f23c8 	ldr	r2, [pc, #968]	; 3a8834 <_Z15PreloadTexturesv+0x990>
  3a8468:	e59f33c8 	ldr	r3, [pc, #968]	; 3a8838 <_Z15PreloadTexturesv+0x994>
  3a846c:	e08f0000 	add	r0, pc, r0
  3a8470:	e08f2002 	add	r2, pc, r2
  3a8474:	e08f3003 	add	r3, pc, r3
  3a8478:	ebff23c0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a847c:	e5170004 	ldr	r0, [r7, #-4]
  3a8480:	eaffff48 	b	3a81a8 <_Z15PreloadTexturesv+0x304>
  3a8484:	e59fa3b0 	ldr	sl, [pc, #944]	; 3a883c <_Z15PreloadTexturesv+0x998>
  3a8488:	e3a010a6 	mov	r1, #166	; 0xa6
  3a848c:	e59fb3ac 	ldr	fp, [pc, #940]	; 3a8840 <_Z15PreloadTexturesv+0x99c>
  3a8490:	e59fc3ac 	ldr	ip, [pc, #940]	; 3a8844 <_Z15PreloadTexturesv+0x9a0>
  3a8494:	e08fa00a 	add	sl, pc, sl
  3a8498:	e08fb00b 	add	fp, pc, fp
  3a849c:	e1a0000a 	mov	r0, sl
  3a84a0:	e08fc00c 	add	ip, pc, ip
  3a84a4:	e1a0200b 	mov	r2, fp
  3a84a8:	e1a0300c 	mov	r3, ip
  3a84ac:	e58dc000 	str	ip, [sp]
  3a84b0:	ebff23b2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a84b4:	e5977004 	ldr	r7, [r7, #4]
  3a84b8:	e59dc000 	ldr	ip, [sp]
  3a84bc:	e58d7004 	str	r7, [sp, #4]
  3a84c0:	e59d2004 	ldr	r2, [sp, #4]
  3a84c4:	e5187004 	ldr	r7, [r8, #-4]
  3a84c8:	e5123004 	ldr	r3, [r2, #-4]
  3a84cc:	e3530000 	cmp	r3, #0	; 0x0
  3a84d0:	1affff3c 	bne	3a81c8 <_Z15PreloadTexturesv+0x324>
  3a84d4:	e1a0200b 	mov	r2, fp
  3a84d8:	e1a0300c 	mov	r3, ip
  3a84dc:	e1a0000a 	mov	r0, sl
  3a84e0:	e3a010a6 	mov	r1, #166	; 0xa6
  3a84e4:	ebff23a5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a84e8:	e59d2004 	ldr	r2, [sp, #4]
  3a84ec:	e5123004 	ldr	r3, [r2, #-4]
  3a84f0:	eaffff34 	b	3a81c8 <_Z15PreloadTexturesv+0x324>
  3a84f4:	e59f034c 	ldr	r0, [pc, #844]	; 3a8848 <_Z15PreloadTexturesv+0x9a4>
  3a84f8:	e3a010a6 	mov	r1, #166	; 0xa6
  3a84fc:	e59f2348 	ldr	r2, [pc, #840]	; 3a884c <_Z15PreloadTexturesv+0x9a8>
  3a8500:	e59f3348 	ldr	r3, [pc, #840]	; 3a8850 <_Z15PreloadTexturesv+0x9ac>
  3a8504:	e08f0000 	add	r0, pc, r0
  3a8508:	e08f2002 	add	r2, pc, r2
  3a850c:	e08f3003 	add	r3, pc, r3
  3a8510:	ebff239a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8514:	e5170004 	ldr	r0, [r7, #-4]
  3a8518:	eaffff3e 	b	3a8218 <_Z15PreloadTexturesv+0x374>
  3a851c:	e59f0330 	ldr	r0, [pc, #816]	; 3a8854 <_Z15PreloadTexturesv+0x9b0>
  3a8520:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8524:	e59f232c 	ldr	r2, [pc, #812]	; 3a8858 <_Z15PreloadTexturesv+0x9b4>
  3a8528:	e59f332c 	ldr	r3, [pc, #812]	; 3a885c <_Z15PreloadTexturesv+0x9b8>
  3a852c:	e08f0000 	add	r0, pc, r0
  3a8530:	e08f2002 	add	r2, pc, r2
  3a8534:	e08f3003 	add	r3, pc, r3
  3a8538:	ebff2390 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a853c:	e5170004 	ldr	r0, [r7, #-4]
  3a8540:	eaffff3c 	b	3a8238 <_Z15PreloadTexturesv+0x394>
  3a8544:	e59fa314 	ldr	sl, [pc, #788]	; 3a8860 <_Z15PreloadTexturesv+0x9bc>
  3a8548:	e3a010a6 	mov	r1, #166	; 0xa6
  3a854c:	e59fb310 	ldr	fp, [pc, #784]	; 3a8864 <_Z15PreloadTexturesv+0x9c0>
  3a8550:	e59fc310 	ldr	ip, [pc, #784]	; 3a8868 <_Z15PreloadTexturesv+0x9c4>
  3a8554:	e08fa00a 	add	sl, pc, sl
  3a8558:	e08fb00b 	add	fp, pc, fp
  3a855c:	e1a0000a 	mov	r0, sl
  3a8560:	e08fc00c 	add	ip, pc, ip
  3a8564:	e1a0200b 	mov	r2, fp
  3a8568:	e1a0300c 	mov	r3, ip
  3a856c:	e58dc000 	str	ip, [sp]
  3a8570:	ebff2382 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8574:	e5977004 	ldr	r7, [r7, #4]
  3a8578:	e59dc000 	ldr	ip, [sp]
  3a857c:	e58d7004 	str	r7, [sp, #4]
  3a8580:	e59d2004 	ldr	r2, [sp, #4]
  3a8584:	e5187004 	ldr	r7, [r8, #-4]
  3a8588:	e5123004 	ldr	r3, [r2, #-4]
  3a858c:	e3530000 	cmp	r3, #0	; 0x0
  3a8590:	1affff30 	bne	3a8258 <_Z15PreloadTexturesv+0x3b4>
  3a8594:	e1a0200b 	mov	r2, fp
  3a8598:	e1a0300c 	mov	r3, ip
  3a859c:	e1a0000a 	mov	r0, sl
  3a85a0:	e3a010a6 	mov	r1, #166	; 0xa6
  3a85a4:	ebff2375 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a85a8:	e59d2004 	ldr	r2, [sp, #4]
  3a85ac:	e5123004 	ldr	r3, [r2, #-4]
  3a85b0:	eaffff28 	b	3a8258 <_Z15PreloadTexturesv+0x3b4>
  3a85b4:	e59f02b0 	ldr	r0, [pc, #688]	; 3a886c <_Z15PreloadTexturesv+0x9c8>
  3a85b8:	e3a010a6 	mov	r1, #166	; 0xa6
  3a85bc:	e59f22ac 	ldr	r2, [pc, #684]	; 3a8870 <_Z15PreloadTexturesv+0x9cc>
  3a85c0:	e59f32ac 	ldr	r3, [pc, #684]	; 3a8874 <_Z15PreloadTexturesv+0x9d0>
  3a85c4:	e08f0000 	add	r0, pc, r0
  3a85c8:	e08f2002 	add	r2, pc, r2
  3a85cc:	e08f3003 	add	r3, pc, r3
  3a85d0:	ebff236a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a85d4:	e5170004 	ldr	r0, [r7, #-4]
  3a85d8:	eaffff32 	b	3a82a8 <_Z15PreloadTexturesv+0x404>
  3a85dc:	e59f0294 	ldr	r0, [pc, #660]	; 3a8878 <_Z15PreloadTexturesv+0x9d4>
  3a85e0:	e3a010a6 	mov	r1, #166	; 0xa6
  3a85e4:	e59f2290 	ldr	r2, [pc, #656]	; 3a887c <_Z15PreloadTexturesv+0x9d8>
  3a85e8:	e59f3290 	ldr	r3, [pc, #656]	; 3a8880 <_Z15PreloadTexturesv+0x9dc>
  3a85ec:	e08f0000 	add	r0, pc, r0
  3a85f0:	e08f2002 	add	r2, pc, r2
  3a85f4:	e08f3003 	add	r3, pc, r3
  3a85f8:	ebff2360 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a85fc:	e5170004 	ldr	r0, [r7, #-4]
  3a8600:	eaffff30 	b	3a82c8 <_Z15PreloadTexturesv+0x424>
  3a8604:	e59fa278 	ldr	sl, [pc, #632]	; 3a8884 <_Z15PreloadTexturesv+0x9e0>
  3a8608:	e3a010a6 	mov	r1, #166	; 0xa6
  3a860c:	e59fb274 	ldr	fp, [pc, #628]	; 3a8888 <_Z15PreloadTexturesv+0x9e4>
  3a8610:	e59fc274 	ldr	ip, [pc, #628]	; 3a888c <_Z15PreloadTexturesv+0x9e8>
  3a8614:	e08fa00a 	add	sl, pc, sl
  3a8618:	e08fb00b 	add	fp, pc, fp
  3a861c:	e1a0000a 	mov	r0, sl
  3a8620:	e08fc00c 	add	ip, pc, ip
  3a8624:	e1a0200b 	mov	r2, fp
  3a8628:	e1a0300c 	mov	r3, ip
  3a862c:	e58dc000 	str	ip, [sp]
  3a8630:	ebff2352 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8634:	e5977004 	ldr	r7, [r7, #4]
  3a8638:	e59dc000 	ldr	ip, [sp]
  3a863c:	e58d7004 	str	r7, [sp, #4]
  3a8640:	e59d2004 	ldr	r2, [sp, #4]
  3a8644:	e5187004 	ldr	r7, [r8, #-4]
  3a8648:	e5123004 	ldr	r3, [r2, #-4]
  3a864c:	e3530000 	cmp	r3, #0	; 0x0
  3a8650:	1affff24 	bne	3a82e8 <_Z15PreloadTexturesv+0x444>
  3a8654:	e1a0200b 	mov	r2, fp
  3a8658:	e1a0300c 	mov	r3, ip
  3a865c:	e1a0000a 	mov	r0, sl
  3a8660:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8664:	ebff2345 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8668:	e59d2004 	ldr	r2, [sp, #4]
  3a866c:	e5123004 	ldr	r3, [r2, #-4]
  3a8670:	eaffff1c 	b	3a82e8 <_Z15PreloadTexturesv+0x444>
  3a8674:	e59f0214 	ldr	r0, [pc, #532]	; 3a8890 <_Z15PreloadTexturesv+0x9ec>
  3a8678:	e3a010a6 	mov	r1, #166	; 0xa6
  3a867c:	e59f2210 	ldr	r2, [pc, #528]	; 3a8894 <_Z15PreloadTexturesv+0x9f0>
  3a8680:	e59f3210 	ldr	r3, [pc, #528]	; 3a8898 <_Z15PreloadTexturesv+0x9f4>
  3a8684:	e08f0000 	add	r0, pc, r0
  3a8688:	e08f2002 	add	r2, pc, r2
  3a868c:	e08f3003 	add	r3, pc, r3
  3a8690:	ebff233a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8694:	e5170004 	ldr	r0, [r7, #-4]
  3a8698:	eaffff26 	b	3a8338 <_Z15PreloadTexturesv+0x494>
  3a869c:	e59f01f8 	ldr	r0, [pc, #504]	; 3a889c <_Z15PreloadTexturesv+0x9f8>
  3a86a0:	e3a010a6 	mov	r1, #166	; 0xa6
  3a86a4:	e59f21f4 	ldr	r2, [pc, #500]	; 3a88a0 <_Z15PreloadTexturesv+0x9fc>
  3a86a8:	e59f31f4 	ldr	r3, [pc, #500]	; 3a88a4 <_Z15PreloadTexturesv+0xa00>
  3a86ac:	e08f0000 	add	r0, pc, r0
  3a86b0:	e08f2002 	add	r2, pc, r2
  3a86b4:	e08f3003 	add	r3, pc, r3
  3a86b8:	ebff2330 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a86bc:	e5170004 	ldr	r0, [r7, #-4]
  3a86c0:	eaffff24 	b	3a8358 <_Z15PreloadTexturesv+0x4b4>
  3a86c4:	e59fa1dc 	ldr	sl, [pc, #476]	; 3a88a8 <_Z15PreloadTexturesv+0xa04>
  3a86c8:	e3a010a6 	mov	r1, #166	; 0xa6
  3a86cc:	e59fb1d8 	ldr	fp, [pc, #472]	; 3a88ac <_Z15PreloadTexturesv+0xa08>
  3a86d0:	e59fc1d8 	ldr	ip, [pc, #472]	; 3a88b0 <_Z15PreloadTexturesv+0xa0c>
  3a86d4:	e08fa00a 	add	sl, pc, sl
  3a86d8:	e08fb00b 	add	fp, pc, fp
  3a86dc:	e1a0000a 	mov	r0, sl
  3a86e0:	e08fc00c 	add	ip, pc, ip
  3a86e4:	e1a0200b 	mov	r2, fp
  3a86e8:	e1a0300c 	mov	r3, ip
  3a86ec:	e58dc000 	str	ip, [sp]
  3a86f0:	ebff2322 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a86f4:	e5977004 	ldr	r7, [r7, #4]
  3a86f8:	e59dc000 	ldr	ip, [sp]
  3a86fc:	e58d7004 	str	r7, [sp, #4]
  3a8700:	e59d2004 	ldr	r2, [sp, #4]
  3a8704:	e5187004 	ldr	r7, [r8, #-4]
  3a8708:	e5123004 	ldr	r3, [r2, #-4]
  3a870c:	e3530000 	cmp	r3, #0	; 0x0
  3a8710:	1affff18 	bne	3a8378 <_Z15PreloadTexturesv+0x4d4>
  3a8714:	e1a0200b 	mov	r2, fp
  3a8718:	e1a0300c 	mov	r3, ip
  3a871c:	e1a0000a 	mov	r0, sl
  3a8720:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8724:	ebff2315 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8728:	e59d2004 	ldr	r2, [sp, #4]
  3a872c:	e5123004 	ldr	r3, [r2, #-4]
  3a8730:	eaffff10 	b	3a8378 <_Z15PreloadTexturesv+0x4d4>
  3a8734:	e59f0178 	ldr	r0, [pc, #376]	; 3a88b4 <_Z15PreloadTexturesv+0xa10>
  3a8738:	e3a010a6 	mov	r1, #166	; 0xa6
  3a873c:	e59f2174 	ldr	r2, [pc, #372]	; 3a88b8 <_Z15PreloadTexturesv+0xa14>
  3a8740:	e59f3174 	ldr	r3, [pc, #372]	; 3a88bc <_Z15PreloadTexturesv+0xa18>
  3a8744:	e08f0000 	add	r0, pc, r0
  3a8748:	e08f2002 	add	r2, pc, r2
  3a874c:	e08f3003 	add	r3, pc, r3
  3a8750:	ebff230a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8754:	e5160004 	ldr	r0, [r6, #-4]
  3a8758:	eaffff1a 	b	3a83c8 <_Z15PreloadTexturesv+0x524>
  3a875c:	e59f015c 	ldr	r0, [pc, #348]	; 3a88c0 <_Z15PreloadTexturesv+0xa1c>
  3a8760:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8764:	e59f2158 	ldr	r2, [pc, #344]	; 3a88c4 <_Z15PreloadTexturesv+0xa20>
  3a8768:	e59f3158 	ldr	r3, [pc, #344]	; 3a88c8 <_Z15PreloadTexturesv+0xa24>
  3a876c:	e08f0000 	add	r0, pc, r0
  3a8770:	e08f2002 	add	r2, pc, r2
  3a8774:	e08f3003 	add	r3, pc, r3
  3a8778:	ebff2300 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a877c:	e5160004 	ldr	r0, [r6, #-4]
  3a8780:	eaffff18 	b	3a83e8 <_Z15PreloadTexturesv+0x544>
  3a8784:	e59f0140 	ldr	r0, [pc, #320]	; 3a88cc <_Z15PreloadTexturesv+0xa28>
  3a8788:	e3a010a6 	mov	r1, #166	; 0xa6
  3a878c:	e59f213c 	ldr	r2, [pc, #316]	; 3a88d0 <_Z15PreloadTexturesv+0xa2c>
  3a8790:	e59f313c 	ldr	r3, [pc, #316]	; 3a88d4 <_Z15PreloadTexturesv+0xa30>
  3a8794:	e08f0000 	add	r0, pc, r0
  3a8798:	e08f2002 	add	r2, pc, r2
  3a879c:	e08f3003 	add	r3, pc, r3
  3a87a0:	ebff22f6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a87a4:	e5963004 	ldr	r3, [r6, #4]
  3a87a8:	e5154004 	ldr	r4, [r5, #-4]
  3a87ac:	e2435004 	sub	r5, r3, #4	; 0x4
  3a87b0:	e5133004 	ldr	r3, [r3, #-4]
  3a87b4:	eaffff15 	b	3a8410 <_Z15PreloadTexturesv+0x56c>
  3a87b8:	e59f0118 	ldr	r0, [pc, #280]	; 3a88d8 <_Z15PreloadTexturesv+0xa34>
  3a87bc:	e3a010a6 	mov	r1, #166	; 0xa6
  3a87c0:	e59f2114 	ldr	r2, [pc, #276]	; 3a88dc <_Z15PreloadTexturesv+0xa38>
  3a87c4:	e59f3114 	ldr	r3, [pc, #276]	; 3a88e0 <_Z15PreloadTexturesv+0xa3c>
  3a87c8:	e08f0000 	add	r0, pc, r0
  3a87cc:	e08f2002 	add	r2, pc, r2
  3a87d0:	e08f3003 	add	r3, pc, r3
  3a87d4:	ebff22e9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a87d8:	e5953000 	ldr	r3, [r5]
  3a87dc:	eaffff0d 	b	3a8418 <_Z15PreloadTexturesv+0x574>
  3a87e0:	00981ed8 	.word	0x00981ed8
  3a87e4:	00a81728 	.word	0x00a81728
  3a87e8:	00987098 	.word	0x00987098
  3a87ec:	00986ee8 	.word	0x00986ee8
  3a87f0:	00981ee4 	.word	0x00981ee4
  3a87f4:	00981e98 	.word	0x00981e98
  3a87f8:	00add5a0 	.word	0x00add5a0
  3a87fc:	00002950 	.word	0x00002950
  3a8800:	00981d44 	.word	0x00981d44
  3a8804:	00981ce8 	.word	0x00981ce8
  3a8808:	00986ebc 	.word	0x00986ebc
  3a880c:	00981d1c 	.word	0x00981d1c
  3a8810:	0000062c 	.word	0x0000062c
  3a8814:	00981c88 	.word	0x00981c88
  3a8818:	00986e5c 	.word	0x00986e5c
  3a881c:	00981cbc 	.word	0x00981cbc
  3a8820:	00a814e0 	.word	0x00a814e0
  3a8824:	00981950 	.word	0x00981950
  3a8828:	00986b24 	.word	0x00986b24
  3a882c:	00981984 	.word	0x00981984
  3a8830:	00981928 	.word	0x00981928
  3a8834:	00986afc 	.word	0x00986afc
  3a8838:	0098195c 	.word	0x0098195c
  3a883c:	00981900 	.word	0x00981900
  3a8840:	00986ad4 	.word	0x00986ad4
  3a8844:	00981930 	.word	0x00981930
  3a8848:	00981890 	.word	0x00981890
  3a884c:	00986a64 	.word	0x00986a64
  3a8850:	009818c4 	.word	0x009818c4
  3a8854:	00981868 	.word	0x00981868
  3a8858:	00986a3c 	.word	0x00986a3c
  3a885c:	0098189c 	.word	0x0098189c
  3a8860:	00981840 	.word	0x00981840
  3a8864:	00986a14 	.word	0x00986a14
  3a8868:	00981870 	.word	0x00981870
  3a886c:	009817d0 	.word	0x009817d0
  3a8870:	009869a4 	.word	0x009869a4
  3a8874:	00981804 	.word	0x00981804
  3a8878:	009817a8 	.word	0x009817a8
  3a887c:	0098697c 	.word	0x0098697c
  3a8880:	009817dc 	.word	0x009817dc
  3a8884:	00981780 	.word	0x00981780
  3a8888:	00986954 	.word	0x00986954
  3a888c:	009817b0 	.word	0x009817b0
  3a8890:	00981710 	.word	0x00981710
  3a8894:	009868e4 	.word	0x009868e4
  3a8898:	00981744 	.word	0x00981744
  3a889c:	009816e8 	.word	0x009816e8
  3a88a0:	009868bc 	.word	0x009868bc
  3a88a4:	0098171c 	.word	0x0098171c
  3a88a8:	009816c0 	.word	0x009816c0
  3a88ac:	00986894 	.word	0x00986894
  3a88b0:	009816f0 	.word	0x009816f0
  3a88b4:	00981650 	.word	0x00981650
  3a88b8:	00986824 	.word	0x00986824
  3a88bc:	00981684 	.word	0x00981684
  3a88c0:	00981628 	.word	0x00981628
  3a88c4:	009867fc 	.word	0x009867fc
  3a88c8:	0098165c 	.word	0x0098165c
  3a88cc:	00981600 	.word	0x00981600
  3a88d0:	009867d4 	.word	0x009867d4
  3a88d4:	00981634 	.word	0x00981634
  3a88d8:	009815cc 	.word	0x009815cc
  3a88dc:	009867a0 	.word	0x009867a0
  3a88e0:	00981600 	.word	0x00981600
