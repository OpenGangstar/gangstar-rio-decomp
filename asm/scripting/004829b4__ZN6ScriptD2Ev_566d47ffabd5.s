/* _ZN6ScriptD2Ev
 * Script::~Script()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15001
 * Address: 0x004829b4  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 15001
 * Status: analysis listing
 */

004829b4 <_ZN6ScriptD2Ev>:
  4829b4:	e92d4070 	push	{r4, r5, r6, lr}
  4829b8:	e1a05000 	mov	r5, r0
  4829bc:	e5900014 	ldr	r0, [r0, #20]
  4829c0:	e3500000 	cmp	r0, #0	; 0x0
  4829c4:	0a000011 	beq	482a10 <_ZN6ScriptD2Ev+0x5c>
  4829c8:	e5953004 	ldr	r3, [r5, #4]
  4829cc:	e3530000 	cmp	r3, #0	; 0x0
  4829d0:	da00000b 	ble	482a04 <_ZN6ScriptD2Ev+0x50>
  4829d4:	e3a04000 	mov	r4, #0	; 0x0
  4829d8:	ea000000 	b	4829e0 <_ZN6ScriptD2Ev+0x2c>
  4829dc:	e5950014 	ldr	r0, [r5, #20]
  4829e0:	e7900104 	ldr	r0, [r0, r4, lsl #2]
  4829e4:	e2844001 	add	r4, r4, #1	; 0x1
  4829e8:	ebfc271d 	bl	38c664 <_ZdlPv>
  4829ec:	e5953004 	ldr	r3, [r5, #4]
  4829f0:	e1530004 	cmp	r3, r4
  4829f4:	cafffff8 	bgt	4829dc <_ZN6ScriptD2Ev+0x28>
  4829f8:	e5950014 	ldr	r0, [r5, #20]
  4829fc:	e3500000 	cmp	r0, #0	; 0x0
  482a00:	0a000000 	beq	482a08 <_ZN6ScriptD2Ev+0x54>
  482a04:	ebfc2718 	bl	38c66c <_ZdaPv>
  482a08:	e3a03000 	mov	r3, #0	; 0x0
  482a0c:	e5853014 	str	r3, [r5, #20]
  482a10:	e1a00005 	mov	r0, r5
  482a14:	e8bd8070 	pop	{r4, r5, r6, pc}
