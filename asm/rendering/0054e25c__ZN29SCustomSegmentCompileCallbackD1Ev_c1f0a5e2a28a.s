/* _ZN29SCustomSegmentCompileCallbackD1Ev
 * SCustomSegmentCompileCallback::~SCustomSegmentCompileCallback()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33316
 * Address: 0x0054e25c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomSegmentCompileCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33316
 * Status: analysis listing
 */

0054e25c <_ZN29SCustomSegmentCompileCallbackD1Ev>:
  54e25c:	e59f2040 	ldr	r2, [pc, #64]	; 54e2a4 <_ZN29SCustomSegmentCompileCallbackD1Ev+0x48>
  54e260:	e59f3040 	ldr	r3, [pc, #64]	; 54e2a8 <_ZN29SCustomSegmentCompileCallbackD1Ev+0x4c>
  54e264:	e08f2002 	add	r2, pc, r2
  54e268:	e92d4010 	push	{r4, lr}
  54e26c:	e7923003 	ldr	r3, [r2, r3]
  54e270:	e1a04000 	mov	r4, r0
  54e274:	e2800014 	add	r0, r0, #20	; 0x14
  54e278:	e2832050 	add	r2, r3, #80	; 0x50
  54e27c:	e594101c 	ldr	r1, [r4, #28]
  54e280:	e584200c 	str	r2, [r4, #12]
  54e284:	e2832008 	add	r2, r3, #8	; 0x8
  54e288:	e5842000 	str	r2, [r4]
  54e28c:	e2832028 	add	r2, r3, #40	; 0x28
  54e290:	e283303c 	add	r3, r3, #60	; 0x3c
  54e294:	e984000c 	stmib	r4, {r2, r3}
  54e298:	ebffeb23 	bl	548f2c <_ZNSt8_Rb_treeIjSt4pairIKjP11SSegmentExtESt10_Select1stIS4_ESt4lessIjESaIS4_EE8_M_eraseEPSt13_Rb_tree_nodeIS4_E>
  54e29c:	e1a00004 	mov	r0, r4
  54e2a0:	e8bd8010 	pop	{r4, pc}
  54e2a4:	00937240 	.word	0x00937240
  54e2a8:	00004650 	.word	0x00004650
