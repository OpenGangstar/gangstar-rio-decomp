/* _ZN14InGameAppStore32ReturnAppStoreLanguageIfPossibleEv
 * InGameAppStore::ReturnAppStoreLanguageIfPossible()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1264
 * Address: 0x00545e9c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1264
 * Status: analysis listing
 */

00545e9c <_ZN14InGameAppStore32ReturnAppStoreLanguageIfPossibleEv>:
  545e9c:	e59f2018 	ldr	r2, [pc, #24]	; 545ebc <_ZN14InGameAppStore32ReturnAppStoreLanguageIfPossibleEv+0x20>
  545ea0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  545ea4:	e3403001 	movt	r3, #1	; 0x1
  545ea8:	e79f2002 	ldr	r2, [pc, r2]
  545eac:	e5922000 	ldr	r2, [r2]
  545eb0:	e7923003 	ldr	r3, [r2, r3]
  545eb4:	e593001c 	ldr	r0, [r3, #28]
  545eb8:	e12fff1e 	bx	lr
  545ebc:	00943ddc 	.word	0x00943ddc
