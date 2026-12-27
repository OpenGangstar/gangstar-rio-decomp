/* _ZN18AchievementManager20recordRadioListeningEij
 * AchievementManager::recordRadioListening(int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15306
 * Address: 0x0045ea18  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15306
 * Status: analysis listing
 */

0045ea18 <_ZN18AchievementManager20recordRadioListeningEij>:
  45ea18:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45ea1c:	e3510004 	cmp	r1, #4	; 0x4
  45ea20:	908ff101 	addls	pc, pc, r1, lsl #2
  45ea24:	ea000006 	b	45ea44 <_ZN18AchievementManager20recordRadioListeningEij+0x2c>
  45ea28:	ea000003 	b	45ea3c <_ZN18AchievementManager20recordRadioListeningEij+0x24>
  45ea2c:	ea00002e 	b	45eaec <_ZN18AchievementManager20recordRadioListeningEij+0xd4>
  45ea30:	ea000030 	b	45eaf8 <_ZN18AchievementManager20recordRadioListeningEij+0xe0>
  45ea34:	ea000032 	b	45eb04 <_ZN18AchievementManager20recordRadioListeningEij+0xec>
  45ea38:	ea000028 	b	45eae0 <_ZN18AchievementManager20recordRadioListeningEij+0xc8>
  45ea3c:	e3a0104d 	mov	r1, #77	; 0x4d
  45ea40:	eb0007a1 	bl	4608cc <_ZN18AchievementManager12increaseStatEii>
  45ea44:	e59f30c4 	ldr	r3, [pc, #196]	; 45eb10 <_ZN18AchievementManager20recordRadioListeningEij+0xf8>
  45ea48:	e79f4003 	ldr	r4, [pc, r3]
  45ea4c:	e5940000 	ldr	r0, [r4]
  45ea50:	e2800ead 	add	r0, r0, #2768	; 0xad0
  45ea54:	e2800004 	add	r0, r0, #4	; 0x4
  45ea58:	ebfffbde 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45ea5c:	e1a07000 	mov	r7, r0
  45ea60:	e5940000 	ldr	r0, [r4]
  45ea64:	e2800eaf 	add	r0, r0, #2800	; 0xaf0
  45ea68:	e2800008 	add	r0, r0, #8	; 0x8
  45ea6c:	ebfffbd9 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45ea70:	e1a08000 	mov	r8, r0
  45ea74:	e5940000 	ldr	r0, [r4]
  45ea78:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  45ea7c:	e280000c 	add	r0, r0, #12	; 0xc
  45ea80:	ebfffbd4 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45ea84:	e1a06000 	mov	r6, r0
  45ea88:	e5940000 	ldr	r0, [r4]
  45ea8c:	e2800d2d 	add	r0, r0, #2880	; 0xb40
  45ea90:	ebfffbd0 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45ea94:	e1a05000 	mov	r5, r0
  45ea98:	e5940000 	ldr	r0, [r4]
  45ea9c:	e2800eb6 	add	r0, r0, #2912	; 0xb60
  45eaa0:	e2800004 	add	r0, r0, #4	; 0x4
  45eaa4:	ebfffbcb 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45eaa8:	e0883007 	add	r3, r8, r7
  45eaac:	e0833006 	add	r3, r3, r6
  45eab0:	e3082889 	movw	r2, #34953	; 0x8889
  45eab4:	e0833005 	add	r3, r3, r5
  45eab8:	e5941000 	ldr	r1, [r4]
  45eabc:	e3482888 	movt	r2, #34952	; 0x8888
  45eac0:	e0833000 	add	r3, r3, r0
  45eac4:	e2810ff3 	add	r0, r1, #972	; 0x3cc
  45eac8:	e0c21392 	smull	r1, r2, r2, r3
  45eacc:	e1a0cfc3 	asr	ip, r3, #31
  45ead0:	e0823003 	add	r3, r2, r3
  45ead4:	e06c12c3 	rsb	r1, ip, r3, asr #5
  45ead8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  45eadc:	eafffbc2 	b	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  45eae0:	e3a01051 	mov	r1, #81	; 0x51
  45eae4:	eb000778 	bl	4608cc <_ZN18AchievementManager12increaseStatEii>
  45eae8:	eaffffd5 	b	45ea44 <_ZN18AchievementManager20recordRadioListeningEij+0x2c>
  45eaec:	e3a0104e 	mov	r1, #78	; 0x4e
  45eaf0:	eb000775 	bl	4608cc <_ZN18AchievementManager12increaseStatEii>
  45eaf4:	eaffffd2 	b	45ea44 <_ZN18AchievementManager20recordRadioListeningEij+0x2c>
  45eaf8:	e3a0104f 	mov	r1, #79	; 0x4f
  45eafc:	eb000772 	bl	4608cc <_ZN18AchievementManager12increaseStatEii>
  45eb00:	eaffffcf 	b	45ea44 <_ZN18AchievementManager20recordRadioListeningEij+0x2c>
  45eb04:	e3a01050 	mov	r1, #80	; 0x50
  45eb08:	eb00076f 	bl	4608cc <_ZN18AchievementManager12increaseStatEii>
  45eb0c:	eaffffcc 	b	45ea44 <_ZN18AchievementManager20recordRadioListeningEij+0x2c>
  45eb10:	00a28f60 	.word	0x00a28f60
