Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134287;
	b=nIP2sWdxQSBgvKGRSlZd33ZkVfVDALm/i0awZPMakbZz5VuphatMz9arxPduCPuXL7CJ
	 D4T+aBeBCJx26W4SnB2awV/wAx/L1ng7HlB8ULr7sm6yDNa0yl9JxL4Kao8Sb2m5KT8X4
	 uLIZHInEGoqgc7X4YU3igEtCv3TAQHnFK43CAJt2mrzh5DNg1jMnoBNlPzJABcfp7iPEP
	 d2i2bob+7VV4FMluV8RJstDL4F0TzVFoqUN0050QGmgyLobp0+n3mC48in50F2VVW6Q0t
	 DFCJKkbn+y1mPsKHg/Pv1w+G5GksE+VU0ciVaVR4yVbPjB1q4jaUXMhVmwm0BIPk4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7BuDxPJN69TGRAR2K19EFfKPVjFH3RdjiOF0mMfBhfE=;
	b=pBXbtI3ofczFCrkMAc7kqa4rhn0jBYXBXPac2LlNFC4eV20fxyPVshr82pmjuh9CYLkm
	 Vs5lX1WD3/Zox6ww5xZBYcR3+PNMoGV1lbNoivTFrTLvIjimPqxuvIf6hcPTAdmEl8EHs
	 OpeduZN3jLGN802w9pDG8IxkebsAe7vwy0YxD0lNqPRPtvRGywFDhAko6SkfIITrDGqK4
	 crR4xnV/KMyqrK/SCVo/4C27wsWBXDAVTwH17TV95zpraSoMtUaoKnTHd9XxCSYznNvkM
	 JyPNAg6lzKbUbVrcHSU4LWo4jUDGal5l6D/7/MnjXaianQyaGL06T99qBJVEn4LAvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ursulin.net;
	spf=pass smtp.mailfrom=ursulin.net;
	dkim=pass header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=OZ6x8SsD;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22869606A322
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 14:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22869606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ursulin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ursulin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=OZ6x8SsD
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso2519466a12.3
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 06:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ursulin.net; s=google; t=1796134285; x=1796739085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BuDxPJN69TGRAR2K19EFfKPVjFH3RdjiOF0mMfBhfE=;
        b=OZ6x8SsDaQ6jcQw1P+rcHpVtag9cPIyMkjN4gnYkYknoVxIe3hMA3fVf9yFfDceTyV
         /zz/peTjNzali5LG/MCTarhB2ZDxlOB61UwZSE9nZkB8q3AdMd1rJxv5O2l7YEStSdqZ
         yNBNUQPczriHtAEKLz6tFQHEhv+Wok1zyLBeU1xf9a/KdC2a8mMWb6+eqICgg7+549/F
         WywUY/ZzxGZb8B5uaSrkcr3j9wXnAICD0ssaWJGMaxOX5P22LjaMj4N9mDbgEunOHDYM
         8ZOM8ax3K19Zc+YKKChSXt7Rh8D+JAFDNsvFr2Vw9wqlTDvNhivObt4U93BCBDgo43qc
         J3Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134285; x=1796739085;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BuDxPJN69TGRAR2K19EFfKPVjFH3RdjiOF0mMfBhfE=;
        b=2mlcwQnRf8GPIH6YZT4r8GlJ7GB++zBnZ/GLQ2QS09In47PpLs6j2f901J9PDuFfO8
         4OOfidtz4TBr6ppICmQCLzdfxAXKsHRUm7cV4a+WIdbznzDJT1f++bD2rvtcxu+L9M9D
         LxGdfXh26Qhvq3CBJMNkYkKO3c4XvaTFYHFU40e2J2+uEQolUH7Gx62gZp0G558Bzgr+
         noBoQ8pdy8Dm1dfvhPr+7iNvObIaAHn1QdNqpDndJMLdaf3tAKD0SjWyXV6mjD3XuuU9
         JI70u/LJJTJkyoMvEZyEkdSHp3cFmPTVUeZu1WPaR/eqjNYrhlddravRvA0lavDS6yQQ
         decA==
X-Forwarded-Encrypted: i=1; AL+hErH6an5S6tlupkmtqicVF5uW7j6sGUdEpexJL0AzTijgC3J77gwtEy0iRSxDK6sTWmrUzo0V0puPHil8dw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9mGqEXpYNzni0+U+zpXACHXr/VG/D8Vw29rMAGGB0ouQMltL3o
	Qs4UGFeZpcMFomlNcaa6cxAQ8xfkqWg7VGBpwAaKEuyy7o+0gIp1jlDi6NiDEn5aJ/w=
X-Gm-Gg: AZFdTZd1VMydyhcaEOk/6vhAF8iT1QRlvRxw6YrHtBgTIyEXOUmuXvRAAe9uTGunLPH
	tFeGvVb9XaP56jMeVWE45pl6sBu4nRuopuGPkLBaMq55Upt/0g9fXjtsLu4+hyoZXVP0ajinsjr
	kVxAs4/0js+xTKKVAqOkoJyl4WFB6rHZHfQ1+k3tkC/8rlGMCWHBXFNocxh/nREshT9RX3D18jQ
	0FBWdegB0Bj2PnmKwg87U10oSPKioUn+9khVdraYjs5+jniBRnpoVYr4sGXyMH5sUREp5MCI/cc
	57WBrhWDJBMtAepSXt0Qx++gF+dFg/ThXJGPmoM5FMN9NyB4J55DUf6GTrTFUd+kW/DB9wsu59+
	pwgLKhM9Cdr6HxL3tVrDw9FWwEb3kLwr2Ry5Y53dc5u31QM6IGsjRjWV989/AKKW0RU7M6N+nVG
	EmkhdW7Kiw6FKr+9aG2syRcnjre8Vz8iEmm7kf8uky6FmMQwejep1yagJi+ZWd2LoOFeeRRkfwp
	XzZYr1cY2mPXc0W2xBzPNqNPNjfmLI4LSjXCVGXTqOCVqtggEW0mAYwgDIBFQie1aRhRE30Wd6B
	ODliDG2hl/84eiFtRtXHXmcGAogKJ141yd9WH5qVhyUi
X-Received: by 2002:a05:6402:a592:10b0:6b8:8706:8e91 with SMTP id 4fb4d7f45d1cf-6ba37d6526dmr21562701a12.12.1796134285124;
        Tue, 01 Dec 2026 06:11:25 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba6f8fa5b9sm14089542a12.37.2026.12.01.06.11.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:11:24 -0800 (PST)
Message-ID: <e8831f94-a948-41c0-83c2-6e006731493a@ursulin.net>
Date: Tue, 1 Dec 2026 14:11:23 +0000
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
Subject: Re: [PATCH] drm/panthor: Skip job dependencies when we can
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>
References: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 01/12/2026 13:58, Boris Brezillon wrote:
> If a job is passed a dependency that's coming from the same queue the
> job is targeting, we can get rid of the dependency because of the
> implicit serialization provided by the queue. This will allow us to take
> benefit of the pipelining provided by the ring buffer (no extra
> MCU <-> CPU round-trip to have the job pushed to the ring buffer).
> 
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> Cc: Xianzhong Li <xianzhong.li@nxp.com>
> ---
> Some recent effort to improve job pipelining [1] showed that the
> MCU <-> CPU round-trip that lets us signal job fences adds a
> non-negligible overhead, and this problem seems to be easier and
> more systematically fixed if it's addressed at the KMD side, so
> here's a patch doing exactly that.
> 
> [1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172
> ---
>   drivers/gpu/drm/panthor/panthor_drv.c | 41 +++++++++++++++++++++++++++++++++++
>   1 file changed, 41 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index dc8d0191aef4..cfffb9e2dec8 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -7,6 +7,8 @@
>   #include <asm/arch_timer.h>
>   #endif
>   
> +#include <linux/dma-fence-array.h>
> +#include <linux/dma-fence-chain.h>
>   #include <linux/list.h>
>   #include <linux/module.h>
>   #include <linux/of_platform.h>
> @@ -591,6 +593,40 @@ panthor_submit_ctx_push_fences(struct panthor_submit_ctx *ctx)
>   	}
>   }
>   
> +static bool can_skip_dep(const struct drm_sched_job *job, struct dma_fence *fence)
> +{
> +	if (!fence)
> +		return true;
> +
> +	/* This fence comes from our queue, and the serialization happening at
> +	 * the queue level makes it so we can skip the CPU wait.
> +	 */
> +	if (fence->context == job->entity->fence_context ||
> +	    fence->context == job->entity->fence_context + 1)
> +		return true;
> +
> +	if (dma_fence_is_chain(fence)) {
> +		dma_fence_chain_for_each(fence, fence) {
> +			if (!can_skip_dep(job, dma_fence_chain_contained(fence)))
> +				return false;
> +		}
> +
> +		return true;
> +	} else if (dma_fence_is_array(fence)) {
> +		struct dma_fence *sub_fence;
> +		u32 index;
> +
> +		dma_fence_array_for_each(sub_fence, index, fence) {
> +			if (!can_skip_dep(job, sub_fence))
> +				return false;
> +		}
> +
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
>   /**
>    * panthor_submit_ctx_add_sync_deps_to_job() - Add sync wait operations as
>    * job dependencies.
> @@ -637,6 +673,11 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
>   				return ret;
>   		}
>   
> +		if (can_skip_dep(job, fence)) {
> +			dma_fence_put(fence);
> +			continue;
> +		}
> +
>   		ret = drm_sched_job_add_dependency(job, fence);
>   		if (ret)
>   			return ret;

Alternatively you could do:

   dma_fence_unwrap_for_each(..)
	drm_sched_job_add_dependency(..)

And no can_skip_dep would be required.

As a side note this reminds me of my patch where I replaced 
job->dependencies XArray with a single dma_fence_array built with 
dma_fence_unwrap_merge as dependencies are added. So there is only one 
wq cycle for dependencies. Although the cost then moves to 
dma_fence_array signalling so I was never sure if it was fully worth it 
or not.

Anyway, for this patch you can simplify as above.

Regards,

Tvrtko

> 
> ---
> base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
> change-id: 20261201-panhtor-dep-skip-9c6a3e2f7cc7
> 
> Best regards,

