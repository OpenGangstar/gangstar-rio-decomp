/* _ZN8Teleport4lockEv
 * Teleport::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10290
 * Address: 0x004c7e8c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10290
 * Status: analysis listing
 */

004c7e8c <_ZN8Teleport4lockEv>:
  4c7e8c:	e92d4010 	push	{r4, lr}
  4c7e90:	e1a04000 	mov	r4, r0
  4c7e94:	ebfb0b17 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4c7e98:	e59000c8 	ldr	r0, [r0, #200]
  4c7e9c:	e3500000 	cmp	r0, #0	; 0x0
  4c7ea0:	0a000001 	beq	4c7eac <_ZN8Teleport4lockEv+0x20>
  4c7ea4:	e1a01004 	mov	r1, r4
  4c7ea8:	ebfdb3ee 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  4c7eac:	e1a00004 	mov	r0, r4
  4c7eb0:	e5943000 	ldr	r3, [r4]
  4c7eb4:	e1a0e00f 	mov	lr, pc
  4c7eb8:	e593f014 	ldr	pc, [r3, #20]
  4c7ebc:	e8bd8010 	pop	{r4, pc}
