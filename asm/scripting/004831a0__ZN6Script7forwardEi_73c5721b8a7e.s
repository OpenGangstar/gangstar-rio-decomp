/* _ZN6Script7forwardEi
 * Script::forward(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5701
 * Address: 0x004831a0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 5701
 * Status: analysis listing
 */

004831a0 <_ZN6Script7forwardEi>:
  4831a0:	e92d4070 	push	{r4, r5, r6, lr}
  4831a4:	e5903004 	ldr	r3, [r0, #4]
  4831a8:	e5902008 	ldr	r2, [r0, #8]
  4831ac:	e1a05000 	mov	r5, r0
  4831b0:	e1520003 	cmp	r2, r3
  4831b4:	0a000008 	beq	4831dc <_ZN6Script7forwardEi+0x3c>
  4831b8:	e3530000 	cmp	r3, #0	; 0x0
  4831bc:	da000006 	ble	4831dc <_ZN6Script7forwardEi+0x3c>
  4831c0:	e3a04000 	mov	r4, #0	; 0x0
  4831c4:	e1a00005 	mov	r0, r5
  4831c8:	e2844001 	add	r4, r4, #1	; 0x1
  4831cc:	ebffff46 	bl	482eec <_ZN6Script11nextCommandEv>
  4831d0:	e5953004 	ldr	r3, [r5, #4]
  4831d4:	e1530004 	cmp	r3, r4
  4831d8:	cafffff9 	bgt	4831c4 <_ZN6Script7forwardEi+0x24>
  4831dc:	e1a00005 	mov	r0, r5
  4831e0:	e3a01000 	mov	r1, #0	; 0x0
  4831e4:	e8bd4070 	pop	{r4, r5, r6, lr}
  4831e8:	eaffffb0 	b	4830b0 <_ZN6Script5resetENS_6eStateE>
