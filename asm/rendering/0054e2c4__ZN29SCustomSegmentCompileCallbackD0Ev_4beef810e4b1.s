/* _ZN29SCustomSegmentCompileCallbackD0Ev
 * SCustomSegmentCompileCallback::~SCustomSegmentCompileCallback()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8523
 * Address: 0x0054e2c4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomSegmentCompileCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8523
 * Status: analysis listing
 */

0054e2c4 <_ZN29SCustomSegmentCompileCallbackD0Ev>:
  54e2c4:	e59f2048 	ldr	r2, [pc, #72]	; 54e314 <_ZN29SCustomSegmentCompileCallbackD0Ev+0x50>
  54e2c8:	e59f3048 	ldr	r3, [pc, #72]	; 54e318 <_ZN29SCustomSegmentCompileCallbackD0Ev+0x54>
  54e2cc:	e08f2002 	add	r2, pc, r2
  54e2d0:	e92d4010 	push	{r4, lr}
  54e2d4:	e7923003 	ldr	r3, [r2, r3]
  54e2d8:	e1a04000 	mov	r4, r0
  54e2dc:	e2800014 	add	r0, r0, #20	; 0x14
  54e2e0:	e2832050 	add	r2, r3, #80	; 0x50
  54e2e4:	e594101c 	ldr	r1, [r4, #28]
  54e2e8:	e584200c 	str	r2, [r4, #12]
  54e2ec:	e2832008 	add	r2, r3, #8	; 0x8
  54e2f0:	e5842000 	str	r2, [r4]
  54e2f4:	e2832028 	add	r2, r3, #40	; 0x28
  54e2f8:	e283303c 	add	r3, r3, #60	; 0x3c
  54e2fc:	e984000c 	stmib	r4, {r2, r3}
  54e300:	ebffeb09 	bl	548f2c <_ZNSt8_Rb_treeIjSt4pairIKjP11SSegmentExtESt10_Select1stIS4_ESt4lessIjESaIS4_EE8_M_eraseEPSt13_Rb_tree_nodeIS4_E>
  54e304:	e1a00004 	mov	r0, r4
  54e308:	ebf8f8d5 	bl	38c664 <_ZdlPv>
  54e30c:	e1a00004 	mov	r0, r4
  54e310:	e8bd8010 	pop	{r4, pc}
  54e314:	009371d8 	.word	0x009371d8
  54e318:	00004650 	.word	0x00004650
