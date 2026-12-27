/* _ZNK7Vehicle11getFreeSeatEi
 * Vehicle::getFreeSeat(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8836
 * Address: 0x0061fd00  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8836
 * Status: analysis listing
 */

0061fd00 <_ZNK7Vehicle11getFreeSeatEi>:
  61fd00:	e92d0030 	push	{r4, r5}
  61fd04:	e59047d0 	ldr	r4, [r0, #2000]
  61fd08:	e1a03000 	mov	r3, r0
  61fd0c:	e3540000 	cmp	r4, #0	; 0x0
  61fd10:	da000014 	ble	61fd68 <_ZNK7Vehicle11getFreeSeatEi+0x68>
  61fd14:	e3a02000 	mov	r2, #0	; 0x0
  61fd18:	e3710001 	cmn	r1, #1	; 0x1
  61fd1c:	13a05000 	movne	r5, #0	; 0x0
  61fd20:	03a05001 	moveq	r5, #1	; 0x1
  61fd24:	e1a00002 	mov	r0, r2
  61fd28:	ea000003 	b	61fd3c <_ZNK7Vehicle11getFreeSeatEi+0x3c>
  61fd2c:	e2800001 	add	r0, r0, #1	; 0x1
  61fd30:	e2822014 	add	r2, r2, #20	; 0x14
  61fd34:	e1500004 	cmp	r0, r4
  61fd38:	0a00000a 	beq	61fd68 <_ZNK7Vehicle11getFreeSeatEi+0x68>
  61fd3c:	e1500001 	cmp	r0, r1
  61fd40:	01a0c005 	moveq	ip, r5
  61fd44:	1385c001 	orrne	ip, r5, #1	; 0x1
  61fd48:	e35c0000 	cmp	ip, #0	; 0x0
  61fd4c:	0afffff6 	beq	61fd2c <_ZNK7Vehicle11getFreeSeatEi+0x2c>
  61fd50:	e593c7dc 	ldr	ip, [r3, #2012]
  61fd54:	e79cc002 	ldr	ip, [ip, r2]
  61fd58:	e35c0000 	cmp	ip, #0	; 0x0
  61fd5c:	1afffff2 	bne	61fd2c <_ZNK7Vehicle11getFreeSeatEi+0x2c>
  61fd60:	e8bd0030 	pop	{r4, r5}
  61fd64:	e12fff1e 	bx	lr
  61fd68:	e3e00000 	mvn	r0, #0	; 0x0
  61fd6c:	eafffffb 	b	61fd60 <_ZNK7Vehicle11getFreeSeatEi+0x60>
