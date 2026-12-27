/* _ZN16PhysicAttributes22CreateStaticCollisionsEv
 * PhysicAttributes::CreateStaticCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8474
 * Address: 0x003e081c  Size: 0x2d4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 8474
 * Status: analysis listing
 */

003e081c <_ZN16PhysicAttributes22CreateStaticCollisionsEv>:
  3e081c:	e59f22b8 	ldr	r2, [pc, #696]	; 3e0adc <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x2c0>
  3e0820:	e3083e39 	movw	r3, #36409	; 0x8e39
  3e0824:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e0828:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  3e082c:	e59f02ac 	ldr	r0, [pc, #684]	; 3e0ae0 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x2c4>
  3e0830:	e34338e3 	movt	r3, #14563	; 0x38e3
  3e0834:	e58d2028 	str	r2, [sp, #40]
  3e0838:	e3092230 	movw	r2, #37424	; 0x9230
  3e083c:	e59f12a0 	ldr	r1, [pc, #672]	; 3e0ae4 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x2c8>
  3e0840:	e08f0000 	add	r0, pc, r0
  3e0844:	e59de028 	ldr	lr, [sp, #40]
  3e0848:	e3402001 	movt	r2, #1	; 0x1
  3e084c:	e58d001c 	str	r0, [sp, #28]
  3e0850:	e58d1020 	str	r1, [sp, #32]
  3e0854:	e790c00e 	ldr	ip, [r0, lr]
  3e0858:	e7901001 	ldr	r1, [r0, r1]
  3e085c:	e59cc000 	ldr	ip, [ip]
  3e0860:	e5910010 	ldr	r0, [r1, #16]
  3e0864:	e591100c 	ldr	r1, [r1, #12]
  3e0868:	e79c2002 	ldr	r2, [ip, r2]
  3e086c:	e0610000 	rsb	r0, r1, r0
  3e0870:	e1a00140 	asr	r0, r0, #2
  3e0874:	e58d202c 	str	r2, [sp, #44]
  3e0878:	e0020093 	mul	r2, r3, r0
  3e087c:	e3520000 	cmp	r2, #0	; 0x0
  3e0880:	058d200c 	streq	r2, [sp, #12]
  3e0884:	0a000082 	beq	3e0a94 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x278>
  3e0888:	e3a00000 	mov	r0, #0	; 0x0
  3e088c:	e3062db7 	movw	r2, #28087	; 0x6db7
  3e0890:	e1a08000 	mov	r8, r0
  3e0894:	e34b26db 	movt	r2, #46811	; 0xb6db
  3e0898:	e28d3030 	add	r3, sp, #48	; 0x30
  3e089c:	e58d0000 	str	r0, [sp]
  3e08a0:	e58d2018 	str	r2, [sp, #24]
  3e08a4:	e58d0024 	str	r0, [sp, #36]
  3e08a8:	e58d000c 	str	r0, [sp, #12]
  3e08ac:	e58d3014 	str	r3, [sp, #20]
  3e08b0:	e0888188 	add	r8, r8, r8, lsl #3
  3e08b4:	e59d0018 	ldr	r0, [sp, #24]
  3e08b8:	e1a08108 	lsl	r8, r8, #2
  3e08bc:	e0813008 	add	r3, r1, r8
  3e08c0:	e593b008 	ldr	fp, [r3, #8]
  3e08c4:	e593300c 	ldr	r3, [r3, #12]
  3e08c8:	e06b3003 	rsb	r3, fp, r3
  3e08cc:	e1a02143 	asr	r2, r3, #2
  3e08d0:	e0020290 	mul	r2, r0, r2
  3e08d4:	e3520000 	cmp	r2, #0	; 0x0
  3e08d8:	0a000059 	beq	3e0a44 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x228>
  3e08dc:	e59d2000 	ldr	r2, [sp]
  3e08e0:	e3a06000 	mov	r6, #0	; 0x0
  3e08e4:	e58d6010 	str	r6, [sp, #16]
  3e08e8:	e0820182 	add	r0, r2, r2, lsl #3
  3e08ec:	e1a02006 	mov	r2, r6
  3e08f0:	e1a00100 	lsl	r0, r0, #2
  3e08f4:	e58d0004 	str	r0, [sp, #4]
  3e08f8:	e1a00282 	lsl	r0, r2, #5
  3e08fc:	e0402102 	sub	r2, r0, r2, lsl #2
  3e0900:	e58d2008 	str	r2, [sp, #8]
  3e0904:	e59de008 	ldr	lr, [sp, #8]
  3e0908:	e08b2002 	add	r2, fp, r2
  3e090c:	e79b900e 	ldr	r9, [fp, lr]
  3e0910:	e592e004 	ldr	lr, [r2, #4]
  3e0914:	e069200e 	rsb	r2, r9, lr
  3e0918:	e1b022a2 	lsrs	r2, r2, #5
  3e091c:	0a00003e 	beq	3e0a1c <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x200>
  3e0920:	e59d201c 	ldr	r2, [sp, #28]
  3e0924:	e1a0a286 	lsl	sl, r6, #5
  3e0928:	e59d0020 	ldr	r0, [sp, #32]
  3e092c:	e3a04000 	mov	r4, #0	; 0x0
  3e0930:	e1a05004 	mov	r5, r4
  3e0934:	e04aa106 	sub	sl, sl, r6, lsl #2
  3e0938:	e7927000 	ldr	r7, [r2, r0]
  3e093c:	ea000006 	b	3e095c <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x140>
  3e0940:	e2844001 	add	r4, r4, #1	; 0x1
  3e0944:	e069300e 	rsb	r3, r9, lr
  3e0948:	e2855001 	add	r5, r5, #1	; 0x1
  3e094c:	e1a04884 	lsl	r4, r4, #17
  3e0950:	e15502c3 	cmp	r5, r3, asr #5
  3e0954:	e1a048a4 	lsr	r4, r4, #17
  3e0958:	2a00002d 	bcs	3e0a14 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x1f8>
  3e095c:	e5dd2034 	ldrb	r2, [sp, #52]
  3e0960:	e5dd3036 	ldrb	r3, [sp, #54]
  3e0964:	e59dc004 	ldr	ip, [sp, #4]
  3e0968:	e3822001 	orr	r2, r2, #1	; 0x1
  3e096c:	e5cd2034 	strb	r2, [sp, #52]
  3e0970:	e7c23016 	bfi	r3, r6, #0, #3
  3e0974:	e1dd23b4 	ldrh	r2, [sp, #52]
  3e0978:	e081000c 	add	r0, r1, ip
  3e097c:	e5cd3036 	strb	r3, [sp, #54]
  3e0980:	e081c008 	add	ip, r1, r8
  3e0984:	e1dd33b6 	ldrh	r3, [sp, #54]
  3e0988:	e7cf2094 	bfi	r2, r4, #1, #15
  3e098c:	e1cd23b4 	strh	r2, [sp, #52]
  3e0990:	e59d2000 	ldr	r2, [sp]
  3e0994:	e7cf3192 	bfi	r3, r2, #3, #13
  3e0998:	e1cd33b6 	strh	r3, [sp, #54]
  3e099c:	e5902008 	ldr	r2, [r0, #8]
  3e09a0:	e597302c 	ldr	r3, [r7, #44]
  3e09a4:	e792200a 	ldr	r2, [r2, sl]
  3e09a8:	e0822284 	add	r2, r2, r4, lsl #5
  3e09ac:	e5922014 	ldr	r2, [r2, #20]
  3e09b0:	e7d33082 	ldrb	r3, [r3, r2, lsl #1]
  3e09b4:	e2033006 	and	r3, r3, #6	; 0x6
  3e09b8:	e3530002 	cmp	r3, #2	; 0x2
  3e09bc:	1affffdf 	bne	3e0940 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x124>
  3e09c0:	e59d300c 	ldr	r3, [sp, #12]
  3e09c4:	e2844001 	add	r4, r4, #1	; 0x1
  3e09c8:	e59d0014 	ldr	r0, [sp, #20]
  3e09cc:	e2855001 	add	r5, r5, #1	; 0x1
  3e09d0:	e2833001 	add	r3, r3, #1	; 0x1
  3e09d4:	e58d300c 	str	r3, [sp, #12]
  3e09d8:	e59d3034 	ldr	r3, [sp, #52]
  3e09dc:	e1a04884 	lsl	r4, r4, #17
  3e09e0:	e1a048a4 	lsr	r4, r4, #17
  3e09e4:	e58d3030 	str	r3, [sp, #48]
  3e09e8:	ebfffc35 	bl	3dfac4 <_ZN16PhysicAttributes21CreateCollisionForTriE11TriangleUID>
  3e09ec:	e597100c 	ldr	r1, [r7, #12]
  3e09f0:	e59de008 	ldr	lr, [sp, #8]
  3e09f4:	e081c008 	add	ip, r1, r8
  3e09f8:	e59cb008 	ldr	fp, [ip, #8]
  3e09fc:	e08b300e 	add	r3, fp, lr
  3e0a00:	e79b900e 	ldr	r9, [fp, lr]
  3e0a04:	e593e004 	ldr	lr, [r3, #4]
  3e0a08:	e069300e 	rsb	r3, r9, lr
  3e0a0c:	e15502c3 	cmp	r5, r3, asr #5
  3e0a10:	3affffd1 	bcc	3e095c <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x140>
  3e0a14:	e59c300c 	ldr	r3, [ip, #12]
  3e0a18:	e06b3003 	rsb	r3, fp, r3
  3e0a1c:	e59dc018 	ldr	ip, [sp, #24]
  3e0a20:	e1a00143 	asr	r0, r3, #2
  3e0a24:	e59d2010 	ldr	r2, [sp, #16]
  3e0a28:	e2866001 	add	r6, r6, #1	; 0x1
  3e0a2c:	e2066007 	and	r6, r6, #7	; 0x7
  3e0a30:	e000009c 	mul	r0, ip, r0
  3e0a34:	e2822001 	add	r2, r2, #1	; 0x1
  3e0a38:	e58d2010 	str	r2, [sp, #16]
  3e0a3c:	e1520000 	cmp	r2, r0
  3e0a40:	3affffac 	bcc	3e08f8 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0xdc>
  3e0a44:	e59de01c 	ldr	lr, [sp, #28]
  3e0a48:	e59dc020 	ldr	ip, [sp, #32]
  3e0a4c:	e59d0000 	ldr	r0, [sp]
  3e0a50:	e79e300c 	ldr	r3, [lr, ip]
  3e0a54:	e308ee39 	movw	lr, #36409	; 0x8e39
  3e0a58:	e343e8e3 	movt	lr, #14563	; 0x38e3
  3e0a5c:	e59dc024 	ldr	ip, [sp, #36]
  3e0a60:	e2802001 	add	r2, r0, #1	; 0x1
  3e0a64:	e5933010 	ldr	r3, [r3, #16]
  3e0a68:	e28cc001 	add	ip, ip, #1	; 0x1
  3e0a6c:	e1a02982 	lsl	r2, r2, #19
  3e0a70:	e58dc024 	str	ip, [sp, #36]
  3e0a74:	e0613003 	rsb	r3, r1, r3
  3e0a78:	e1a0800c 	mov	r8, ip
  3e0a7c:	e1a029a2 	lsr	r2, r2, #19
  3e0a80:	e58d2000 	str	r2, [sp]
  3e0a84:	e1a03143 	asr	r3, r3, #2
  3e0a88:	e003039e 	mul	r3, lr, r3
  3e0a8c:	e153000c 	cmp	r3, ip
  3e0a90:	8affff86 	bhi	3e08b0 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x94>
  3e0a94:	e59f004c 	ldr	r0, [pc, #76]	; 3e0ae8 <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x2cc>
  3e0a98:	e59d100c 	ldr	r1, [sp, #12]
  3e0a9c:	e08f0000 	add	r0, pc, r0
  3e0aa0:	eb149118 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e0aa4:	e59d3028 	ldr	r3, [sp, #40]
  3e0aa8:	e59dc01c 	ldr	ip, [sp, #28]
  3e0aac:	e59de02c 	ldr	lr, [sp, #44]
  3e0ab0:	e59f0034 	ldr	r0, [pc, #52]	; 3e0aec <_ZN16PhysicAttributes22CreateStaticCollisionsEv+0x2d0>
  3e0ab4:	e79c2003 	ldr	r2, [ip, r3]
  3e0ab8:	e3093230 	movw	r3, #37424	; 0x9230
  3e0abc:	e3403001 	movt	r3, #1	; 0x1
  3e0ac0:	e08f0000 	add	r0, pc, r0
  3e0ac4:	e5922000 	ldr	r2, [r2]
  3e0ac8:	e7921003 	ldr	r1, [r2, r3]
  3e0acc:	e06e1001 	rsb	r1, lr, r1
  3e0ad0:	eb14910c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e0ad4:	e28dd03c 	add	sp, sp, #60	; 0x3c
  3e0ad8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e0adc:	0000192c 	.word	0x0000192c
  3e0ae0:	00aa4c64 	.word	0x00aa4c64
  3e0ae4:	00004680 	.word	0x00004680
  3e0ae8:	0094d490 	.word	0x0094d490
  3e0aec:	0094d490 	.word	0x0094d490
