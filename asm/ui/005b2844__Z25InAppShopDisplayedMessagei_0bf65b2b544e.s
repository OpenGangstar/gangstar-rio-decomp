/* _Z25InAppShopDisplayedMessagei
 * InAppShopDisplayedMessage(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14113
 * Address: 0x005b2844  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InAppShopDisplayedMessage
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14113
 * Status: analysis listing
 */

005b2844 <_Z25InAppShopDisplayedMessagei>:
  5b2844:	e92d4070 	push	{r4, r5, r6, lr}
  5b2848:	e1a05000 	mov	r5, r0
  5b284c:	ebf779a2 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b2850:	e59f40e8 	ldr	r4, [pc, #232]	; 5b2940 <_Z25InAppShopDisplayedMessagei+0xfc>
  5b2854:	e08f4004 	add	r4, pc, r4
  5b2858:	e5902010 	ldr	r2, [r0, #16]
  5b285c:	e5903014 	ldr	r3, [r0, #20]
  5b2860:	e0622003 	rsb	r2, r2, r3
  5b2864:	e1b02122 	lsrs	r2, r2, #2
  5b2868:	0a000013 	beq	5b28bc <_Z25InAppShopDisplayedMessagei+0x78>
  5b286c:	e5133004 	ldr	r3, [r3, #-4]
  5b2870:	e3530000 	cmp	r3, #0	; 0x0
  5b2874:	0a000010 	beq	5b28bc <_Z25InAppShopDisplayedMessagei+0x78>
  5b2878:	e1a00003 	mov	r0, r3
  5b287c:	e5933000 	ldr	r3, [r3]
  5b2880:	e1a0e00f 	mov	lr, pc
  5b2884:	e593f008 	ldr	pc, [r3, #8]
  5b2888:	e3500000 	cmp	r0, #0	; 0x0
  5b288c:	0a00000a 	beq	5b28bc <_Z25InAppShopDisplayedMessagei+0x78>
  5b2890:	e59f20ac 	ldr	r2, [pc, #172]	; 5b2944 <_Z25InAppShopDisplayedMessagei+0x100>
  5b2894:	e7943002 	ldr	r3, [r4, r2]
  5b2898:	e1500003 	cmp	r0, r3
  5b289c:	1a000003 	bne	5b28b0 <_Z25InAppShopDisplayedMessagei+0x6c>
  5b28a0:	ea00001a 	b	5b2910 <_Z25InAppShopDisplayedMessagei+0xcc>
  5b28a4:	e7943002 	ldr	r3, [r4, r2]
  5b28a8:	e1500003 	cmp	r0, r3
  5b28ac:	0a000017 	beq	5b2910 <_Z25InAppShopDisplayedMessagei+0xcc>
  5b28b0:	e5900004 	ldr	r0, [r0, #4]
  5b28b4:	e3500000 	cmp	r0, #0	; 0x0
  5b28b8:	1afffff9 	bne	5b28a4 <_Z25InAppShopDisplayedMessagei+0x60>
  5b28bc:	ebf77986 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b28c0:	ebf7797f 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5b28c4:	e2503000 	subs	r3, r0, #0	; 0x0
  5b28c8:	08bd8070 	popeq	{r4, r5, r6, pc}
  5b28cc:	e5933000 	ldr	r3, [r3]
  5b28d0:	e1a0e00f 	mov	lr, pc
  5b28d4:	e593f008 	ldr	pc, [r3, #8]
  5b28d8:	e3500000 	cmp	r0, #0	; 0x0
  5b28dc:	08bd8070 	popeq	{r4, r5, r6, pc}
  5b28e0:	e59f2060 	ldr	r2, [pc, #96]	; 5b2948 <_Z25InAppShopDisplayedMessagei+0x104>
  5b28e4:	e7943002 	ldr	r3, [r4, r2]
  5b28e8:	e1500003 	cmp	r0, r3
  5b28ec:	1a000003 	bne	5b2900 <_Z25InAppShopDisplayedMessagei+0xbc>
  5b28f0:	ea00000c 	b	5b2928 <_Z25InAppShopDisplayedMessagei+0xe4>
  5b28f4:	e7943002 	ldr	r3, [r4, r2]
  5b28f8:	e1500003 	cmp	r0, r3
  5b28fc:	0a000009 	beq	5b2928 <_Z25InAppShopDisplayedMessagei+0xe4>
  5b2900:	e5900004 	ldr	r0, [r0, #4]
  5b2904:	e3500000 	cmp	r0, #0	; 0x0
  5b2908:	1afffff9 	bne	5b28f4 <_Z25InAppShopDisplayedMessagei+0xb0>
  5b290c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b2910:	ebf7783d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b2914:	e1a01005 	mov	r1, r5
  5b2918:	e30120f4 	movw	r2, #4340	; 0x10f4
  5b291c:	e5900030 	ldr	r0, [r0, #48]
  5b2920:	e8bd4070 	pop	{r4, r5, r6, lr}
  5b2924:	ea0047e1 	b	5c48b0 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii>
  5b2928:	ebf77837 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b292c:	e1a01005 	mov	r1, r5
  5b2930:	e30120f5 	movw	r2, #4341	; 0x10f5
  5b2934:	e590002c 	ldr	r0, [r0, #44]
  5b2938:	e8bd4070 	pop	{r4, r5, r6, lr}
  5b293c:	ea0048b3 	b	5c4c10 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii>
  5b2940:	008d2c50 	.word	0x008d2c50
  5b2944:	00001a18 	.word	0x00001a18
  5b2948:	0000412c 	.word	0x0000412c
