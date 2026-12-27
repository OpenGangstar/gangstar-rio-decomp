/* _ZN9MenuFlash25RegisterFlushTextCallbackEv
 * MenuFlash::RegisterFlushTextCallback()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31195
 * Address: 0x005b97c4  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31195
 * Status: analysis listing
 */

005b97c4 <_ZN9MenuFlash25RegisterFlushTextCallbackEv>:
  5b97c4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5b97c8:	e59f5158 	ldr	r5, [pc, #344]	; 5b9928 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x164>
  5b97cc:	e59f8158 	ldr	r8, [pc, #344]	; 5b992c <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x168>
  5b97d0:	e24dd040 	sub	sp, sp, #64	; 0x40
  5b97d4:	e08f5005 	add	r5, pc, r5
  5b97d8:	e1a04000 	mov	r4, r0
  5b97dc:	e28d7018 	add	r7, sp, #24	; 0x18
  5b97e0:	e1a01004 	mov	r1, r4
  5b97e4:	e7953008 	ldr	r3, [r5, r8]
  5b97e8:	e1a00007 	mov	r0, r7
  5b97ec:	e3a06000 	mov	r6, #0	; 0x0
  5b97f0:	e58d6008 	str	r6, [sp, #8]
  5b97f4:	e58d600c 	str	r6, [sp, #12]
  5b97f8:	e5933000 	ldr	r3, [r3]
  5b97fc:	e58d6010 	str	r6, [sp, #16]
  5b9800:	e5cd6014 	strb	r6, [sp, #20]
  5b9804:	e58d303c 	str	r3, [sp, #60]
  5b9808:	eb1192fe 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5b980c:	e59f311c 	ldr	r3, [pc, #284]	; 5b9930 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x16c>
  5b9810:	e28d1008 	add	r1, sp, #8	; 0x8
  5b9814:	e1a02007 	mov	r2, r7
  5b9818:	e1a00004 	mov	r0, r4
  5b981c:	e08f3003 	add	r3, pc, r3
  5b9820:	e3a0c008 	mov	ip, #8	; 0x8
  5b9824:	e58dc000 	str	ip, [sp]
  5b9828:	eb11984e 	bl	a1f968 <_ZN7gameswf8RenderFX14findCharactersERNS_5arrayINS_15CharacterHandleEEES2_PKci>
  5b982c:	e1a00007 	mov	r0, r7
  5b9830:	eb0f806c 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5b9834:	e59d900c 	ldr	r9, [sp, #12]
  5b9838:	e1590006 	cmp	r9, r6
  5b983c:	da00002b 	ble	5b98f0 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x12c>
  5b9840:	e59f30ec 	ldr	r3, [pc, #236]	; 5b9934 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x170>
  5b9844:	e1a07006 	mov	r7, r6
  5b9848:	e795a003 	ldr	sl, [r5, r3]
  5b984c:	e59d0008 	ldr	r0, [sp, #8]
  5b9850:	e1a0100a 	mov	r1, sl
  5b9854:	e1a02004 	mov	r2, r4
  5b9858:	e2877001 	add	r7, r7, #1	; 0x1
  5b985c:	e0800006 	add	r0, r0, r6
  5b9860:	e2866024 	add	r6, r6, #36	; 0x24
  5b9864:	eb0f84bc 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5b9868:	e59d900c 	ldr	r9, [sp, #12]
  5b986c:	e1570009 	cmp	r7, r9
  5b9870:	bafffff5 	blt	5b984c <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x88>
  5b9874:	e3590000 	cmp	r9, #0	; 0x0
  5b9878:	da00001c 	ble	5b98f0 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x12c>
  5b987c:	e3a04000 	mov	r4, #0	; 0x0
  5b9880:	e1a06004 	mov	r6, r4
  5b9884:	e59d0008 	ldr	r0, [sp, #8]
  5b9888:	e2866001 	add	r6, r6, #1	; 0x1
  5b988c:	e0800004 	add	r0, r0, r4
  5b9890:	e2844024 	add	r4, r4, #36	; 0x24
  5b9894:	eb0f8053 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5b9898:	e1560009 	cmp	r6, r9
  5b989c:	1afffff8 	bne	5b9884 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0xc0>
  5b98a0:	e5dd3014 	ldrb	r3, [sp, #20]
  5b98a4:	e3a02000 	mov	r2, #0	; 0x0
  5b98a8:	e58d200c 	str	r2, [sp, #12]
  5b98ac:	e1530002 	cmp	r3, r2
  5b98b0:	1a000007 	bne	5b98d4 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x110>
  5b98b4:	e59d0008 	ldr	r0, [sp, #8]
  5b98b8:	e59d2010 	ldr	r2, [sp, #16]
  5b98bc:	e3500000 	cmp	r0, #0	; 0x0
  5b98c0:	e58d3010 	str	r3, [sp, #16]
  5b98c4:	0a000002 	beq	5b98d4 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x110>
  5b98c8:	e0822182 	add	r2, r2, r2, lsl #3
  5b98cc:	e1a01102 	lsl	r1, r2, #2
  5b98d0:	eb0f34bb 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5b98d4:	e7953008 	ldr	r3, [r5, r8]
  5b98d8:	e59d203c 	ldr	r2, [sp, #60]
  5b98dc:	e5933000 	ldr	r3, [r3]
  5b98e0:	e1520003 	cmp	r2, r3
  5b98e4:	1a00000e 	bne	5b9924 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x160>
  5b98e8:	e28dd040 	add	sp, sp, #64	; 0x40
  5b98ec:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5b98f0:	e3590000 	cmp	r9, #0	; 0x0
  5b98f4:	aaffffe9 	bge	5b98a0 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0xdc>
  5b98f8:	e0894189 	add	r4, r9, r9, lsl #3
  5b98fc:	e1a04104 	lsl	r4, r4, #2
  5b9900:	e59d0008 	ldr	r0, [sp, #8]
  5b9904:	e0900004 	adds	r0, r0, r4
  5b9908:	0a000001 	beq	5b9914 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x150>
  5b990c:	e3a01000 	mov	r1, #0	; 0x0
  5b9910:	eb0f800c 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5b9914:	e2999001 	adds	r9, r9, #1	; 0x1
  5b9918:	e2844024 	add	r4, r4, #36	; 0x24
  5b991c:	1afffff7 	bne	5b9900 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0x13c>
  5b9920:	eaffffde 	b	5b98a0 <_ZN9MenuFlash25RegisterFlushTextCallbackEv+0xdc>
  5b9924:	ebf6dc40 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5b9928:	008cbcd0 	.word	0x008cbcd0
  5b992c:	00004038 	.word	0x00004038
  5b9930:	00798060 	.word	0x00798060
  5b9934:	00000a04 	.word	0x00000a04
