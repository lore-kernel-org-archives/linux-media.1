Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920769;
	b=YSlxDo+Z1I3nwRbONDKRdePGEcasYe+COvCCLYENR87ND1iI71iPedMvaVNxlSf7hTku
	 c71NBWRRTSZuNye/KtwC8gdSgAd1bvpmFJi8rogCzSaQPaB9eFLqjGInAYEQ2gVol/UVf
	 +z2VNMkHslvtqpNTii2kxG9oJ12aZl/eh00HQMUrWLVaGdkSb1zufBE6KEzddGcjTvifp
	 wXbe0e2chj2IJDLOK5ygT+222tQFiXFhgsi04OOjF8K/7Qncfg672wKD6IgcjGVqnZ+7a
	 kLdTeC27idQsrERZ5LJBTe0WYJNZx3PtePSRJP3+bkOzjlQ/4px+4UhUybH+JsoMqHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920769;
	h=DMARC-Filter:X-Envelope-To:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=ZaDcdESVQFnKotjjhyk+0rxd2H2MEu3xZSuxd/RLd0M=;
	b=yjlHis1z091Ix42ASoqmDk/SqH7chVs/sFTz9GkjQtU4qDSyeMBv7fgFnZ5rQnF25H6s
	 aC5SNYmcVxWjdVIoIx2oCDsmgkVepWPTUb8DIRT6jua+yvvK4v7apHQilF+wDy6SghTUz
	 aPvxyQx6NZz8o9nQR/luT+hYBS/ZkMFkDwi6fgtvdVzJ5W8DjDsy01t03LaTgQfZQ7pXv
	 rSVKT2lYbaua7fUiPJEwa8D7B4PMpkPeyQh1Tjdu17qVLpCBCFwQDx/7q/CB1WIOnZK1t
	 ho++p+s9HXEllad5LHeE3eLIGpx5cCyx2eX5i7HOnHExZGIBU8SzNfmHv2PkPyTxslA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=farias.me;
	spf=pass smtp.mailfrom=farias.me;
	arc=none smtp.remote-ip=91.218.175.106
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6F5606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6F5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=farias.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=farias.me
X-Envelope-To: linux-media@vger.kernel.org
X-Envelope-To: linux-media@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 057189fb83e5e9c9;
	Tue, 22 Dec 2026 06:26:06 +0000
X-Mizu-Trace-ID: 057189fb83e5e9c9
X-Migadu-Flow: FLOW_OUT
Message-ID: <65bb178731863420f614174294ec1590bdeb386d.camel@farias.me>
Subject: Re: iris: H.264 encode on SM8450-class Iris2 (VPU2, HFI gen2)
 cold-resets the SoC on the first frame
From: Martin Farias <dev@farias.me>
To: Mingxuan Guo <gmx472@qq.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, Vikash
 Garodia	 <vikash.garodia@oss.qualcomm.com>, Dikshita Agarwal	
 <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar
 <abhinav.kumar@linux.dev>,  Bryan O'Donoghue	 <bod@kernel.org>, Dmitry
 Baryshkov <lumag@kernel.org>
Date: Tue, 22 Dec 2026 00:25:52 -0600
In-Reply-To: <tencent_955E90444E5F6AAA1DD915406E955EA1BE06@qq.com>
References: <20261213202621.158194-1-dev@farias.me>
	    <20261214215559.529696-1-dev@farias.me>
	 <tencent_955E90444E5F6AAA1DD915406E955EA1BE06@qq.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Mingxuan,

Thank you for your response and for pointing me to your liuqin-nixos
patches and wkai343's findings. Before receiving your email, I had
already independently arrived at the same CP_NON_PIXEL conclusion on
the
Zenfone 9 (AI2202, SM8475) by using an unmanaged IOMMU domain and fixed
1 MiB IOVA slots.

Your isolated DMA child approach significantly improved the setup: we
now use the dedicated qcom-iris-arp child driver (with a decoder-only
fallback), dma_alloc_noncontiguous() with prefix rollback on SCM
failure, the pre-allocated WQ_MEM_RECLAIM workqueue in arm-smmu-qcom,
HFI_PROP_SECURE =3D 0 on encoder open, and your zero-flag HFI_CMD_DRAIN
fix.

On our 7.3-based kernel, this combined series encodes H.264 cleanly on
the Zenfone 9 with the ASUS-signed vpu20_4v.mbn:

  * FFmpeg h264_v4l2m2m processed 60/60 frames at 1280x720 and 90/90
    frames at 1920x1080, all decoded back cleanly (before the zero-flag
    DRAIN fix, FFmpeg was dropping the final frame).
  * GStreamer v4l2h264enc and v4l2h264dec processed 60 frames at 720p,
    90 frames at 1080p, and two simultaneous encoding sessions (720p
    and 640x368, 45 frames each), all of which decoded without issues.
  * Repeatedly unloading and loading the qcom_iris module recreates
    both video nodes without any SMMU faults or resets.

I have not yet tested HEVC encoding on the Zenfone 9.

We kept a few minor differences that might be helpful for liuqin and
for upstreaming:

  * We kept the existing "secure-non-pixel" node name from
    qcom,venus-common.yaml and marked it dma-noncoherent rather than
    dma-coherent:

        secure-non-pixel {
            compatible =3D "qcom,sm8450-iris-cp-nonpixel";
            iommus =3D <&apps_smmu 0x2184 0x400>;
            dma-noncoherent;
        };

    In the downstream waipio/ASUS DT, secure_non_pixel_cb omits
    dma-coherent (unlike the two non-secure context banks). In our
    previous tests using non-cacheable stage-1 mappings, failing to
    perform cache maintenance caused __GFP_ZERO zeros to remain in the
    CPU cache, which led to random SMMU faults and firmware watchdog
    hangs. With dma-noncoherent, dma_alloc_noncontiguous() cleans the
    zeroed pages to the Point of Coherency through
    arch_dma_prep_coherent(), and we also invoke
    dma_sync_sgtable_for_cpu(dev, sgt, DMA_BIDIRECTIONAL) prior to
    qcom_scm_assign_mem() to ensure cache lines are invalidated before
    HLOS loses stage-2 access.

  * In qcom_smmu_init_context(), we limit pgtbl_cfg->pgsize_bitmap to
    SZ_4K for the CP_NON_PIXEL context, preventing arm-lpae from
    setting up 2 MiB block mappings that would require a GFP_ATOMIC
    table allocation if they were split during unmap.

  * During module reload testing, we also encountered a generic
    deadlock where iris_vpu_power_off() called disable_irq() under
    core->lock while iris_hfi_isr_handler() was acquiring core->lock;
    this was resolved by switching to disable_irq_nosync() with a
    core->powered guard.

Since both SM8475 devices require the same CP_NON_PIXEL setup for Iris2
encode, it would be beneficial to agree on a single upstreamable
format.

To the maintainers of iris and arm-smmu: is matching the child
compatible "qcom,sm8450-iris-cp-nonpixel" in arm-smmu-qcom with a
deferred reclaim workqueue an acceptable approach for sharing stage-1
tables with VMID_CP_NON_PIXEL, or would you prefer a different
interface between iris and arm-smmu-qcom?

Thanks,
Martin
