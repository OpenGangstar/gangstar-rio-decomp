/* _ZN11Application14addDelayedTaskEP11DelayedTask
 * Application::addDelayedTask(DelayedTask*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19562
 * Address: 0x0039fc78  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 19562
 * Status: analysis listing
 */

0039fc78 <_ZN11Application14addDelayedTaskEP11DelayedTask>:
  39fc78:	e92d4070 	push	{r4, r5, r6, lr}
  39fc7c:	e2804b5e 	add	r4, r0, #96256	; 0x17800
  39fc80:	e3a0000c 	mov	r0, #12	; 0xc
  39fc84:	e1a05001 	mov	r5, r1
  39fc88:	ebffb273 	bl	38c65c <_Znwj>
  39fc8c:	e2844fd5 	add	r4, r4, #852	; 0x354
  39fc90:	e1a01004 	mov	r1, r4
  39fc94:	e3700008 	cmn	r0, #8	; 0x8
  39fc98:	15805008 	strne	r5, [r0, #8]
  39fc9c:	e8bd4070 	pop	{r4, r5, r6, lr}
  39fca0:	ea226dde 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
