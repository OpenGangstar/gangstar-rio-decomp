/* _ZNK7Vehicle13hasPassengersEv
 * Vehicle::hasPassengers() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1071
 * Address: 0x0061fd98  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 1071
 * Status: analysis listing
 */

0061fd98 <_ZNK7Vehicle13hasPassengersEv>:
  61fd98:	e590c7d0 	ldr	ip, [r0, #2000]
  61fd9c:	e35c0001 	cmp	ip, #1	; 0x1
  61fda0:	da00000c 	ble	61fdd8 <_ZNK7Vehicle13hasPassengersEv+0x40>
  61fda4:	e59027dc 	ldr	r2, [r0, #2012]
  61fda8:	e5923014 	ldr	r3, [r2, #20]
  61fdac:	e3530000 	cmp	r3, #0	; 0x0
  61fdb0:	03a03001 	moveq	r3, #1	; 0x1
  61fdb4:	0a000003 	beq	61fdc8 <_ZNK7Vehicle13hasPassengersEv+0x30>
  61fdb8:	ea000008 	b	61fde0 <_ZNK7Vehicle13hasPassengersEv+0x48>
  61fdbc:	e5921014 	ldr	r1, [r2, #20]
  61fdc0:	e3510000 	cmp	r1, #0	; 0x0
  61fdc4:	1a000005 	bne	61fde0 <_ZNK7Vehicle13hasPassengersEv+0x48>
  61fdc8:	e2833001 	add	r3, r3, #1	; 0x1
  61fdcc:	e2822014 	add	r2, r2, #20	; 0x14
  61fdd0:	e153000c 	cmp	r3, ip
  61fdd4:	1afffff8 	bne	61fdbc <_ZNK7Vehicle13hasPassengersEv+0x24>
  61fdd8:	e3a00000 	mov	r0, #0	; 0x0
  61fddc:	e12fff1e 	bx	lr
  61fde0:	e3a00001 	mov	r0, #1	; 0x1
  61fde4:	e12fff1e 	bx	lr
