/* _ZN9MenuFlash4LoadEPKcS1_
 * MenuFlash::Load(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25699
 * Address: 0x005b9770  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25699
 * Status: analysis listing
 */

005b9770 <_ZN9MenuFlash4LoadEPKcS1_>:
  5b9770:	e92d4070 	push	{r4, r5, r6, lr}
  5b9774:	e1a04000 	mov	r4, r0
  5b9778:	e1a05002 	mov	r5, r2
  5b977c:	e1a06001 	mov	r6, r1
  5b9780:	eb000008 	bl	5b97a8 <_ZN9MenuFlash6UnloadEv>
  5b9784:	e1a00004 	mov	r0, r4
  5b9788:	e5846114 	str	r6, [r4, #276]
  5b978c:	e1a01005 	mov	r1, r5
  5b9790:	e5943000 	ldr	r3, [r4]
  5b9794:	e3a02000 	mov	r2, #0	; 0x0
  5b9798:	e1a0e00f 	mov	lr, pc
  5b979c:	e593f008 	ldr	pc, [r3, #8]
  5b97a0:	e3a00001 	mov	r0, #1	; 0x1
  5b97a4:	e8bd8070 	pop	{r4, r5, r6, pc}
