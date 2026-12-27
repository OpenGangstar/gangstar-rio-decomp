/* _ZN11ShopManagerD2Ev
 * ShopManager::~ShopManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34250
 * Address: 0x003ea3b4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34250
 * Status: analysis listing
 */

003ea3b4 <_ZN11ShopManagerD2Ev>:
  3ea3b4:	e92d4010 	push	{r4, lr}
  3ea3b8:	e1a04000 	mov	r4, r0
  3ea3bc:	e5900000 	ldr	r0, [r0]
  3ea3c0:	e3500000 	cmp	r0, #0	; 0x0
  3ea3c4:	0a000001 	beq	3ea3d0 <_ZN11ShopManagerD2Ev+0x1c>
  3ea3c8:	e3a01000 	mov	r1, #0	; 0x0
  3ea3cc:	ebfe87eb 	bl	38c380 <_Z10CustomFreePvi>
  3ea3d0:	e1a00004 	mov	r0, r4
  3ea3d4:	e8bd8010 	pop	{r4, pc}
