/* _ZN6Script10playScriptEi
 * Script::playScript(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21274
 * Address: 0x00483600  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 21274
 * Status: analysis listing
 */

00483600 <_ZN6Script10playScriptEi>:
  483600:	e92d4070 	push	{r4, r5, r6, lr}
  483604:	e1a04000 	mov	r4, r0
  483608:	e1a05001 	mov	r5, r1
  48360c:	ebfc3583 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  483610:	e1a01005 	mov	r1, r5
  483614:	e5942010 	ldr	r2, [r4, #16]
  483618:	eb034c38 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  48361c:	e3a01002 	mov	r1, #2	; 0x2
  483620:	e3e02000 	mvn	r2, #0	; 0x0
  483624:	e5804020 	str	r4, [r0, #32]
  483628:	ebffffb0 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  48362c:	e1a00004 	mov	r0, r4
  483630:	e3a01003 	mov	r1, #3	; 0x3
  483634:	e3e02000 	mvn	r2, #0	; 0x0
  483638:	e8bd4070 	pop	{r4, r5, r6, lr}
  48363c:	eaffffab 	b	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
