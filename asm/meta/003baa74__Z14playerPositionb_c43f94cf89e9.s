/* _Z14playerPositionb
 * playerPosition(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26527
 * Address: 0x003baa74  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:playerPosition
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26527
 * Status: analysis listing
 */

003baa74 <_Z14playerPositionb>:
  3baa74:	e59f306c 	ldr	r3, [pc, #108]	; 3baae8 <_Z14playerPositionb+0x74>
  3baa78:	e3500000 	cmp	r0, #0	; 0x0
  3baa7c:	e92d4030 	push	{r4, r5, lr}
  3baa80:	e79f3003 	ldr	r3, [pc, r3]
  3baa84:	e24dd014 	sub	sp, sp, #20	; 0x14
  3baa88:	e5c30000 	strb	r0, [r3]
  3baa8c:	0a000001 	beq	3baa98 <_Z14playerPositionb+0x24>
  3baa90:	e28dd014 	add	sp, sp, #20	; 0x14
  3baa94:	e8bd8030 	pop	{r4, r5, pc}
  3baa98:	ebff57db 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3baa9c:	e5903004 	ldr	r3, [r0, #4]
  3baaa0:	e3530000 	cmp	r3, #0	; 0x0
  3baaa4:	0afffff9 	beq	3baa90 <_Z14playerPositionb+0x1c>
  3baaa8:	ebff57d7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3baaac:	e59f1038 	ldr	r1, [pc, #56]	; 3baaec <_Z14playerPositionb+0x78>
  3baab0:	e28d4004 	add	r4, sp, #4	; 0x4
  3baab4:	e28d200c 	add	r2, sp, #12	; 0xc
  3baab8:	e08f1001 	add	r1, pc, r1
  3baabc:	e5905004 	ldr	r5, [r0, #4]
  3baac0:	e1a00004 	mov	r0, r4
  3baac4:	eb00e95f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3baac8:	e1a01004 	mov	r1, r4
  3baacc:	e1a00005 	mov	r0, r5
  3baad0:	eb0810cc 	bl	5bee08 <_ZN16InGameTextLayout12setDebugTextESbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3baad4:	e59d0004 	ldr	r0, [sp, #4]
  3baad8:	e28d1008 	add	r1, sp, #8	; 0x8
  3baadc:	e240000c 	sub	r0, r0, #12	; 0xc
  3baae0:	eb01295e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3baae4:	eaffffe9 	b	3baa90 <_Z14playerPositionb+0x1c>
  3baae8:	00ace2c0 	.word	0x00ace2c0
  3baaec:	009b9a2c 	.word	0x009b9a2c
