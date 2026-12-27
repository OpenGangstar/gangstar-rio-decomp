/* _ZN10Helicopter3NewEb
 * Helicopter::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8778
 * Address: 0x004e524c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 8778
 * Status: analysis listing
 */

004e524c <_ZN10Helicopter3NewEb>:
  4e524c:	e59f102c 	ldr	r1, [pc, #44]	; 4e5280 <_ZN10Helicopter3NewEb+0x34>
  4e5250:	e3a020e3 	mov	r2, #227	; 0xe3
  4e5254:	e92d4070 	push	{r4, r5, r6, lr}
  4e5258:	e3a03001 	mov	r3, #1	; 0x1
  4e525c:	e1a04000 	mov	r4, r0
  4e5260:	e08f1001 	add	r1, pc, r1
  4e5264:	e3a00e8d 	mov	r0, #2256	; 0x8d0
  4e5268:	ebfa9c0f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4e526c:	e1a01004 	mov	r1, r4
  4e5270:	e1a05000 	mov	r5, r0
  4e5274:	eb000120 	bl	4e56fc <_ZN10HelicopterC1Eb>
  4e5278:	e1a00005 	mov	r0, r5
  4e527c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4e5280:	0084864c 	.word	0x0084864c
