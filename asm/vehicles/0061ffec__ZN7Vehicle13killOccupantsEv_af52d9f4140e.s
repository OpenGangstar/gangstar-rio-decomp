/* _ZN7Vehicle13killOccupantsEv
 * Vehicle::killOccupants()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12587
 * Address: 0x0061ffec  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 12587
 * Status: analysis listing
 */

0061ffec <_ZN7Vehicle13killOccupantsEv>:
  61ffec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61fff0:	e59027d0 	ldr	r2, [r0, #2000]
  61fff4:	e59f70e0 	ldr	r7, [pc, #224]	; 6200dc <_ZN7Vehicle13killOccupantsEv+0xf0>
  61fff8:	e24dd014 	sub	sp, sp, #20	; 0x14
  61fffc:	e3520000 	cmp	r2, #0	; 0x0
  620000:	e1a06000 	mov	r6, r0
  620004:	e08f7007 	add	r7, pc, r7
  620008:	da000031 	ble	6200d4 <_ZN7Vehicle13killOccupantsEv+0xe8>
  62000c:	e3a04000 	mov	r4, #0	; 0x0
  620010:	e59f80c8 	ldr	r8, [pc, #200]	; 6200e0 <_ZN7Vehicle13killOccupantsEv+0xf4>
  620014:	e1a05004 	mov	r5, r4
  620018:	ea00000b 	b	62004c <_ZN7Vehicle13killOccupantsEv+0x60>
  62001c:	e5933000 	ldr	r3, [r3]
  620020:	e1a0e00f 	mov	lr, pc
  620024:	e593f0dc 	ldr	pc, [r3, #220]
  620028:	e59637dc 	ldr	r3, [r6, #2012]
  62002c:	e3a01000 	mov	r1, #0	; 0x0
  620030:	e7930004 	ldr	r0, [r3, r4]
  620034:	ebfdcfeb 	bl	593fe8 <_ZN9Character9setHealthEi>
  620038:	e59627d0 	ldr	r2, [r6, #2000]
  62003c:	e2855001 	add	r5, r5, #1	; 0x1
  620040:	e2844014 	add	r4, r4, #20	; 0x14
  620044:	e1550002 	cmp	r5, r2
  620048:	aa000021 	bge	6200d4 <_ZN7Vehicle13killOccupantsEv+0xe8>
  62004c:	e59637dc 	ldr	r3, [r6, #2012]
  620050:	e3a01001 	mov	r1, #1	; 0x1
  620054:	e7933004 	ldr	r3, [r3, r4]
  620058:	e2530000 	subs	r0, r3, #0	; 0x0
  62005c:	0afffff6 	beq	62003c <_ZN7Vehicle13killOccupantsEv+0x50>
  620060:	e7979008 	ldr	r9, [r7, r8]
  620064:	e5992000 	ldr	r2, [r9]
  620068:	e1530002 	cmp	r3, r2
  62006c:	1affffea 	bne	62001c <_ZN7Vehicle13killOccupantsEv+0x30>
  620070:	e5933000 	ldr	r3, [r3]
  620074:	e3a0b000 	mov	fp, #0	; 0x0
  620078:	e1a0e00f 	mov	lr, pc
  62007c:	e593f0dc 	ldr	pc, [r3, #220]
  620080:	e5990000 	ldr	r0, [r9]
  620084:	e3a01000 	mov	r1, #0	; 0x0
  620088:	e3a0aa02 	mov	sl, #8192	; 0x2000
  62008c:	ebfdcfd5 	bl	593fe8 <_ZN9Character9setHealthEi>
  620090:	e5993000 	ldr	r3, [r9]
  620094:	e30018b8 	movw	r1, #2232	; 0x8b8
  620098:	e2855001 	add	r5, r5, #1	; 0x1
  62009c:	e2844014 	add	r4, r4, #20	; 0x14
  6200a0:	e18100d3 	ldrd	r0, [r1, r3]
  6200a4:	e181100b 	orr	r1, r1, fp
  6200a8:	e3e0b000 	mvn	fp, #0	; 0x0
  6200ac:	e180000a 	orr	r0, r0, sl
  6200b0:	e1cd00f8 	strd	r0, [sp, #8]
  6200b4:	e001100b 	and	r1, r1, fp
  6200b8:	e300b8b8 	movw	fp, #2232	; 0x8b8
  6200bc:	e3e0aa01 	mvn	sl, #4096	; 0x1000
  6200c0:	e000000a 	and	r0, r0, sl
  6200c4:	e18300fb 	strd	r0, [r3, fp]
  6200c8:	e59627d0 	ldr	r2, [r6, #2000]
  6200cc:	e1550002 	cmp	r5, r2
  6200d0:	baffffdd 	blt	62004c <_ZN7Vehicle13killOccupantsEv+0x60>
  6200d4:	e28dd014 	add	sp, sp, #20	; 0x14
  6200d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  6200dc:	008654a0 	.word	0x008654a0
  6200e0:	00003748 	.word	0x00003748
