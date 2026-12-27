/* _ZN16WeaponShopLayout6UpdateEi
 * WeaponShopLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28557
 * Address: 0x005c3e54  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28557
 * Status: analysis listing
 */

005c3e54 <_ZN16WeaponShopLayout6UpdateEi>:
  5c3e54:	e59f3048 	ldr	r3, [pc, #72]	; 5c3ea4 <_ZN16WeaponShopLayout6UpdateEi+0x50>
  5c3e58:	e92d4070 	push	{r4, r5, r6, lr}
  5c3e5c:	e79f3003 	ldr	r3, [pc, r3]
  5c3e60:	e1a04000 	mov	r4, r0
  5c3e64:	e1a05001 	mov	r5, r1
  5c3e68:	e5d33000 	ldrb	r3, [r3]
  5c3e6c:	e3530000 	cmp	r3, #0	; 0x0
  5c3e70:	1a000004 	bne	5c3e88 <_ZN16WeaponShopLayout6UpdateEi+0x34>
  5c3e74:	e590300c 	ldr	r3, [r0, #12]
  5c3e78:	e1a00003 	mov	r0, r3
  5c3e7c:	e5933000 	ldr	r3, [r3]
  5c3e80:	e1a0e00f 	mov	lr, pc
  5c3e84:	e593f0c0 	ldr	pc, [r3, #192]
  5c3e88:	ebf732df 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c3e8c:	eb0006bf 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c3e90:	e1a01005 	mov	r1, r5
  5c3e94:	e5840004 	str	r0, [r4, #4]
  5c3e98:	e1a00004 	mov	r0, r4
  5c3e9c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5c3ea0:	eaffde85 	b	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>
  5c3ea4:	008c5378 	.word	0x008c5378
