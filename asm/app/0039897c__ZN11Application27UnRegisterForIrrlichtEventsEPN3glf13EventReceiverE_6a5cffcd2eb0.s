/* _ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE
 * Application::UnRegisterForIrrlichtEvents(glf::EventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21942
 * Address: 0x0039897c  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 21942
 * Status: analysis listing
 */

0039897c <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE>:
  39897c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  398980:	e2513000 	subs	r3, r1, #0	; 0x0
  398984:	e24dd008 	sub	sp, sp, #8	; 0x8
  398988:	e58d1004 	str	r1, [sp, #4]
  39898c:	0a000026 	beq	398a2c <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE+0xb0>
  398990:	e3072ab4 	movw	r2, #31412	; 0x7ab4
  398994:	e2807b5e 	add	r7, r0, #96256	; 0x17800
  398998:	e3402001 	movt	r2, #1	; 0x1
  39899c:	e2877fad 	add	r7, r7, #692	; 0x2b4
  3989a0:	e7904002 	ldr	r4, [r0, r2]
  3989a4:	e1540007 	cmp	r4, r7
  3989a8:	0a00001f 	beq	398a2c <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE+0xb0>
  3989ac:	e1a06007 	mov	r6, r7
  3989b0:	e28d8004 	add	r8, sp, #4	; 0x4
  3989b4:	ea000004 	b	3989cc <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE+0x50>
  3989b8:	e1570005 	cmp	r7, r5
  3989bc:	e1a06004 	mov	r6, r4
  3989c0:	0a000012 	beq	398a10 <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE+0x94>
  3989c4:	e59d3004 	ldr	r3, [sp, #4]
  3989c8:	e1a04005 	mov	r4, r5
  3989cc:	e5942008 	ldr	r2, [r4, #8]
  3989d0:	e5945000 	ldr	r5, [r4]
  3989d4:	e1520003 	cmp	r2, r3
  3989d8:	11a04006 	movne	r4, r6
  3989dc:	1afffff5 	bne	3989b8 <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE+0x3c>
  3989e0:	e2843008 	add	r3, r4, #8	; 0x8
  3989e4:	e1a00004 	mov	r0, r4
  3989e8:	e1580003 	cmp	r8, r3
  3989ec:	0afffff1 	beq	3989b8 <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE+0x3c>
  3989f0:	eb228a90 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  3989f4:	e1a00004 	mov	r0, r4
  3989f8:	e3a01000 	mov	r1, #0	; 0x0
  3989fc:	e1a04006 	mov	r4, r6
  398a00:	ebffce5e 	bl	38c380 <_Z10CustomFreePvi>
  398a04:	e1570005 	cmp	r7, r5
  398a08:	e1a06004 	mov	r6, r4
  398a0c:	1affffec 	bne	3989c4 <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE+0x48>
  398a10:	e1540007 	cmp	r4, r7
  398a14:	0a000004 	beq	398a2c <_ZN11Application27UnRegisterForIrrlichtEventsEPN3glf13EventReceiverE+0xb0>
  398a18:	e1a00004 	mov	r0, r4
  398a1c:	eb228a85 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  398a20:	e1a00004 	mov	r0, r4
  398a24:	e3a01000 	mov	r1, #0	; 0x0
  398a28:	ebffce54 	bl	38c380 <_Z10CustomFreePvi>
  398a2c:	e28dd008 	add	sp, sp, #8	; 0x8
  398a30:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
