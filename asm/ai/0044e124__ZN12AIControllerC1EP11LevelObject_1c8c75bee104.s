/* _ZN12AIControllerC1EP11LevelObject
 * AIController::AIController(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24319
 * Address: 0x0044e124  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24319
 * Status: analysis listing
 */

0044e124 <_ZN12AIControllerC1EP11LevelObject>:
  44e124:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44e128:	e1a04000 	mov	r4, r0
  44e12c:	e2807008 	add	r7, r0, #8	; 0x8
  44e130:	e5801000 	str	r1, [r0]
  44e134:	e3a05000 	mov	r5, #0	; 0x0
  44e138:	e28060c4 	add	r6, r0, #196	; 0xc4
  44e13c:	e5845004 	str	r5, [r4, #4]
  44e140:	e1a00007 	mov	r0, r7
  44e144:	ebffffae 	bl	44e004 <_ZN12AIController8DecisionC1Ev>
  44e148:	e2840064 	add	r0, r4, #100	; 0x64
  44e14c:	ebffffac 	bl	44e004 <_ZN12AIController8DecisionC1Ev>
  44e150:	e58450c0 	str	r5, [r4, #192]
  44e154:	e1a00006 	mov	r0, r6
  44e158:	ebffffa9 	bl	44e004 <_ZN12AIController8DecisionC1Ev>
  44e15c:	e2840e12 	add	r0, r4, #288	; 0x120
  44e160:	ebffffa7 	bl	44e004 <_ZN12AIController8DecisionC1Ev>
  44e164:	e584517c 	str	r5, [r4, #380]
  44e168:	e5847184 	str	r7, [r4, #388]
  44e16c:	e1a00004 	mov	r0, r4
  44e170:	e5846180 	str	r6, [r4, #384]
  44e174:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
