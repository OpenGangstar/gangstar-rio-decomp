/* _ZN13WeaponManager12setClipBonusER11WeaponInfosf
 * WeaponManager::setClipBonus(WeaponInfos&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7286
 * Address: 0x0044b72c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 7286
 * Status: analysis listing
 */

0044b72c <_ZN13WeaponManager12setClipBonusER11WeaponInfosf>:
  44b72c:	ee072a10 	fmsr	s14, r2
  44b730:	eeb57ac0 	fcmpezs	s14
  44b734:	e581212c 	str	r2, [r1, #300]
  44b738:	eef1fa10 	fmstat
  44b73c:	ca000008 	bgt	44b764 <_ZN13WeaponManager12setClipBonusER11WeaponInfosf+0x38>
  44b740:	e3a03000 	mov	r3, #0	; 0x0
  44b744:	e1a00003 	mov	r0, r3
  44b748:	e7912003 	ldr	r2, [r1, r3]
  44b74c:	e2833004 	add	r3, r3, #4	; 0x4
  44b750:	e3520000 	cmp	r2, #0	; 0x0
  44b754:	15820090 	strne	r0, [r2, #144]
  44b758:	e35300b0 	cmp	r3, #176	; 0xb0
  44b75c:	1afffff9 	bne	44b748 <_ZN13WeaponManager12setClipBonusER11WeaponInfosf+0x1c>
  44b760:	e12fff1e 	bx	lr
  44b764:	e3a03000 	mov	r3, #0	; 0x0
  44b768:	eddf6a12 	flds	s13, [pc, #72]
  44b76c:	e7912003 	ldr	r2, [r1, r3]
  44b770:	e2833004 	add	r3, r3, #4	; 0x4
  44b774:	e3520000 	cmp	r2, #0	; 0x0
  44b778:	0a00000b 	beq	44b7ac <_ZN13WeaponManager12setClipBonusER11WeaponInfosf+0x80>
  44b77c:	e592008c 	ldr	r0, [r2, #140]
  44b780:	e3500000 	cmp	r0, #0	; 0x0
  44b784:	da000008 	ble	44b7ac <_ZN13WeaponManager12setClipBonusER11WeaponInfosf+0x80>
  44b788:	e592c088 	ldr	ip, [r2, #136]
  44b78c:	e35c0000 	cmp	ip, #0	; 0x0
  44b790:	da000005 	ble	44b7ac <_ZN13WeaponManager12setClipBonusER11WeaponInfosf+0x80>
  44b794:	ee060a10 	fmsr	s12, r0
  44b798:	eef87ac6 	fsitos	s15, s12
  44b79c:	ee677a27 	fmuls	s15, s14, s15
  44b7a0:	eec77aa6 	fdivs	s15, s15, s13
  44b7a4:	eefd7ae7 	ftosizs	s15, s15
  44b7a8:	edc27a24 	fsts	s15, [r2, #144]
  44b7ac:	e35300b0 	cmp	r3, #176	; 0xb0
  44b7b0:	1affffed 	bne	44b76c <_ZN13WeaponManager12setClipBonusER11WeaponInfosf+0x40>
  44b7b4:	e12fff1e 	bx	lr
  44b7b8:	42c80000 	.word	0x42c80000
