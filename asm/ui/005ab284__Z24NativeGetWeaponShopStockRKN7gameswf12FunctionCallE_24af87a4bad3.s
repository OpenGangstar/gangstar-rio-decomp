/* _Z24NativeGetWeaponShopStockRKN7gameswf12FunctionCallE
 * NativeGetWeaponShopStock(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32217
 * Address: 0x005ab284  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32217
 * Status: analysis listing
 */

005ab284 <_Z24NativeGetWeaponShopStockRKN7gameswf12FunctionCallE>:
  5ab284:	e92d4070 	push	{r4, r5, r6, lr}
  5ab288:	e24dd010 	sub	sp, sp, #16	; 0x10
  5ab28c:	e1a04000 	mov	r4, r0
  5ab290:	ebf79711 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5ab294:	eb001ea9 	bl	5b2d40 <_ZN12StateMachine9getStateTI16GSWeaponShopMenuEEPT_v>
  5ab298:	e5d0300c 	ldrb	r3, [r0, #12]
  5ab29c:	e1a06000 	mov	r6, r0
  5ab2a0:	e3530000 	cmp	r3, #0	; 0x0
  5ab2a4:	1a000001 	bne	5ab2b0 <_Z24NativeGetWeaponShopStockRKN7gameswf12FunctionCallE+0x2c>
  5ab2a8:	e28dd010 	add	sp, sp, #16	; 0x10
  5ab2ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ab2b0:	e28d5004 	add	r5, sp, #4	; 0x4
  5ab2b4:	ebf876f2 	bl	3c8e84 <_ZN16GSWeaponShopMenu9enterShopEv>
  5ab2b8:	e1a00005 	mov	r0, r5
  5ab2bc:	e1a01006 	mov	r1, r6
  5ab2c0:	ebf8718c 	bl	3c78f8 <_ZN16GSWeaponShopMenu14getWeaponStockEv>
  5ab2c4:	e5943014 	ldr	r3, [r4, #20]
  5ab2c8:	e594200c 	ldr	r2, [r4, #12]
  5ab2cc:	e0833083 	add	r3, r3, r3, lsl #1
  5ab2d0:	e5922000 	ldr	r2, [r2]
  5ab2d4:	e1a03103 	lsl	r3, r3, #2
  5ab2d8:	e0821003 	add	r1, r2, r3
  5ab2dc:	e19230d3 	ldrsb	r3, [r2, r3]
  5ab2e0:	e3530005 	cmp	r3, #5	; 0x5
  5ab2e4:	13a00000 	movne	r0, #0	; 0x0
  5ab2e8:	05910004 	ldreq	r0, [r1, #4]
  5ab2ec:	e1a01005 	mov	r1, r5
  5ab2f0:	ebffc8cb 	bl	59d624 <_Z9FillArrayPN7gameswf7ASArrayERSt6vectorIP10WeaponItem13GameAllocatorIS4_EE>
  5ab2f4:	e59d0004 	ldr	r0, [sp, #4]
  5ab2f8:	e3500000 	cmp	r0, #0	; 0x0
  5ab2fc:	0affffe9 	beq	5ab2a8 <_Z24NativeGetWeaponShopStockRKN7gameswf12FunctionCallE+0x24>
  5ab300:	e3a01000 	mov	r1, #0	; 0x0
  5ab304:	ebf7841d 	bl	38c380 <_Z10CustomFreePvi>
  5ab308:	eaffffe6 	b	5ab2a8 <_Z24NativeGetWeaponShopStockRKN7gameswf12FunctionCallE+0x24>
