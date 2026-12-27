/* _ZN7Jetpack5boostEf
 * Jetpack::boost(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29403
 * Address: 0x004ed1fc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 29403
 * Status: analysis listing
 */

004ed1fc <_ZN7Jetpack5boostEf>:
  4ed1fc:	e59027d0 	ldr	r2, [r0, #2000]
  4ed200:	e5801888 	str	r1, [r0, #2184]
  4ed204:	e3520000 	cmp	r2, #0	; 0x0
  4ed208:	d12fff1e 	bxle	lr
  4ed20c:	e59037dc 	ldr	r3, [r0, #2012]
  4ed210:	e5933000 	ldr	r3, [r3]
  4ed214:	e3530000 	cmp	r3, #0	; 0x0
  4ed218:	012fff1e 	bxeq	lr
  4ed21c:	ea04ce51 	b	620b68 <_ZN7Vehicle10accelerateEf>
