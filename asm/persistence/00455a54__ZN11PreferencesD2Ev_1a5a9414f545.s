/* _ZN11PreferencesD2Ev
 * Preferences::~Preferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7274
 * Address: 0x00455a54  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7274
 * Status: analysis listing
 */

00455a54 <_ZN11PreferencesD2Ev>:
  455a54:	e59f3024 	ldr	r3, [pc, #36]	; 455a80 <_ZN11PreferencesD2Ev+0x2c>
  455a58:	e59f2024 	ldr	r2, [pc, #36]	; 455a84 <_ZN11PreferencesD2Ev+0x30>
  455a5c:	e08f3003 	add	r3, pc, r3
  455a60:	e92d4010 	push	{r4, lr}
  455a64:	e7932002 	ldr	r2, [r3, r2]
  455a68:	e1a04000 	mov	r4, r0
  455a6c:	e2822008 	add	r2, r2, #8	; 0x8
  455a70:	e5802000 	str	r2, [r0]
  455a74:	ebfff0ad 	bl	451d30 <_ZN11PersistenceD2Ev>
  455a78:	e1a00004 	mov	r0, r4
  455a7c:	e8bd8010 	pop	{r4, pc}
  455a80:	00a2fa48 	.word	0x00a2fa48
  455a84:	00000970 	.word	0x00000970
