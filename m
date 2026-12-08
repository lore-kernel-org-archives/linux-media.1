Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741325;
	b=YSEUibDR30mGSCTEn5zdQ0Z0F+uEAdc+ZuO9dq78CI6N+SYiyo35hfhcp/snDiGwmLms
	 Xm567lVuCT1MRwuWZhkfdvoUtbbY8Dij5tfDvqvk6viZ+CQToLwXDaRkkmRODH5kc5NRj
	 CzpsMFdZQjoV7earOT9QjM/Ki1T8KoWPhidlLKUjI4d3nEhlQeHVK8Tu3LXYbQd6npV2I
	 PEyH4gnSfpKoce8aTnHz/JRxXjE36bPj7cukZO5GrzzvqQFTLMIuqBqZHiH+2Z/LMM25q
	 A9Sw+aA+qdrBeh3S0D0L962CPaD5+SkYsr3prN0DNW2sYSA7vx1OGuzu+Dy6JgLa9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QRqs1mFpIdVFbk4RpA7Xvf02wNaVQXynOElt9yoBD58=;
	b=JOO/YpElcE77BjVcbRpUZm12Hf4ytUpXOMVGH/dAj8GP/1qn+znYHMCWVQnC2bPCc2eM
	 hXyMuDPYgU7ZBUeqS91sxNQJKT8bqqWC9NhDWRzay7nIRMhbtEwQXqB1M9V2ifwe2bbq6
	 275ZvnaPQ8e60CKWe1VEHzI3Fsx1Mi9yO8Rh64BJ8QihCe3hlffPfw0CEEkQ0hTpyms+e
	 sQ2ee8UCp7cq79KmQzE5mCzpzYQVAjkpootGk1p+p07+QuDMZNs72lJVssKC9g2Egvbzq
	 L8uc965CrAV2t+3FIcbN5ETF3mHli6KVMGlXmXl7gd3O1BWaV4sR8lbeiie9Fhfynzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zgerajJe;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F101D606A330
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 14:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F101D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zgerajJe
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so6913055e9.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 06:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796741323; x=1797346123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRqs1mFpIdVFbk4RpA7Xvf02wNaVQXynOElt9yoBD58=;
        b=zgerajJePRokM7utXZwrqtPcnPrpzc+KMSBnPqXJ/hwa8zL+rcN+jZAAPYH4BBdBm2
         KpbNbZ75sHhR9iFOOTWqVn+GX8fr62NHR2LdqrKfaN0rmQf3kLDWZqNWG+eRVgneWnIQ
         tvTYMXoqYsWLDxCAt1b2cin/BFeDz+aPEuYjmqoUv252n0Dkh8fjWuaBBCmROGjwMbNx
         RxyhUz738ViS7RpAbR9UZn3D3NYWuc2xW5bT2YSd49feiJ8nKeJ0LqqtPKvfvO2bT+04
         EDC93Sg7/NPsyb/PB4pe3CjmlUw/3MojSMW/+ZRXDX6ZrxicAVtXg92okCpFmnzUvVVB
         JHoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741323; x=1797346123;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRqs1mFpIdVFbk4RpA7Xvf02wNaVQXynOElt9yoBD58=;
        b=qvvKjUilwx2XDDPIulFp6GVhpzYpNxF+wcsT0XKDygbFSHJK4LiULU7DXrFGE08wX6
         t4eBrJxUJeA65349X/Oc01CWpWxFjqrNiwXDio+fm7oScUgBCuWgqp0t/w3hb5bLIAOe
         L9Ez2lvxS5xYBJlbCE4C+ikj4ZOMS4tpYWYBQwY7RzdcMndtFG02HAeaRrffQhFAypoL
         ft7ar+rFtisd/PO+cBOBclcBryJvQNYtLWlsbjdBX3nPwWX/3Yh6C5akmn1mj1G7SsXt
         kSQmNHMLFuyJYgP5fpzAw1YcSpMuXHeH5yd+H1dxQVD/0vc9voNK7wBwLmD+ROL39UQH
         VCqg==
X-Forwarded-Encrypted: i=1; AL+hErHbxbpVhb9sr5H07UiEbXGK8+Zxn/lI92E3Dx9L6DQ003WhlXmvvuWXHch8hD7WidHTkrAlOewl8Wxk5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z99d7V8rpjRmNHKbsj64xo/cWbc2k7BHVThJbLaYIfvT4/xAXGl
	+tl4UFpy9yZpC3gZGu+w4Z/Up9ugIARHhmovnUKYosExAbbz/0cTo04WC266U4PKjus=
X-Gm-Gg: AZFdTZewyo7WiRRxL53iWGloyJHm9KGcnkN2fYJh+lB960vUWIefEnB4J99wk1JUU/o
	yIzkVHApUXA9MCMjFEJp1Puo4G9vFWsaJtQydb0wVNA5O9hWWaLjWr4ebVvFxV+fgwkDxi6Jw+Y
	5XS3eVVAW3Sky5ije5lWHIWoTu2TjTP91UtI9Kh5s9jHCSjFNv7bv/EzpwXLY8E+C6yOBvwbYmv
	9S5pgrD9Lq73UXHRxXP1B5Fm0NqZ8NJuJywjCQglfmYn5FSZuJZEJy4Cf7Fc+bdgc6Nn3XyfANa
	uRNWTSRFEPSlYoAs3fKyJMwvNHq7ZiofnBC7EVAHxwSIIC1hV2f+I+vQNY8wgtg6yUByt+NqYxh
	XbJyPXA/Lx5EiBm8MunvdiU7lJ+8qLY20wKXeOsM203VIuQ384JRWJK4C6V4nqaPST8mv6/hyMW
	4sTQTrynXFoLTBy327wsTxdkYZ2dtwe/uTdG/0J+lgb+8lWm9ZZM+LGEFHet+oLlerRtkao9jc3
	0c5/jayArXIybZUEZQHGjSq3VGANBXsrcG/AIjX119KRcUJHOHWsztoP4sCRTe2kP2DlCdkJy9g
	toKKzqVIyvLyJvq66dKY9f9sz3C8noiPlJIMFg==
X-Received: by 2002:a05:600c:8b86:b0:4bb:b7a7:8377 with SMTP id 5b1f17b1804b1-4bbeb8df0dcmr254802345e9.32.1796741323020;
        Tue, 08 Dec 2026 06:48:43 -0800 (PST)
Received: from [192.168.0.167] ([51.37.60.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf67acsm85406685e9.13.2026.12.08.06.48.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:48:42 -0800 (PST)
Message-ID: <6165e9cb-413e-426d-8bf0-f784a6423807@linaro.org>
Date: Tue, 8 Dec 2026 14:48:41 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] media: venus: vdec: set drvdata before
 video_register_device()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <YraVAWAyfTibuxduCNHcDez5cUyaW1cYFcRq5LYn3dT1CsO22Xy9w56hWha09J_z-jiyqlrqs9thxSUC2d2Rcg==@protonmail.internalid>
 <DA098E51-D50F-460F-ADDE-C29278385775@stu.pku.edu.cn>
 <919d351e-400b-49c3-8bc9-c429840ebec9@kernel.org>
 <rVdGrrhRcuWwbsok_iafHu3QCY9QBgy0MZExeF3HGfc8uLGYHAlm8hlSJKIp1k0z1fAVS_z43IBBzuOZnz0hVA==@protonmail.internalid>
 <F6C9AFEB-4A21-425E-A809-B85FA636EE22@stu.pku.edu.cn>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <F6C9AFEB-4A21-425E-A809-B85FA636EE22@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 08/12/2026 14:44, Yuanfu Xie wrote:
> vdec_probe() registers the video device before it stores anything the
> open path needs: video_register_device() is at
> drivers/media/platform/qcom/venus/vdec.c:1812, while the core->vdev_dec
> / core->dev_dec stores (:1816-1817) and video_set_drvdata() (:1819) come
> after it (master 292ac9b693fa).
> 
> Once video_register_device() has returned, the new /dev/videoN node can
> be opened and vdec_open() runs with video_drvdata(file) still NULL
> (:1682).  It stores that NULL in inst->core (:1697), and the first
> dereference is in vdec_inst_init() (:1715): frame_width_min() reads
> core->codecs_count of the NULL pointer via get_cap()
> (drivers/media/platform/qcom/venus/hfi_parser.h:22) and
> venus_caps_by_codec() (drivers/media/platform/qcom/venus/core.h:582).
> 
> Trace from a v7.3 KASAN test kernel with an unmodified venus_dec module
> built from the same source.  The open() came from a second CPU while the
> probe thread was held for 3 s right after __video_register_device() by a
> kretprobe test module:
> 
>   BUG: KASAN: user-memory-access in vdec_open+0x2e2/0x960 [venus_dec]
>   Read of size 4 at addr 0000000000007820 by task cat/88
>   CPU: 1 UID: 0 PID: 88 Comm: cat Tainted: G        W  O        7.3.0 #1 PREEMPT(lazy)
>   Call Trace:
>    <TASK>
>    vdec_open+0x2e2/0x960 [venus_dec]
>    v4l2_open+0x11a/0x250
>    chrdev_open+0x159/0x370
>    do_dentry_open+0x253/0x850
>    vfs_open+0x5a/0x1b0
>    path_openat+0x96d/0xe40
>    do_file_open+0x17c/0x2a0
>    do_sys_openat2+0xbe/0x160
>    __x64_sys_openat+0xd0/0x140
>    </TASK>
>   BUG: unable to handle page fault for address: 0000000000007820
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x7820 is the offset of codecs_count in struct venus_core on this build;
> it lies below the user address limit, which is why KASAN labels the read
> a user-memory access.  The page fault and the Oops shown right after are
> what a kernel without KASAN prints for the same read; the opening task
> is killed either way.
> 
> Move all three stores above video_register_device(): video_set_drvdata()
> so that an open() always finds the venus_core, and the core->vdev_dec /
> core->dev_dec stores because the same window reaches them as well —
> vdec_open() passes core->vdev_dec to v4l2_fh_init() (:1739), whose read
> of vdev->ctrl_handler (drivers/media/v4l2-core/v4l2-fh.c:25) still
> faults if only the drvdata store is moved.  If the registration fails,
> the error path at drivers/media/platform/qcom/venus/vdec.c:1826 resets
> the two core fields before video_device_release(), so that a failed
> probe leaves no dangling pointers behind.
> 
> Fixes: 7472c1c69138 ("[media] media: venus: vdec: add video decoder files")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/media/platform/qcom/venus/vdec.c | 9 +++++----
>   1 file changed, 5 insertions(+), 4 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> venus_core and venus_dec modules built out of tree from an unmodified
> v7.3 source: an open() of /dev/video0 from a second CPU while the probe
> thread was held for 3 s right after __video_register_device() by a
> kretprobe test module produced the report above in 3/3 runs.  With this
> patch applied the same test gave no KASAN report or Oops in 1/1 run, the
> open() in the window returned and the probe resumed normally after the
> hold.  A minimal variant that moved only video_set_drvdata() was also
> tested and still crashed in v4l2_fh_init() in the same window.  The
> module builds with this patch and checkpatch --strict is clean.  The
> probe order is the same on master 292ac9b693fa, where the patch applies.
> 
> A reproducer is available privately on request.
> ---
> Changes in v2:
> - Add the Signed-off-by line that was missing in v1.  No functional
>    change.
> 
> Link: https://lore.kernel.org/r/DA098E51-D50F-460F-ADDE-C29278385775@stu.pku.edu.cn
> 
> diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
> index 6a43ea191da1..75c4bd62cab7 100644
> --- a/drivers/media/platform/qcom/venus/vdec.c
> +++ b/drivers/media/platform/qcom/venus/vdec.c
> @@ -1808,15 +1808,14 @@ static int vdec_probe(struct platform_device *pdev)
>   	vdev->vfl_dir = VFL_DIR_M2M;
>   	vdev->v4l2_dev = &core->v4l2_dev;
>   	vdev->device_caps = V4L2_CAP_VIDEO_M2M_MPLANE | V4L2_CAP_STREAMING;
> +	video_set_drvdata(vdev, core);
> +	core->vdev_dec = vdev;
> +	core->dev_dec = dev;
> 
>   	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
>   	if (ret)
>   		goto err_vdev_release;
> 
> -	core->vdev_dec = vdev;
> -	core->dev_dec = dev;
> -
> -	video_set_drvdata(vdev, core);
>   	pm_runtime_set_autosuspend_delay(dev, 2000);
>   	pm_runtime_use_autosuspend(dev);
>   	pm_runtime_enable(dev);
> @@ -1824,6 +1823,8 @@ static int vdec_probe(struct platform_device *pdev)
>   	return 0;
> 
>   err_vdev_release:
> +	core->vdev_dec = NULL;
> +	core->dev_dec = NULL;
>   	video_device_release(vdev);
>   	return ret;
>   }

The set NULL is redundant/waste of cycles/memory bandwidth.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

