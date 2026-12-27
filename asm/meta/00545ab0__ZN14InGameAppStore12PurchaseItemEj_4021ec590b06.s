/* _ZN14InGameAppStore12PurchaseItemEj
 * InGameAppStore::PurchaseItem(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33528
 * Address: 0x00545ab0  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33528
 * Status: analysis listing
 */

00545ab0 <_ZN14InGameAppStore12PurchaseItemEj>:
  545ab0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  545ab4:	e590300c 	ldr	r3, [r0, #12]
  545ab8:	e59f40f4 	ldr	r4, [pc, #244]	; 545bb4 <_ZN14InGameAppStore12PurchaseItemEj+0x104>
  545abc:	e24dd010 	sub	sp, sp, #16	; 0x10
  545ac0:	e3530003 	cmp	r3, #3	; 0x3
  545ac4:	e1a05000 	mov	r5, r0
  545ac8:	e08f4004 	add	r4, pc, r4
  545acc:	e1a07001 	mov	r7, r1
  545ad0:	0a000002 	beq	545ae0 <_ZN14InGameAppStore12PurchaseItemEj+0x30>
  545ad4:	e3a00000 	mov	r0, #0	; 0x0
  545ad8:	e28dd010 	add	sp, sp, #16	; 0x10
  545adc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  545ae0:	e5903008 	ldr	r3, [r0, #8]
  545ae4:	e3530000 	cmp	r3, #0	; 0x0
  545ae8:	cafffff9 	bgt	545ad4 <_ZN14InGameAppStore12PurchaseItemEj+0x24>
  545aec:	e28d6004 	add	r6, sp, #4	; 0x4
  545af0:	e1a01000 	mov	r1, r0
  545af4:	e1a00006 	mov	r0, r6
  545af8:	ebffff93 	bl	54594c <_ZN14InGameAppStore11GetAllItemsEv>
  545afc:	e1a00006 	mov	r0, r6
  545b00:	eb000cbb 	bl	548df4 <_ZN4glwt14ObjectArrayRefIPN3iap9StoreItemEE4SizeEv>
  545b04:	e1500007 	cmp	r0, r7
  545b08:	9a000021 	bls	545b94 <_ZN14InGameAppStore12PurchaseItemEj+0xe4>
  545b0c:	e59d3008 	ldr	r3, [sp, #8]
  545b10:	e5958010 	ldr	r8, [r5, #16]
  545b14:	e3530000 	cmp	r3, #0	; 0x0
  545b18:	0a00001b 	beq	545b8c <_ZN14InGameAppStore12PurchaseItemEj+0xdc>
  545b1c:	e1a00006 	mov	r0, r6
  545b20:	eb000cb3 	bl	548df4 <_ZN4glwt14ObjectArrayRefIPN3iap9StoreItemEE4SizeEv>
  545b24:	e1570000 	cmp	r7, r0
  545b28:	2a000017 	bcs	545b8c <_ZN14InGameAppStore12PurchaseItemEj+0xdc>
  545b2c:	e59d3008 	ldr	r3, [sp, #8]
  545b30:	e5933018 	ldr	r3, [r3, #24]
  545b34:	e0837107 	add	r7, r3, r7, lsl #2
  545b38:	e5970000 	ldr	r0, [r7]
  545b3c:	e3a07001 	mov	r7, #1	; 0x1
  545b40:	eb14614a 	bl	a5e070 <_ZNK3iap9StoreItem6GetUidEv>
  545b44:	e1a02007 	mov	r2, r7
  545b48:	e1a01000 	mov	r1, r0
  545b4c:	e1a00008 	mov	r0, r8
  545b50:	eb14764f 	bl	a63494 <_ZN3iap10InAppStore3BuyEPKcj>
  545b54:	e59f305c 	ldr	r3, [pc, #92]	; 545bb8 <_ZN14InGameAppStore12PurchaseItemEj+0x108>
  545b58:	e30d24c0 	movw	r2, #54464	; 0xd4c0
  545b5c:	e5c57001 	strb	r7, [r5, #1]
  545b60:	e3402001 	movt	r2, #1	; 0x1
  545b64:	e1a00006 	mov	r0, r6
  545b68:	e7943003 	ldr	r3, [r4, r3]
  545b6c:	e5852008 	str	r2, [r5, #8]
  545b70:	e3a02000 	mov	r2, #0	; 0x0
  545b74:	e5852004 	str	r2, [r5, #4]
  545b78:	e2833008 	add	r3, r3, #8	; 0x8
  545b7c:	e58d3004 	str	r3, [sp, #4]
  545b80:	eb0eb811 	bl	8f3bcc <_ZN4glwt12ReferencableD2Ev>
  545b84:	e1a00007 	mov	r0, r7
  545b88:	eaffffd2 	b	545ad8 <_ZN14InGameAppStore12PurchaseItemEj+0x28>
  545b8c:	e2867008 	add	r7, r6, #8	; 0x8
  545b90:	eaffffe8 	b	545b38 <_ZN14InGameAppStore12PurchaseItemEj+0x88>
  545b94:	e59f301c 	ldr	r3, [pc, #28]	; 545bb8 <_ZN14InGameAppStore12PurchaseItemEj+0x108>
  545b98:	e1a00006 	mov	r0, r6
  545b9c:	e7943003 	ldr	r3, [r4, r3]
  545ba0:	e2833008 	add	r3, r3, #8	; 0x8
  545ba4:	e58d3004 	str	r3, [sp, #4]
  545ba8:	eb0eb807 	bl	8f3bcc <_ZN4glwt12ReferencableD2Ev>
  545bac:	e3a00000 	mov	r0, #0	; 0x0
  545bb0:	eaffffc8 	b	545ad8 <_ZN14InGameAppStore12PurchaseItemEj+0x28>
  545bb4:	0093f9dc 	.word	0x0093f9dc
  545bb8:	000044d0 	.word	0x000044d0
