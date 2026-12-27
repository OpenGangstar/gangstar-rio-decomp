/* _ZN11Application25RegisterForDrawingInSceneEP9IDrawable
 * Application::RegisterForDrawingInScene(IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18404
 * Address: 0x00398480  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 18404
 * Status: analysis listing
 */

00398480 <_ZN11Application25RegisterForDrawingInSceneEP9IDrawable>:
  398480:	e92d4070 	push	{r4, r5, r6, lr}
  398484:	e2515000 	subs	r5, r1, #0	; 0x0
  398488:	08bd8070 	popeq	{r4, r5, r6, pc}
  39848c:	e2804b5e 	add	r4, r0, #96256	; 0x17800
  398490:	e3a0000c 	mov	r0, #12	; 0xc
  398494:	ebffcfb3 	bl	38c368 <_Z11CustomAllocj>
  398498:	e2844fa9 	add	r4, r4, #676	; 0x2a4
  39849c:	e1a01004 	mov	r1, r4
  3984a0:	e3700008 	cmn	r0, #8	; 0x8
  3984a4:	15805008 	strne	r5, [r0, #8]
  3984a8:	e8bd4070 	pop	{r4, r5, r6, lr}
  3984ac:	ea228bdb 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
