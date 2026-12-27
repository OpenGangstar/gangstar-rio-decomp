/* _ZN11PreferencesC1Ev
 * Preferences::Preferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26288
 * Address: 0x00455a20  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26288
 * Status: analysis listing
 */

00455a20 <_ZN11PreferencesC1Ev>:
  455a20:	e92d4070 	push	{r4, r5, r6, lr}
  455a24:	e59f4020 	ldr	r4, [pc, #32]	; 455a4c <_ZN11PreferencesC1Ev+0x2c>
  455a28:	e1a05000 	mov	r5, r0
  455a2c:	ebfff0a9 	bl	451cd8 <_ZN11PersistenceC2Ev>
  455a30:	e59f3018 	ldr	r3, [pc, #24]	; 455a50 <_ZN11PreferencesC1Ev+0x30>
  455a34:	e08f4004 	add	r4, pc, r4
  455a38:	e1a00005 	mov	r0, r5
  455a3c:	e7943003 	ldr	r3, [r4, r3]
  455a40:	e2833008 	add	r3, r3, #8	; 0x8
  455a44:	e5853000 	str	r3, [r5]
  455a48:	e8bd8070 	pop	{r4, r5, r6, pc}
  455a4c:	00a2fa70 	.word	0x00a2fa70
  455a50:	00000970 	.word	0x00000970
