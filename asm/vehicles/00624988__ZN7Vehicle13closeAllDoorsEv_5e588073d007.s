/* _ZN7Vehicle13closeAllDoorsEv
 * Vehicle::closeAllDoors()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25428
 * Address: 0x00624988  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 25428
 * Status: analysis listing
 */

00624988 <_ZN7Vehicle13closeAllDoorsEv>:
  624988:	e92d4070 	push	{r4, r5, r6, lr}
  62498c:	e59037d4 	ldr	r3, [r0, #2004]
  624990:	e1a05000 	mov	r5, r0
  624994:	e3530000 	cmp	r3, #0	; 0x0
  624998:	d8bd8070 	pople	{r4, r5, r6, pc}
  62499c:	e3a04000 	mov	r4, #0	; 0x0
  6249a0:	e1a01004 	mov	r1, r4
  6249a4:	e1a00005 	mov	r0, r5
  6249a8:	eb000065 	bl	624b44 <_ZN7Vehicle9closeDoorEi>
  6249ac:	e59537d4 	ldr	r3, [r5, #2004]
  6249b0:	e2844001 	add	r4, r4, #1	; 0x1
  6249b4:	e1530004 	cmp	r3, r4
  6249b8:	cafffff8 	bgt	6249a0 <_ZN7Vehicle13closeAllDoorsEv+0x18>
  6249bc:	e8bd8070 	pop	{r4, r5, r6, pc}
