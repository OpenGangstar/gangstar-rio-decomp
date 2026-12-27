/* _ZN15RayCastCallbackC2Ev
 * RayCastCallback::RayCastCallback()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5486
 * Address: 0x003d4e14  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:RayCastCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5486
 * Status: analysis listing
 */

003d4e14 <_ZN15RayCastCallbackC2Ev>:
  3d4e14:	e59f3014 	ldr	r3, [pc, #20]	; 3d4e30 <_ZN15RayCastCallbackC2Ev+0x1c>
  3d4e18:	e59f2014 	ldr	r2, [pc, #20]	; 3d4e34 <_ZN15RayCastCallbackC2Ev+0x20>
  3d4e1c:	e08f3003 	add	r3, pc, r3
  3d4e20:	e7932002 	ldr	r2, [r3, r2]
  3d4e24:	e2822008 	add	r2, r2, #8	; 0x8
  3d4e28:	e5802000 	str	r2, [r0]
  3d4e2c:	e12fff1e 	bx	lr
  3d4e30:	00ab0688 	.word	0x00ab0688
  3d4e34:	00002d6c 	.word	0x00002d6c
