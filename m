Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810282;
	b=DMt/j3yrhQwtKoG7oLlKrbjhl3XsS9OcIYePZW5QlbUGI8uTA+nblJqkRv0FQRRS2MOW
	 mVSGV+rzecw3VKCHQeDcCMkt2Ih330S7e2pTqUH1A2pnYgdgOoJF+Y0NBtawp2AXRsOSb
	 VJVpd7f/GhYWVqX2QN2cpVBvHDBoZR1kVapDSSLzczdRKt+EKojG7JjskBdC2O3339H07
	 oVzS9ExjkejPTAY80OEie7PzgjiN5RIIIASVjSYl5p33Jjm57nbCxKsMYlbbwIEeDELgP
	 EpoYchixswDnW595SZSthKVXZFL2cQXtJipzqoP1Wfq4JfZeouv2LZj8QtN5XFPkGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=EVSDbqV8i4zdrYLOab11WYfxagpwFWbQEln0pEsyRmI=;
	b=1hBpwgewnOX2PIkVW7FzGNjgS/9rDZbyspIpjNWsR5Ttggfy7eWkIMnDATw7zzIC+0Bp
	 1N0rnc9TdCqVoJH27ijduI/q3JFNTsgXUUAQYau+3PJ3hwjAcR28bN2IkRxjuKYPiEvG+
	 ME6NCOgdd69K8EE8Q0sWRICTyx6teFbWGpGhQyU7TusINyt/tltwyqKxurwTBAEebe3Ky
	 s/u1UMISaPkdjI40TfjZaV4j8+EzscbYiTIM0i6mR/eZVt0Zc05PrkyCRpmNcisMp1IsC
	 QJi9JHPaI55LK4o5Gt0zVq6Q0oFQcKmFve37Em1pb6+pfpDwz8d4sw9CgSfMnNcv8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9C4c3qz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3415E606A31D;
	Wed,  9 Dec 2026 09:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9C4c3qz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 412E91F00A07;
	Wed,  9 Dec 2026 09:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810281;
	bh=EVSDbqV8i4zdrYLOab11WYfxagpwFWbQEln0pEsyRmI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=O9C4c3qzv18T0GSZm56ESwfHLqDOGPDxUEuLkRmqakYm6f1M/oMXHm86si6sJh3vN
	 /queh9/KbZeY45ecH+OcIZ80ZL5npKRlUo4s8NrBRre3AjJZr5nfRwV1g2vOkB65+2
	 sfTpwDnCnjiAJrKPcpT4T0Bw1EbkCmfP1Y9zA5lRo3c+UYnPLqu/6TZY/7jhsf+xLe
	 SRxcghpmhla/aXj4jvYr/WesfHuCReNjSg8f9EfGCGrpe874a3B8axEVZdoXvqd60b
	 k8DvWQnhB0vDDmerk2M2YU5v+FbqVY1mYV7EMuaWzxTsZMSBXOyfym/qlV2n8dk4gr
	 bBd6DB23HnWaA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Jai Luthra <jai.luthra@linux.dev>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
 Pratyush Yadav <p.yadav@ti.com>, Tomi Valkeinen
 <tomi.valkeinen@ideasonboard.com>, Rishikesh Donadkar <r-donadkar@ti.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: ti: j721e-csi2rx: Stop DMA on failure in
 sd_enable_streams()
In-Reply-To: <20261104-j721e-csi2rx-crash-sd-enable-streams-v1-1-b77ee38c8dcf@kernel.org>
References: <20261104-j721e-csi2rx-crash-sd-enable-streams-v1-1-b77ee38c8dcf@kernel.org>
Date: Wed, 09 Dec 2026 10:57:59 +0100
Message-ID: <xhkdbzeuezsgo.fsf@mkorpers-koolstof.csb>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Jai,

On Wed, Nov 04, 2026 at 16:24, Mattijs Korpershoek <mkorpershoek@kernel.org> wrote:

> ti_csi2rx_sd_enable_streams() configures some hardware
> resources (PIX_RST and shim). It also marks the DMA as active.
>
> When v4l2_subdev_enable_streams() fails in that function, an early
> return is done without cleaning up these resources.
> This crashes the kernel when the buffer gets unmapped later:
>
> Unable to start streaming: Link has been severed (67).
> [ 4492.749621] Unable to handle kernel paging request at virtual address fffffdffd829c388
> [ 4492.762081] Mem abort info:
> [ 4492.764862]   ESR = 0x0000000096000006
> [ 4492.768606]   EC = 0x25: DABT (current EL), IL = 32 bits
> [ 4492.773913]   SET = 0, FnV = 0
> [ 4492.776956]   EA = 0, S1PTW = 0
> [ 4492.780090]   FSC = 0x06: level 2 translation fault
> [ 4492.784959] Data abort info:
> [ 4492.787835]   ISV = 0, ISS = 0x00000006, ISS2 = 0x00000000
> [ 4492.793311]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
> [ 4492.798359]   GCS = 0, Overlay = 0, DirtyBit = 0, Xs = 0
> [ 4492.803663] swapper pgtable: 4k pages, 48-bit VAs, pgdp=0000000c58227000
> [ 4492.810358] [fffffdffd829c388] pgd=0000000000000000, p4d=1000000ffbf4f403, pud=1000000ffbf4e403, pmd=0000000000000000
> [ 4492.820959] Internal error: Oops: 0000000096000006 [#1]  SMP
> [ 4492.826602] Modules linked in: imx219 v4l2_cci ds90ub953 mux_gpio j721e_csi2rx ds90ub960 cdns_csi2rx wave5 videobuf2_dma_contig videobuf2_memops v4l2_fwnode v4l2_mem2mem videobuf2_v4l2 videobuf2_common v4l2_async at24 m_can_platform videodev k3_j72xx_bandgap ti_k3_dsp_remoteproc mc m_can can_dev mc_evbase i2c_atr
> onboard_usb_dev fuse zram zsmalloc rpmsg_ctrl rpmsg_char cdns display_connector omap_hwspinlock ti_k3_r5_remoteproc phy_can_transceiver tidss ti_k3_common omap_mailbox drm_client_lib drm_dma_helper cdns_mhdp8546 ti_tfp410 drm_display_helper drm_kms_helper cec sa2ul cdns_dphy_rx drm cdns3_ti rti_wdt drm_panel_orientat
> ion_quirks backlight dm_mirror dm_region_hash dm_log dm_mod
> [ 4492.887132] CPU: 3 UID: 0 PID: 1457 Comm: yavta Not tainted 7.2.0-rc1-00371-g40ef2669cb4a #86 PREEMPT
> [ 4492.896417] Hardware name: ti Texas Instruments AM69 SK/Texas Instruments AM69 SK, BIOS 2027.01-rc1-00132-gee9fc27f2a2a 01/01/2027
> [ 4492.908128] pstate: 80000005 (Nzcv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
> [ 4492.915071] pc : __zap_vma_range+0x5c8/0x1500
> [ 4492.919427] lr : __zap_vma_range+0x5bc/0x1500
> [ 4492.923770] sp : ffff800087c438e0
> [ 4492.927070] x29: ffff800087c439e0 x28: ffff800087c43aa8 x27: 0000ffffb720c000
> [ 4492.934189] x26: ffff00080dfd2060 x25: fffffdffd829c380 x24: ffff00080dfd2060
> [ 4492.941307] x23: 000000068a70efc3 x22: 0000ffffb720c000 x21: 0000000000000000
> [ 4492.948427] x20: ffff800087c43a58 x19: 0000ffffb72f9000 x18: 0000000000000000
> [ 4492.955545] x17: 0000000000000000 x16: 0000000000000000 x15: 0000ffffb72f9000
> [ 4492.962663] x14: 0000000000000000 x13: 0000ffffb7eacfff x12: 0000ffffb70fe000
> [ 4492.969781] x11: 0000ffffb7ea1fff x10: 0000ffffb7e9ffff x9 : 0000ffffb7ed9fff
> [ 4492.976899] x8 : ffff800087c43b28 x7 : 0000000000000000 x6 : ffff00080a621dc8
> [ 4492.984018] x5 : 0000ffffb720c000 x4 : 0000000000ffffff x3 : 00000000000000ed
> [ 4492.991137] x2 : 000000068a70efc3 x1 : ffffc1ffc0000000 x0 : fffffdffd829c380
> [ 4492.998255] Call trace:
> [ 4493.000690]  __zap_vma_range+0x5c8/0x1500 (P)
> [ 4493.005035]  unmap_vmas+0x54/0x11c
> [ 4493.008426]  unmap_region+0x84/0xe0
> [ 4493.011903]  vms_complete_munmap_vmas+0xec/0x1e0
> [ 4493.016506]  do_vmi_align_munmap+0x164/0x1a0
> [ 4493.020761]  do_vmi_munmap+0xa8/0x160
> [ 4493.024411]  __vm_munmap+0xa8/0x130
> [ 4493.027887]  __arm64_sys_munmap+0x20/0x3c
> [ 4493.031883]  invoke_syscall.constprop.0+0x40/0x108
> [ 4493.036662]  el0_svc_common.constprop.0+0x38/0xd8
> [ 4493.041351]  do_el0_svc+0x1c/0x28
> [ 4493.044653]  el0_svc+0x20/0x78
> [ 4493.047700]  el0t_64_sync_handler+0xa0/0xe4
> [ 4493.051870]  el0t_64_sync+0x198/0x19c
> [ 4493.055522] Code: 97fffe63 b94013e3 aa0003f9 b4002d40 (f9400400)
> [ 4493.061597] ---[ end trace 0000000000000000 ]---
> [ 4493.066226] note: yavta[1457] exited with preempt_count 1
> [ 4493.071790] ------------[ cut here ]------------
>
> Implement proper clean-up on error handling to avoid this crash.
> Also fix the error handling for media_entity_remote_source_pad_unique().
>
> Fixes: 3ed9c0a1fdba ("media: ti: j721e-csi2rx: add multistream support")
> Signed-off-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

As you are listed as a maintainer for this driver, do you have any
feedback on this patch?

I understand that times are busy.

Thank you for your time.

Regards
Mattijs

