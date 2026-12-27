/* _ZN7Vehicle26notifyOccupantsOfHijackingEP9Character
 * Vehicle::notifyOccupantsOfHijacking(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7297
 * Address: 0x006200e4  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 7297
 * Status: analysis listing
 */

006200e4 <_ZN7Vehicle26notifyOccupantsOfHijackingEP9Character>:
  6200e4:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  6200e8:	e1a05001 	mov	r5, r1
  6200ec:	e1a04000 	mov	r4, r0
  6200f0:	ebffff1e 	bl	61fd70 <_ZNK7Vehicle12hasOccupantsEv>
  6200f4:	e3500000 	cmp	r0, #0	; 0x0
  6200f8:	08bd8ff8 	popeq	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  6200fc:	e59407d0 	ldr	r0, [r4, #2000]
  620100:	e3500000 	cmp	r0, #0	; 0x0
  620104:	d8bd8ff8 	pople	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  620108:	e3a02000 	mov	r2, #0	; 0x0
  62010c:	e3a06000 	mov	r6, #0	; 0x0
  620110:	e3a07008 	mov	r7, #8	; 0x8
  620114:	e1a01002 	mov	r1, r2
  620118:	e300c8b8 	movw	ip, #2232	; 0x8b8
  62011c:	e59437dc 	ldr	r3, [r4, #2012]
  620120:	e2811001 	add	r1, r1, #1	; 0x1
  620124:	e7933002 	ldr	r3, [r3, r2]
  620128:	e3530000 	cmp	r3, #0	; 0x0
  62012c:	0a000009 	beq	620158 <_ZN7Vehicle26notifyOccupantsOfHijackingEP9Character+0x74>
  620130:	e1530005 	cmp	r3, r5
  620134:	0a000007 	beq	620158 <_ZN7Vehicle26notifyOccupantsOfHijackingEP9Character+0x74>
  620138:	e183a0dc 	ldrd	sl, [r3, ip]
  62013c:	e18a8006 	orr	r8, sl, r6
  620140:	e18b9007 	orr	r9, fp, r7
  620144:	e18380fc 	strd	r8, [r3, ip]
  620148:	e59437dc 	ldr	r3, [r4, #2012]
  62014c:	e7933002 	ldr	r3, [r3, r2]
  620150:	e58356f4 	str	r5, [r3, #1780]
  620154:	e59407d0 	ldr	r0, [r4, #2000]
  620158:	e1510000 	cmp	r1, r0
  62015c:	e2822014 	add	r2, r2, #20	; 0x14
  620160:	baffffed 	blt	62011c <_ZN7Vehicle26notifyOccupantsOfHijackingEP9Character+0x38>
  620164:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
