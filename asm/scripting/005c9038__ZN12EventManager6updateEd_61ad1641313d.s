/* _ZN12EventManager6updateEd
 * EventManager::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4285
 * Address: 0x005c9038  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4285
 * Status: analysis listing
 */

005c9038 <_ZN12EventManager6updateEd>:
  5c9038:	e92d4070 	push	{r4, r5, r6, lr}
  5c903c:	e1a06000 	mov	r6, r0
  5c9040:	e280401c 	add	r4, r0, #28	; 0x1c
  5c9044:	e596301c 	ldr	r3, [r6, #28]
  5c9048:	e1530004 	cmp	r3, r4
  5c904c:	08bd8070 	popeq	{r4, r5, r6, pc}
  5c9050:	e1a02003 	mov	r2, r3
  5c9054:	e5922000 	ldr	r2, [r2]
  5c9058:	e1540002 	cmp	r4, r2
  5c905c:	1afffffc 	bne	5c9054 <_ZN12EventManager6updateEd+0x1c>
  5c9060:	e5935008 	ldr	r5, [r3, #8]
  5c9064:	e1a00006 	mov	r0, r6
  5c9068:	e1a01005 	mov	r1, r5
  5c906c:	ebffffc0 	bl	5c8f74 <_ZN12EventManager5raiseEPK6IEvent>
  5c9070:	e3550000 	cmp	r5, #0	; 0x0
  5c9074:	0a000003 	beq	5c9088 <_ZN12EventManager6updateEd+0x50>
  5c9078:	e1a00005 	mov	r0, r5
  5c907c:	e5953000 	ldr	r3, [r5]
  5c9080:	e1a0e00f 	mov	lr, pc
  5c9084:	e593f004 	ldr	pc, [r3, #4]
  5c9088:	e596501c 	ldr	r5, [r6, #28]
  5c908c:	e1a00005 	mov	r0, r5
  5c9090:	eb19c8e8 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  5c9094:	e1a00005 	mov	r0, r5
  5c9098:	e3a01000 	mov	r1, #0	; 0x0
  5c909c:	ebf70cb7 	bl	38c380 <_Z10CustomFreePvi>
  5c90a0:	e596301c 	ldr	r3, [r6, #28]
  5c90a4:	e1530004 	cmp	r3, r4
  5c90a8:	1affffe8 	bne	5c9050 <_ZN12EventManager6updateEd+0x18>
  5c90ac:	e8bd8070 	pop	{r4, r5, r6, pc}
