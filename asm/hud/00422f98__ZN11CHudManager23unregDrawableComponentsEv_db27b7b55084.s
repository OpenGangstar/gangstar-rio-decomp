/* _ZN11CHudManager23unregDrawableComponentsEv
 * CHudManager::unregDrawableComponents()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10422
 * Address: 0x00422f98  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 10422
 * Status: analysis listing
 */

00422f98 <_ZN11CHudManager23unregDrawableComponentsEv>:
  422f98:	e92d4070 	push	{r4, r5, r6, lr}
  422f9c:	e5903100 	ldr	r3, [r0, #256]
  422fa0:	e5902104 	ldr	r2, [r0, #260]
  422fa4:	e1a05000 	mov	r5, r0
  422fa8:	e59f10fc 	ldr	r1, [pc, #252]	; 4230ac <_ZN11CHudManager23unregDrawableComponentsEv+0x114>
  422fac:	e0632002 	rsb	r2, r3, r2
  422fb0:	e79f1001 	ldr	r1, [pc, r1]
  422fb4:	e1b02122 	lsrs	r2, r2, #2
  422fb8:	e5916000 	ldr	r6, [r1]
  422fbc:	0a00000c 	beq	422ff4 <_ZN11CHudManager23unregDrawableComponentsEv+0x5c>
  422fc0:	e3a04000 	mov	r4, #0	; 0x0
  422fc4:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  422fc8:	e1a00006 	mov	r0, r6
  422fcc:	e2844001 	add	r4, r4, #1	; 0x1
  422fd0:	e3530000 	cmp	r3, #0	; 0x0
  422fd4:	e2831004 	add	r1, r3, #4	; 0x4
  422fd8:	01a01003 	moveq	r1, r3
  422fdc:	ebfdd62c 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  422fe0:	e5953100 	ldr	r3, [r5, #256]
  422fe4:	e5952104 	ldr	r2, [r5, #260]
  422fe8:	e0632002 	rsb	r2, r3, r2
  422fec:	e1540142 	cmp	r4, r2, asr #2
  422ff0:	3afffff3 	bcc	422fc4 <_ZN11CHudManager23unregDrawableComponentsEv+0x2c>
  422ff4:	e59510cc 	ldr	r1, [r5, #204]
  422ff8:	e1a00006 	mov	r0, r6
  422ffc:	e3510000 	cmp	r1, #0	; 0x0
  423000:	12811004 	addne	r1, r1, #4	; 0x4
  423004:	ebfdd622 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  423008:	e59510d4 	ldr	r1, [r5, #212]
  42300c:	e1a00006 	mov	r0, r6
  423010:	e3510000 	cmp	r1, #0	; 0x0
  423014:	12811004 	addne	r1, r1, #4	; 0x4
  423018:	ebfdd61d 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  42301c:	e59510d0 	ldr	r1, [r5, #208]
  423020:	e1a00006 	mov	r0, r6
  423024:	e3510000 	cmp	r1, #0	; 0x0
  423028:	12811004 	addne	r1, r1, #4	; 0x4
  42302c:	ebfdd618 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  423030:	e59510d8 	ldr	r1, [r5, #216]
  423034:	e1a00006 	mov	r0, r6
  423038:	e3510000 	cmp	r1, #0	; 0x0
  42303c:	12811004 	addne	r1, r1, #4	; 0x4
  423040:	ebfdd613 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  423044:	e59510dc 	ldr	r1, [r5, #220]
  423048:	e1a00006 	mov	r0, r6
  42304c:	e3510000 	cmp	r1, #0	; 0x0
  423050:	12811004 	addne	r1, r1, #4	; 0x4
  423054:	ebfdd60e 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  423058:	e59510e4 	ldr	r1, [r5, #228]
  42305c:	e1a00006 	mov	r0, r6
  423060:	e3510000 	cmp	r1, #0	; 0x0
  423064:	12811004 	addne	r1, r1, #4	; 0x4
  423068:	ebfdd609 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  42306c:	e59510f0 	ldr	r1, [r5, #240]
  423070:	e1a00006 	mov	r0, r6
  423074:	e3510000 	cmp	r1, #0	; 0x0
  423078:	12811004 	addne	r1, r1, #4	; 0x4
  42307c:	ebfdd604 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  423080:	e59510e0 	ldr	r1, [r5, #224]
  423084:	e1a00006 	mov	r0, r6
  423088:	e3510000 	cmp	r1, #0	; 0x0
  42308c:	12811004 	addne	r1, r1, #4	; 0x4
  423090:	ebfdd5ff 	bl	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  423094:	e59510f4 	ldr	r1, [r5, #244]
  423098:	e1a00006 	mov	r0, r6
  42309c:	e3510000 	cmp	r1, #0	; 0x0
  4230a0:	12811004 	addne	r1, r1, #4	; 0x4
  4230a4:	e8bd4070 	pop	{r4, r5, r6, lr}
  4230a8:	eafdd5f9 	b	398894 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  4230ac:	00a66cd4 	.word	0x00a66cd4
