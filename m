Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202665;
	b=nHYWWSWCO5sIlPwqm3pqS4c73GmqeDZ8u04bnlDYwnjrjAgJcT3a67lTshkIHLYjcLP0
	 RD3ZGyYwTvdDSWSBO8+bdPwApgMEarA1fo3kbcaDrX++Pdmd2DQ2SOHXqqJh0HhXGaTPI
	 zS/uvlQqbfa4tKlOLUTHzbKfzptN146NtWoeKSv6amLKjA4z4xHrXZDwrpHR+xwNq5cFb
	 VqnndKNVA/rebEMsN4qzVf87wUcD2xAhaJ+bZAnGqNOZ1hSrP3sIrbufn5VhgfBXW1xf4
	 Sz/k5MyAOGQIXQyR6JGnjyi/32GbL960ygV5ABpdcBaIamaIgq1gdXTVsUfXw5oTQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BcqdIRcFQmGO3ivPf/H4oWqUwBi0uSxTYy0rM/eMXMo=;
	b=2dzBj5cvwglvKOa8cHHvd79k69vKKC4gRUfUj3Ts0bG7v+uUQL/UrJ+UGPuTfOIhDQmi
	 F2wv3VkSY3SH89hWu6eY2ZA2djTrKDwxNg6h29DEHh30THPvuV2pXOcHzCX6DL6SWSuUj
	 B04H48BETE4VcUA2iB1Zrt34fmOmeLRrx2J9prKxwuu/XwHrR0ipsksj4JRd01Cs8eABz
	 dbW753qXEUF42Bjw4/5U8PSJ8XMBxHBVpO5CXtP0PM0p4lYwP/3p4xbHuT+FaxxT3KP9u
	 qzdEHPOofU5VsIny2p4lgTUSAEv/hoTj9GCacOrowxPh8IGE98WYn6PV1u4XQ8EtQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ursulin.net;
	spf=pass smtp.mailfrom=ursulin.net;
	dkim=pass header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b="CMY/NDhA";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F6A606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ursulin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ursulin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=CMY/NDhA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so65035695e9.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 01:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ursulin.net; s=google; t=1796202663; x=1796807463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BcqdIRcFQmGO3ivPf/H4oWqUwBi0uSxTYy0rM/eMXMo=;
        b=CMY/NDhA7e2KNnMQaKG9wCZT87P2002cO78oCFH4rrSv0KvShlsXeccK+fhApPzdzp
         nJmuTCeM/Mdbg+cHSEUCUYhnf+7yvYYvVRKBtxO5tTGklEKeh+s30wy6yB7x1l36xMYB
         nrZzPHGDzjiawdIbNSVFSSJ3N0prwPzNMSBidaA3XODY6mzIEvKegKpNiGGXhIig+Gsi
         GpzqSQVZld5Pukzs37ElupfYmikmSDinpGakcXb7zVM7RO9dqDkUjWkmpLFme2TcjugI
         nRNbFrxYfc833uPwJ4CNVswndGqV8Pf3AFG0i+iLIYpGPjt3ybfGSsq4SYsjhZIQwQM0
         oOYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202663; x=1796807463;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcqdIRcFQmGO3ivPf/H4oWqUwBi0uSxTYy0rM/eMXMo=;
        b=qJ+0lSyie0tQYgAniwZAcZyRn9lgxaaTIRvwni5yB33NREBRFhbDUfu8/8FKNnSptz
         CTOCJro5Cjs9yu4n4mJtbAIx23IxWM69fVlWy7FRJjGrByoFaoVXJN2ZNxG4usgFIIXZ
         IZ7Y57SMoLYuYH/6CvMAEeGCdZeV2uvofLSilG1hGRqQ36TwTMX+INIpe4XDcASmk1nk
         ZXk+75p1WRMAaBMkPsrfB2lUtzHLDgkvbAbzrirLMEQE7sSYn31GFElfGsHttJjpVRTT
         uKz10lEEKYvkdzfvD+iIudd8WcGC9iZfzT8erNQl46BtPAy2uh0zbgEpsyJjC/JBqbd7
         Cx+w==
X-Forwarded-Encrypted: i=1; AL+hErEZkqwwL6P4Bz707s+mFrTnC7NGnw21pWpitEUW7eW2mGXqdNT1O0GhsBzrsrpH8UUJwCvuFhlEMq1CIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/45FhuhKKJtFIc2tYJqkRjyG/n5B3lr2XuVNAVAwxNtf9k4SZe
	Dq2muWx/o02aCL4iRkyYjf1vnMFlshI35ymy8Ret1CWjilrQ97Ze1R1wghtilDHtUOs=
X-Gm-Gg: AZFdTZeo45nLJcvL76Eud9z31LePB+VXQUe0fK9Ruv0F3K2Wd0BpJ+NiAWoiWYPCZrb
	ChhU63oPXq4srf9UMWgzqt55Yj750bm29a+0bev9xY1ONRZYtuqtMNSdjE9L5Fjzmpp1hB/vyRb
	nYpLBQG5BM5loTvmhjPQkzFvnSkxTDCh+kJvf47iZKNIJAEiCPSIC0dFRZVaFMc3Rs9YsXTH4G4
	4NgQ1bAT9BzFJdbflMoxYSpNBYrNcF5XujTshs6M5L3CFVlXpsxaUxffiNl+7URTN0/x0lZRECH
	E6HO3ARpwIQOBJ/Rn2arWuJOw0o2/OqlTdOHSN52VnHP/eBMsyw/7SvsCsnp9/Zp4tSkaBCdWVM
	/JyKhcXkcMoZpgecDVGu8huAiCh8hHhe0wLRJC59b5Ym60NoUo3+QCJmvlvszUl/aEmV7FNC+NQ
	Z3K9zCdJidtRdwTdXfuQLmb/H0pnxz5F9WIF5ORGIX0m7BF2+TGL4wbf7TLjlg22qLS7JomK8RK
	0Ea94HZg+PGk4AoIajIW4Fjv9hR6jcfKz7SORHC7lxm3PC/M+AxeZjOYH+KKkP8K5wD1DJf8BY6
	qufUxFDeSRbNEeFDrIZ5unU1beEQDo9wqW5tcd11jic9
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr839297545e9.28.1796202663100;
        Wed, 02 Dec 2026 01:11:03 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm737736515e9.2.2026.12.02.01.11.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:11:02 -0800 (PST)
Message-ID: <0efbca00-a2d6-4602-9e97-ee3d1573cb73@ursulin.net>
Date: Wed, 2 Dec 2026 09:11:02 +0000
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
Subject: Re: [PATCH v3 2/2] drm/sched: Eliminate NOP dependencies at insertion
 time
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
References: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
 <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 02/12/2026 09:00, Boris Brezillon wrote:
> All dependencies get added through drm_sched_job_add_dependency() or
> variants that call drm_sched_job_add_dependency() internally. At this
> point, the job is already attached an entity, and we can do the
> same-entity check there, so we don't insert the fence in the XArray in
> the first place.
> 
> Note that we keep the elimination logic in
> drm_sched_entity_add_dependency_cb() too, because dependencies returned
> by ::prepare_job() could also potentially be coming from the same
> entity.
> 
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> ---
>   drivers/gpu/drm/scheduler/sched_entity.c |  8 +-------
>   drivers/gpu/drm/scheduler/sched_main.c   |  5 +++++
>   include/drm/gpu_scheduler.h              | 20 ++++++++++++++++++++
>   3 files changed, 26 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index 03e68b4102d5..39419b3ac552 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -473,13 +473,7 @@ static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *entity,
>   	struct dma_fence *fence = entity->dependency;
>   	struct drm_sched_fence *s_fence;
>   
> -	if (fence->context == entity->fence_context ||
> -	    fence->context == entity->fence_context + 1) {
> -		/*
> -		 * Fence is a scheduled/finished fence from a job
> -		 * which belongs to the same entity, we can ignore
> -		 * fences from ourself
> -		 */
> +	if (drm_sched_entity_can_skip_dependency(entity, fence)) {
>   		dma_fence_put(entity->dependency);
>   		return false;
>   	}
> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
> index 85a49e219837..5f123a5e39ff 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c
> @@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_job *job,
>   	if (!fence)
>   		return 0;
>   
> +	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
> +		dma_fence_put(fence);
> +		return 0;

I thought we could be braver and unwrap, snipping at the root much more 
than just the plain fences. As written it is not super exciting, but I 
am also not saying the two have to come together. It can be considered 
as a follow up.

> +	}
> +
>   	/* Deduplicate if we already depend on a fence from the same context.
>   	 * This lets the size of the array of deps scale with the number of
>   	 * engines involved, rather than the number of BOs.
> diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
> index 3b0978fa8cf0..b2e9f6df68e6 100644
> --- a/include/drm/gpu_scheduler.h
> +++ b/include/drm/gpu_scheduler.h
> @@ -734,6 +734,26 @@ void drm_sched_entity_modify_sched(struct drm_sched_entity *entity,
>   				   struct drm_gpu_scheduler **sched_list,
>   				   unsigned int num_sched_list);
>   
> +/**
> + * drm_sched_entity_can_skip_dependency() - Check if a dependency can be skipped.
> + * @entity: entity the dependency will be waited on
> + * @fence: fence representing the dependency
> + *
> + * Returns true if the dependency can be skipped, false if it can't.
> + */
> +static inline bool
> +drm_sched_entity_can_skip_dependency(struct drm_sched_entity *entity,
> +				     struct dma_fence *fence)
> +{
> +	/*
> +	 * Fence is a scheduled/finished fence from a job
> +	 * which belongs to the same entity, we can ignore
> +	 * fences from ourself
> +	 */
> +	return fence->context == entity->fence_context ||
> +	       fence->context == entity->fence_context + 1;
> +}

I'd put this into sched_internal.h unless we know someone really wants 
to use it and has a good enough reason.

Regards,

Tvrtko

> +
>   /**
>    * struct drm_sched_pending_job_iter - DRM scheduler pending job iterator state
>    * @sched: DRM scheduler associated with pending job iterator
> 

