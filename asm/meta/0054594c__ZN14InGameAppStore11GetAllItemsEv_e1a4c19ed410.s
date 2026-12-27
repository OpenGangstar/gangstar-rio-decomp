/* _ZN14InGameAppStore11GetAllItemsEv
 * InGameAppStore::GetAllItems()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34769
 * Address: 0x0054594c  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34769
 * Status: analysis listing
 */

0054594c <_ZN14InGameAppStore11GetAllItemsEv>:
  54594c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  545950:	e59f414c 	ldr	r4, [pc, #332]	; 545aa4 <_ZN14InGameAppStore11GetAllItemsEv+0x158>
  545954:	e59fe14c 	ldr	lr, [pc, #332]	; 545aa8 <_ZN14InGameAppStore11GetAllItemsEv+0x15c>
  545958:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  54595c:	e08f4004 	add	r4, pc, r4
  545960:	e28dc038 	add	ip, sp, #56	; 0x38
  545964:	e3a02000 	mov	r2, #0	; 0x0
  545968:	e58d0004 	str	r0, [sp, #4]
  54596c:	e794e00e 	ldr	lr, [r4, lr]
  545970:	e1a03002 	mov	r3, r2
  545974:	e28ee008 	add	lr, lr, #8	; 0x8
  545978:	e52ce00c 	str	lr, [ip, #-12]!
  54597c:	e58dc030 	str	ip, [sp, #48]
  545980:	e5911010 	ldr	r1, [r1, #16]
  545984:	eb147297 	bl	a623e8 <_ZN3iap10InAppStore12GetItemArrayEPKcS2_>
  545988:	e59d2004 	ldr	r2, [sp, #4]
  54598c:	e5923004 	ldr	r3, [r2, #4]
  545990:	e5935018 	ldr	r5, [r3, #24]
  545994:	e593901c 	ldr	r9, [r3, #28]
  545998:	e0656009 	rsb	r6, r5, r9
  54599c:	e1a02146 	asr	r2, r6, #2
  5459a0:	e3520001 	cmp	r2, #1	; 0x1
  5459a4:	9a000034 	bls	545a7c <_ZN14InGameAppStore11GetAllItemsEv+0x130>
  5459a8:	e1590005 	cmp	r9, r5
  5459ac:	e59db030 	ldr	fp, [sp, #48]
  5459b0:	0a000031 	beq	545a7c <_ZN14InGameAppStore11GetAllItemsEv+0x130>
  5459b4:	e59fc0f0 	ldr	ip, [pc, #240]	; 545aac <_ZN14InGameAppStore11GetAllItemsEv+0x160>
  5459b8:	e16f2f12 	clz	r2, r2
  5459bc:	e262201f 	rsb	r2, r2, #31	; 0x1f
  5459c0:	e1a00005 	mov	r0, r5
  5459c4:	e1a01009 	mov	r1, r9
  5459c8:	e28d300c 	add	r3, sp, #12	; 0xc
  5459cc:	e794700c 	ldr	r7, [r4, ip]
  5459d0:	e1a02082 	lsl	r2, r2, #1
  5459d4:	e58db010 	str	fp, [sp, #16]
  5459d8:	e2874008 	add	r4, r7, #8	; 0x8
  5459dc:	e58d400c 	str	r4, [sp, #12]
  5459e0:	eb001ed2 	bl	54d530 <_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPPN3iap9StoreItemESt6vectorIS4_N4glwt10SAllocatorIS4_LNS7_7MemHintE4EEEEEEiNS7_11ObjectArrayIS4_E10ComparatorEEvT_SG_T0_T1_>
  5459e4:	e3560043 	cmp	r6, #67	; 0x43
  5459e8:	da000026 	ble	545a88 <_ZN14InGameAppStore11GetAllItemsEv+0x13c>
  5459ec:	e285a040 	add	sl, r5, #64	; 0x40
  5459f0:	e1a00005 	mov	r0, r5
  5459f4:	e1a0100a 	mov	r1, sl
  5459f8:	e28d2024 	add	r2, sp, #36	; 0x24
  5459fc:	e58d4024 	str	r4, [sp, #36]
  545a00:	e58db028 	str	fp, [sp, #40]
  545a04:	eb0020d5 	bl	54dd60 <_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPPN3iap9StoreItemESt6vectorIS4_N4glwt10SAllocatorIS4_LNS7_7MemHintE4EEEEEENS7_11ObjectArrayIS4_E10ComparatorEEvT_SG_T0_>
  545a08:	e159000a 	cmp	r9, sl
  545a0c:	0a00001a 	beq	545a7c <_ZN14InGameAppStore11GetAllItemsEv+0x130>
  545a10:	e5978008 	ldr	r8, [r7, #8]
  545a14:	e28d6034 	add	r6, sp, #52	; 0x34
  545a18:	e28d7014 	add	r7, sp, #20	; 0x14
  545a1c:	e58d4000 	str	r4, [sp]
  545a20:	e1a0500a 	mov	r5, sl
  545a24:	e59d2000 	ldr	r2, [sp]
  545a28:	e49a3004 	ldr	r3, [sl], #4
  545a2c:	e58db018 	str	fp, [sp, #24]
  545a30:	e58d2014 	str	r2, [sp, #20]
  545a34:	e24a4008 	sub	r4, sl, #8	; 0x8
  545a38:	e58d3034 	str	r3, [sp, #52]
  545a3c:	ea000003 	b	545a50 <_ZN14InGameAppStore11GetAllItemsEv+0x104>
  545a40:	e4132004 	ldr	r2, [r3], #-4
  545a44:	e5852000 	str	r2, [r5]
  545a48:	e1a05004 	mov	r5, r4
  545a4c:	e1a04003 	mov	r4, r3
  545a50:	e1a02004 	mov	r2, r4
  545a54:	e1a00007 	mov	r0, r7
  545a58:	e1a01006 	mov	r1, r6
  545a5c:	e12fff38 	blx	r8
  545a60:	e1a03004 	mov	r3, r4
  545a64:	e3500000 	cmp	r0, #0	; 0x0
  545a68:	1afffff4 	bne	545a40 <_ZN14InGameAppStore11GetAllItemsEv+0xf4>
  545a6c:	e59d3034 	ldr	r3, [sp, #52]
  545a70:	e159000a 	cmp	r9, sl
  545a74:	e5853000 	str	r3, [r5]
  545a78:	1affffe8 	bne	545a20 <_ZN14InGameAppStore11GetAllItemsEv+0xd4>
  545a7c:	e59d0004 	ldr	r0, [sp, #4]
  545a80:	e28dd03c 	add	sp, sp, #60	; 0x3c
  545a84:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  545a88:	e1a00005 	mov	r0, r5
  545a8c:	e1a01009 	mov	r1, r9
  545a90:	e28d201c 	add	r2, sp, #28	; 0x1c
  545a94:	e58d401c 	str	r4, [sp, #28]
  545a98:	e58db020 	str	fp, [sp, #32]
  545a9c:	eb0020af 	bl	54dd60 <_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPPN3iap9StoreItemESt6vectorIS4_N4glwt10SAllocatorIS4_LNS7_7MemHintE4EEEEEENS7_11ObjectArrayIS4_E10ComparatorEEvT_SG_T0_>
  545aa0:	eafffff5 	b	545a7c <_ZN14InGameAppStore11GetAllItemsEv+0x130>
  545aa4:	0093fb48 	.word	0x0093fb48
  545aa8:	00002c7c 	.word	0x00002c7c
  545aac:	00004738 	.word	0x00004738
