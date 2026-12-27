/* _ZN10EnvZoneMgr3GetEv
 * EnvZoneMgr::Get()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34155
 * Address: 0x00489128  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34155
 * Status: analysis listing
 */

00489128 <_ZN10EnvZoneMgr3GetEv>:
  489128:	e59f3008 	ldr	r3, [pc, #8]	; 489138 <_ZN10EnvZoneMgr3GetEv+0x10>
  48912c:	e79f3003 	ldr	r3, [pc, r3]
  489130:	e5930000 	ldr	r0, [r3]
  489134:	e12fff1e 	bx	lr
  489138:	009fdafc 	.word	0x009fdafc
