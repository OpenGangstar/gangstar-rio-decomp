/* _ZN6Script6rewindEib
 * Script::rewind(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19292
 * Address: 0x004830e0  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 19292
 * Status: analysis listing
 */

004830e0 <_ZN6Script6rewindEib>:
  4830e0:	e3520000 	cmp	r2, #0	; 0x0
  4830e4:	e92d4070 	push	{r4, r5, r6, lr}
  4830e8:	e1a04000 	mov	r4, r0
  4830ec:	e1a06001 	mov	r6, r1
  4830f0:	1a000021 	bne	48317c <_ZN6Script6rewindEib+0x9c>
  4830f4:	e5902008 	ldr	r2, [r0, #8]
  4830f8:	e5903004 	ldr	r3, [r0, #4]
  4830fc:	e1520003 	cmp	r2, r3
  483100:	0a000019 	beq	48316c <_ZN6Script6rewindEib+0x8c>
  483104:	e1a05102 	lsl	r5, r2, #2
  483108:	ea000000 	b	483110 <_ZN6Script6rewindEib+0x30>
  48310c:	e1a05001 	mov	r5, r1
  483110:	e3520000 	cmp	r2, #0	; 0x0
  483114:	e2451004 	sub	r1, r5, #4	; 0x4
  483118:	e2422001 	sub	r2, r2, #1	; 0x1
  48311c:	ba000012 	blt	48316c <_ZN6Script6rewindEib+0x8c>
  483120:	e5943014 	ldr	r3, [r4, #20]
  483124:	e5842008 	str	r2, [r4, #8]
  483128:	e7933005 	ldr	r3, [r3, r5]
  48312c:	e3530000 	cmp	r3, #0	; 0x0
  483130:	0afffff5 	beq	48310c <_ZN6Script6rewindEib+0x2c>
  483134:	e1a00003 	mov	r0, r3
  483138:	e5933000 	ldr	r3, [r3]
  48313c:	e1a0e00f 	mov	lr, pc
  483140:	e593f014 	ldr	pc, [r3, #20]
  483144:	e5943014 	ldr	r3, [r4, #20]
  483148:	e7933005 	ldr	r3, [r3, r5]
  48314c:	e1a00003 	mov	r0, r3
  483150:	e5933000 	ldr	r3, [r3]
  483154:	e1a0e00f 	mov	lr, pc
  483158:	e593f020 	ldr	pc, [r3, #32]
  48315c:	e1500006 	cmp	r0, r6
  483160:	08bd8070 	popeq	{r4, r5, r6, pc}
  483164:	e5942008 	ldr	r2, [r4, #8]
  483168:	eaffffe5 	b	483104 <_ZN6Script6rewindEib+0x24>
  48316c:	e1a00004 	mov	r0, r4
  483170:	e3a01000 	mov	r1, #0	; 0x0
  483174:	e8bd4070 	pop	{r4, r5, r6, lr}
  483178:	eaffffcc 	b	4830b0 <_ZN6Script5resetENS_6eStateE>
  48317c:	e5902008 	ldr	r2, [r0, #8]
  483180:	e5903004 	ldr	r3, [r0, #4]
  483184:	e1520003 	cmp	r2, r3
  483188:	0a000001 	beq	483194 <_ZN6Script6rewindEib+0xb4>
  48318c:	e3520000 	cmp	r2, #0	; 0x0
  483190:	aaffffdb 	bge	483104 <_ZN6Script6rewindEib+0x24>
  483194:	e2432001 	sub	r2, r3, #1	; 0x1
  483198:	e5842008 	str	r2, [r4, #8]
  48319c:	eaffffd6 	b	4830fc <_ZN6Script6rewindEib+0x1c>
