/* _ZN6Script5resetENS_6eStateE
 * Script::reset(Script::eState)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2302
 * Address: 0x004830b0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 2302
 * Status: analysis listing
 */

004830b0 <_ZN6Script5resetENS_6eStateE>:
  4830b0:	e3e03000 	mvn	r3, #0	; 0x0
  4830b4:	e92d4010 	push	{r4, lr}
  4830b8:	e1a02003 	mov	r2, r3
  4830bc:	e5803008 	str	r3, [r0, #8]
  4830c0:	e1a04000 	mov	r4, r0
  4830c4:	eb000109 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  4830c8:	e59f300c 	ldr	r3, [pc, #12]	; 4830dc <_ZN6Script5resetENS_6eStateE+0x2c>
  4830cc:	e1a01004 	mov	r1, r4
  4830d0:	e79f0003 	ldr	r0, [pc, r3]
  4830d4:	e8bd4010 	pop	{r4, lr}
  4830d8:	ea056ec8 	b	5dec00 <_ZN17GameObjectManager19ReleaseOwnedObjectsEP16LevelObjectOwner>
  4830dc:	00a059d4 	.word	0x00a059d4
