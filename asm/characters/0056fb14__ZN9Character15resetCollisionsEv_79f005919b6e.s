/* _ZN9Character15resetCollisionsEv
 * Character::resetCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1072
 * Address: 0x0056fb14  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1072
 * Status: analysis listing
 */

0056fb14 <_ZN9Character15resetCollisionsEv>:
  56fb14:	e92d4070 	push	{r4, r5, r6, lr}
  56fb18:	e1a05000 	mov	r5, r0
  56fb1c:	e5900880 	ldr	r0, [r0, #2176]
  56fb20:	e3500000 	cmp	r0, #0	; 0x0
  56fb24:	08bd8070 	popeq	{r4, r5, r6, pc}
  56fb28:	e3a01001 	mov	r1, #1	; 0x1
  56fb2c:	eb0fea48 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  56fb30:	e5953880 	ldr	r3, [r5, #2176]
  56fb34:	e5934078 	ldr	r4, [r3, #120]
  56fb38:	e3540000 	cmp	r4, #0	; 0x0
  56fb3c:	08bd8070 	popeq	{r4, r5, r6, pc}
  56fb40:	e2855e85 	add	r5, r5, #2128	; 0x850
  56fb44:	e2855004 	add	r5, r5, #4	; 0x4
  56fb48:	e1a00004 	mov	r0, r4
  56fb4c:	e1a01005 	mov	r1, r5
  56fb50:	eb0fef66 	bl	96b8f0 <_ZN9b2Fixture13SetFilterDataERK8b2Filter>
  56fb54:	e594401c 	ldr	r4, [r4, #28]
  56fb58:	e3540000 	cmp	r4, #0	; 0x0
  56fb5c:	1afffff9 	bne	56fb48 <_ZN9Character15resetCollisionsEv+0x34>
  56fb60:	e8bd8070 	pop	{r4, r5, r6, pc}
