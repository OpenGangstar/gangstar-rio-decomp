/* _ZN11ShopManagerD1Ev
 * ShopManager::~ShopManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 426
 * Address: 0x003ea3d8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 426
 * Status: analysis listing
 */

003ea3d8 <_ZN11ShopManagerD1Ev>:
  3ea3d8:	e92d4010 	push	{r4, lr}
  3ea3dc:	e1a04000 	mov	r4, r0
  3ea3e0:	e5900000 	ldr	r0, [r0]
  3ea3e4:	e3500000 	cmp	r0, #0	; 0x0
  3ea3e8:	0a000001 	beq	3ea3f4 <_ZN11ShopManagerD1Ev+0x1c>
  3ea3ec:	e3a01000 	mov	r1, #0	; 0x0
  3ea3f0:	ebfe87e2 	bl	38c380 <_Z10CustomFreePvi>
  3ea3f4:	e1a00004 	mov	r0, r4
  3ea3f8:	e8bd8010 	pop	{r4, pc}
