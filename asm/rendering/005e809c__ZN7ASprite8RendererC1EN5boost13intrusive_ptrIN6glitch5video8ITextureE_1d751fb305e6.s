/* _ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE
 * ASprite::Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8412
 * Address: 0x005e809c  Size: 0x8a4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 8412
 * Status: analysis listing
 */

005e809c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>:
  5e809c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5e80a0:	e59f581c 	ldr	r5, [pc, #2076]	; 5e88c4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x828>
  5e80a4:	e59f381c 	ldr	r3, [pc, #2076]	; 5e88c8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x82c>
  5e80a8:	e1a04000 	mov	r4, r0
  5e80ac:	e08f5005 	add	r5, pc, r5
  5e80b0:	e24dd028 	sub	sp, sp, #40	; 0x28
  5e80b4:	e7953003 	ldr	r3, [r5, r3]
  5e80b8:	e2833008 	add	r3, r3, #8	; 0x8
  5e80bc:	e5803000 	str	r3, [r0]
  5e80c0:	e5910000 	ldr	r0, [r1]
  5e80c4:	e3500000 	cmp	r0, #0	; 0x0
  5e80c8:	e5840004 	str	r0, [r4, #4]
  5e80cc:	0a000002 	beq	5e80dc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x40>
  5e80d0:	e2800004 	add	r0, r0, #4	; 0x4
  5e80d4:	e3a01001 	mov	r1, #1	; 0x1
  5e80d8:	ebf67ad8 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e80dc:	e59f37e8 	ldr	r3, [pc, #2024]	; 5e88cc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x830>
  5e80e0:	e3a06000 	mov	r6, #0	; 0x0
  5e80e4:	e5846008 	str	r6, [r4, #8]
  5e80e8:	e5846014 	str	r6, [r4, #20]
  5e80ec:	e7953003 	ldr	r3, [r5, r3]
  5e80f0:	e5846018 	str	r6, [r4, #24]
  5e80f4:	e5834000 	str	r4, [r3]
  5e80f8:	ebf6a532 	bl	3915c8 <_Z14GetVideoDriverv>
  5e80fc:	e1a03006 	mov	r3, r6
  5e8100:	e3a02008 	mov	r2, #8	; 0x8
  5e8104:	e1a05000 	mov	r5, r0
  5e8108:	e28d0024 	add	r0, sp, #36	; 0x24
  5e810c:	e59510c4 	ldr	r1, [r5, #196]
  5e8110:	eb05af6a 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  5e8114:	e59d7024 	ldr	r7, [sp, #36]
  5e8118:	e1570006 	cmp	r7, r6
  5e811c:	0a000002 	beq	5e812c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x90>
  5e8120:	e1a00007 	mov	r0, r7
  5e8124:	e3a01001 	mov	r1, #1	; 0x1
  5e8128:	ebf67ac4 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e812c:	e5946008 	ldr	r6, [r4, #8]
  5e8130:	e5847008 	str	r7, [r4, #8]
  5e8134:	e3560000 	cmp	r6, #0	; 0x0
  5e8138:	0a00000b 	beq	5e816c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xd0>
  5e813c:	e5963000 	ldr	r3, [r6]
  5e8140:	e3530002 	cmp	r3, #2	; 0x2
  5e8144:	0a0001b3 	beq	5e8818 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x77c>
  5e8148:	e1a00006 	mov	r0, r6
  5e814c:	e3a01001 	mov	r1, #1	; 0x1
  5e8150:	ebf67ac8 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8154:	e3500000 	cmp	r0, #0	; 0x0
  5e8158:	1a000003 	bne	5e816c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xd0>
  5e815c:	e1a00006 	mov	r0, r6
  5e8160:	eb058c97 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5e8164:	e1a00006 	mov	r0, r6
  5e8168:	ebf6913d 	bl	38c664 <_ZdlPv>
  5e816c:	e59d6024 	ldr	r6, [sp, #36]
  5e8170:	e3560000 	cmp	r6, #0	; 0x0
  5e8174:	0a00000b 	beq	5e81a8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  5e8178:	e5963000 	ldr	r3, [r6]
  5e817c:	e3530002 	cmp	r3, #2	; 0x2
  5e8180:	0a0001a1 	beq	5e880c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x770>
  5e8184:	e1a00006 	mov	r0, r6
  5e8188:	e3a01001 	mov	r1, #1	; 0x1
  5e818c:	ebf67ab9 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8190:	e3500000 	cmp	r0, #0	; 0x0
  5e8194:	1a000003 	bne	5e81a8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  5e8198:	e1a00006 	mov	r0, r6
  5e819c:	eb058c88 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5e81a0:	e1a00006 	mov	r0, r6
  5e81a4:	ebf6912e 	bl	38c664 <_ZdlPv>
  5e81a8:	e5956078 	ldr	r6, [r5, #120]
  5e81ac:	e1a00005 	mov	r0, r5
  5e81b0:	e3a01001 	mov	r1, #1	; 0x1
  5e81b4:	e5953000 	ldr	r3, [r5]
  5e81b8:	e3a02000 	mov	r2, #0	; 0x0
  5e81bc:	e0066001 	and	r6, r6, r1
  5e81c0:	e1a0e00f 	mov	lr, pc
  5e81c4:	e593f084 	ldr	pc, [r3, #132]
  5e81c8:	e5940004 	ldr	r0, [r4, #4]
  5e81cc:	e3500000 	cmp	r0, #0	; 0x0
  5e81d0:	e58d0020 	str	r0, [sp, #32]
  5e81d4:	0a000002 	beq	5e81e4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x148>
  5e81d8:	e2800004 	add	r0, r0, #4	; 0x4
  5e81dc:	e3a01001 	mov	r1, #1	; 0x1
  5e81e0:	ebf67a96 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e81e4:	e1a02006 	mov	r2, r6
  5e81e8:	e5953000 	ldr	r3, [r5]
  5e81ec:	e1a00005 	mov	r0, r5
  5e81f0:	e3a01001 	mov	r1, #1	; 0x1
  5e81f4:	e1a0e00f 	mov	lr, pc
  5e81f8:	e593f084 	ldr	pc, [r3, #132]
  5e81fc:	e5946008 	ldr	r6, [r4, #8]
  5e8200:	e3560000 	cmp	r6, #0	; 0x0
  5e8204:	0a000190 	beq	5e884c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x7b0>
  5e8208:	e5960004 	ldr	r0, [r6, #4]
  5e820c:	e3500000 	cmp	r0, #0	; 0x0
  5e8210:	0a000197 	beq	5e8874 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x7d8>
  5e8214:	e3a02000 	mov	r2, #0	; 0x0
  5e8218:	e3a01002 	mov	r1, #2	; 0x2
  5e821c:	e1a03002 	mov	r3, r2
  5e8220:	eb0597de 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  5e8224:	e59d3020 	ldr	r3, [sp, #32]
  5e8228:	e3530000 	cmp	r3, #0	; 0x0
  5e822c:	e1a06000 	mov	r6, r0
  5e8230:	0a000012 	beq	5e8280 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1e4>
  5e8234:	e5940008 	ldr	r0, [r4, #8]
  5e8238:	e3500000 	cmp	r0, #0	; 0x0
  5e823c:	0a000196 	beq	5e889c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x800>
  5e8240:	e28d3020 	add	r3, sp, #32	; 0x20
  5e8244:	e1a01006 	mov	r1, r6
  5e8248:	e3a02000 	mov	r2, #0	; 0x0
  5e824c:	eb066a84 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5e8250:	e59d3020 	ldr	r3, [sp, #32]
  5e8254:	e3530000 	cmp	r3, #0	; 0x0
  5e8258:	0a000161 	beq	5e87e4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x748>
  5e825c:	eef77a00 	fconsts	s15, #112
  5e8260:	ed937a06 	flds	s14, [r3, #24]
  5e8264:	eeb87ac7 	fsitos	s14, s14
  5e8268:	ee877a87 	fdivs	s14, s15, s14
  5e826c:	ed847a03 	fsts	s14, [r4, #12]
  5e8270:	ed937a07 	flds	s14, [r3, #28]
  5e8274:	eeb87ac7 	fsitos	s14, s14
  5e8278:	eec77a87 	fdivs	s15, s15, s14
  5e827c:	edc47a04 	fsts	s15, [r4, #16]
  5e8280:	e28d001c 	add	r0, sp, #28	; 0x1c
  5e8284:	e3a01001 	mov	r1, #1	; 0x1
  5e8288:	e3a02701 	mov	r2, #262144	; 0x40000
  5e828c:	eb055bb0 	bl	73f154 <_ZN6glitch5video14CVertexStreams8allocateEhj>
  5e8290:	e59d601c 	ldr	r6, [sp, #28]
  5e8294:	e3560000 	cmp	r6, #0	; 0x0
  5e8298:	0a000002 	beq	5e82a8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x20c>
  5e829c:	e1a00006 	mov	r0, r6
  5e82a0:	e3a01001 	mov	r1, #1	; 0x1
  5e82a4:	ebf67a65 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e82a8:	e5947014 	ldr	r7, [r4, #20]
  5e82ac:	e5846014 	str	r6, [r4, #20]
  5e82b0:	e3570000 	cmp	r7, #0	; 0x0
  5e82b4:	0a000004 	beq	5e82cc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x230>
  5e82b8:	e1a00007 	mov	r0, r7
  5e82bc:	e3a01001 	mov	r1, #1	; 0x1
  5e82c0:	ebf67a6c 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e82c4:	e3500000 	cmp	r0, #0	; 0x0
  5e82c8:	0a0000ea 	beq	5e8678 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x5dc>
  5e82cc:	e59d601c 	ldr	r6, [sp, #28]
  5e82d0:	e3560000 	cmp	r6, #0	; 0x0
  5e82d4:	0a000004 	beq	5e82ec <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x250>
  5e82d8:	e1a00006 	mov	r0, r6
  5e82dc:	e3a01001 	mov	r1, #1	; 0x1
  5e82e0:	ebf67a64 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e82e4:	e3500000 	cmp	r0, #0	; 0x0
  5e82e8:	0a0000dd 	beq	5e8664 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x5c8>
  5e82ec:	e3a0e000 	mov	lr, #0	; 0x0
  5e82f0:	e3a06001 	mov	r6, #1	; 0x1
  5e82f4:	e595c000 	ldr	ip, [r5]
  5e82f8:	e1a01005 	mov	r1, r5
  5e82fc:	e1a0200e 	mov	r2, lr
  5e8300:	e1a03006 	mov	r3, r6
  5e8304:	e58de000 	str	lr, [sp]
  5e8308:	e28d0018 	add	r0, sp, #24	; 0x18
  5e830c:	e58de004 	str	lr, [sp, #4]
  5e8310:	e58d6008 	str	r6, [sp, #8]
  5e8314:	e1a0e00f 	mov	lr, pc
  5e8318:	e59cf058 	ldr	pc, [ip, #88]
  5e831c:	e5948014 	ldr	r8, [r4, #20]
  5e8320:	e3580000 	cmp	r8, #0	; 0x0
  5e8324:	0a00013e 	beq	5e8824 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x788>
  5e8328:	e59d6018 	ldr	r6, [sp, #24]
  5e832c:	e3560000 	cmp	r6, #0	; 0x0
  5e8330:	02885014 	addeq	r5, r8, #20	; 0x14
  5e8334:	0a000007 	beq	5e8358 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2bc>
  5e8338:	e2867004 	add	r7, r6, #4	; 0x4
  5e833c:	e3a01001 	mov	r1, #1	; 0x1
  5e8340:	e1a00007 	mov	r0, r7
  5e8344:	e2885014 	add	r5, r8, #20	; 0x14
  5e8348:	ebf67a3c 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e834c:	e1a00007 	mov	r0, r7
  5e8350:	e3a01001 	mov	r1, #1	; 0x1
  5e8354:	ebf67a39 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e8358:	e5957000 	ldr	r7, [r5]
  5e835c:	e5856000 	str	r6, [r5]
  5e8360:	e3570000 	cmp	r7, #0	; 0x0
  5e8364:	0a000004 	beq	5e837c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2e0>
  5e8368:	e2870004 	add	r0, r7, #4	; 0x4
  5e836c:	e3a01001 	mov	r1, #1	; 0x1
  5e8370:	ebf67a40 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8374:	e3500000 	cmp	r0, #0	; 0x0
  5e8378:	0a0000b0 	beq	5e8640 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x5a4>
  5e837c:	e3a01000 	mov	r1, #0	; 0x0
  5e8380:	e3a03018 	mov	r3, #24	; 0x18
  5e8384:	e5851004 	str	r1, [r5, #4]
  5e8388:	e1a00008 	mov	r0, r8
  5e838c:	e1c530be 	strh	r3, [r5, #14]
  5e8390:	e3a03006 	mov	r3, #6	; 0x6
  5e8394:	e1c530ba 	strh	r3, [r5, #10]
  5e8398:	e3a03003 	mov	r3, #3	; 0x3
  5e839c:	e1c530bc 	strh	r3, [r5, #12]
  5e83a0:	eb055e47 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  5e83a4:	e3560000 	cmp	r6, #0	; 0x0
  5e83a8:	0a000004 	beq	5e83c0 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x324>
  5e83ac:	e2860004 	add	r0, r6, #4	; 0x4
  5e83b0:	e3a01001 	mov	r1, #1	; 0x1
  5e83b4:	ebf67a2f 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e83b8:	e3500000 	cmp	r0, #0	; 0x0
  5e83bc:	0a0000c7 	beq	5e86e0 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x644>
  5e83c0:	e5948014 	ldr	r8, [r4, #20]
  5e83c4:	e3580000 	cmp	r8, #0	; 0x0
  5e83c8:	0a0000cf 	beq	5e870c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x670>
  5e83cc:	e59d6018 	ldr	r6, [sp, #24]
  5e83d0:	e3560000 	cmp	r6, #0	; 0x0
  5e83d4:	02885024 	addeq	r5, r8, #36	; 0x24
  5e83d8:	0a000007 	beq	5e83fc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x360>
  5e83dc:	e2867004 	add	r7, r6, #4	; 0x4
  5e83e0:	e3a01001 	mov	r1, #1	; 0x1
  5e83e4:	e1a00007 	mov	r0, r7
  5e83e8:	e2885024 	add	r5, r8, #36	; 0x24
  5e83ec:	ebf67a13 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e83f0:	e1a00007 	mov	r0, r7
  5e83f4:	e3a01001 	mov	r1, #1	; 0x1
  5e83f8:	ebf67a10 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e83fc:	e5957000 	ldr	r7, [r5]
  5e8400:	e5856000 	str	r6, [r5]
  5e8404:	e3570000 	cmp	r7, #0	; 0x0
  5e8408:	0a000004 	beq	5e8420 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x384>
  5e840c:	e2870004 	add	r0, r7, #4	; 0x4
  5e8410:	e3a01001 	mov	r1, #1	; 0x1
  5e8414:	ebf67a17 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8418:	e3500000 	cmp	r0, #0	; 0x0
  5e841c:	0a00007e 	beq	5e861c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x580>
  5e8420:	e3a03018 	mov	r3, #24	; 0x18
  5e8424:	e1a00008 	mov	r0, r8
  5e8428:	e1c530be 	strh	r3, [r5, #14]
  5e842c:	e3a01000 	mov	r1, #0	; 0x0
  5e8430:	e3a03006 	mov	r3, #6	; 0x6
  5e8434:	e1c530ba 	strh	r3, [r5, #10]
  5e8438:	e3a03002 	mov	r3, #2	; 0x2
  5e843c:	e1c530bc 	strh	r3, [r5, #12]
  5e8440:	e3a0300c 	mov	r3, #12	; 0xc
  5e8444:	e5853004 	str	r3, [r5, #4]
  5e8448:	eb055e1d 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  5e844c:	e3560000 	cmp	r6, #0	; 0x0
  5e8450:	0a000004 	beq	5e8468 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3cc>
  5e8454:	e2860004 	add	r0, r6, #4	; 0x4
  5e8458:	e3a01001 	mov	r1, #1	; 0x1
  5e845c:	ebf67a05 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8460:	e3500000 	cmp	r0, #0	; 0x0
  5e8464:	0a000088 	beq	5e868c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x5f0>
  5e8468:	e5948014 	ldr	r8, [r4, #20]
  5e846c:	e3580000 	cmp	r8, #0	; 0x0
  5e8470:	0a000090 	beq	5e86b8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x61c>
  5e8474:	e59d6018 	ldr	r6, [sp, #24]
  5e8478:	e3560000 	cmp	r6, #0	; 0x0
  5e847c:	02885034 	addeq	r5, r8, #52	; 0x34
  5e8480:	0a000007 	beq	5e84a4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x408>
  5e8484:	e2867004 	add	r7, r6, #4	; 0x4
  5e8488:	e3a01001 	mov	r1, #1	; 0x1
  5e848c:	e1a00007 	mov	r0, r7
  5e8490:	e2885034 	add	r5, r8, #52	; 0x34
  5e8494:	ebf679e9 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e8498:	e1a00007 	mov	r0, r7
  5e849c:	e3a01001 	mov	r1, #1	; 0x1
  5e84a0:	ebf679e6 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e84a4:	e5957000 	ldr	r7, [r5]
  5e84a8:	e5856000 	str	r6, [r5]
  5e84ac:	e3570000 	cmp	r7, #0	; 0x0
  5e84b0:	0a000004 	beq	5e84c8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x42c>
  5e84b4:	e2870004 	add	r0, r7, #4	; 0x4
  5e84b8:	e3a01001 	mov	r1, #1	; 0x1
  5e84bc:	ebf679ed 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e84c0:	e3500000 	cmp	r0, #0	; 0x0
  5e84c4:	0a00004b 	beq	5e85f8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x55c>
  5e84c8:	e3a03018 	mov	r3, #24	; 0x18
  5e84cc:	e1a00008 	mov	r0, r8
  5e84d0:	e1c530be 	strh	r3, [r5, #14]
  5e84d4:	e3a01000 	mov	r1, #0	; 0x0
  5e84d8:	e3a03001 	mov	r3, #1	; 0x1
  5e84dc:	e1c530ba 	strh	r3, [r5, #10]
  5e84e0:	e3a03004 	mov	r3, #4	; 0x4
  5e84e4:	e1c530bc 	strh	r3, [r5, #12]
  5e84e8:	e3a03014 	mov	r3, #20	; 0x14
  5e84ec:	e5853004 	str	r3, [r5, #4]
  5e84f0:	eb055df3 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  5e84f4:	e3560000 	cmp	r6, #0	; 0x0
  5e84f8:	0a000004 	beq	5e8510 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x474>
  5e84fc:	e2860004 	add	r0, r6, #4	; 0x4
  5e8500:	e3a01001 	mov	r1, #1	; 0x1
  5e8504:	ebf679db 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8508:	e3500000 	cmp	r0, #0	; 0x0
  5e850c:	0a000091 	beq	5e8758 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x6bc>
  5e8510:	e5943014 	ldr	r3, [r4, #20]
  5e8514:	e3530000 	cmp	r3, #0	; 0x0
  5e8518:	0a000099 	beq	5e8784 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x6e8>
  5e851c:	e3a02b01 	mov	r2, #1024	; 0x400
  5e8520:	e5832008 	str	r2, [r3, #8]
  5e8524:	e59d5018 	ldr	r5, [sp, #24]
  5e8528:	e3550000 	cmp	r5, #0	; 0x0
  5e852c:	0a0000a2 	beq	5e87bc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x720>
  5e8530:	e595c000 	ldr	ip, [r5]
  5e8534:	e3a02068 	mov	r2, #104	; 0x68
  5e8538:	e59f1390 	ldr	r1, [pc, #912]	; 5e88d0 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x834>
  5e853c:	e3a03002 	mov	r3, #2	; 0x2
  5e8540:	e3a00a06 	mov	r0, #24576	; 0x6000
  5e8544:	e08f1001 	add	r1, pc, r1
  5e8548:	e59c600c 	ldr	r6, [ip, #12]
  5e854c:	ebf68f56 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5e8550:	e3a01a06 	mov	r1, #24576	; 0x6000
  5e8554:	e3a03001 	mov	r3, #1	; 0x1
  5e8558:	e1a02000 	mov	r2, r0
  5e855c:	e1a00005 	mov	r0, r5
  5e8560:	e12fff36 	blx	r6
  5e8564:	e59d5018 	ldr	r5, [sp, #24]
  5e8568:	e3550000 	cmp	r5, #0	; 0x0
  5e856c:	0a000004 	beq	5e8584 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x4e8>
  5e8570:	e2850004 	add	r0, r5, #4	; 0x4
  5e8574:	e3a01001 	mov	r1, #1	; 0x1
  5e8578:	ebf679be 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e857c:	e3500000 	cmp	r0, #0	; 0x0
  5e8580:	0a00006b 	beq	5e8734 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x698>
  5e8584:	e59d5020 	ldr	r5, [sp, #32]
  5e8588:	e3550000 	cmp	r5, #0	; 0x0
  5e858c:	0a000008 	beq	5e85b4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x518>
  5e8590:	e2850004 	add	r0, r5, #4	; 0x4
  5e8594:	e3a01001 	mov	r1, #1	; 0x1
  5e8598:	ebf679b6 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e859c:	e3500000 	cmp	r0, #0	; 0x0
  5e85a0:	1a000006 	bne	5e85c0 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x524>
  5e85a4:	e1a00005 	mov	r0, r5
  5e85a8:	e5953000 	ldr	r3, [r5]
  5e85ac:	e1a0e00f 	mov	lr, pc
  5e85b0:	e593f004 	ldr	pc, [r3, #4]
  5e85b4:	e1a00004 	mov	r0, r4
  5e85b8:	e28dd028 	add	sp, sp, #40	; 0x28
  5e85bc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5e85c0:	e5951004 	ldr	r1, [r5, #4]
  5e85c4:	e3510001 	cmp	r1, #1	; 0x1
  5e85c8:	1afffff9 	bne	5e85b4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x518>
  5e85cc:	e5950050 	ldr	r0, [r5, #80]
  5e85d0:	e3500000 	cmp	r0, #0	; 0x0
  5e85d4:	e58d0014 	str	r0, [sp, #20]
  5e85d8:	0a000001 	beq	5e85e4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x548>
  5e85dc:	e2800004 	add	r0, r0, #4	; 0x4
  5e85e0:	ebf67996 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e85e4:	e1a00005 	mov	r0, r5
  5e85e8:	eb05dcd4 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5e85ec:	e28d0014 	add	r0, sp, #20	; 0x14
  5e85f0:	ebf830ed 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e85f4:	eaffffee 	b	5e85b4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x518>
  5e85f8:	e1a00007 	mov	r0, r7
  5e85fc:	e5973000 	ldr	r3, [r7]
  5e8600:	e1a0e00f 	mov	lr, pc
  5e8604:	e593f008 	ldr	pc, [r3, #8]
  5e8608:	e1a00007 	mov	r0, r7
  5e860c:	e5973000 	ldr	r3, [r7]
  5e8610:	e1a0e00f 	mov	lr, pc
  5e8614:	e593f004 	ldr	pc, [r3, #4]
  5e8618:	eaffffaa 	b	5e84c8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x42c>
  5e861c:	e1a00007 	mov	r0, r7
  5e8620:	e5973000 	ldr	r3, [r7]
  5e8624:	e1a0e00f 	mov	lr, pc
  5e8628:	e593f008 	ldr	pc, [r3, #8]
  5e862c:	e1a00007 	mov	r0, r7
  5e8630:	e5973000 	ldr	r3, [r7]
  5e8634:	e1a0e00f 	mov	lr, pc
  5e8638:	e593f004 	ldr	pc, [r3, #4]
  5e863c:	eaffff77 	b	5e8420 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x384>
  5e8640:	e1a00007 	mov	r0, r7
  5e8644:	e5973000 	ldr	r3, [r7]
  5e8648:	e1a0e00f 	mov	lr, pc
  5e864c:	e593f008 	ldr	pc, [r3, #8]
  5e8650:	e1a00007 	mov	r0, r7
  5e8654:	e5973000 	ldr	r3, [r7]
  5e8658:	e1a0e00f 	mov	lr, pc
  5e865c:	e593f004 	ldr	pc, [r3, #4]
  5e8660:	eaffff45 	b	5e837c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2e0>
  5e8664:	e1a00006 	mov	r0, r6
  5e8668:	eb055a6a 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5e866c:	e1a00006 	mov	r0, r6
  5e8670:	ebf68ffb 	bl	38c664 <_ZdlPv>
  5e8674:	eaffff1c 	b	5e82ec <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x250>
  5e8678:	e1a00007 	mov	r0, r7
  5e867c:	eb055a65 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5e8680:	e1a00007 	mov	r0, r7
  5e8684:	ebf68ff6 	bl	38c664 <_ZdlPv>
  5e8688:	eaffff0f 	b	5e82cc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x230>
  5e868c:	e1a00006 	mov	r0, r6
  5e8690:	e5963000 	ldr	r3, [r6]
  5e8694:	e1a0e00f 	mov	lr, pc
  5e8698:	e593f008 	ldr	pc, [r3, #8]
  5e869c:	e1a00006 	mov	r0, r6
  5e86a0:	e5963000 	ldr	r3, [r6]
  5e86a4:	e1a0e00f 	mov	lr, pc
  5e86a8:	e593f004 	ldr	pc, [r3, #4]
  5e86ac:	e5948014 	ldr	r8, [r4, #20]
  5e86b0:	e3580000 	cmp	r8, #0	; 0x0
  5e86b4:	1affff6e 	bne	5e8474 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3d8>
  5e86b8:	e59f0214 	ldr	r0, [pc, #532]	; 5e88d4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x838>
  5e86bc:	e3a010a6 	mov	r1, #166	; 0xa6
  5e86c0:	e59f2210 	ldr	r2, [pc, #528]	; 5e88d8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x83c>
  5e86c4:	e59f3210 	ldr	r3, [pc, #528]	; 5e88dc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x840>
  5e86c8:	e08f0000 	add	r0, pc, r0
  5e86cc:	e08f2002 	add	r2, pc, r2
  5e86d0:	e08f3003 	add	r3, pc, r3
  5e86d4:	ebf62329 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e86d8:	e5948014 	ldr	r8, [r4, #20]
  5e86dc:	eaffff64 	b	5e8474 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3d8>
  5e86e0:	e1a00006 	mov	r0, r6
  5e86e4:	e5963000 	ldr	r3, [r6]
  5e86e8:	e1a0e00f 	mov	lr, pc
  5e86ec:	e593f008 	ldr	pc, [r3, #8]
  5e86f0:	e1a00006 	mov	r0, r6
  5e86f4:	e5963000 	ldr	r3, [r6]
  5e86f8:	e1a0e00f 	mov	lr, pc
  5e86fc:	e593f004 	ldr	pc, [r3, #4]
  5e8700:	e5948014 	ldr	r8, [r4, #20]
  5e8704:	e3580000 	cmp	r8, #0	; 0x0
  5e8708:	1affff2f 	bne	5e83cc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x330>
  5e870c:	e59f01cc 	ldr	r0, [pc, #460]	; 5e88e0 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x844>
  5e8710:	e3a010a6 	mov	r1, #166	; 0xa6
  5e8714:	e59f21c8 	ldr	r2, [pc, #456]	; 5e88e4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x848>
  5e8718:	e59f31c8 	ldr	r3, [pc, #456]	; 5e88e8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x84c>
  5e871c:	e08f0000 	add	r0, pc, r0
  5e8720:	e08f2002 	add	r2, pc, r2
  5e8724:	e08f3003 	add	r3, pc, r3
  5e8728:	ebf62314 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e872c:	e5948014 	ldr	r8, [r4, #20]
  5e8730:	eaffff25 	b	5e83cc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x330>
  5e8734:	e1a00005 	mov	r0, r5
  5e8738:	e5953000 	ldr	r3, [r5]
  5e873c:	e1a0e00f 	mov	lr, pc
  5e8740:	e593f008 	ldr	pc, [r3, #8]
  5e8744:	e1a00005 	mov	r0, r5
  5e8748:	e5953000 	ldr	r3, [r5]
  5e874c:	e1a0e00f 	mov	lr, pc
  5e8750:	e593f004 	ldr	pc, [r3, #4]
  5e8754:	eaffff8a 	b	5e8584 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x4e8>
  5e8758:	e1a00006 	mov	r0, r6
  5e875c:	e5963000 	ldr	r3, [r6]
  5e8760:	e1a0e00f 	mov	lr, pc
  5e8764:	e593f008 	ldr	pc, [r3, #8]
  5e8768:	e5963000 	ldr	r3, [r6]
  5e876c:	e1a00006 	mov	r0, r6
  5e8770:	e1a0e00f 	mov	lr, pc
  5e8774:	e593f004 	ldr	pc, [r3, #4]
  5e8778:	e5943014 	ldr	r3, [r4, #20]
  5e877c:	e3530000 	cmp	r3, #0	; 0x0
  5e8780:	1affff65 	bne	5e851c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x480>
  5e8784:	e59f0160 	ldr	r0, [pc, #352]	; 5e88ec <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x850>
  5e8788:	e3a010a6 	mov	r1, #166	; 0xa6
  5e878c:	e59f215c 	ldr	r2, [pc, #348]	; 5e88f0 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x854>
  5e8790:	e59f315c 	ldr	r3, [pc, #348]	; 5e88f4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x858>
  5e8794:	e08f0000 	add	r0, pc, r0
  5e8798:	e08f2002 	add	r2, pc, r2
  5e879c:	e08f3003 	add	r3, pc, r3
  5e87a0:	ebf622f6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e87a4:	e5943014 	ldr	r3, [r4, #20]
  5e87a8:	e3a02b01 	mov	r2, #1024	; 0x400
  5e87ac:	e5832008 	str	r2, [r3, #8]
  5e87b0:	e59d5018 	ldr	r5, [sp, #24]
  5e87b4:	e3550000 	cmp	r5, #0	; 0x0
  5e87b8:	1affff5c 	bne	5e8530 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x494>
  5e87bc:	e59f0134 	ldr	r0, [pc, #308]	; 5e88f8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x85c>
  5e87c0:	e3a010a6 	mov	r1, #166	; 0xa6
  5e87c4:	e59f2130 	ldr	r2, [pc, #304]	; 5e88fc <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x860>
  5e87c8:	e59f3130 	ldr	r3, [pc, #304]	; 5e8900 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x864>
  5e87cc:	e08f0000 	add	r0, pc, r0
  5e87d0:	e08f2002 	add	r2, pc, r2
  5e87d4:	e08f3003 	add	r3, pc, r3
  5e87d8:	ebf622e8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e87dc:	e59d5018 	ldr	r5, [sp, #24]
  5e87e0:	eaffff52 	b	5e8530 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x494>
  5e87e4:	e59f0118 	ldr	r0, [pc, #280]	; 5e8904 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x868>
  5e87e8:	e3a010a6 	mov	r1, #166	; 0xa6
  5e87ec:	e59f2114 	ldr	r2, [pc, #276]	; 5e8908 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x86c>
  5e87f0:	e59f3114 	ldr	r3, [pc, #276]	; 5e890c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x870>
  5e87f4:	e08f0000 	add	r0, pc, r0
  5e87f8:	e08f2002 	add	r2, pc, r2
  5e87fc:	e08f3003 	add	r3, pc, r3
  5e8800:	ebf622de 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e8804:	e59d3020 	ldr	r3, [sp, #32]
  5e8808:	eafffe93 	b	5e825c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1c0>
  5e880c:	e1a00006 	mov	r0, r6
  5e8810:	eb059176 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5e8814:	eafffe5a 	b	5e8184 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xe8>
  5e8818:	e1a00006 	mov	r0, r6
  5e881c:	eb059173 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5e8820:	eafffe48 	b	5e8148 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xac>
  5e8824:	e59f00e4 	ldr	r0, [pc, #228]	; 5e8910 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x874>
  5e8828:	e3a010a6 	mov	r1, #166	; 0xa6
  5e882c:	e59f20e0 	ldr	r2, [pc, #224]	; 5e8914 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x878>
  5e8830:	e59f30e0 	ldr	r3, [pc, #224]	; 5e8918 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x87c>
  5e8834:	e08f0000 	add	r0, pc, r0
  5e8838:	e08f2002 	add	r2, pc, r2
  5e883c:	e08f3003 	add	r3, pc, r3
  5e8840:	ebf622ce 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e8844:	e5948014 	ldr	r8, [r4, #20]
  5e8848:	eafffeb6 	b	5e8328 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x28c>
  5e884c:	e59f00c8 	ldr	r0, [pc, #200]	; 5e891c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x880>
  5e8850:	e3a010a6 	mov	r1, #166	; 0xa6
  5e8854:	e59f20c4 	ldr	r2, [pc, #196]	; 5e8920 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x884>
  5e8858:	e59f30c4 	ldr	r3, [pc, #196]	; 5e8924 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x888>
  5e885c:	e08f0000 	add	r0, pc, r0
  5e8860:	e08f2002 	add	r2, pc, r2
  5e8864:	e08f3003 	add	r3, pc, r3
  5e8868:	ebf622c4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e886c:	e5946008 	ldr	r6, [r4, #8]
  5e8870:	eafffe64 	b	5e8208 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x16c>
  5e8874:	e59f00ac 	ldr	r0, [pc, #172]	; 5e8928 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x88c>
  5e8878:	e3a010a6 	mov	r1, #166	; 0xa6
  5e887c:	e59f20a8 	ldr	r2, [pc, #168]	; 5e892c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x890>
  5e8880:	e59f30a8 	ldr	r3, [pc, #168]	; 5e8930 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x894>
  5e8884:	e08f0000 	add	r0, pc, r0
  5e8888:	e08f2002 	add	r2, pc, r2
  5e888c:	e08f3003 	add	r3, pc, r3
  5e8890:	ebf622ba 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e8894:	e5960004 	ldr	r0, [r6, #4]
  5e8898:	eafffe5d 	b	5e8214 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x178>
  5e889c:	e59f0090 	ldr	r0, [pc, #144]	; 5e8934 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x898>
  5e88a0:	e3a010a6 	mov	r1, #166	; 0xa6
  5e88a4:	e59f208c 	ldr	r2, [pc, #140]	; 5e8938 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x89c>
  5e88a8:	e59f308c 	ldr	r3, [pc, #140]	; 5e893c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x8a0>
  5e88ac:	e08f0000 	add	r0, pc, r0
  5e88b0:	e08f2002 	add	r2, pc, r2
  5e88b4:	e08f3003 	add	r3, pc, r3
  5e88b8:	ebf622b0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e88bc:	e5940008 	ldr	r0, [r4, #8]
  5e88c0:	eafffe5e 	b	5e8240 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1a4>
  5e88c4:	0089d3f8 	.word	0x0089d3f8
  5e88c8:	000022d0 	.word	0x000022d0
  5e88cc:	000034bc 	.word	0x000034bc
  5e88d0:	0076ab3c 	.word	0x0076ab3c
  5e88d4:	007416cc 	.word	0x007416cc
  5e88d8:	0076abc8 	.word	0x0076abc8
  5e88dc:	00741700 	.word	0x00741700
  5e88e0:	00741678 	.word	0x00741678
  5e88e4:	0076ab74 	.word	0x0076ab74
  5e88e8:	007416ac 	.word	0x007416ac
  5e88ec:	00741600 	.word	0x00741600
  5e88f0:	0076aafc 	.word	0x0076aafc
  5e88f4:	00741634 	.word	0x00741634
  5e88f8:	007415c8 	.word	0x007415c8
  5e88fc:	0076ab1c 	.word	0x0076ab1c
  5e8900:	007415fc 	.word	0x007415fc
  5e8904:	007415a0 	.word	0x007415a0
  5e8908:	0076a9ec 	.word	0x0076a9ec
  5e890c:	007415d4 	.word	0x007415d4
  5e8910:	00741560 	.word	0x00741560
  5e8914:	0076aa5c 	.word	0x0076aa5c
  5e8918:	00741594 	.word	0x00741594
  5e891c:	00741538 	.word	0x00741538
  5e8920:	0076a9e0 	.word	0x0076a9e0
  5e8924:	0074156c 	.word	0x0074156c
  5e8928:	00741510 	.word	0x00741510
  5e892c:	0076aab8 	.word	0x0076aab8
  5e8930:	00741544 	.word	0x00741544
  5e8934:	007414e8 	.word	0x007414e8
  5e8938:	0076a990 	.word	0x0076a990
  5e893c:	0074151c 	.word	0x0074151c
