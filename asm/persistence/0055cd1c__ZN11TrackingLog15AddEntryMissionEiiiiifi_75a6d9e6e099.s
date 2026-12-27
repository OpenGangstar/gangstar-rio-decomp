/* _ZN11TrackingLog15AddEntryMissionEiiiiifi
 * TrackingLog::AddEntryMission(int, int, int, int, int, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35160
 * Address: 0x0055cd1c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 35160
 * Status: analysis listing
 */

0055cd1c <_ZN11TrackingLog15AddEntryMissionEiiiiifi>:
  55cd1c:	e59fc0b8 	ldr	ip, [pc, #184]	; 55cddc <_ZN11TrackingLog15AddEntryMissionEiiiiifi+0xc0>
  55cd20:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55cd24:	e59f40b4 	ldr	r4, [pc, #180]	; 55cde0 <_ZN11TrackingLog15AddEntryMissionEiiiiifi+0xc4>
  55cd28:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55cd2c:	e08fc00c 	add	ip, pc, ip
  55cd30:	e1a07000 	mov	r7, r0
  55cd34:	e3e05000 	mvn	r5, #0	; 0x0
  55cd38:	e58d3018 	str	r3, [sp, #24]
  55cd3c:	e30335da 	movw	r3, #13786	; 0x35da
  55cd40:	e58d3004 	str	r3, [sp, #4]
  55cd44:	e3a06000 	mov	r6, #0	; 0x0
  55cd48:	e59d3050 	ldr	r3, [sp, #80]
  55cd4c:	e79c4004 	ldr	r4, [ip, r4]
  55cd50:	e59d0054 	ldr	r0, [sp, #84]
  55cd54:	e58d1010 	str	r1, [sp, #16]
  55cd58:	e58d2014 	str	r2, [sp, #20]
  55cd5c:	e284200c 	add	r2, r4, #12	; 0xc
  55cd60:	e58d301c 	str	r3, [sp, #28]
  55cd64:	e58d2034 	str	r2, [sp, #52]
  55cd68:	e58d600c 	str	r6, [sp, #12]
  55cd6c:	e58d5020 	str	r5, [sp, #32]
  55cd70:	e58d5024 	str	r5, [sp, #36]
  55cd74:	e58d5028 	str	r5, [sp, #40]
  55cd78:	ebfffbbe 	bl	55bc78 <_Z5mstosj>
  55cd7c:	eddd7a16 	flds	s15, [sp, #88]
  55cd80:	eefd7ae7 	ftosizs	s15, s15
  55cd84:	e59d305c 	ldr	r3, [sp, #92]
  55cd88:	e28d1004 	add	r1, sp, #4	; 0x4
  55cd8c:	e58d3028 	str	r3, [sp, #40]
  55cd90:	edcd7a09 	fsts	s15, [sp, #36]
  55cd94:	e58d0020 	str	r0, [sp, #32]
  55cd98:	e1a00007 	mov	r0, r7
  55cd9c:	ebfffccb 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55cda0:	e59d7034 	ldr	r7, [sp, #52]
  55cda4:	e247700c 	sub	r7, r7, #12	; 0xc
  55cda8:	e1570004 	cmp	r7, r4
  55cdac:	1a000001 	bne	55cdb8 <_ZN11TrackingLog15AddEntryMissionEiiiiifi+0x9c>
  55cdb0:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55cdb4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55cdb8:	e1a01005 	mov	r1, r5
  55cdbc:	e2870008 	add	r0, r7, #8	; 0x8
  55cdc0:	eb1c9c46 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55cdc4:	e1500006 	cmp	r0, r6
  55cdc8:	cafffff8 	bgt	55cdb0 <_ZN11TrackingLog15AddEntryMissionEiiiiifi+0x94>
  55cdcc:	e1a00007 	mov	r0, r7
  55cdd0:	e1a01006 	mov	r1, r6
  55cdd4:	ebf8bd69 	bl	38c380 <_Z10CustomFreePvi>
  55cdd8:	eafffff4 	b	55cdb0 <_ZN11TrackingLog15AddEntryMissionEiiiiifi+0x94>
  55cddc:	00928778 	.word	0x00928778
  55cde0:	000041b8 	.word	0x000041b8
