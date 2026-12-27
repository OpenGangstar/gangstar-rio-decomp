/* _ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable
 * Application::UnRegisterForDrawingOnHUD(IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2933
 * Address: 0x00398894  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 2933
 * Status: analysis listing
 */

00398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>:
  398894:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  398898:	e2513000 	subs	r3, r1, #0	; 0x0
  39889c:	e24dd008 	sub	sp, sp, #8	; 0x8
  3988a0:	e58d1004 	str	r1, [sp, #4]
  3988a4:	0a000026 	beq	398944 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0xb0>
  3988a8:	e3072aac 	movw	r2, #31404	; 0x7aac
  3988ac:	e2807b5e 	add	r7, r0, #96256	; 0x17800
  3988b0:	e3402001 	movt	r2, #1	; 0x1
  3988b4:	e2877fab 	add	r7, r7, #684	; 0x2ac
  3988b8:	e7904002 	ldr	r4, [r0, r2]
  3988bc:	e1540007 	cmp	r4, r7
  3988c0:	0a00001f 	beq	398944 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0xb0>
  3988c4:	e1a06007 	mov	r6, r7
  3988c8:	e28d8004 	add	r8, sp, #4	; 0x4
  3988cc:	ea000004 	b	3988e4 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x50>
  3988d0:	e1570005 	cmp	r7, r5
  3988d4:	e1a06004 	mov	r6, r4
  3988d8:	0a000012 	beq	398928 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x94>
  3988dc:	e59d3004 	ldr	r3, [sp, #4]
  3988e0:	e1a04005 	mov	r4, r5
  3988e4:	e5942008 	ldr	r2, [r4, #8]
  3988e8:	e5945000 	ldr	r5, [r4]
  3988ec:	e1520003 	cmp	r2, r3
  3988f0:	11a04006 	movne	r4, r6
  3988f4:	1afffff5 	bne	3988d0 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x3c>
  3988f8:	e2843008 	add	r3, r4, #8	; 0x8
  3988fc:	e1a00004 	mov	r0, r4
  398900:	e1580003 	cmp	r8, r3
  398904:	0afffff1 	beq	3988d0 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x3c>
  398908:	eb228aca 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  39890c:	e1a00004 	mov	r0, r4
  398910:	e3a01000 	mov	r1, #0	; 0x0
  398914:	e1a04006 	mov	r4, r6
  398918:	ebffce98 	bl	38c380 <_Z10CustomFreePvi>
  39891c:	e1570005 	cmp	r7, r5
  398920:	e1a06004 	mov	r6, r4
  398924:	1affffec 	bne	3988dc <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x48>
  398928:	e1540007 	cmp	r4, r7
  39892c:	0a000004 	beq	398944 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0xb0>
  398930:	e1a00004 	mov	r0, r4
  398934:	eb228abf 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  398938:	e1a00004 	mov	r0, r4
  39893c:	e3a01000 	mov	r1, #0	; 0x0
  398940:	ebffce8e 	bl	38c380 <_Z10CustomFreePvi>
  398944:	e28dd008 	add	sp, sp, #8	; 0x8
  398948:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
