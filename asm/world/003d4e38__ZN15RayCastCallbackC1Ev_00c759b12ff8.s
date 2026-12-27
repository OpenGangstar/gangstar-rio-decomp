/* _ZN15RayCastCallbackC1Ev
 * RayCastCallback::RayCastCallback()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25965
 * Address: 0x003d4e38  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:RayCastCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25965
 * Status: analysis listing
 */

003d4e38 <_ZN15RayCastCallbackC1Ev>:
  3d4e38:	e59f3014 	ldr	r3, [pc, #20]	; 3d4e54 <_ZN15RayCastCallbackC1Ev+0x1c>
  3d4e3c:	e59f2014 	ldr	r2, [pc, #20]	; 3d4e58 <_ZN15RayCastCallbackC1Ev+0x20>
  3d4e40:	e08f3003 	add	r3, pc, r3
  3d4e44:	e7932002 	ldr	r2, [r3, r2]
  3d4e48:	e2822008 	add	r2, r2, #8	; 0x8
  3d4e4c:	e5802000 	str	r2, [r0]
  3d4e50:	e12fff1e 	bx	lr
  3d4e54:	00ab0664 	.word	0x00ab0664
  3d4e58:	00002d6c 	.word	0x00002d6c
