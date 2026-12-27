/* _ZN6Script10skipInGameEi
 * Script::skipInGame(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31177
 * Address: 0x00483018  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 31177
 * Status: analysis listing
 */

00483018 <_ZN6Script10skipInGameEi>:
  483018:	e92d4010 	push	{r4, lr}
  48301c:	e9900006 	ldmib	r0, {r1, r2}
  483020:	e1a04000 	mov	r4, r0
  483024:	e1520001 	cmp	r2, r1
  483028:	08bd8010 	popeq	{r4, pc}
  48302c:	e3520000 	cmp	r2, #0	; 0x0
  483030:	b3a02000 	movlt	r2, #0	; 0x0
  483034:	b5802008 	strlt	r2, [r0, #8]
  483038:	e1520001 	cmp	r2, r1
  48303c:	aa000014 	bge	483094 <_ZN6Script10skipInGameEi+0x7c>
  483040:	e5943014 	ldr	r3, [r4, #20]
  483044:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  483048:	e2530000 	subs	r0, r3, #0	; 0x0
  48304c:	0a00000c 	beq	483084 <_ZN6Script10skipInGameEi+0x6c>
  483050:	e5933000 	ldr	r3, [r3]
  483054:	e1a0e00f 	mov	lr, pc
  483058:	e593f020 	ldr	pc, [r3, #32]
  48305c:	e350007d 	cmp	r0, #125	; 0x7d
  483060:	0a00000e 	beq	4830a0 <_ZN6Script10skipInGameEi+0x88>
  483064:	e5942008 	ldr	r2, [r4, #8]
  483068:	e5943014 	ldr	r3, [r4, #20]
  48306c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  483070:	e1a00003 	mov	r0, r3
  483074:	e5933000 	ldr	r3, [r3]
  483078:	e1a0e00f 	mov	lr, pc
  48307c:	e593f008 	ldr	pc, [r3, #8]
  483080:	e9940006 	ldmib	r4, {r1, r2}
  483084:	e2822001 	add	r2, r2, #1	; 0x1
  483088:	e5842008 	str	r2, [r4, #8]
  48308c:	e1510002 	cmp	r1, r2
  483090:	caffffea 	bgt	483040 <_ZN6Script10skipInGameEi+0x28>
  483094:	e2422001 	sub	r2, r2, #1	; 0x1
  483098:	e5842008 	str	r2, [r4, #8]
  48309c:	e8bd8010 	pop	{r4, pc}
  4830a0:	e5942008 	ldr	r2, [r4, #8]
  4830a4:	e2422001 	sub	r2, r2, #1	; 0x1
  4830a8:	e5842008 	str	r2, [r4, #8]
  4830ac:	e8bd8010 	pop	{r4, pc}
