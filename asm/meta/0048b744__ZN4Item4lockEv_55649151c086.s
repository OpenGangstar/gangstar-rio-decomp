/* _ZN4Item4lockEv
 * Item::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24139
 * Address: 0x0048b744  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24139
 * Status: analysis listing
 */

0048b744 <_ZN4Item4lockEv>:
  48b744:	e92d4010 	push	{r4, lr}
  48b748:	e5903008 	ldr	r3, [r0, #8]
  48b74c:	e1a04000 	mov	r4, r0
  48b750:	e3130c02 	tst	r3, #512	; 0x200
  48b754:	1a000008 	bne	48b77c <_ZN4Item4lockEv+0x38>
  48b758:	e3130002 	tst	r3, #2	; 0x2
  48b75c:	1a000002 	bne	48b76c <_ZN4Item4lockEv+0x28>
  48b760:	e3a03000 	mov	r3, #0	; 0x0
  48b764:	e5843094 	str	r3, [r4, #148]
  48b768:	e8bd8010 	pop	{r4, pc}
  48b76c:	ebffff09 	bl	48b398 <_ZN4Item4hideEv>
  48b770:	e3a03000 	mov	r3, #0	; 0x0
  48b774:	e5843094 	str	r3, [r4, #148]
  48b778:	e8bd8010 	pop	{r4, pc}
  48b77c:	e5903000 	ldr	r3, [r0]
  48b780:	e1a0e00f 	mov	lr, pc
  48b784:	e593f008 	ldr	pc, [r3, #8]
  48b788:	e1a01004 	mov	r1, r4
  48b78c:	e594000c 	ldr	r0, [r4, #12]
  48b790:	e3a02001 	mov	r2, #1	; 0x1
  48b794:	e8bd4010 	pop	{r4, lr}
  48b798:	ea054e25 	b	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
