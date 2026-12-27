/* _ZN7MenuMgr15AddTrackingSpotEP11LevelObject
 * MenuMgr::AddTrackingSpot(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20061
 * Address: 0x00455904  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20061
 * Status: analysis listing
 */

00455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>:
  455904:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  455908:	e1a05000 	mov	r5, r0
  45590c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  455910:	e1a04000 	mov	r4, r0
  455914:	e5b530fc 	ldr	r3, [r5, #252]!
  455918:	e1530005 	cmp	r3, r5
  45591c:	0a000006 	beq	45593c <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject+0x38>
  455920:	e5932008 	ldr	r2, [r3, #8]
  455924:	e1510002 	cmp	r1, r2
  455928:	0a000003 	beq	45593c <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject+0x38>
  45592c:	e5933000 	ldr	r3, [r3]
  455930:	e1550003 	cmp	r5, r3
  455934:	1afffff9 	bne	455920 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject+0x1c>
  455938:	e1a03005 	mov	r3, r5
  45593c:	e1550003 	cmp	r5, r3
  455940:	0a000001 	beq	45594c <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject+0x48>
  455944:	e28dd00c 	add	sp, sp, #12	; 0xc
  455948:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  45594c:	e1a00001 	mov	r0, r1
  455950:	e58d1004 	str	r1, [sp, #4]
  455954:	ebfdd4d4 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  455958:	e59470ec 	ldr	r7, [r4, #236]
  45595c:	e1a06000 	mov	r6, r0
  455960:	e3a00018 	mov	r0, #24	; 0x18
  455964:	ebfcda7f 	bl	38c368 <_Z11CustomAllocj>
  455968:	e59d1004 	ldr	r1, [sp, #4]
  45596c:	e3700008 	cmn	r0, #8	; 0x8
  455970:	15801008 	strne	r1, [r0, #8]
  455974:	13a03000 	movne	r3, #0	; 0x0
  455978:	15807010 	strne	r7, [r0, #16]
  45597c:	15803014 	strne	r3, [r0, #20]
  455980:	e1a01005 	mov	r1, r5
  455984:	1580600c 	strne	r6, [r0, #12]
  455988:	eb1f96a4 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  45598c:	e59430ec 	ldr	r3, [r4, #236]
  455990:	e2833001 	add	r3, r3, #1	; 0x1
  455994:	e58430ec 	str	r3, [r4, #236]
  455998:	eaffffe9 	b	455944 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject+0x40>
