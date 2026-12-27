/* _ZN12AIControllerD2Ev
 * AIController::~AIController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11402
 * Address: 0x0044e178  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11402
 * Status: analysis listing
 */

0044e178 <_ZN12AIControllerD2Ev>:
  44e178:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44e17c:	e29060c4 	adds	r6, r0, #196	; 0xc4
  44e180:	e1a07000 	mov	r7, r0
  44e184:	12805f5f 	addne	r5, r0, #380	; 0x17c
  44e188:	0a000009 	beq	44e1b4 <_ZN12AIControllerD2Ev+0x3c>
  44e18c:	e255505c 	subs	r5, r5, #92	; 0x5c
  44e190:	0a000005 	beq	44e1ac <_ZN12AIControllerD2Ev+0x34>
  44e194:	e2854058 	add	r4, r5, #88	; 0x58
  44e198:	e2444008 	sub	r4, r4, #8	; 0x8
  44e19c:	e1a00004 	mov	r0, r4
  44e1a0:	eb000929 	bl	45064c <_ZN13BehaviorStateD1Ev>
  44e1a4:	e1540005 	cmp	r4, r5
  44e1a8:	1afffffa 	bne	44e198 <_ZN12AIControllerD2Ev+0x20>
  44e1ac:	e1550006 	cmp	r5, r6
  44e1b0:	1afffff5 	bne	44e18c <_ZN12AIControllerD2Ev+0x14>
  44e1b4:	e2976008 	adds	r6, r7, #8	; 0x8
  44e1b8:	128750c0 	addne	r5, r7, #192	; 0xc0
  44e1bc:	0a000009 	beq	44e1e8 <_ZN12AIControllerD2Ev+0x70>
  44e1c0:	e255505c 	subs	r5, r5, #92	; 0x5c
  44e1c4:	0a000005 	beq	44e1e0 <_ZN12AIControllerD2Ev+0x68>
  44e1c8:	e2854058 	add	r4, r5, #88	; 0x58
  44e1cc:	e2444008 	sub	r4, r4, #8	; 0x8
  44e1d0:	e1a00004 	mov	r0, r4
  44e1d4:	eb00091c 	bl	45064c <_ZN13BehaviorStateD1Ev>
  44e1d8:	e1540005 	cmp	r4, r5
  44e1dc:	1afffffa 	bne	44e1cc <_ZN12AIControllerD2Ev+0x54>
  44e1e0:	e1550006 	cmp	r5, r6
  44e1e4:	1afffff5 	bne	44e1c0 <_ZN12AIControllerD2Ev+0x48>
  44e1e8:	e1a00007 	mov	r0, r7
  44e1ec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
