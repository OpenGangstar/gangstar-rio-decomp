/* _ZN12AIControllerD1Ev
 * AIController::~AIController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22564
 * Address: 0x0044e1f0  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22564
 * Status: analysis listing
 */

0044e1f0 <_ZN12AIControllerD1Ev>:
  44e1f0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44e1f4:	e29060c4 	adds	r6, r0, #196	; 0xc4
  44e1f8:	e1a07000 	mov	r7, r0
  44e1fc:	12805f5f 	addne	r5, r0, #380	; 0x17c
  44e200:	0a000009 	beq	44e22c <_ZN12AIControllerD1Ev+0x3c>
  44e204:	e255505c 	subs	r5, r5, #92	; 0x5c
  44e208:	0a000005 	beq	44e224 <_ZN12AIControllerD1Ev+0x34>
  44e20c:	e2854058 	add	r4, r5, #88	; 0x58
  44e210:	e2444008 	sub	r4, r4, #8	; 0x8
  44e214:	e1a00004 	mov	r0, r4
  44e218:	eb00090b 	bl	45064c <_ZN13BehaviorStateD1Ev>
  44e21c:	e1540005 	cmp	r4, r5
  44e220:	1afffffa 	bne	44e210 <_ZN12AIControllerD1Ev+0x20>
  44e224:	e1550006 	cmp	r5, r6
  44e228:	1afffff5 	bne	44e204 <_ZN12AIControllerD1Ev+0x14>
  44e22c:	e2976008 	adds	r6, r7, #8	; 0x8
  44e230:	128750c0 	addne	r5, r7, #192	; 0xc0
  44e234:	0a000009 	beq	44e260 <_ZN12AIControllerD1Ev+0x70>
  44e238:	e255505c 	subs	r5, r5, #92	; 0x5c
  44e23c:	0a000005 	beq	44e258 <_ZN12AIControllerD1Ev+0x68>
  44e240:	e2854058 	add	r4, r5, #88	; 0x58
  44e244:	e2444008 	sub	r4, r4, #8	; 0x8
  44e248:	e1a00004 	mov	r0, r4
  44e24c:	eb0008fe 	bl	45064c <_ZN13BehaviorStateD1Ev>
  44e250:	e1540005 	cmp	r4, r5
  44e254:	1afffffa 	bne	44e244 <_ZN12AIControllerD1Ev+0x54>
  44e258:	e1550006 	cmp	r5, r6
  44e25c:	1afffff5 	bne	44e238 <_ZN12AIControllerD1Ev+0x48>
  44e260:	e1a00007 	mov	r0, r7
  44e264:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
