/* _ZN7Vehicle14getSeatedDummyEi
 * Vehicle::getSeatedDummy(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17833
 * Address: 0x0062ac4c  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 17833
 * Status: analysis listing
 */

0062ac4c <_ZN7Vehicle14getSeatedDummyEi>:
  62ac4c:	e59f20b8 	ldr	r2, [pc, #184]	; 62ad0c <_ZN7Vehicle14getSeatedDummyEi+0xc0>
  62ac50:	e5903050 	ldr	r3, [r0, #80]
  62ac54:	e79f2002 	ldr	r2, [pc, r2]
  62ac58:	e592c010 	ldr	ip, [r2, #16]
  62ac5c:	e1a02303 	lsl	r2, r3, #6
  62ac60:	e0422183 	sub	r2, r2, r3, lsl #3
  62ac64:	e08c2002 	add	r2, ip, r2
  62ac68:	e5922010 	ldr	r2, [r2, #16]
  62ac6c:	e3520005 	cmp	r2, #5	; 0x5
  62ac70:	0a00000f 	beq	62acb4 <_ZN7Vehicle14getSeatedDummyEi+0x68>
  62ac74:	e3530005 	cmp	r3, #5	; 0x5
  62ac78:	0a00000d 	beq	62acb4 <_ZN7Vehicle14getSeatedDummyEi+0x68>
  62ac7c:	e3520006 	cmp	r2, #6	; 0x6
  62ac80:	0a00000b 	beq	62acb4 <_ZN7Vehicle14getSeatedDummyEi+0x68>
  62ac84:	e3510000 	cmp	r1, #0	; 0x0
  62ac88:	0a000009 	beq	62acb4 <_ZN7Vehicle14getSeatedDummyEi+0x68>
  62ac8c:	e3510001 	cmp	r1, #1	; 0x1
  62ac90:	0a00000f 	beq	62acd4 <_ZN7Vehicle14getSeatedDummyEi+0x88>
  62ac94:	e3510002 	cmp	r1, #2	; 0x2
  62ac98:	1a000013 	bne	62acec <_ZN7Vehicle14getSeatedDummyEi+0xa0>
  62ac9c:	e59037d0 	ldr	r3, [r0, #2000]
  62aca0:	e3530002 	cmp	r3, #2	; 0x2
  62aca4:	da000008 	ble	62accc <_ZN7Vehicle14getSeatedDummyEi+0x80>
  62aca8:	e59037dc 	ldr	r3, [r0, #2012]
  62acac:	e593002c 	ldr	r0, [r3, #44]
  62acb0:	e12fff1e 	bx	lr
  62acb4:	e59037d0 	ldr	r3, [r0, #2000]
  62acb8:	e3530000 	cmp	r3, #0	; 0x0
  62acbc:	da000002 	ble	62accc <_ZN7Vehicle14getSeatedDummyEi+0x80>
  62acc0:	e59037dc 	ldr	r3, [r0, #2012]
  62acc4:	e5930004 	ldr	r0, [r3, #4]
  62acc8:	e12fff1e 	bx	lr
  62accc:	e3a00000 	mov	r0, #0	; 0x0
  62acd0:	e12fff1e 	bx	lr
  62acd4:	e59037d0 	ldr	r3, [r0, #2000]
  62acd8:	e3530001 	cmp	r3, #1	; 0x1
  62acdc:	dafffffa 	ble	62accc <_ZN7Vehicle14getSeatedDummyEi+0x80>
  62ace0:	e59037dc 	ldr	r3, [r0, #2012]
  62ace4:	e5930018 	ldr	r0, [r3, #24]
  62ace8:	e12fff1e 	bx	lr
  62acec:	e3510003 	cmp	r1, #3	; 0x3
  62acf0:	1afffff5 	bne	62accc <_ZN7Vehicle14getSeatedDummyEi+0x80>
  62acf4:	e59037d0 	ldr	r3, [r0, #2000]
  62acf8:	e3530003 	cmp	r3, #3	; 0x3
  62acfc:	dafffff2 	ble	62accc <_ZN7Vehicle14getSeatedDummyEi+0x80>
  62ad00:	e59037dc 	ldr	r3, [r0, #2012]
  62ad04:	e5930040 	ldr	r0, [r3, #64]
  62ad08:	e12fff1e 	bx	lr
  62ad0c:	0085de50 	.word	0x0085de50
