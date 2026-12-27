/* _ZN11SideMission11updateTimerEi
 * SideMission::updateTimer(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28991
 * Address: 0x0047c854  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28991
 * Status: analysis listing
 */

0047c854 <_ZN11SideMission11updateTimerEi>:
  47c854:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  47c858:	e590c00c 	ldr	ip, [r0, #12]
  47c85c:	e34f3fff 	movt	r3, #65535	; 0xffff
  47c860:	e15c0003 	cmp	ip, r3
  47c864:	012fff1e 	bxeq	lr
  47c868:	e061c00c 	rsb	ip, r1, ip
  47c86c:	e580c00c 	str	ip, [r0, #12]
  47c870:	e35c0000 	cmp	ip, #0	; 0x0
  47c874:	c12fff1e 	bxgt	lr
  47c878:	e3a03002 	mov	r3, #2	; 0x2
  47c87c:	e3a01001 	mov	r1, #1	; 0x1
  47c880:	e5803014 	str	r3, [r0, #20]
  47c884:	eafffe77 	b	47c268 <_ZN11SideMission4stopEb>
