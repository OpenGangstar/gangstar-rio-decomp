/* _ZNK7EnvZone12getLightZoneEb
 * EnvZone::getLightZone(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34898
 * Address: 0x00489100  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 34898
 * Status: analysis listing
 */

00489100 <_ZNK7EnvZone12getLightZoneEb>:
  489100:	e3510000 	cmp	r1, #0	; 0x0
  489104:	1a000004 	bne	48911c <_ZNK7EnvZone12getLightZoneEb+0x1c>
  489108:	e59030e8 	ldr	r3, [r0, #232]
  48910c:	e3530000 	cmp	r3, #0	; 0x0
  489110:	0a000001 	beq	48911c <_ZNK7EnvZone12getLightZoneEb+0x1c>
  489114:	e1a00003 	mov	r0, r3
  489118:	e12fff1e 	bx	lr
  48911c:	e59030e4 	ldr	r3, [r0, #228]
  489120:	e1a00003 	mov	r0, r3
  489124:	e12fff1e 	bx	lr
