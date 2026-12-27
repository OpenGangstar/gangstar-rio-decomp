/* _ZN13LightsManagerC2Ev
 * LightsManager::LightsManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1285
 * Address: 0x00510d74  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 1285
 * Status: analysis listing
 */

00510d74 <_ZN13LightsManagerC2Ev>:
  510d74:	e92d4010 	push	{r4, lr}
  510d78:	eddf7a09 	flds	s15, [pc, #36]
  510d7c:	e3a03000 	mov	r3, #0	; 0x0
  510d80:	edc07a04 	fsts	s15, [r0, #16]
  510d84:	e1a04000 	mov	r4, r0
  510d88:	e5c0300c 	strb	r3, [r0, #12]
  510d8c:	e5803000 	str	r3, [r0]
  510d90:	e5803004 	str	r3, [r0, #4]
  510d94:	e5803008 	str	r3, [r0, #8]
  510d98:	eb000297 	bl	5117fc <_ZN13LightsManager11deserializeEv>
  510d9c:	e1a00004 	mov	r0, r4
  510da0:	e8bd8010 	pop	{r4, pc}
  510da4:	00000000 	.word	0x00000000
