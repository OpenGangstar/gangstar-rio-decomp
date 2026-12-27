/* _ZN4ShopD0Ev
 * Shop::~Shop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25946
 * Address: 0x00634e78  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25946
 * Status: analysis listing
 */

00634e78 <_ZN4ShopD0Ev>:
  634e78:	e59f2034 	ldr	r2, [pc, #52]	; 634eb4 <_ZN4ShopD0Ev+0x3c>
  634e7c:	e59f3034 	ldr	r3, [pc, #52]	; 634eb8 <_ZN4ShopD0Ev+0x40>
  634e80:	e08f2002 	add	r2, pc, r2
  634e84:	e92d4010 	push	{r4, lr}
  634e88:	e7923003 	ldr	r3, [r2, r3]
  634e8c:	e1a04000 	mov	r4, r0
  634e90:	e2832f45 	add	r2, r3, #276	; 0x114
  634e94:	e2833008 	add	r3, r3, #8	; 0x8
  634e98:	e5802004 	str	r2, [r0, #4]
  634e9c:	e5803000 	str	r3, [r0]
  634ea0:	ebf656af 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  634ea4:	e1a00004 	mov	r0, r4
  634ea8:	ebf55ded 	bl	38c664 <_ZdlPv>
  634eac:	e1a00004 	mov	r0, r4
  634eb0:	e8bd8010 	pop	{r4, pc}
  634eb4:	00850624 	.word	0x00850624
  634eb8:	00000824 	.word	0x00000824
