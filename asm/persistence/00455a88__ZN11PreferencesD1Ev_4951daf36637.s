/* _ZN11PreferencesD1Ev
 * Preferences::~Preferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13380
 * Address: 0x00455a88  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13380
 * Status: analysis listing
 */

00455a88 <_ZN11PreferencesD1Ev>:
  455a88:	e59f3024 	ldr	r3, [pc, #36]	; 455ab4 <_ZN11PreferencesD1Ev+0x2c>
  455a8c:	e59f2024 	ldr	r2, [pc, #36]	; 455ab8 <_ZN11PreferencesD1Ev+0x30>
  455a90:	e08f3003 	add	r3, pc, r3
  455a94:	e92d4010 	push	{r4, lr}
  455a98:	e7932002 	ldr	r2, [r3, r2]
  455a9c:	e1a04000 	mov	r4, r0
  455aa0:	e2822008 	add	r2, r2, #8	; 0x8
  455aa4:	e5802000 	str	r2, [r0]
  455aa8:	ebfff0a0 	bl	451d30 <_ZN11PersistenceD2Ev>
  455aac:	e1a00004 	mov	r0, r4
  455ab0:	e8bd8010 	pop	{r4, pc}
  455ab4:	00a2fa14 	.word	0x00a2fa14
  455ab8:	00000970 	.word	0x00000970
