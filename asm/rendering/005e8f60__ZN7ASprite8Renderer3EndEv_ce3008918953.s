/* _ZN7ASprite8Renderer3EndEv
 * ASprite::Renderer::End()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29017
 * Address: 0x005e8f60  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 29017
 * Status: analysis listing
 */

005e8f60 <_ZN7ASprite8Renderer3EndEv>:
  5e8f60:	e92d4070 	push	{r4, r5, r6, lr}
  5e8f64:	e24dd028 	sub	sp, sp, #40	; 0x28
  5e8f68:	e1a05000 	mov	r5, r0
  5e8f6c:	ebf6a195 	bl	3915c8 <_Z14GetVideoDriverv>
  5e8f70:	e2856008 	add	r6, r5, #8	; 0x8
  5e8f74:	e1a04000 	mov	r4, r0
  5e8f78:	e5950008 	ldr	r0, [r5, #8]
  5e8f7c:	e3500000 	cmp	r0, #0	; 0x0
  5e8f80:	03a020ff 	moveq	r2, #255	; 0xff
  5e8f84:	0a000001 	beq	5e8f90 <_ZN7ASprite8Renderer3EndEv+0x30>
  5e8f88:	eb058aa9 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  5e8f8c:	e1a02000 	mov	r2, r0
  5e8f90:	e1a01006 	mov	r1, r6
  5e8f94:	e3a03000 	mov	r3, #0	; 0x0
  5e8f98:	e1a00004 	mov	r0, r4
  5e8f9c:	eb063c13 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  5e8fa0:	e1a00004 	mov	r0, r4
  5e8fa4:	e3a01000 	mov	r1, #0	; 0x0
  5e8fa8:	e5943000 	ldr	r3, [r4]
  5e8fac:	e1a0e00f 	mov	lr, pc
  5e8fb0:	e593f0e0 	ldr	pc, [r3, #224]
  5e8fb4:	e1a00004 	mov	r0, r4
  5e8fb8:	e5943000 	ldr	r3, [r4]
  5e8fbc:	e3a01000 	mov	r1, #0	; 0x0
  5e8fc0:	e1a0e00f 	mov	lr, pc
  5e8fc4:	e593f0f0 	ldr	pc, [r3, #240]
  5e8fc8:	e5950014 	ldr	r0, [r5, #20]
  5e8fcc:	e3500000 	cmp	r0, #0	; 0x0
  5e8fd0:	e58d0024 	str	r0, [sp, #36]
  5e8fd4:	0a000001 	beq	5e8fe0 <_ZN7ASprite8Renderer3EndEv+0x80>
  5e8fd8:	e3a01001 	mov	r1, #1	; 0x1
  5e8fdc:	ebf67717 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e8fe0:	e5952018 	ldr	r2, [r5, #24]
  5e8fe4:	e3a0e000 	mov	lr, #0	; 0x0
  5e8fe8:	e3a030ff 	mov	r3, #255	; 0xff
  5e8fec:	e58de008 	str	lr, [sp, #8]
  5e8ff0:	e1cd31bc 	strh	r3, [sp, #28]
  5e8ff4:	e3a03006 	mov	r3, #6	; 0x6
  5e8ff8:	e58d2018 	str	r2, [sp, #24]
  5e8ffc:	e1a00004 	mov	r0, r4
  5e9000:	e1cd31be 	strh	r3, [sp, #30]
  5e9004:	e28d1024 	add	r1, sp, #36	; 0x24
  5e9008:	e58d2010 	str	r2, [sp, #16]
  5e900c:	e1a0300e 	mov	r3, lr
  5e9010:	e58de00c 	str	lr, [sp, #12]
  5e9014:	e28d2008 	add	r2, sp, #8	; 0x8
  5e9018:	e58de014 	str	lr, [sp, #20]
  5e901c:	e594c000 	ldr	ip, [r4]
  5e9020:	e28d4020 	add	r4, sp, #32	; 0x20
  5e9024:	e59cc038 	ldr	ip, [ip, #56]
  5e9028:	e58d4000 	str	r4, [sp]
  5e902c:	e58de020 	str	lr, [sp, #32]
  5e9030:	e12fff3c 	blx	ip
  5e9034:	e59d4020 	ldr	r4, [sp, #32]
  5e9038:	e3540000 	cmp	r4, #0	; 0x0
  5e903c:	0a000004 	beq	5e9054 <_ZN7ASprite8Renderer3EndEv+0xf4>
  5e9040:	e2840004 	add	r0, r4, #4	; 0x4
  5e9044:	e3a01001 	mov	r1, #1	; 0x1
  5e9048:	ebf6770a 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e904c:	e3500000 	cmp	r0, #0	; 0x0
  5e9050:	0a00001f 	beq	5e90d4 <_ZN7ASprite8Renderer3EndEv+0x174>
  5e9054:	e59d4008 	ldr	r4, [sp, #8]
  5e9058:	e3540000 	cmp	r4, #0	; 0x0
  5e905c:	0a000004 	beq	5e9074 <_ZN7ASprite8Renderer3EndEv+0x114>
  5e9060:	e2840004 	add	r0, r4, #4	; 0x4
  5e9064:	e3a01001 	mov	r1, #1	; 0x1
  5e9068:	ebf67702 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e906c:	e3500000 	cmp	r0, #0	; 0x0
  5e9070:	0a00000e 	beq	5e90b0 <_ZN7ASprite8Renderer3EndEv+0x150>
  5e9074:	e59d4024 	ldr	r4, [sp, #36]
  5e9078:	e3540000 	cmp	r4, #0	; 0x0
  5e907c:	0a000004 	beq	5e9094 <_ZN7ASprite8Renderer3EndEv+0x134>
  5e9080:	e1a00004 	mov	r0, r4
  5e9084:	e3a01001 	mov	r1, #1	; 0x1
  5e9088:	ebf676fa 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e908c:	e3500000 	cmp	r0, #0	; 0x0
  5e9090:	0a000001 	beq	5e909c <_ZN7ASprite8Renderer3EndEv+0x13c>
  5e9094:	e28dd028 	add	sp, sp, #40	; 0x28
  5e9098:	e8bd8070 	pop	{r4, r5, r6, pc}
  5e909c:	e1a00004 	mov	r0, r4
  5e90a0:	eb0557dc 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5e90a4:	e1a00004 	mov	r0, r4
  5e90a8:	ebf68d6d 	bl	38c664 <_ZdlPv>
  5e90ac:	eafffff8 	b	5e9094 <_ZN7ASprite8Renderer3EndEv+0x134>
  5e90b0:	e1a00004 	mov	r0, r4
  5e90b4:	e5943000 	ldr	r3, [r4]
  5e90b8:	e1a0e00f 	mov	lr, pc
  5e90bc:	e593f008 	ldr	pc, [r3, #8]
  5e90c0:	e1a00004 	mov	r0, r4
  5e90c4:	e5943000 	ldr	r3, [r4]
  5e90c8:	e1a0e00f 	mov	lr, pc
  5e90cc:	e593f004 	ldr	pc, [r3, #4]
  5e90d0:	eaffffe7 	b	5e9074 <_ZN7ASprite8Renderer3EndEv+0x114>
  5e90d4:	e1a00004 	mov	r0, r4
  5e90d8:	e5943000 	ldr	r3, [r4]
  5e90dc:	e1a0e00f 	mov	lr, pc
  5e90e0:	e593f008 	ldr	pc, [r3, #8]
  5e90e4:	e1a00004 	mov	r0, r4
  5e90e8:	e5943000 	ldr	r3, [r4]
  5e90ec:	e1a0e00f 	mov	lr, pc
  5e90f0:	e593f004 	ldr	pc, [r3, #4]
  5e90f4:	eaffffd6 	b	5e9054 <_ZN7ASprite8Renderer3EndEv+0xf4>
