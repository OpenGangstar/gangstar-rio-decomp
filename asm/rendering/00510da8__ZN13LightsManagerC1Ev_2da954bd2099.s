/* _ZN13LightsManagerC1Ev
 * LightsManager::LightsManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3660
 * Address: 0x00510da8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 3660
 * Status: analysis listing
 */

00510da8 <_ZN13LightsManagerC1Ev>:
  510da8:	e92d4010 	push	{r4, lr}
  510dac:	eddf7a09 	flds	s15, [pc, #36]
  510db0:	e3a03000 	mov	r3, #0	; 0x0
  510db4:	edc07a04 	fsts	s15, [r0, #16]
  510db8:	e1a04000 	mov	r4, r0
  510dbc:	e5c0300c 	strb	r3, [r0, #12]
  510dc0:	e5803000 	str	r3, [r0]
  510dc4:	e5803004 	str	r3, [r0, #4]
  510dc8:	e5803008 	str	r3, [r0, #8]
  510dcc:	eb00028a 	bl	5117fc <_ZN13LightsManager11deserializeEv>
  510dd0:	e1a00004 	mov	r0, r4
  510dd4:	e8bd8010 	pop	{r4, pc}
  510dd8:	00000000 	.word	0x00000000
