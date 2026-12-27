/* _ZN11Application25RegisterForIrrlichtEventsEPN3glf13EventReceiverE
 * Application::RegisterForIrrlichtEvents(glf::EventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13056
 * Address: 0x0039894c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 13056
 * Status: analysis listing
 */

0039894c <_ZN11Application25RegisterForIrrlichtEventsEPN3glf13EventReceiverE>:
  39894c:	e92d4070 	push	{r4, r5, r6, lr}
  398950:	e2515000 	subs	r5, r1, #0	; 0x0
  398954:	08bd8070 	popeq	{r4, r5, r6, pc}
  398958:	e2804b5e 	add	r4, r0, #96256	; 0x17800
  39895c:	e3a0000c 	mov	r0, #12	; 0xc
  398960:	ebffce80 	bl	38c368 <_Z11CustomAllocj>
  398964:	e2844fad 	add	r4, r4, #692	; 0x2b4
  398968:	e1a01004 	mov	r1, r4
  39896c:	e3700008 	cmn	r0, #8	; 0x8
  398970:	15805008 	strne	r5, [r0, #8]
  398974:	e8bd4070 	pop	{r4, r5, r6, lr}
  398978:	ea228aa8 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
