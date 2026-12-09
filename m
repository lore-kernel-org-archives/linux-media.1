Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816842;
	b=K0fIW/t68KrIhj9Y92EVHaigh7+LMILU5WIOjsFsPkjlnhiFc9Sb/s8K6S6rdR6m6qHD
	 Oa9JH1682KSkTactg+7t1l4MfrKkE+cAQG08p5I6iOpKcCkODppaQI/3eYTcIQ61S40KU
	 IVZDwZnjzcnTg896qKLNkLuhm1pGYGGdY5AyatJOjAgUbOtiPie29Bl2KizDd0vxSHYAC
	 O3CbDy8QrysJnobamieBRkshf5GbTyeJK2QzHMaBcJ1iocikUWwCNowJ3vkHFt8e+ezmr
	 q67JMeIpOEaroe0XEJ3suUuDoosygxWmWfguO6xYTo+8jiC5LkVGTW0Un9FhhokijiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816842;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 X-PGP-Key:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OgbYUR0g2/GqFKs2SJPI/i+Mjkm6068GjLiflTGNn0k=;
	b=cW+kdiWu9tlEH89aXFEbDo4mInw22UirxPQMsihowNCac/c8l2yBPfqRTrYGiqZ82ilR
	 pKirWjPr91el3mAqRSnG9eRqZ3JqQYt7c+wlOvU2fJF7Odc0JH1JWweZXHJLAyjIoUSa1
	 YEcWW6gh5muCssrwCc+NL38j2fg4UXrTVH8CEH/yxjWpkuM7/MpFmejHPrYM6TANfiHed
	 aw3EgSBCWLxjp2XaRER9HpjOfBTbNgdDg3AXOLAspmEMo3XPs8JaQL4JreqppF+REWcPx
	 a2OhAc0D2jck+pYVpmMQ3gYnWj35oBUBCBBO05CvkZkL8ndvjJkP1W815XtmOzv3x7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vbuFTEME;
	arc=none smtp.remote-ip=91.218.175.79
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57440606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 11:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57440606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vbuFTEME
X-Envelope-To: linux-media@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1kogEVhsU4lIoOWM9te6L7dUqlDRrswuhzHwq0wJLhE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796816839; v=1; x=1797421639;
 b=vbuFTEMEtcjonsoS5dxfaHg376SE/R5CR33/HI6rn4LRaITt9UgUbzv0llLWjpdsRS18gsGU
 pD297TFkAMRpq3nRE2cPNY9wYGVJy/K5NMyJQZZa9J3oJMs5o3hLZ80FwJo00vYLX4q2bs3/oTk
 KCanjkfOdfhvQqMqPmU9fHAU=
X-Envelope-To: linux-media@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e960cdb693228a1c;
	Wed, 09 Dec 2026 11:47:19 +0000
X-Mizu-Trace-ID: e960cdb693228a1c
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 17:17:12 +0530
From: Jai Luthra <jai.luthra@linux.dev>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Yemike Abhilash Chandra <y-abhilashchandra@ti.com>, Pratyush Yadav <p.yadav@ti.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Rishikesh Donadkar <r-donadkar@ti.com>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: ti: j721e-csi2rx: Stop DMA on failure in
 sd_enable_streams()
Message-ID: <axk_hvHr7LwgxW9o@freya>
X-PGP-Key: http://jailuthra.in/files/public-key.asc
References: <20261104-j721e-csi2rx-crash-sd-enable-streams-v1-1-b77ee38c8dcf@kernel.org>
 <xhkdbzeuezsgo.fsf@mkorpers-koolstof.csb>
 <axk8wCmvNs-W7B6o@freya>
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
	protocol="application/pgp-signature"; boundary="6pwyt4ofqtfsndjk"
Content-Disposition: inline
In-Reply-To: <axk8wCmvNs-W7B6o@freya>


--6pwyt4ofqtfsndjk
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] media: ti: j721e-csi2rx: Stop DMA on failure in
 sd_enable_streams()
MIME-Version: 1.0

Hi Sakari, Mattijs,

On Wed, Dec 09, 2026 at 05:06:12PM +0530, Jai Luthra wrote:
> Hi Mattijs,
>=20
> On Wed, Dec 09, 2026 at 10:57:59AM +0100, Mattijs Korpershoek wrote:
> > Hi Jai,
> >=20
> > On Wed, Nov 04, 2026 at 16:24, Mattijs Korpershoek <mkorpershoek@kernel=
=2Eorg> wrote:
> >=20
> > > ti_csi2rx_sd_enable_streams() configures some hardware
> > > resources (PIX_RST and shim). It also marks the DMA as active.
> > >
> > > When v4l2_subdev_enable_streams() fails in that function, an early
> > > return is done without cleaning up these resources.
> > > This crashes the kernel when the buffer gets unmapped later:
> > >
> > > Unable to start streaming: Link has been severed (67).
> > > [ 4492.749621] Unable to handle kernel paging request at virtual addr=
ess fffffdffd829c388
> > > [ 4492.762081] Mem abort info:
> > > [ 4492.764862]   ESR =3D 0x0000000096000006
> > > [ 4492.768606]   EC =3D 0x25: DABT (current EL), IL =3D 32 bits
> > > [ 4492.773913]   SET =3D 0, FnV =3D 0
> > > [ 4492.776956]   EA =3D 0, S1PTW =3D 0
> > > [ 4492.780090]   FSC =3D 0x06: level 2 translation fault
> > > [ 4492.784959] Data abort info:
> > > [ 4492.787835]   ISV =3D 0, ISS =3D 0x00000006, ISS2 =3D 0x00000000
> > > [ 4492.793311]   CM =3D 0, WnR =3D 0, TnD =3D 0, TagAccess =3D 0
> > > [ 4492.798359]   GCS =3D 0, Overlay =3D 0, DirtyBit =3D 0, Xs =3D 0
> > > [ 4492.803663] swapper pgtable: 4k pages, 48-bit VAs, pgdp=3D0000000c=
58227000
> > > [ 4492.810358] [fffffdffd829c388] pgd=3D0000000000000000, p4d=3D10000=
00ffbf4f403, pud=3D1000000ffbf4e403, pmd=3D0000000000000000
> > > [ 4492.820959] Internal error: Oops: 0000000096000006 [#1]  SMP
> > > [ 4492.826602] Modules linked in: imx219 v4l2_cci ds90ub953 mux_gpio =
j721e_csi2rx ds90ub960 cdns_csi2rx wave5 videobuf2_dma_contig videobuf2_mem=
ops v4l2_fwnode v4l2_mem2mem videobuf2_v4l2 videobuf2_common v4l2_async at2=
4 m_can_platform videodev k3_j72xx_bandgap ti_k3_dsp_remoteproc mc m_can ca=
n_dev mc_evbase i2c_atr
> > > onboard_usb_dev fuse zram zsmalloc rpmsg_ctrl rpmsg_char cdns display=
_connector omap_hwspinlock ti_k3_r5_remoteproc phy_can_transceiver tidss ti=
_k3_common omap_mailbox drm_client_lib drm_dma_helper cdns_mhdp8546 ti_tfp4=
10 drm_display_helper drm_kms_helper cec sa2ul cdns_dphy_rx drm cdns3_ti rt=
i_wdt drm_panel_orientat
> > > ion_quirks backlight dm_mirror dm_region_hash dm_log dm_mod
> > > [ 4492.887132] CPU: 3 UID: 0 PID: 1457 Comm: yavta Not tainted 7.2.0-=
rc1-00371-g40ef2669cb4a #86 PREEMPT
> > > [ 4492.896417] Hardware name: ti Texas Instruments AM69 SK/Texas Inst=
ruments AM69 SK, BIOS 2027.01-rc1-00132-gee9fc27f2a2a 01/01/2027
> > > [ 4492.908128] pstate: 80000005 (Nzcv daif -PAN -UAO -TCO -DIT -SSBS =
BTYPE=3D--)
> > > [ 4492.915071] pc : __zap_vma_range+0x5c8/0x1500
> > > [ 4492.919427] lr : __zap_vma_range+0x5bc/0x1500
> > > [ 4492.923770] sp : ffff800087c438e0
> > > [ 4492.927070] x29: ffff800087c439e0 x28: ffff800087c43aa8 x27: 0000f=
fffb720c000
> > > [ 4492.934189] x26: ffff00080dfd2060 x25: fffffdffd829c380 x24: ffff0=
0080dfd2060
> > > [ 4492.941307] x23: 000000068a70efc3 x22: 0000ffffb720c000 x21: 00000=
00000000000
> > > [ 4492.948427] x20: ffff800087c43a58 x19: 0000ffffb72f9000 x18: 00000=
00000000000
> > > [ 4492.955545] x17: 0000000000000000 x16: 0000000000000000 x15: 0000f=
fffb72f9000
> > > [ 4492.962663] x14: 0000000000000000 x13: 0000ffffb7eacfff x12: 0000f=
fffb70fe000
> > > [ 4492.969781] x11: 0000ffffb7ea1fff x10: 0000ffffb7e9ffff x9 : 0000f=
fffb7ed9fff
> > > [ 4492.976899] x8 : ffff800087c43b28 x7 : 0000000000000000 x6 : ffff0=
0080a621dc8
> > > [ 4492.984018] x5 : 0000ffffb720c000 x4 : 0000000000ffffff x3 : 00000=
000000000ed
> > > [ 4492.991137] x2 : 000000068a70efc3 x1 : ffffc1ffc0000000 x0 : fffff=
dffd829c380
> > > [ 4492.998255] Call trace:
> > > [ 4493.000690]  __zap_vma_range+0x5c8/0x1500 (P)
> > > [ 4493.005035]  unmap_vmas+0x54/0x11c
> > > [ 4493.008426]  unmap_region+0x84/0xe0
> > > [ 4493.011903]  vms_complete_munmap_vmas+0xec/0x1e0
> > > [ 4493.016506]  do_vmi_align_munmap+0x164/0x1a0
> > > [ 4493.020761]  do_vmi_munmap+0xa8/0x160
> > > [ 4493.024411]  __vm_munmap+0xa8/0x130
> > > [ 4493.027887]  __arm64_sys_munmap+0x20/0x3c
> > > [ 4493.031883]  invoke_syscall.constprop.0+0x40/0x108
> > > [ 4493.036662]  el0_svc_common.constprop.0+0x38/0xd8
> > > [ 4493.041351]  do_el0_svc+0x1c/0x28
> > > [ 4493.044653]  el0_svc+0x20/0x78
> > > [ 4493.047700]  el0t_64_sync_handler+0xa0/0xe4
> > > [ 4493.051870]  el0t_64_sync+0x198/0x19c
> > > [ 4493.055522] Code: 97fffe63 b94013e3 aa0003f9 b4002d40 (f9400400)
> > > [ 4493.061597] ---[ end trace 0000000000000000 ]---
> > > [ 4493.066226] note: yavta[1457] exited with preempt_count 1
> > > [ 4493.071790] ------------[ cut here ]------------
> > >
> > > Implement proper clean-up on error handling to avoid this crash.
> > > Also fix the error handling for media_entity_remote_source_pad_unique=
().
> > >
> > > Fixes: 3ed9c0a1fdba ("media: ti: j721e-csi2rx: add multistream suppor=
t")
> > > Signed-off-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
> >=20
> > As you are listed as a maintainer for this driver, do you have any
> > feedback on this patch?
> >=20
> > I understand that times are busy.
> >=20
>=20
> Sorry, this got lost in my inbox, the fix LGTM.
>=20
> Reviewed-by: Jai Luthra <jai.luthra@linux.dev>
>=20

The logs are a bit too verbose for a commit message, but I guess the bug and
fix are easy to understand without the log.

Sakari, could you drop those lines when applying, or should Mattijs repost a
trimmed version?

> > Thank you for your time.
> >=20
> > Regards
> > Mattijs
> >=20
>=20
> Thanks,
>     Jai

Thanks,
    Jai

--6pwyt4ofqtfsndjk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEETeDYGOXVdejUWq/FQ96R+SSacUUFAmsZP78ACgkQQ96R+SSa
cUV4uA/+PR5k7jpugpa99ufymvu1rm3YJKFK/xsj9Shx5nkjzB7KkH2FNKpLjRJc
SphUYE2pby5pKpIevyPwo03F/qXmq3afFuyW5+bZtEeaA0Y+xGOSk4St9hjzTIVL
za2aqq9A37wyWkPfceRfy2/j3i3/608gGZSiyGSYotZJ4t4kAp5ZRnuyxmj5SMzD
o3Q+gcIPcNgscBoLj17hbPn+VUUu/CokmSgEvXx+4yCGPReZEiIUI63ZZhV8QSvQ
ODkshIkWrzhVbeby1sGm2bFjCHHA5D9KyalRj+rXSIGcxvspSkr+833AbLJJ5glE
ElLb5HprWswUT/DUkznRUYeZ1el+/y1liiqRuDpKZPegdY2fFJQ6m4XvBl9loUCO
vyEKQH0JmccuOf43cTqG1Yyx/y89CTl+ZN1hL4g/EU+6rQTTdkKAtMtxCK8hLkpB
jtLYQgkderiz6UMlxsJNuZJjVBuUxu9fb+37eYMc4kfGKwoO7gYdeyom7xUmLtnp
58PryCggJOj270Uc1iRdNQ8CS6PfmU5GsrdDAeJSis3/cTZKpEaU44cehnw6bUnN
mEMQ1JDlX7e9IZZp5VpAO6jFGGft3pXSbX2O/Wl+mUlouLSfrgruZGgRPYGVLOdU
ZmomdMnW6YYO0NsAhnP2duXjyNQ2enkxZr50rgFSbGn+44OiFTU=
=4uOB
-----END PGP SIGNATURE-----

--6pwyt4ofqtfsndjk--
