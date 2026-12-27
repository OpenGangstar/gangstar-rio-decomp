/* _ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleEnterShopButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28428
 * Address: 0x00441f30  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28428
 * Status: analysis listing
 */

00441f30 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton>:
  441f30:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  441f34:	e5913008 	ldr	r3, [r1, #8]
  441f38:	e1a04000 	mov	r4, r0
  441f3c:	e3530002 	cmp	r3, #2	; 0x2
  441f40:	0a000021 	beq	441fcc <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x9c>
  441f44:	e3530003 	cmp	r3, #3	; 0x3
  441f48:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  441f4c:	e3530001 	cmp	r3, #1	; 0x1
  441f50:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  441f54:	e59f30a0 	ldr	r3, [pc, #160]	; 441ffc <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0xcc>
  441f58:	e79f3003 	ldr	r3, [pc, r3]
  441f5c:	e5933000 	ldr	r3, [r3]
  441f60:	e5932884 	ldr	r2, [r3, #2180]
  441f64:	e3520000 	cmp	r2, #0	; 0x0
  441f68:	0a000007 	beq	441f8c <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x5c>
  441f6c:	e30028b8 	movw	r2, #2232	; 0x8b8
  441f70:	e3a06c01 	mov	r6, #256	; 0x100
  441f74:	e3a07000 	mov	r7, #0	; 0x0
  441f78:	e18380d2 	ldrd	r8, [r3, r2]
  441f7c:	e0080006 	and	r0, r8, r6
  441f80:	e0091007 	and	r1, r9, r7
  441f84:	e3500c01 	cmp	r0, #256	; 0x100
  441f88:	0a000018 	beq	441ff0 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0xc0>
  441f8c:	e5d32623 	ldrb	r2, [r3, #1571]
  441f90:	e3520000 	cmp	r2, #0	; 0x0
  441f94:	1a000009 	bne	441fc0 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x90>
  441f98:	e5d32624 	ldrb	r2, [r3, #1572]
  441f9c:	e3520000 	cmp	r2, #0	; 0x0
  441fa0:	1a000006 	bne	441fc0 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x90>
  441fa4:	e5932778 	ldr	r2, [r3, #1912]
  441fa8:	e3520000 	cmp	r2, #0	; 0x0
  441fac:	1a000003 	bne	441fc0 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x90>
  441fb0:	e1a00003 	mov	r0, r3
  441fb4:	e5933000 	ldr	r3, [r3]
  441fb8:	e1a0e00f 	mov	lr, pc
  441fbc:	e593f0c4 	ldr	pc, [r3, #196]
  441fc0:	e5940004 	ldr	r0, [r4, #4]
  441fc4:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  441fc8:	ea04f8aa 	b	580278 <_ZN9Character13stopSprintingEv>
  441fcc:	e59f302c 	ldr	r3, [pc, #44]	; 442000 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0xd0>
  441fd0:	e79f3003 	ldr	r3, [pc, r3]
  441fd4:	e5933000 	ldr	r3, [r3]
  441fd8:	e5930b90 	ldr	r0, [r3, #2960]
  441fdc:	e3500000 	cmp	r0, #0	; 0x0
  441fe0:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  441fe4:	e3a01001 	mov	r1, #1	; 0x1
  441fe8:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  441fec:	ea07b73c 	b	62fce4 <_ZN4Shop7triggerEb>
  441ff0:	e3510000 	cmp	r1, #0	; 0x0
  441ff4:	1affffe4 	bne	441f8c <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x5c>
  441ff8:	eafffff0 	b	441fc0 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x90>
  441ffc:	00a46c94 	.word	0x00a46c94
  442000:	00a46c1c 	.word	0x00a46c1c
