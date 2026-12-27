/* _ZN13StringManager5isURLEPKc
 * StringManager::isURL(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9582
 * Address: 0x00524930  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9582
 * Status: analysis listing
 */

00524930 <_ZN13StringManager5isURLEPKc>:
  524930:	e59f1014 	ldr	r1, [pc, #20]	; 52494c <_ZN13StringManager5isURLEPKc+0x1c>
  524934:	e92d4010 	push	{r4, lr}
  524938:	e08f1001 	add	r1, pc, r1
  52493c:	ebf9326e 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  524940:	e2500000 	subs	r0, r0, #0	; 0x0
  524944:	13a00001 	movne	r0, #1	; 0x1
  524948:	e8bd8010 	pop	{r4, pc}
  52494c:	00820c9c 	.word	0x00820c9c
