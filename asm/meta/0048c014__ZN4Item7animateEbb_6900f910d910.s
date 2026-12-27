/* _ZN4Item7animateEbb
 * Item::animate(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17183
 * Address: 0x0048c014  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17183
 * Status: analysis listing
 */

0048c014 <_ZN4Item7animateEbb>:
  48c014:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  48c018:	e5904024 	ldr	r4, [r0, #36]
  48c01c:	e24dd020 	sub	sp, sp, #32	; 0x20
  48c020:	e1a06000 	mov	r6, r0
  48c024:	e3540000 	cmp	r4, #0	; 0x0
  48c028:	e1a07001 	mov	r7, r1
  48c02c:	e1a08002 	mov	r8, r2
  48c030:	e58d400c 	str	r4, [sp, #12]
  48c034:	0a000005 	beq	48c050 <_ZN4Item7animateEbb+0x3c>
  48c038:	e5943000 	ldr	r3, [r4]
  48c03c:	e3a01001 	mov	r1, #1	; 0x1
  48c040:	e513000c 	ldr	r0, [r3, #-12]
  48c044:	e2800004 	add	r0, r0, #4	; 0x4
  48c048:	e0840000 	add	r0, r4, r0
  48c04c:	ebfbeafb 	bl	386c40 <__aeabi_uwrite8+0x610>
  48c050:	e59f1158 	ldr	r1, [pc, #344]	; 48c1b0 <_ZN4Item7animateEbb+0x19c>
  48c054:	e28d5008 	add	r5, sp, #8	; 0x8
  48c058:	e28d201c 	add	r2, sp, #28	; 0x1c
  48c05c:	e1a00005 	mov	r0, r5
  48c060:	e08f1001 	add	r1, pc, r1
  48c064:	eb1f8a2c 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  48c068:	e1a01005 	mov	r1, r5
  48c06c:	e28d000c 	add	r0, sp, #12	; 0xc
  48c070:	ebfe4e50 	bl	41f9b8 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs>
  48c074:	e59d0008 	ldr	r0, [sp, #8]
  48c078:	e28d1014 	add	r1, sp, #20	; 0x14
  48c07c:	e240000c 	sub	r0, r0, #12	; 0xc
  48c080:	eb1f87bc 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  48c084:	e59d300c 	ldr	r3, [sp, #12]
  48c088:	e3530000 	cmp	r3, #0	; 0x0
  48c08c:	0a000003 	beq	48c0a0 <_ZN4Item7animateEbb+0x8c>
  48c090:	e5932000 	ldr	r2, [r3]
  48c094:	e512000c 	ldr	r0, [r2, #-12]
  48c098:	e0830000 	add	r0, r3, r0
  48c09c:	ebfbf54e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  48c0a0:	e3570000 	cmp	r7, #0	; 0x0
  48c0a4:	0a000035 	beq	48c180 <_ZN4Item7animateEbb+0x16c>
  48c0a8:	e3540000 	cmp	r4, #0	; 0x0
  48c0ac:	0a000033 	beq	48c180 <_ZN4Item7animateEbb+0x16c>
  48c0b0:	e1a00004 	mov	r0, r4
  48c0b4:	eb083174 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  48c0b8:	e5903000 	ldr	r3, [r0]
  48c0bc:	e1530000 	cmp	r3, r0
  48c0c0:	0a00002e 	beq	48c180 <_ZN4Item7animateEbb+0x16c>
  48c0c4:	e5933008 	ldr	r3, [r3, #8]
  48c0c8:	e1a00003 	mov	r0, r3
  48c0cc:	e5933000 	ldr	r3, [r3]
  48c0d0:	e1a0e00f 	mov	lr, pc
  48c0d4:	e593f044 	ldr	pc, [r3, #68]
  48c0d8:	e5905000 	ldr	r5, [r0]
  48c0dc:	e3550000 	cmp	r5, #0	; 0x0
  48c0e0:	0a000026 	beq	48c180 <_ZN4Item7animateEbb+0x16c>
  48c0e4:	e3580000 	cmp	r8, #0	; 0x0
  48c0e8:	1a000026 	bne	48c188 <_ZN4Item7animateEbb+0x174>
  48c0ec:	e3a01001 	mov	r1, #1	; 0x1
  48c0f0:	e1a00005 	mov	r0, r5
  48c0f4:	e5953000 	ldr	r3, [r5]
  48c0f8:	e1a0600d 	mov	r6, sp
  48c0fc:	e1a0e00f 	mov	lr, pc
  48c100:	e593f044 	ldr	pc, [r3, #68]
  48c104:	e58d4004 	str	r4, [sp, #4]
  48c108:	e5943000 	ldr	r3, [r4]
  48c10c:	e513000c 	ldr	r0, [r3, #-12]
  48c110:	e2800004 	add	r0, r0, #4	; 0x4
  48c114:	e0840000 	add	r0, r4, r0
  48c118:	ebfbf526 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  48c11c:	e59f1090 	ldr	r1, [pc, #144]	; 48c1b4 <_ZN4Item7animateEbb+0x1a0>
  48c120:	e28d2018 	add	r2, sp, #24	; 0x18
  48c124:	e1a0000d 	mov	r0, sp
  48c128:	e08f1001 	add	r1, pc, r1
  48c12c:	eb1f89fa 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  48c130:	e1a0100d 	mov	r1, sp
  48c134:	e28d0004 	add	r0, sp, #4	; 0x4
  48c138:	ebfe4e1e 	bl	41f9b8 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs>
  48c13c:	e59d0000 	ldr	r0, [sp]
  48c140:	e28d1010 	add	r1, sp, #16	; 0x10
  48c144:	e240000c 	sub	r0, r0, #12	; 0xc
  48c148:	eb1f878a 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  48c14c:	e59d3004 	ldr	r3, [sp, #4]
  48c150:	e3530000 	cmp	r3, #0	; 0x0
  48c154:	0a000003 	beq	48c168 <_ZN4Item7animateEbb+0x154>
  48c158:	e5932000 	ldr	r2, [r3]
  48c15c:	e512000c 	ldr	r0, [r2, #-12]
  48c160:	e0830000 	add	r0, r3, r0
  48c164:	ebfbf51c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  48c168:	e59f1048 	ldr	r1, [pc, #72]	; 48c1b8 <_ZN4Item7animateEbb+0x1a4>
  48c16c:	e1a00005 	mov	r0, r5
  48c170:	e5953000 	ldr	r3, [r5]
  48c174:	e08f1001 	add	r1, pc, r1
  48c178:	e1a0e00f 	mov	lr, pc
  48c17c:	e593f018 	ldr	pc, [r3, #24]
  48c180:	e28dd020 	add	sp, sp, #32	; 0x20
  48c184:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  48c188:	e5953000 	ldr	r3, [r5]
  48c18c:	e1a00005 	mov	r0, r5
  48c190:	e3a01000 	mov	r1, #0	; 0x0
  48c194:	e1a0e00f 	mov	lr, pc
  48c198:	e593f044 	ldr	pc, [r3, #68]
  48c19c:	e59f3018 	ldr	r3, [pc, #24]	; 48c1bc <_ZN4Item7animateEbb+0x1a8>
  48c1a0:	e585600c 	str	r6, [r5, #12]
  48c1a4:	e79f3003 	ldr	r3, [pc, r3]
  48c1a8:	e5853008 	str	r3, [r5, #8]
  48c1ac:	eaffffed 	b	48c168 <_ZN4Item7animateEbb+0x154>
  48c1b0:	008acfd4 	.word	0x008acfd4
  48c1b4:	008aa8a0 	.word	0x008aa8a0
  48c1b8:	008aced4 	.word	0x008aced4
  48c1bc:	009fcef8 	.word	0x009fcef8
