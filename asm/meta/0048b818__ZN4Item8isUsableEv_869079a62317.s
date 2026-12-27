/* _ZN4Item8isUsableEv
 * Item::isUsable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6083
 * Address: 0x0048b818  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6083
 * Status: analysis listing
 */

0048b818 <_ZN4Item8isUsableEv>:
  48b818:	e92d4070 	push	{r4, r5, r6, lr}
  48b81c:	e1a04000 	mov	r4, r0
  48b820:	eb000183 	bl	48be34 <_ZNK4Item13getWeaponTypeEv>
  48b824:	e59f31c8 	ldr	r3, [pc, #456]	; 48b9f4 <_ZN4Item8isUsableEv+0x1dc>
  48b828:	e08f3003 	add	r3, pc, r3
  48b82c:	e3700001 	cmn	r0, #1	; 0x1
  48b830:	0a000001 	beq	48b83c <_ZN4Item8isUsableEv+0x24>
  48b834:	e3a00001 	mov	r0, #1	; 0x1
  48b838:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b83c:	e5942050 	ldr	r2, [r4, #80]
  48b840:	e35200b5 	cmp	r2, #181	; 0xb5
  48b844:	0a000055 	beq	48b9a0 <_ZN4Item8isUsableEv+0x188>
  48b848:	da000014 	ble	48b8a0 <_ZN4Item8isUsableEv+0x88>
  48b84c:	e3520d05 	cmp	r2, #320	; 0x140
  48b850:	0afffff7 	beq	48b834 <_ZN4Item8isUsableEv+0x1c>
  48b854:	da00001b 	ble	48b8c8 <_ZN4Item8isUsableEv+0xb0>
  48b858:	e300116f 	movw	r1, #367	; 0x16f
  48b85c:	e1520001 	cmp	r2, r1
  48b860:	0a00005e 	beq	48b9e0 <_ZN4Item8isUsableEv+0x1c8>
  48b864:	e300120a 	movw	r1, #522	; 0x20a
  48b868:	e1520001 	cmp	r2, r1
  48b86c:	0a000053 	beq	48b9c0 <_ZN4Item8isUsableEv+0x1a8>
  48b870:	e3520e15 	cmp	r2, #336	; 0x150
  48b874:	1a00001a 	bne	48b8e4 <_ZN4Item8isUsableEv+0xcc>
  48b878:	e59f2178 	ldr	r2, [pc, #376]	; 48b9f8 <_ZN4Item8isUsableEv+0x1e0>
  48b87c:	e7933002 	ldr	r3, [r3, r2]
  48b880:	e5934000 	ldr	r4, [r3]
  48b884:	e1a00004 	mov	r0, r4
  48b888:	eb00a6d1 	bl	4b53d4 <_ZN6Player6decodeEv>
  48b88c:	e5940b3c 	ldr	r0, [r4, #2876]
  48b890:	e3500009 	cmp	r0, #9	; 0x9
  48b894:	c3a00000 	movgt	r0, #0	; 0x0
  48b898:	d3a00001 	movle	r0, #1	; 0x1
  48b89c:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b8a0:	e3520035 	cmp	r2, #53	; 0x35
  48b8a4:	0a000035 	beq	48b980 <_ZN4Item8isUsableEv+0x168>
  48b8a8:	da00000f 	ble	48b8ec <_ZN4Item8isUsableEv+0xd4>
  48b8ac:	e352004e 	cmp	r2, #78	; 0x4e
  48b8b0:	0affffdf 	beq	48b834 <_ZN4Item8isUsableEv+0x1c>
  48b8b4:	ba00000a 	blt	48b8e4 <_ZN4Item8isUsableEv+0xcc>
  48b8b8:	e242209d 	sub	r2, r2, #157	; 0x9d
  48b8bc:	e3520002 	cmp	r2, #2	; 0x2
  48b8c0:	8a000007 	bhi	48b8e4 <_ZN4Item8isUsableEv+0xcc>
  48b8c4:	eaffffda 	b	48b834 <_ZN4Item8isUsableEv+0x1c>
  48b8c8:	e35200f7 	cmp	r2, #247	; 0xf7
  48b8cc:	0a00001a 	beq	48b93c <_ZN4Item8isUsableEv+0x124>
  48b8d0:	e3001111 	movw	r1, #273	; 0x111
  48b8d4:	e1520001 	cmp	r2, r1
  48b8d8:	0a00000f 	beq	48b91c <_ZN4Item8isUsableEv+0x104>
  48b8dc:	e35200ce 	cmp	r2, #206	; 0xce
  48b8e0:	0a000015 	beq	48b93c <_ZN4Item8isUsableEv+0x124>
  48b8e4:	e3a00000 	mov	r0, #0	; 0x0
  48b8e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b8ec:	e2422011 	sub	r2, r2, #17	; 0x11
  48b8f0:	e3520002 	cmp	r2, #2	; 0x2
  48b8f4:	8afffffa 	bhi	48b8e4 <_ZN4Item8isUsableEv+0xcc>
  48b8f8:	e59f20f8 	ldr	r2, [pc, #248]	; 48b9f8 <_ZN4Item8isUsableEv+0x1e0>
  48b8fc:	e1d409f8 	ldrsh	r0, [r4, #152]
  48b900:	e7933002 	ldr	r3, [r3, r2]
  48b904:	e5933000 	ldr	r3, [r3]
  48b908:	e59338a0 	ldr	r3, [r3, #2208]
  48b90c:	e1500003 	cmp	r0, r3
  48b910:	d3a00000 	movle	r0, #0	; 0x0
  48b914:	c3a00001 	movgt	r0, #1	; 0x1
  48b918:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b91c:	e59f20d4 	ldr	r2, [pc, #212]	; 48b9f8 <_ZN4Item8isUsableEv+0x1e0>
  48b920:	e7933002 	ldr	r3, [r3, r2]
  48b924:	e5933000 	ldr	r3, [r3]
  48b928:	e5930b54 	ldr	r0, [r3, #2900]
  48b92c:	ebffed25 	bl	486dc8 <_ZN14ConsumableItem7isMaxedEv>
  48b930:	e2200001 	eor	r0, r0, #1	; 0x1
  48b934:	e6ef0070 	uxtb	r0, r0
  48b938:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b93c:	e59f20b4 	ldr	r2, [pc, #180]	; 48b9f8 <_ZN4Item8isUsableEv+0x1e0>
  48b940:	e7934002 	ldr	r4, [r3, r2]
  48b944:	e5943000 	ldr	r3, [r4]
  48b948:	e1a00003 	mov	r0, r3
  48b94c:	e5933000 	ldr	r3, [r3]
  48b950:	e1a0e00f 	mov	lr, pc
  48b954:	e593f094 	ldr	pc, [r3, #148]
  48b958:	e5943000 	ldr	r3, [r4]
  48b95c:	e1a05000 	mov	r5, r0
  48b960:	e1a00003 	mov	r0, r3
  48b964:	e5933000 	ldr	r3, [r3]
  48b968:	e1a0e00f 	mov	lr, pc
  48b96c:	e593f090 	ldr	pc, [r3, #144]
  48b970:	e1550000 	cmp	r5, r0
  48b974:	a3a00000 	movge	r0, #0	; 0x0
  48b978:	b3a00001 	movlt	r0, #1	; 0x1
  48b97c:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b980:	e59f2070 	ldr	r2, [pc, #112]	; 48b9f8 <_ZN4Item8isUsableEv+0x1e0>
  48b984:	e7933002 	ldr	r3, [r3, r2]
  48b988:	e5933000 	ldr	r3, [r3]
  48b98c:	e5930b58 	ldr	r0, [r3, #2904]
  48b990:	ebffed0c 	bl	486dc8 <_ZN14ConsumableItem7isMaxedEv>
  48b994:	e2200001 	eor	r0, r0, #1	; 0x1
  48b998:	e6ef0070 	uxtb	r0, r0
  48b99c:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b9a0:	e59f2050 	ldr	r2, [pc, #80]	; 48b9f8 <_ZN4Item8isUsableEv+0x1e0>
  48b9a4:	e7933002 	ldr	r3, [r3, r2]
  48b9a8:	e5933000 	ldr	r3, [r3]
  48b9ac:	e5930b60 	ldr	r0, [r3, #2912]
  48b9b0:	ebffed04 	bl	486dc8 <_ZN14ConsumableItem7isMaxedEv>
  48b9b4:	e2200001 	eor	r0, r0, #1	; 0x1
  48b9b8:	e6ef0070 	uxtb	r0, r0
  48b9bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b9c0:	e59f2030 	ldr	r2, [pc, #48]	; 48b9f8 <_ZN4Item8isUsableEv+0x1e0>
  48b9c4:	e7933002 	ldr	r3, [r3, r2]
  48b9c8:	e5933000 	ldr	r3, [r3]
  48b9cc:	e5930b5c 	ldr	r0, [r3, #2908]
  48b9d0:	ebffecfc 	bl	486dc8 <_ZN14ConsumableItem7isMaxedEv>
  48b9d4:	e2200001 	eor	r0, r0, #1	; 0x1
  48b9d8:	e6ef0070 	uxtb	r0, r0
  48b9dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b9e0:	ebfc155f 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  48b9e4:	e5900004 	ldr	r0, [r0, #4]
  48b9e8:	e2500000 	subs	r0, r0, #0	; 0x0
  48b9ec:	13a00001 	movne	r0, #1	; 0x1
  48b9f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  48b9f4:	009f9c7c 	.word	0x009f9c7c
  48b9f8:	00003748 	.word	0x00003748
