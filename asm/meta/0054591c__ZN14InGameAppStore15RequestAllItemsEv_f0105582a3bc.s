/* _ZN14InGameAppStore15RequestAllItemsEv
 * InGameAppStore::RequestAllItems()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17959
 * Address: 0x0054591c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17959
 * Status: analysis listing
 */

0054591c <_ZN14InGameAppStore15RequestAllItemsEv>:
  54591c:	e92d4010 	push	{r4, lr}
  545920:	e590300c 	ldr	r3, [r0, #12]
  545924:	e1a04000 	mov	r4, r0
  545928:	e3530001 	cmp	r3, #1	; 0x1
  54592c:	13530003 	cmpne	r3, #3	; 0x3
  545930:	18bd8010 	popne	{r4, pc}
  545934:	e5900010 	ldr	r0, [r0, #16]
  545938:	eb1470e4 	bl	a61cd0 <_ZN3iap10InAppStore17RefreshStoreItemsEv>
  54593c:	e3500000 	cmp	r0, #0	; 0x0
  545940:	13a03002 	movne	r3, #2	; 0x2
  545944:	1584300c 	strne	r3, [r4, #12]
  545948:	e8bd8010 	pop	{r4, pc}
