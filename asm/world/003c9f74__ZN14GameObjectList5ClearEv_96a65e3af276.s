/* _ZN14GameObjectList5ClearEv
 * GameObjectList::Clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3661
 * Address: 0x003c9f74  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3661
 * Status: analysis listing
 */

003c9f74 <_ZN14GameObjectList5ClearEv>:
  3c9f74:	e92d4070 	push	{r4, r5, r6, lr}
  3c9f78:	e5903008 	ldr	r3, [r0, #8]
  3c9f7c:	e1a05000 	mov	r5, r0
  3c9f80:	e3530000 	cmp	r3, #0	; 0x0
  3c9f84:	0a000006 	beq	3c9fa4 <_ZN14GameObjectList5ClearEv+0x30>
  3c9f88:	e5934014 	ldr	r4, [r3, #20]
  3c9f8c:	e1a00003 	mov	r0, r3
  3c9f90:	e5933000 	ldr	r3, [r3]
  3c9f94:	e1a0e00f 	mov	lr, pc
  3c9f98:	e593f020 	ldr	pc, [r3, #32]
  3c9f9c:	e2543000 	subs	r3, r4, #0	; 0x0
  3c9fa0:	1afffff8 	bne	3c9f88 <_ZN14GameObjectList5ClearEv+0x14>
  3c9fa4:	e3a03000 	mov	r3, #0	; 0x0
  3c9fa8:	e585300c 	str	r3, [r5, #12]
  3c9fac:	e5853008 	str	r3, [r5, #8]
  3c9fb0:	e8bd8070 	pop	{r4, r5, r6, pc}
