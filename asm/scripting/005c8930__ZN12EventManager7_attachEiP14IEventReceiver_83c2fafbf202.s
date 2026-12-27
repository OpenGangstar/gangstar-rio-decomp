/* _ZN12EventManager7_attachEiP14IEventReceiver
 * EventManager::_attach(int, IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9027
 * Address: 0x005c8930  Size: 0x2f8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9027
 * Status: analysis listing
 */

005c8930 <_ZN12EventManager7_attachEiP14IEventReceiver>:
  5c8930:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5c8934:	e590600c 	ldr	r6, [r0, #12]
  5c8938:	e2803008 	add	r3, r0, #8	; 0x8
  5c893c:	e24dd034 	sub	sp, sp, #52	; 0x34
  5c8940:	e3560000 	cmp	r6, #0	; 0x0
  5c8944:	e1a04002 	mov	r4, r2
  5c8948:	e1a07003 	mov	r7, r3
  5c894c:	01a05003 	moveq	r5, r3
  5c8950:	0a00000b 	beq	5c8984 <_ZN12EventManager7_attachEiP14IEventReceiver+0x54>
  5c8954:	e1a0c003 	mov	ip, r3
  5c8958:	e1a05006 	mov	r5, r6
  5c895c:	ea000000 	b	5c8964 <_ZN12EventManager7_attachEiP14IEventReceiver+0x34>
  5c8960:	e1a05002 	mov	r5, r2
  5c8964:	e5952010 	ldr	r2, [r5, #16]
  5c8968:	e1510002 	cmp	r1, r2
  5c896c:	c595200c 	ldrgt	r2, [r5, #12]
  5c8970:	c1a0500c 	movgt	r5, ip
  5c8974:	d5952008 	ldrle	r2, [r5, #8]
  5c8978:	e1a0c005 	mov	ip, r5
  5c897c:	e3520000 	cmp	r2, #0	; 0x0
  5c8980:	1afffff6 	bne	5c8960 <_ZN12EventManager7_attachEiP14IEventReceiver+0x30>
  5c8984:	e1530005 	cmp	r3, r5
  5c8988:	0a00005f 	beq	5c8b0c <_ZN12EventManager7_attachEiP14IEventReceiver+0x1dc>
  5c898c:	e5952010 	ldr	r2, [r5, #16]
  5c8990:	e1510002 	cmp	r1, r2
  5c8994:	ba00005c 	blt	5c8b0c <_ZN12EventManager7_attachEiP14IEventReceiver+0x1dc>
  5c8998:	e1530005 	cmp	r3, r5
  5c899c:	15b53014 	ldrne	r3, [r5, #20]!
  5c89a0:	1a000004 	bne	5c89b8 <_ZN12EventManager7_attachEiP14IEventReceiver+0x88>
  5c89a4:	ea000013 	b	5c89f8 <_ZN12EventManager7_attachEiP14IEventReceiver+0xc8>
  5c89a8:	e5932008 	ldr	r2, [r3, #8]
  5c89ac:	e1520004 	cmp	r2, r4
  5c89b0:	0a000057 	beq	5c8b14 <_ZN12EventManager7_attachEiP14IEventReceiver+0x1e4>
  5c89b4:	e5933000 	ldr	r3, [r3]
  5c89b8:	e1550003 	cmp	r5, r3
  5c89bc:	1afffff9 	bne	5c89a8 <_ZN12EventManager7_attachEiP14IEventReceiver+0x78>
  5c89c0:	e3a0000c 	mov	r0, #12	; 0xc
  5c89c4:	ebf70e67 	bl	38c368 <_Z11CustomAllocj>
  5c89c8:	e1a01005 	mov	r1, r5
  5c89cc:	e3700008 	cmn	r0, #8	; 0x8
  5c89d0:	15804008 	strne	r4, [r0, #8]
  5c89d4:	eb19ca91 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5c89d8:	e3a00001 	mov	r0, #1	; 0x1
  5c89dc:	e28dd034 	add	sp, sp, #52	; 0x34
  5c89e0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5c89e4:	e5962010 	ldr	r2, [r6, #16]
  5c89e8:	e1510002 	cmp	r1, r2
  5c89ec:	d1a07006 	movle	r7, r6
  5c89f0:	c596600c 	ldrgt	r6, [r6, #12]
  5c89f4:	d5966008 	ldrle	r6, [r6, #8]
  5c89f8:	e3560000 	cmp	r6, #0	; 0x0
  5c89fc:	1afffff8 	bne	5c89e4 <_ZN12EventManager7_attachEiP14IEventReceiver+0xb4>
  5c8a00:	e1530007 	cmp	r3, r7
  5c8a04:	e1a08007 	mov	r8, r7
  5c8a08:	0a000002 	beq	5c8a18 <_ZN12EventManager7_attachEiP14IEventReceiver+0xe8>
  5c8a0c:	e5972010 	ldr	r2, [r7, #16]
  5c8a10:	e1510002 	cmp	r1, r2
  5c8a14:	aa000033 	bge	5c8ae8 <_ZN12EventManager7_attachEiP14IEventReceiver+0x1b8>
  5c8a18:	e28d6030 	add	r6, sp, #48	; 0x30
  5c8a1c:	e1530007 	cmp	r3, r7
  5c8a20:	e28d5010 	add	r5, sp, #16	; 0x10
  5c8a24:	e280a004 	add	sl, r0, #4	; 0x4
  5c8a28:	e526102c 	str	r1, [r6, #-44]!
  5c8a2c:	e2863004 	add	r3, r6, #4	; 0x4
  5c8a30:	e58d5010 	str	r5, [sp, #16]
  5c8a34:	e58d5014 	str	r5, [sp, #20]
  5c8a38:	e58d300c 	str	r3, [sp, #12]
  5c8a3c:	e58d3008 	str	r3, [sp, #8]
  5c8a40:	0a00004a 	beq	5c8b70 <_ZN12EventManager7_attachEiP14IEventReceiver+0x240>
  5c8a44:	e5973010 	ldr	r3, [r7, #16]
  5c8a48:	e1510003 	cmp	r1, r3
  5c8a4c:	ba000032 	blt	5c8b1c <_ZN12EventManager7_attachEiP14IEventReceiver+0x1ec>
  5c8a50:	da00001b 	ble	5c8ac4 <_ZN12EventManager7_attachEiP14IEventReceiver+0x194>
  5c8a54:	e5903014 	ldr	r3, [r0, #20]
  5c8a58:	e1570003 	cmp	r7, r3
  5c8a5c:	0a000066 	beq	5c8bfc <_ZN12EventManager7_attachEiP14IEventReceiver+0x2cc>
  5c8a60:	e1a00007 	mov	r0, r7
  5c8a64:	eb19da16 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  5c8a68:	e59d2004 	ldr	r2, [sp, #4]
  5c8a6c:	e5903010 	ldr	r3, [r0, #16]
  5c8a70:	e1a01000 	mov	r1, r0
  5c8a74:	e1520003 	cmp	r2, r3
  5c8a78:	aa000058 	bge	5c8be0 <_ZN12EventManager7_attachEiP14IEventReceiver+0x2b0>
  5c8a7c:	e597300c 	ldr	r3, [r7, #12]
  5c8a80:	e3530000 	cmp	r3, #0	; 0x0
  5c8a84:	0a00005f 	beq	5c8c08 <_ZN12EventManager7_attachEiP14IEventReceiver+0x2d8>
  5c8a88:	e1a0000a 	mov	r0, sl
  5c8a8c:	e1a02001 	mov	r2, r1
  5c8a90:	e1a03006 	mov	r3, r6
  5c8a94:	eb000775 	bl	5ca870 <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE10_M_insert_EPKSt18_Rb_tree_node_baseSH_RKS8_>
  5c8a98:	e1a08000 	mov	r8, r0
  5c8a9c:	e59d0008 	ldr	r0, [sp, #8]
  5c8aa0:	e2866004 	add	r6, r6, #4	; 0x4
  5c8aa4:	e1500006 	cmp	r0, r6
  5c8aa8:	0a000005 	beq	5c8ac4 <_ZN12EventManager7_attachEiP14IEventReceiver+0x194>
  5c8aac:	e5907000 	ldr	r7, [r0]
  5c8ab0:	e3a01000 	mov	r1, #0	; 0x0
  5c8ab4:	ebf70e31 	bl	38c380 <_Z10CustomFreePvi>
  5c8ab8:	e1570006 	cmp	r7, r6
  5c8abc:	e1a00007 	mov	r0, r7
  5c8ac0:	1afffff9 	bne	5c8aac <_ZN12EventManager7_attachEiP14IEventReceiver+0x17c>
  5c8ac4:	e59d0010 	ldr	r0, [sp, #16]
  5c8ac8:	e1500005 	cmp	r0, r5
  5c8acc:	0a000005 	beq	5c8ae8 <_ZN12EventManager7_attachEiP14IEventReceiver+0x1b8>
  5c8ad0:	e5906000 	ldr	r6, [r0]
  5c8ad4:	e3a01000 	mov	r1, #0	; 0x0
  5c8ad8:	ebf70e28 	bl	38c380 <_Z10CustomFreePvi>
  5c8adc:	e1560005 	cmp	r6, r5
  5c8ae0:	e1a00006 	mov	r0, r6
  5c8ae4:	1afffff9 	bne	5c8ad0 <_ZN12EventManager7_attachEiP14IEventReceiver+0x1a0>
  5c8ae8:	e3a0000c 	mov	r0, #12	; 0xc
  5c8aec:	e2888014 	add	r8, r8, #20	; 0x14
  5c8af0:	ebf70e1c 	bl	38c368 <_Z11CustomAllocj>
  5c8af4:	e1a01008 	mov	r1, r8
  5c8af8:	e3700008 	cmn	r0, #8	; 0x8
  5c8afc:	15804008 	strne	r4, [r0, #8]
  5c8b00:	eb19ca46 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5c8b04:	e3a00001 	mov	r0, #1	; 0x1
  5c8b08:	eaffffb3 	b	5c89dc <_ZN12EventManager7_attachEiP14IEventReceiver+0xac>
  5c8b0c:	e1a05003 	mov	r5, r3
  5c8b10:	eaffffa0 	b	5c8998 <_ZN12EventManager7_attachEiP14IEventReceiver+0x68>
  5c8b14:	e3a00000 	mov	r0, #0	; 0x0
  5c8b18:	eaffffaf 	b	5c89dc <_ZN12EventManager7_attachEiP14IEventReceiver+0xac>
  5c8b1c:	e5903010 	ldr	r3, [r0, #16]
  5c8b20:	e1570003 	cmp	r7, r3
  5c8b24:	0a000009 	beq	5c8b50 <_ZN12EventManager7_attachEiP14IEventReceiver+0x220>
  5c8b28:	e1a00007 	mov	r0, r7
  5c8b2c:	eb19da03 	bl	c3f340 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7204>
  5c8b30:	e59d3004 	ldr	r3, [sp, #4]
  5c8b34:	e5901010 	ldr	r1, [r0, #16]
  5c8b38:	e1a02000 	mov	r2, r0
  5c8b3c:	e1510003 	cmp	r1, r3
  5c8b40:	aa000018 	bge	5c8ba8 <_ZN12EventManager7_attachEiP14IEventReceiver+0x278>
  5c8b44:	e590100c 	ldr	r1, [r0, #12]
  5c8b48:	e3510000 	cmp	r1, #0	; 0x0
  5c8b4c:	0a000001 	beq	5c8b58 <_ZN12EventManager7_attachEiP14IEventReceiver+0x228>
  5c8b50:	e1a01007 	mov	r1, r7
  5c8b54:	eaffffcb 	b	5c8a88 <_ZN12EventManager7_attachEiP14IEventReceiver+0x158>
  5c8b58:	e1a0000a 	mov	r0, sl
  5c8b5c:	e1a03006 	mov	r3, r6
  5c8b60:	eb000742 	bl	5ca870 <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE10_M_insert_EPKSt18_Rb_tree_node_baseSH_RKS8_>
  5c8b64:	e1a08000 	mov	r8, r0
  5c8b68:	e59d0008 	ldr	r0, [sp, #8]
  5c8b6c:	eaffffcb 	b	5c8aa0 <_ZN12EventManager7_attachEiP14IEventReceiver+0x170>
  5c8b70:	e5903018 	ldr	r3, [r0, #24]
  5c8b74:	e3530000 	cmp	r3, #0	; 0x0
  5c8b78:	0a000011 	beq	5c8bc4 <_ZN12EventManager7_attachEiP14IEventReceiver+0x294>
  5c8b7c:	e5902014 	ldr	r2, [r0, #20]
  5c8b80:	e5923010 	ldr	r3, [r2, #16]
  5c8b84:	e1510003 	cmp	r1, r3
  5c8b88:	c1a0000a 	movgt	r0, sl
  5c8b8c:	da00000c 	ble	5c8bc4 <_ZN12EventManager7_attachEiP14IEventReceiver+0x294>
  5c8b90:	e3a01000 	mov	r1, #0	; 0x0
  5c8b94:	e1a03006 	mov	r3, r6
  5c8b98:	eb000734 	bl	5ca870 <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE10_M_insert_EPKSt18_Rb_tree_node_baseSH_RKS8_>
  5c8b9c:	e1a08000 	mov	r8, r0
  5c8ba0:	e59d0008 	ldr	r0, [sp, #8]
  5c8ba4:	eaffffbd 	b	5c8aa0 <_ZN12EventManager7_attachEiP14IEventReceiver+0x170>
  5c8ba8:	e28d0020 	add	r0, sp, #32	; 0x20
  5c8bac:	e1a0100a 	mov	r1, sl
  5c8bb0:	e1a02006 	mov	r2, r6
  5c8bb4:	eb000760 	bl	5ca93c <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE16_M_insert_uniqueERKS8_>
  5c8bb8:	e59d8020 	ldr	r8, [sp, #32]
  5c8bbc:	e59d0008 	ldr	r0, [sp, #8]
  5c8bc0:	eaffffb6 	b	5c8aa0 <_ZN12EventManager7_attachEiP14IEventReceiver+0x170>
  5c8bc4:	e28d0018 	add	r0, sp, #24	; 0x18
  5c8bc8:	e1a0100a 	mov	r1, sl
  5c8bcc:	e1a02006 	mov	r2, r6
  5c8bd0:	eb000759 	bl	5ca93c <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE16_M_insert_uniqueERKS8_>
  5c8bd4:	e59d8018 	ldr	r8, [sp, #24]
  5c8bd8:	e59d0008 	ldr	r0, [sp, #8]
  5c8bdc:	eaffffaf 	b	5c8aa0 <_ZN12EventManager7_attachEiP14IEventReceiver+0x170>
  5c8be0:	e28d0028 	add	r0, sp, #40	; 0x28
  5c8be4:	e1a0100a 	mov	r1, sl
  5c8be8:	e1a02006 	mov	r2, r6
  5c8bec:	eb000752 	bl	5ca93c <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE16_M_insert_uniqueERKS8_>
  5c8bf0:	e59d8028 	ldr	r8, [sp, #40]
  5c8bf4:	e59d0008 	ldr	r0, [sp, #8]
  5c8bf8:	eaffffa8 	b	5c8aa0 <_ZN12EventManager7_attachEiP14IEventReceiver+0x170>
  5c8bfc:	e1a0000a 	mov	r0, sl
  5c8c00:	e1a02007 	mov	r2, r7
  5c8c04:	eaffffe1 	b	5c8b90 <_ZN12EventManager7_attachEiP14IEventReceiver+0x260>
  5c8c08:	e1a01003 	mov	r1, r3
  5c8c0c:	e1a0000a 	mov	r0, sl
  5c8c10:	e1a02007 	mov	r2, r7
  5c8c14:	e1a03006 	mov	r3, r6
  5c8c18:	eb000714 	bl	5ca870 <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE10_M_insert_EPKSt18_Rb_tree_node_baseSH_RKS8_>
  5c8c1c:	e1a08000 	mov	r8, r0
  5c8c20:	e59d0008 	ldr	r0, [sp, #8]
  5c8c24:	eaffff9d 	b	5c8aa0 <_ZN12EventManager7_attachEiP14IEventReceiver+0x170>
