/* _ZN14InGameAppStore10ResetStoreEv
 * InGameAppStore::ResetStore()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16405
 * Address: 0x00545bfc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16405
 * Status: analysis listing
 */

00545bfc <_ZN14InGameAppStore10ResetStoreEv>:
  545bfc:	e92d4010 	push	{r4, lr}
  545c00:	e1a04000 	mov	r4, r0
  545c04:	e5900010 	ldr	r0, [r0, #16]
  545c08:	eb14702c 	bl	a61cc0 <_ZNK3iap10InAppStore8GetStateEv>
  545c0c:	e3500000 	cmp	r0, #0	; 0x0
  545c10:	ba000002 	blt	545c20 <_ZN14InGameAppStore10ResetStoreEv+0x24>
  545c14:	e3e03000 	mvn	r3, #0	; 0x0
  545c18:	e584300c 	str	r3, [r4, #12]
  545c1c:	e8bd8010 	pop	{r4, pc}
  545c20:	e5940010 	ldr	r0, [r4, #16]
  545c24:	eb147027 	bl	a61cc8 <_ZNK3iap10InAppStore8GetErrorEv>
  545c28:	e3500001 	cmp	r0, #1	; 0x1
  545c2c:	1a000002 	bne	545c3c <_ZN14InGameAppStore10ResetStoreEv+0x40>
  545c30:	e3e03001 	mvn	r3, #1	; 0x1
  545c34:	e584300c 	str	r3, [r4, #12]
  545c38:	e8bd8010 	pop	{r4, pc}
  545c3c:	e5940010 	ldr	r0, [r4, #16]
  545c40:	eb147020 	bl	a61cc8 <_ZNK3iap10InAppStore8GetErrorEv>
  545c44:	e3500008 	cmp	r0, #8	; 0x8
  545c48:	1afffff1 	bne	545c14 <_ZN14InGameAppStore10ResetStoreEv+0x18>
  545c4c:	eafffff7 	b	545c30 <_ZN14InGameAppStore10ResetStoreEv+0x34>
