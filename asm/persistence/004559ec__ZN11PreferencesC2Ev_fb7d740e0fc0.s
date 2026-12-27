/* _ZN11PreferencesC2Ev
 * Preferences::Preferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6754
 * Address: 0x004559ec  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6754
 * Status: analysis listing
 */

004559ec <_ZN11PreferencesC2Ev>:
  4559ec:	e92d4070 	push	{r4, r5, r6, lr}
  4559f0:	e59f4020 	ldr	r4, [pc, #32]	; 455a18 <_ZN11PreferencesC2Ev+0x2c>
  4559f4:	e1a05000 	mov	r5, r0
  4559f8:	ebfff0b6 	bl	451cd8 <_ZN11PersistenceC2Ev>
  4559fc:	e59f3018 	ldr	r3, [pc, #24]	; 455a1c <_ZN11PreferencesC2Ev+0x30>
  455a00:	e08f4004 	add	r4, pc, r4
  455a04:	e1a00005 	mov	r0, r5
  455a08:	e7943003 	ldr	r3, [r4, r3]
  455a0c:	e2833008 	add	r3, r3, #8	; 0x8
  455a10:	e5853000 	str	r3, [r5]
  455a14:	e8bd8070 	pop	{r4, r5, r6, pc}
  455a18:	00a2faa4 	.word	0x00a2faa4
  455a1c:	00000970 	.word	0x00000970
