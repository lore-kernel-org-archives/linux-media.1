Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816175;
	b=fwfbkgVVrps/QXoDWCHwe0gmSm7AyrIQoxYq6iWhD0Q7oA6ElA66oFcsjR/TucGrjkKf
	 TnuwbIiRWDop9fpkBwNA4oEl0y0H/dDuiraamQT7rpjISZEEPx5OcX1P4FW9PjZopjj5T
	 yHFK7pzDGeS0t+qjrXthk/StmnqEnpXMjRXFVfKxWtKKzr7GeYyWWottN9LXlPaP7/hzm
	 MOtX61uWT6FWxPCQs13VH4uoVddXLbxGJj0sskvvZQONm/6cCVIu7BuXMkZw/g3eEba0g
	 B1ILKzfARjaZB1EVzS80RKOj/iimMrf0Viyhg2F2vXcmfuxAj7Iml1O5AwbHPQOLblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816175;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 X-PGP-Key:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=R2IR7hiXdCofx2uLcq47E5pY5f2HAqFbWl6RDz9Fcbk=;
	b=z6CDHYmIR0R02cydIgF/JKnFA8wMryuqapgEDdrjLKqnCQQshBucs5wRagu3hlpCSjER
	 k88T+qo6fyDtsODcrZJ8QLDC4ZXSL5rEu/GhYaNCKdusRWDeTLqfTDLPFsB6qqOE2zGs8
	 fU3JZGNNL8MS4lSrrrTH48YT0yegTAGqTZTedzw2xhTs81OfO/VRgvjZsKN+4IPf+4tWl
	 QeykKK6b5z3uad7XjFJR5nZVtJ5vLMRqc1ymmcUagRPgtoMSghv0N5E4toiQPVMJEvWSD
	 dqFpNXjz61XEUiEz6j26Wgkw6Q0GzZaFXIB0Cp7MVwTv9chJgzlQ2jMcEnrnS3eXJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q+IDzfou;
	arc=none smtp.remote-ip=91.218.175.84
Received: from mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723D0606A32D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 11:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q+IDzfou
X-Envelope-To: linux-media@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UGcIM7gIySP8TX9MMuh9gzL90S6BZjCKp3+Gy8aWoKw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796816172; v=1; x=1797420972;
 b=Q+IDzfouFCdb6coaF9xaNp8EW+4HUH6KIm0egMlvLQ3eRRlHnI63hax8SaZR+3L1VZUYRYjj
 EVTa8nkm/cyuBEMP28dHo8mSZWwRXYbhx06+JXC9nOYnC+KTn8MXYt1N099QUnxv09StDcxpWTf
 CUee1UsliQJei3kFyuYBJ20I=
X-Envelope-To: linux-media@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e175027cffd7abd9;
	Wed, 09 Dec 2026 11:36:12 +0000
X-Mizu-Trace-ID: e175027cffd7abd9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 17:06:07 +0530
From: Jai Luthra <jai.luthra@linux.dev>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Yemike Abhilash Chandra <y-abhilashchandra@ti.com>, Pratyush Yadav <p.yadav@ti.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Rishikesh Donadkar <r-donadkar@ti.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: ti: j721e-csi2rx: Stop DMA on failure in
 sd_enable_streams()
Message-ID: <axk8wCmvNs-W7B6o@freya>
X-PGP-Key: http://jailuthra.in/files/public-key.asc
References: <20261104-j721e-csi2rx-crash-sd-enable-streams-v1-1-b77ee38c8dcf@kernel.org>
 <xhkdbzeuezsgo.fsf@mkorpers-koolstof.csb>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sgbqukwahawa7qpo"
Content-Disposition: inline
In-Reply-To: <xhkdbzeuezsgo.fsf@mkorpers-koolstof.csb>


--sgbqukwahawa7qpo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] media: ti: j721e-csi2rx: Stop DMA on failure in
 sd_enable_streams()
MIME-Version: 1.0

Hi Mattijs,

On Wed, Dec 09, 2026 at 10:57:59AM +0100, Mattijs Korpershoek wrote:
> Hi Jai,
>=20
> On Wed, Nov 04, 2026 at 16:24, Mattijs Korpershoek <mkorpershoek@kernel.o=
rg> wrote:
>=20
> > ti_csi2rx_sd_enable_streams() configures some hardware
> > resources (PIX_RST and shim). It also marks the DMA as active.
> >
> > When v4l2_subdev_enable_streams() fails in that function, an early
> > return is done without cleaning up these resources.
> > This crashes the kernel when the buffer gets unmapped later:
> >
> > Unable to start streaming: Link has been severed (67).
> > [ 4492.749621] Unable to handle kernel paging request at virtual addres=
s fffffdffd829c388
> > [ 4492.762081] Mem abort info:
> > [ 4492.764862]   ESR =3D 0x0000000096000006
> > [ 4492.768606]   EC =3D 0x25: DABT (current EL), IL =3D 32 bits
> > [ 4492.773913]   SET =3D 0, FnV =3D 0
> > [ 4492.776956]   EA =3D 0, S1PTW =3D 0
> > [ 4492.780090]   FSC =3D 0x06: level 2 translation fault
> > [ 4492.784959] Data abort info:
> > [ 4492.787835]   ISV =3D 0, ISS =3D 0x00000006, ISS2 =3D 0x00000000
> > [ 4492.793311]   CM =3D 0, WnR =3D 0, TnD =3D 0, TagAccess =3D 0
> > [ 4492.798359]   GCS =3D 0, Overlay =3D 0, DirtyBit =3D 0, Xs =3D 0
> > [ 4492.803663] swapper pgtable: 4k pages, 48-bit VAs, pgdp=3D0000000c58=
227000
> > [ 4492.810358] [fffffdffd829c388] pgd=3D0000000000000000, p4d=3D1000000=
ffbf4f403, pud=3D1000000ffbf4e403, pmd=3D0000000000000000
> > [ 4492.820959] Internal error: Oops: 0000000096000006 [#1]  SMP
> > [ 4492.826602] Modules linked in: imx219 v4l2_cci ds90ub953 mux_gpio j7=
21e_csi2rx ds90ub960 cdns_csi2rx wave5 videobuf2_dma_contig videobuf2_memop=
s v4l2_fwnode v4l2_mem2mem videobuf2_v4l2 videobuf2_common v4l2_async at24 =
m_can_platform videodev k3_j72xx_bandgap ti_k3_dsp_remoteproc mc m_can can_=
dev mc_evbase i2c_atr
> > onboard_usb_dev fuse zram zsmalloc rpmsg_ctrl rpmsg_char cdns display_c=
onnector omap_hwspinlock ti_k3_r5_remoteproc phy_can_transceiver tidss ti_k=
3_common omap_mailbox drm_client_lib drm_dma_helper cdns_mhdp8546 ti_tfp410=
 drm_display_helper drm_kms_helper cec sa2ul cdns_dphy_rx drm cdns3_ti rti_=
wdt drm_panel_orientat
> > ion_quirks backlight dm_mirror dm_region_hash dm_log dm_mod
> > [ 4492.887132] CPU: 3 UID: 0 PID: 1457 Comm: yavta Not tainted 7.2.0-rc=
1-00371-g40ef2669cb4a #86 PREEMPT
> > [ 4492.896417] Hardware name: ti Texas Instruments AM69 SK/Texas Instru=
ments AM69 SK, BIOS 2027.01-rc1-00132-gee9fc27f2a2a 01/01/2027
> > [ 4492.908128] pstate: 80000005 (Nzcv daif -PAN -UAO -TCO -DIT -SSBS BT=
YPE=3D--)
> > [ 4492.915071] pc : __zap_vma_range+0x5c8/0x1500
> > [ 4492.919427] lr : __zap_vma_range+0x5bc/0x1500
> > [ 4492.923770] sp : ffff800087c438e0
> > [ 4492.927070] x29: ffff800087c439e0 x28: ffff800087c43aa8 x27: 0000fff=
fb720c000
> > [ 4492.934189] x26: ffff00080dfd2060 x25: fffffdffd829c380 x24: ffff000=
80dfd2060
> > [ 4492.941307] x23: 000000068a70efc3 x22: 0000ffffb720c000 x21: 0000000=
000000000
> > [ 4492.948427] x20: ffff800087c43a58 x19: 0000ffffb72f9000 x18: 0000000=
000000000
> > [ 4492.955545] x17: 0000000000000000 x16: 0000000000000000 x15: 0000fff=
fb72f9000
> > [ 4492.962663] x14: 0000000000000000 x13: 0000ffffb7eacfff x12: 0000fff=
fb70fe000
> > [ 4492.969781] x11: 0000ffffb7ea1fff x10: 0000ffffb7e9ffff x9 : 0000fff=
fb7ed9fff
> > [ 4492.976899] x8 : ffff800087c43b28 x7 : 0000000000000000 x6 : ffff000=
80a621dc8
> > [ 4492.984018] x5 : 0000ffffb720c000 x4 : 0000000000ffffff x3 : 0000000=
0000000ed
> > [ 4492.991137] x2 : 000000068a70efc3 x1 : ffffc1ffc0000000 x0 : fffffdf=
fd829c380
> > [ 4492.998255] Call trace:
> > [ 4493.000690]  __zap_vma_range+0x5c8/0x1500 (P)
> > [ 4493.005035]  unmap_vmas+0x54/0x11c
> > [ 4493.008426]  unmap_region+0x84/0xe0
> > [ 4493.011903]  vms_complete_munmap_vmas+0xec/0x1e0
> > [ 4493.016506]  do_vmi_align_munmap+0x164/0x1a0
> > [ 4493.020761]  do_vmi_munmap+0xa8/0x160
> > [ 4493.024411]  __vm_munmap+0xa8/0x130
> > [ 4493.027887]  __arm64_sys_munmap+0x20/0x3c
> > [ 4493.031883]  invoke_syscall.constprop.0+0x40/0x108
> > [ 4493.036662]  el0_svc_common.constprop.0+0x38/0xd8
> > [ 4493.041351]  do_el0_svc+0x1c/0x28
> > [ 4493.044653]  el0_svc+0x20/0x78
> > [ 4493.047700]  el0t_64_sync_handler+0xa0/0xe4
> > [ 4493.051870]  el0t_64_sync+0x198/0x19c
> > [ 4493.055522] Code: 97fffe63 b94013e3 aa0003f9 b4002d40 (f9400400)
> > [ 4493.061597] ---[ end trace 0000000000000000 ]---
> > [ 4493.066226] note: yavta[1457] exited with preempt_count 1
> > [ 4493.071790] ------------[ cut here ]------------
> >
> > Implement proper clean-up on error handling to avoid this crash.
> > Also fix the error handling for media_entity_remote_source_pad_unique().
> >
> > Fixes: 3ed9c0a1fdba ("media: ti: j721e-csi2rx: add multistream support")
> > Signed-off-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
>=20
> As you are listed as a maintainer for this driver, do you have any
> feedback on this patch?
>=20
> I understand that times are busy.
>=20

Sorry, this got lost in my inbox, the fix LGTM.

Reviewed-by: Jai Luthra <jai.luthra@linux.dev>

> Thank you for your time.
>=20
> Regards
> Mattijs
>=20

Thanks,
    Jai

--sgbqukwahawa7qpo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEETeDYGOXVdejUWq/FQ96R+SSacUUFAmsZPSYACgkQQ96R+SSa
cUVZIQ//dsNQDRnCljjisCAFh93h2FPc7tOFkxrSMQEvUtlS7h/XWUvlfnsOqCnZ
Il8dxVFYI/55M3BRwCFA1Q5cxaX9HnuiVgoRbmevXdZCovclboGOo3Se089Yjf2L
6BvtgSbDikUxBrntslcartyuhWALVUECoJ78eYTqSXaPhmcqS97XQevViS4o9kxa
j0AgsXUZvDb8XjFj/IAgeP/zENQortd8Tc0dkqauSitRhOyD+g2AqXjDXLigH8Qb
7FyGyZi+PSERsnI5CywCIRRwp0ziUwhmFh1U6gTdB4R56EPM/+2ycqWex6cP0Ujt
JgWIsJIAP0pSoYGIJVvvyjUfQ/UVL4TI/7zDRNoHDwzr38JLoo/8qSmNqTp5obhH
yJMG4/36u7WUZOjgWr4gDnKsQJfVntPcHJGGPTMr2WjCk4F4mPJisJo6rO6rnd6t
e79z93cMhAKmkLV/SHycpnY00lhUI1AuKFh/betI5qm+I5E1ecdtvx6Dlm1pfTz1
xRQiYYfjRJ2lCijxIGRhOWO9u6riYsbHMmx0e3iawIYp6aE0sfivB3v35Q+VF2oS
/BS8PG2tk7QFC1xohgCR0Zrk2K1jWmA83yTqpGwO+32SEWsx22C7iQBrgXVKpwsW
xuKKiRX0S94vVYjuAgoR8TCsk5wAwOt4KrrbSyC8bN73aVJibJ8=
=N1Ys
-----END PGP SIGNATURE-----

--sgbqukwahawa7qpo--
