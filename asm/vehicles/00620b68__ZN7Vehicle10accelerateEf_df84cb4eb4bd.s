/* _ZN7Vehicle10accelerateEf
 * Vehicle::accelerate(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 701
 * Address: 0x00620b68  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 701
 * Status: analysis listing
 */

00620b68 <_ZN7Vehicle10accelerateEf>:
  620b68:	e5d034fc 	ldrb	r3, [r0, #1276]
  620b6c:	ee071a90 	fmsr	s15, r1
  620b70:	e3530000 	cmp	r3, #0	; 0x0
  620b74:	0a00000a 	beq	620ba4 <_ZN7Vehicle10accelerateEf+0x3c>
  620b78:	e59037d0 	ldr	r3, [r0, #2000]
  620b7c:	e3530000 	cmp	r3, #0	; 0x0
  620b80:	e59f306c 	ldr	r3, [pc, #108]	; 620bf4 <_ZN7Vehicle10accelerateEf+0x8c>
  620b84:	e79f3003 	ldr	r3, [pc, r3]
  620b88:	e5932000 	ldr	r2, [r3]
  620b8c:	d3a03000 	movle	r3, #0	; 0x0
  620b90:	c59037dc 	ldrgt	r3, [r0, #2012]
  620b94:	c5933000 	ldrgt	r3, [r3]
  620b98:	e1520003 	cmp	r2, r3
  620b9c:	0e172a90 	fmrseq	r2, s15
  620ba0:	058024f8 	streq	r2, [r0, #1272]
  620ba4:	e5903518 	ldr	r3, [r0, #1304]
  620ba8:	e3130002 	tst	r3, #2	; 0x2
  620bac:	112fff1e 	bxne	lr
  620bb0:	e59027d0 	ldr	r2, [r0, #2000]
  620bb4:	e3520000 	cmp	r2, #0	; 0x0
  620bb8:	da000009 	ble	620be4 <_ZN7Vehicle10accelerateEf+0x7c>
  620bbc:	e59027dc 	ldr	r2, [r0, #2012]
  620bc0:	e5922000 	ldr	r2, [r2]
  620bc4:	e3520000 	cmp	r2, #0	; 0x0
  620bc8:	0a000005 	beq	620be4 <_ZN7Vehicle10accelerateEf+0x7c>
  620bcc:	e2822e61 	add	r2, r2, #1552	; 0x610
  620bd0:	e2822004 	add	r2, r2, #4	; 0x4
  620bd4:	ed927a00 	flds	s14, [r2]
  620bd8:	ee677a87 	fmuls	s15, s15, s14
  620bdc:	ee172a90 	fmrs	r2, s15
  620be0:	e5802524 	str	r2, [r0, #1316]
  620be4:	e3833001 	orr	r3, r3, #1	; 0x1
  620be8:	e3c3300a 	bic	r3, r3, #10	; 0xa
  620bec:	e5803518 	str	r3, [r0, #1304]
  620bf0:	e12fff1e 	bx	lr
  620bf4:	00868068 	.word	0x00868068
