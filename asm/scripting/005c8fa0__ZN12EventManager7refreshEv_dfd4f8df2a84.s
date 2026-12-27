/* _ZN12EventManager7refreshEv
 * EventManager::refresh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22188
 * Address: 0x005c8fa0  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22188
 * Status: analysis listing
 */

005c8fa0 <_ZN12EventManager7refreshEv>:
  5c8fa0:	e92d4070 	push	{r4, r5, r6, lr}
  5c8fa4:	e590302c 	ldr	r3, [r0, #44]
  5c8fa8:	e1a05000 	mov	r5, r0
  5c8fac:	e3530000 	cmp	r3, #0	; 0x0
  5c8fb0:	c8bd8070 	popgt	{r4, r5, r6, pc}
  5c8fb4:	e1a06000 	mov	r6, r0
  5c8fb8:	e1a00005 	mov	r0, r5
  5c8fbc:	e5b64024 	ldr	r4, [r6, #36]!
  5c8fc0:	e1560004 	cmp	r6, r4
  5c8fc4:	0a00000a 	beq	5c8ff4 <_ZN12EventManager7refreshEv+0x54>
  5c8fc8:	e5d43010 	ldrb	r3, [r4, #16]
  5c8fcc:	e3530000 	cmp	r3, #0	; 0x0
  5c8fd0:	0a000013 	beq	5c9024 <_ZN12EventManager7refreshEv+0x84>
  5c8fd4:	e5941008 	ldr	r1, [r4, #8]
  5c8fd8:	e1a00005 	mov	r0, r5
  5c8fdc:	e594200c 	ldr	r2, [r4, #12]
  5c8fe0:	ebfffe52 	bl	5c8930 <_ZN12EventManager7_attachEiP14IEventReceiver>
  5c8fe4:	e5944000 	ldr	r4, [r4]
  5c8fe8:	e1560004 	cmp	r6, r4
  5c8fec:	e1a00005 	mov	r0, r5
  5c8ff0:	1afffff4 	bne	5c8fc8 <_ZN12EventManager7refreshEv+0x28>
  5c8ff4:	e5950024 	ldr	r0, [r5, #36]
  5c8ff8:	e1540000 	cmp	r4, r0
  5c8ffc:	0a000005 	beq	5c9018 <_ZN12EventManager7refreshEv+0x78>
  5c9000:	e5906000 	ldr	r6, [r0]
  5c9004:	e3a01000 	mov	r1, #0	; 0x0
  5c9008:	ebf70cdc 	bl	38c380 <_Z10CustomFreePvi>
  5c900c:	e1540006 	cmp	r4, r6
  5c9010:	e1a00006 	mov	r0, r6
  5c9014:	1afffff9 	bne	5c9000 <_ZN12EventManager7refreshEv+0x60>
  5c9018:	e5854028 	str	r4, [r5, #40]
  5c901c:	e5854024 	str	r4, [r5, #36]
  5c9020:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c9024:	e5941008 	ldr	r1, [r4, #8]
  5c9028:	e594200c 	ldr	r2, [r4, #12]
  5c902c:	ebfffefd 	bl	5c8c28 <_ZN12EventManager7_detachEiP14IEventReceiver>
  5c9030:	e5944000 	ldr	r4, [r4]
  5c9034:	eaffffeb 	b	5c8fe8 <_ZN12EventManager7refreshEv+0x48>
