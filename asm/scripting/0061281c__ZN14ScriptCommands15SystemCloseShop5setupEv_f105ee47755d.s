/* _ZN14ScriptCommands15SystemCloseShop5setupEv
 * ScriptCommands::SystemCloseShop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27050
 * Address: 0x0061281c  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27050
 * Status: analysis listing
 */

0061281c <_ZN14ScriptCommands15SystemCloseShop5setupEv>:
  61281c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  612820:	ebf5f879 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  612824:	e3a01000 	mov	r1, #0	; 0x0
  612828:	ebfecc4d 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  61282c:	e59f3080 	ldr	r3, [pc, #128]	; 6128b4 <_ZN14ScriptCommands15SystemCloseShop5setupEv+0x98>
  612830:	e79f3003 	ldr	r3, [pc, r3]
  612834:	e5933000 	ldr	r3, [r3]
  612838:	e5932884 	ldr	r2, [r3, #2180]
  61283c:	e3520000 	cmp	r2, #0	; 0x0
  612840:	0a000007 	beq	612864 <_ZN14ScriptCommands15SystemCloseShop5setupEv+0x48>
  612844:	e30028b8 	movw	r2, #2232	; 0x8b8
  612848:	e3a04c01 	mov	r4, #256	; 0x100
  61284c:	e3a05000 	mov	r5, #0	; 0x0
  612850:	e18360d2 	ldrd	r6, [r3, r2]
  612854:	e0060004 	and	r0, r6, r4
  612858:	e0071005 	and	r1, r7, r5
  61285c:	e3500c01 	cmp	r0, #256	; 0x100
  612860:	0a00000d 	beq	61289c <_ZN14ScriptCommands15SystemCloseShop5setupEv+0x80>
  612864:	e5d32623 	ldrb	r2, [r3, #1571]
  612868:	e3520000 	cmp	r2, #0	; 0x0
  61286c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  612870:	e5d32624 	ldrb	r2, [r3, #1572]
  612874:	e3520000 	cmp	r2, #0	; 0x0
  612878:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  61287c:	e5932778 	ldr	r2, [r3, #1912]
  612880:	e3520000 	cmp	r2, #0	; 0x0
  612884:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  612888:	e1a00003 	mov	r0, r3
  61288c:	e5933000 	ldr	r3, [r3]
  612890:	e1a0e00f 	mov	lr, pc
  612894:	e593f0c4 	ldr	pc, [r3, #196]
  612898:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  61289c:	e3510000 	cmp	r1, #0	; 0x0
  6128a0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  6128a4:	e5d32623 	ldrb	r2, [r3, #1571]
  6128a8:	e3520000 	cmp	r2, #0	; 0x0
  6128ac:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  6128b0:	eaffffee 	b	612870 <_ZN14ScriptCommands15SystemCloseShop5setupEv+0x54>
  6128b4:	008763bc 	.word	0x008763bc
