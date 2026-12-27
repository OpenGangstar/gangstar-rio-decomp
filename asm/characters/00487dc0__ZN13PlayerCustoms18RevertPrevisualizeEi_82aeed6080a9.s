/* _ZN13PlayerCustoms18RevertPrevisualizeEi
 * PlayerCustoms::RevertPrevisualize(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29777
 * Address: 0x00487dc0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29777
 * Status: analysis listing
 */

00487dc0 <_ZN13PlayerCustoms18RevertPrevisualizeEi>:
  487dc0:	e3510001 	cmp	r1, #1	; 0x1
  487dc4:	e92d4010 	push	{r4, lr}
  487dc8:	e1a04000 	mov	r4, r0
  487dcc:	0a00000f 	beq	487e10 <_ZN13PlayerCustoms18RevertPrevisualizeEi+0x50>
  487dd0:	e3510002 	cmp	r1, #2	; 0x2
  487dd4:	0a000007 	beq	487df8 <_ZN13PlayerCustoms18RevertPrevisualizeEi+0x38>
  487dd8:	e3510000 	cmp	r1, #0	; 0x0
  487ddc:	18bd8010 	popne	{r4, pc}
  487de0:	e5901020 	ldr	r1, [r0, #32]
  487de4:	ebffffa4 	bl	487c7c <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem>
  487de8:	e1a00004 	mov	r0, r4
  487dec:	e5941010 	ldr	r1, [r4, #16]
  487df0:	e8bd4010 	pop	{r4, lr}
  487df4:	eafffedc 	b	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  487df8:	e5901028 	ldr	r1, [r0, #40]
  487dfc:	ebffff9e 	bl	487c7c <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem>
  487e00:	e1a00004 	mov	r0, r4
  487e04:	e5941018 	ldr	r1, [r4, #24]
  487e08:	e8bd4010 	pop	{r4, lr}
  487e0c:	eafffed6 	b	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  487e10:	e5901024 	ldr	r1, [r0, #36]
  487e14:	ebffff98 	bl	487c7c <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem>
  487e18:	e1a00004 	mov	r0, r4
  487e1c:	e5941014 	ldr	r1, [r4, #20]
  487e20:	e8bd4010 	pop	{r4, lr}
  487e24:	eafffed0 	b	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
