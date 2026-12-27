/* _ZN12EventManager6detachEiP14IEventReceiver
 * EventManager::detach(int, IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29382
 * Address: 0x005c8e5c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29382
 * Status: analysis listing
 */

005c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>:
  5c8e5c:	e92d4070 	push	{r4, r5, r6, lr}
  5c8e60:	e2804024 	add	r4, r0, #36	; 0x24
  5c8e64:	e24dd010 	sub	sp, sp, #16	; 0x10
  5c8e68:	e3a00014 	mov	r0, #20	; 0x14
  5c8e6c:	e1a05001 	mov	r5, r1
  5c8e70:	e1a06002 	mov	r6, r2
  5c8e74:	ebf70d3b 	bl	38c368 <_Z11CustomAllocj>
  5c8e78:	e290c008 	adds	ip, r0, #8	; 0x8
  5c8e7c:	e1a03000 	mov	r3, r0
  5c8e80:	0a000006 	beq	5c8ea0 <_ZN12EventManager6detachEiP14IEventReceiver+0x44>
  5c8e84:	e28d2004 	add	r2, sp, #4	; 0x4
  5c8e88:	e58d5004 	str	r5, [sp, #4]
  5c8e8c:	e3a01000 	mov	r1, #0	; 0x0
  5c8e90:	e58d6008 	str	r6, [sp, #8]
  5c8e94:	e58d100c 	str	r1, [sp, #12]
  5c8e98:	e8920007 	ldm	r2, {r0, r1, r2}
  5c8e9c:	e88c0007 	stm	ip, {r0, r1, r2}
  5c8ea0:	e1a00003 	mov	r0, r3
  5c8ea4:	e1a01004 	mov	r1, r4
  5c8ea8:	eb19c95c 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5c8eac:	e3a00001 	mov	r0, #1	; 0x1
  5c8eb0:	e28dd010 	add	sp, sp, #16	; 0x10
  5c8eb4:	e8bd8070 	pop	{r4, r5, r6, pc}
