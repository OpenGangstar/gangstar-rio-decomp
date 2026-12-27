/* _ZN15FactionsManager11getInstanceEv
 * FactionsManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29831
 * Address: 0x003904d4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29831
 * Status: analysis listing
 */

003904d4 <_ZN15FactionsManager11getInstanceEv>:
  3904d4:	e59f3044 	ldr	r3, [pc, #68]	; 390520 <_ZN15FactionsManager11getInstanceEv+0x4c>
  3904d8:	e92d4070 	push	{r4, r5, r6, lr}
  3904dc:	e79f4003 	ldr	r4, [pc, r3]
  3904e0:	e5940000 	ldr	r0, [r4]
  3904e4:	e3500000 	cmp	r0, #0	; 0x0
  3904e8:	18bd8070 	popne	{r4, r5, r6, pc}
  3904ec:	e59f1030 	ldr	r1, [pc, #48]	; 390524 <_ZN15FactionsManager11getInstanceEv+0x50>
  3904f0:	e3a00001 	mov	r0, #1	; 0x1
  3904f4:	e3a02036 	mov	r2, #54	; 0x36
  3904f8:	e1a03000 	mov	r3, r0
  3904fc:	e08f1001 	add	r1, pc, r1
  390500:	ebffef69 	bl	38c2ac <_Z11CustomAllocjPKcii>
  390504:	e1a05000 	mov	r5, r0
  390508:	eb03e606 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  39050c:	e1a00005 	mov	r0, r5
  390510:	e5845000 	str	r5, [r4]
  390514:	eb03e606 	bl	489d34 <_ZN15FactionsManager4initEv>
  390518:	e5940000 	ldr	r0, [r4]
  39051c:	e8bd8070 	pop	{r4, r5, r6, pc}
  390520:	00af7eac 	.word	0x00af7eac
  390524:	00999a0c 	.word	0x00999a0c
