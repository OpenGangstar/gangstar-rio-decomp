/* _ZN12EventManager7_detachEiP14IEventReceiver
 * EventManager::_detach(int, IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16843
 * Address: 0x005c8c28  Size: 0x1f8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16843
 * Status: analysis listing
 */

005c8c28 <_ZN12EventManager7_detachEiP14IEventReceiver>:
  5c8c28:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5c8c2c:	e590800c 	ldr	r8, [r0, #12]
  5c8c30:	e2805008 	add	r5, r0, #8	; 0x8
  5c8c34:	e1a06000 	mov	r6, r0
  5c8c38:	e3580000 	cmp	r8, #0	; 0x0
  5c8c3c:	e1a04001 	mov	r4, r1
  5c8c40:	e1a0a005 	mov	sl, r5
  5c8c44:	01a08005 	moveq	r8, r5
  5c8c48:	0a00000a 	beq	5c8c78 <_ZN12EventManager7_detachEiP14IEventReceiver+0x50>
  5c8c4c:	e1a01005 	mov	r1, r5
  5c8c50:	ea000000 	b	5c8c58 <_ZN12EventManager7_detachEiP14IEventReceiver+0x30>
  5c8c54:	e1a08003 	mov	r8, r3
  5c8c58:	e5983010 	ldr	r3, [r8, #16]
  5c8c5c:	e1530004 	cmp	r3, r4
  5c8c60:	b598300c 	ldrlt	r3, [r8, #12]
  5c8c64:	b1a08001 	movlt	r8, r1
  5c8c68:	a5983008 	ldrge	r3, [r8, #8]
  5c8c6c:	e1a01008 	mov	r1, r8
  5c8c70:	e3530000 	cmp	r3, #0	; 0x0
  5c8c74:	1afffff6 	bne	5c8c54 <_ZN12EventManager7_detachEiP14IEventReceiver+0x2c>
  5c8c78:	e1550008 	cmp	r5, r8
  5c8c7c:	0a00000f 	beq	5c8cc0 <_ZN12EventManager7_detachEiP14IEventReceiver+0x98>
  5c8c80:	e5983010 	ldr	r3, [r8, #16]
  5c8c84:	e1530004 	cmp	r3, r4
  5c8c88:	ca00000c 	bgt	5c8cc0 <_ZN12EventManager7_detachEiP14IEventReceiver+0x98>
  5c8c8c:	e1550008 	cmp	r5, r8
  5c8c90:	0a000008 	beq	5c8cb8 <_ZN12EventManager7_detachEiP14IEventReceiver+0x90>
  5c8c94:	e1a07008 	mov	r7, r8
  5c8c98:	e5b79014 	ldr	r9, [r7, #20]!
  5c8c9c:	ea000003 	b	5c8cb0 <_ZN12EventManager7_detachEiP14IEventReceiver+0x88>
  5c8ca0:	e5993008 	ldr	r3, [r9, #8]
  5c8ca4:	e1530002 	cmp	r3, r2
  5c8ca8:	0a000006 	beq	5c8cc8 <_ZN12EventManager7_detachEiP14IEventReceiver+0xa0>
  5c8cac:	e5999000 	ldr	r9, [r9]
  5c8cb0:	e1570009 	cmp	r7, r9
  5c8cb4:	1afffff9 	bne	5c8ca0 <_ZN12EventManager7_detachEiP14IEventReceiver+0x78>
  5c8cb8:	e3a00000 	mov	r0, #0	; 0x0
  5c8cbc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5c8cc0:	e1a08005 	mov	r8, r5
  5c8cc4:	eafffff0 	b	5c8c8c <_ZN12EventManager7_detachEiP14IEventReceiver+0x64>
  5c8cc8:	e1a00009 	mov	r0, r9
  5c8ccc:	eb19c9d9 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  5c8cd0:	e1a00009 	mov	r0, r9
  5c8cd4:	e3a01000 	mov	r1, #0	; 0x0
  5c8cd8:	ebf70da8 	bl	38c380 <_Z10CustomFreePvi>
  5c8cdc:	e5983014 	ldr	r3, [r8, #20]
  5c8ce0:	e1530007 	cmp	r3, r7
  5c8ce4:	0a000001 	beq	5c8cf0 <_ZN12EventManager7_detachEiP14IEventReceiver+0xc8>
  5c8ce8:	e3a00001 	mov	r0, #1	; 0x1
  5c8cec:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5c8cf0:	e596100c 	ldr	r1, [r6, #12]
  5c8cf4:	e3510000 	cmp	r1, #0	; 0x0
  5c8cf8:	0a000009 	beq	5c8d24 <_ZN12EventManager7_detachEiP14IEventReceiver+0xfc>
  5c8cfc:	e1a03001 	mov	r3, r1
  5c8d00:	e5932010 	ldr	r2, [r3, #16]
  5c8d04:	e1520004 	cmp	r2, r4
  5c8d08:	b593300c 	ldrlt	r3, [r3, #12]
  5c8d0c:	ba000002 	blt	5c8d1c <_ZN12EventManager7_detachEiP14IEventReceiver+0xf4>
  5c8d10:	da000024 	ble	5c8da8 <_ZN12EventManager7_detachEiP14IEventReceiver+0x180>
  5c8d14:	e1a0a003 	mov	sl, r3
  5c8d18:	e5933008 	ldr	r3, [r3, #8]
  5c8d1c:	e3530000 	cmp	r3, #0	; 0x0
  5c8d20:	1afffff6 	bne	5c8d00 <_ZN12EventManager7_detachEiP14IEventReceiver+0xd8>
  5c8d24:	e1a0300a 	mov	r3, sl
  5c8d28:	e5964010 	ldr	r4, [r6, #16]
  5c8d2c:	e1540003 	cmp	r4, r3
  5c8d30:	11a04003 	movne	r4, r3
  5c8d34:	0a00002e 	beq	5c8df4 <_ZN12EventManager7_detachEiP14IEventReceiver+0x1cc>
  5c8d38:	e15a0004 	cmp	sl, r4
  5c8d3c:	0affffe9 	beq	5c8ce8 <_ZN12EventManager7_detachEiP14IEventReceiver+0xc0>
  5c8d40:	e1a00004 	mov	r0, r4
  5c8d44:	eb19d945 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  5c8d48:	e1a01005 	mov	r1, r5
  5c8d4c:	e1a09000 	mov	r9, r0
  5c8d50:	e1a00004 	mov	r0, r4
  5c8d54:	eb19da00 	bl	c3f55c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7420>
  5c8d58:	e2807014 	add	r7, r0, #20	; 0x14
  5c8d5c:	e1a08000 	mov	r8, r0
  5c8d60:	e5900014 	ldr	r0, [r0, #20]
  5c8d64:	e1500007 	cmp	r0, r7
  5c8d68:	0a000005 	beq	5c8d84 <_ZN12EventManager7_detachEiP14IEventReceiver+0x15c>
  5c8d6c:	e5904000 	ldr	r4, [r0]
  5c8d70:	e3a01000 	mov	r1, #0	; 0x0
  5c8d74:	ebf70d81 	bl	38c380 <_Z10CustomFreePvi>
  5c8d78:	e1540007 	cmp	r4, r7
  5c8d7c:	e1a00004 	mov	r0, r4
  5c8d80:	1afffff9 	bne	5c8d6c <_ZN12EventManager7_detachEiP14IEventReceiver+0x144>
  5c8d84:	e1a00008 	mov	r0, r8
  5c8d88:	ebf70e35 	bl	38c664 <_ZdlPv>
  5c8d8c:	e5963018 	ldr	r3, [r6, #24]
  5c8d90:	e15a0009 	cmp	sl, r9
  5c8d94:	e2433001 	sub	r3, r3, #1	; 0x1
  5c8d98:	e5863018 	str	r3, [r6, #24]
  5c8d9c:	0affffd1 	beq	5c8ce8 <_ZN12EventManager7_detachEiP14IEventReceiver+0xc0>
  5c8da0:	e1a04009 	mov	r4, r9
  5c8da4:	eaffffe5 	b	5c8d40 <_ZN12EventManager7_detachEiP14IEventReceiver+0x118>
  5c8da8:	e5930008 	ldr	r0, [r3, #8]
  5c8dac:	e593200c 	ldr	r2, [r3, #12]
  5c8db0:	ea000004 	b	5c8dc8 <_ZN12EventManager7_detachEiP14IEventReceiver+0x1a0>
  5c8db4:	e590c010 	ldr	ip, [r0, #16]
  5c8db8:	e15c0004 	cmp	ip, r4
  5c8dbc:	a1a03000 	movge	r3, r0
  5c8dc0:	b590000c 	ldrlt	r0, [r0, #12]
  5c8dc4:	a5900008 	ldrge	r0, [r0, #8]
  5c8dc8:	e3500000 	cmp	r0, #0	; 0x0
  5c8dcc:	1afffff8 	bne	5c8db4 <_ZN12EventManager7_detachEiP14IEventReceiver+0x18c>
  5c8dd0:	ea000004 	b	5c8de8 <_ZN12EventManager7_detachEiP14IEventReceiver+0x1c0>
  5c8dd4:	e5920010 	ldr	r0, [r2, #16]
  5c8dd8:	e1500004 	cmp	r0, r4
  5c8ddc:	c1a0a002 	movgt	sl, r2
  5c8de0:	d592200c 	ldrle	r2, [r2, #12]
  5c8de4:	c5922008 	ldrgt	r2, [r2, #8]
  5c8de8:	e3520000 	cmp	r2, #0	; 0x0
  5c8dec:	1afffff8 	bne	5c8dd4 <_ZN12EventManager7_detachEiP14IEventReceiver+0x1ac>
  5c8df0:	eaffffcc 	b	5c8d28 <_ZN12EventManager7_detachEiP14IEventReceiver+0x100>
  5c8df4:	e155000a 	cmp	r5, sl
  5c8df8:	1affffce 	bne	5c8d38 <_ZN12EventManager7_detachEiP14IEventReceiver+0x110>
  5c8dfc:	e2860004 	add	r0, r6, #4	; 0x4
  5c8e00:	eb0005df 	bl	5ca584 <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E>
  5c8e04:	e3a03000 	mov	r3, #0	; 0x0
  5c8e08:	e5865014 	str	r5, [r6, #20]
  5c8e0c:	e3a00001 	mov	r0, #1	; 0x1
  5c8e10:	e5865010 	str	r5, [r6, #16]
  5c8e14:	e5863018 	str	r3, [r6, #24]
  5c8e18:	e586300c 	str	r3, [r6, #12]
  5c8e1c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
