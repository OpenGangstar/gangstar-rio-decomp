/* _ZN7Vehicle18removeFromDebuggerEv
 * Vehicle::removeFromDebugger()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34439
 * Address: 0x0062d11c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34439
 * Status: analysis listing
 */

0062d11c <_ZN7Vehicle18removeFromDebuggerEv>:
  62d11c:	e92d4010 	push	{r4, lr}
  62d120:	e5903818 	ldr	r3, [r0, #2072]
  62d124:	e1a04000 	mov	r4, r0
  62d128:	e3530000 	cmp	r3, #0	; 0x0
  62d12c:	0a000003 	beq	62d140 <_ZN7Vehicle18removeFromDebuggerEv+0x24>
  62d130:	e1a00003 	mov	r0, r3
  62d134:	e5933000 	ldr	r3, [r3]
  62d138:	e1a0e00f 	mov	lr, pc
  62d13c:	e593f004 	ldr	pc, [r3, #4]
  62d140:	e3a03000 	mov	r3, #0	; 0x0
  62d144:	e5843818 	str	r3, [r4, #2072]
  62d148:	e8bd8010 	pop	{r4, pc}
