/* _ZN12AIControllerC2EP11LevelObject
 * AIController::AIController(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7276
 * Address: 0x0044e0d0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7276
 * Status: analysis listing
 */

0044e0d0 <_ZN12AIControllerC2EP11LevelObject>:
  44e0d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44e0d4:	e1a04000 	mov	r4, r0
  44e0d8:	e2807008 	add	r7, r0, #8	; 0x8
  44e0dc:	e5801000 	str	r1, [r0]
  44e0e0:	e3a05000 	mov	r5, #0	; 0x0
  44e0e4:	e28060c4 	add	r6, r0, #196	; 0xc4
  44e0e8:	e5845004 	str	r5, [r4, #4]
  44e0ec:	e1a00007 	mov	r0, r7
  44e0f0:	ebffffc3 	bl	44e004 <_ZN12AIController8DecisionC1Ev>
  44e0f4:	e2840064 	add	r0, r4, #100	; 0x64
  44e0f8:	ebffffc1 	bl	44e004 <_ZN12AIController8DecisionC1Ev>
  44e0fc:	e58450c0 	str	r5, [r4, #192]
  44e100:	e1a00006 	mov	r0, r6
  44e104:	ebffffbe 	bl	44e004 <_ZN12AIController8DecisionC1Ev>
  44e108:	e2840e12 	add	r0, r4, #288	; 0x120
  44e10c:	ebffffbc 	bl	44e004 <_ZN12AIController8DecisionC1Ev>
  44e110:	e584517c 	str	r5, [r4, #380]
  44e114:	e5847184 	str	r7, [r4, #388]
  44e118:	e1a00004 	mov	r0, r4
  44e11c:	e5846180 	str	r6, [r4, #384]
  44e120:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
