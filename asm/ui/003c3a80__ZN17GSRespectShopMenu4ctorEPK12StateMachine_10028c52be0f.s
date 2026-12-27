/* _ZN17GSRespectShopMenu4ctorEPK12StateMachine
 * GSRespectShopMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33849
 * Address: 0x003c3a80  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33849
 * Status: analysis listing
 */

003c3a80 <_ZN17GSRespectShopMenu4ctorEPK12StateMachine>:
  3c3a80:	e92d4070 	push	{r4, r5, r6, lr}
  3c3a84:	ebff33e0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3a88:	e590302c 	ldr	r3, [r0, #44]
  3c3a8c:	e1a04000 	mov	r4, r0
  3c3a90:	e3530000 	cmp	r3, #0	; 0x0
  3c3a94:	18bd8070 	popne	{r4, r5, r6, pc}
  3c3a98:	e59f1020 	ldr	r1, [pc, #32]	; 3c3ac0 <_ZN17GSRespectShopMenu4ctorEPK12StateMachine+0x40>
  3c3a9c:	e30024e8 	movw	r2, #1256	; 0x4e8
  3c3aa0:	e3a03001 	mov	r3, #1	; 0x1
  3c3aa4:	e3a0000c 	mov	r0, #12	; 0xc
  3c3aa8:	e08f1001 	add	r1, pc, r1
  3c3aac:	ebff21fe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c3ab0:	e1a05000 	mov	r5, r0
  3c3ab4:	eb080412 	bl	5c4b04 <_ZN17RespectShopLayoutC1Ev>
  3c3ab8:	e584502c 	str	r5, [r4, #44]
  3c3abc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c3ac0:	00969898 	.word	0x00969898
