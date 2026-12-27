/* _ZN4ShopD1Ev
 * Shop::~Shop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29808
 * Address: 0x00634e3c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29808
 * Status: analysis listing
 */

00634e3c <_ZN4ShopD1Ev>:
  634e3c:	e59f202c 	ldr	r2, [pc, #44]	; 634e70 <_ZN4ShopD1Ev+0x34>
  634e40:	e59f302c 	ldr	r3, [pc, #44]	; 634e74 <_ZN4ShopD1Ev+0x38>
  634e44:	e08f2002 	add	r2, pc, r2
  634e48:	e92d4010 	push	{r4, lr}
  634e4c:	e7923003 	ldr	r3, [r2, r3]
  634e50:	e1a04000 	mov	r4, r0
  634e54:	e2832f45 	add	r2, r3, #276	; 0x114
  634e58:	e2833008 	add	r3, r3, #8	; 0x8
  634e5c:	e5802004 	str	r2, [r0, #4]
  634e60:	e5803000 	str	r3, [r0]
  634e64:	ebf656be 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  634e68:	e1a00004 	mov	r0, r4
  634e6c:	e8bd8010 	pop	{r4, pc}
  634e70:	00850660 	.word	0x00850660
  634e74:	00000824 	.word	0x00000824
