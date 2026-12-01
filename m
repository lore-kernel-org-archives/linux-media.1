Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142542;
	b=L30BPnjRlksOPllSygl/55Lw99xv3Dye3cvpBXFUrExSe6b9KDuFnh24yksB4eREaKtw
	 FZ9eYjQ226trSG69hemXzXKIyP8kf3PcA9CIqBfrc+sRiIfzrSNXCM06w10Pyw6PcUf13
	 26pKJ8fV0vZptKZ4WkU99Pxhl7nWNRJjIOXdbKbR9nujAk7wC/tvWg7W5Erktemnt/iwf
	 obe38sIZKLA4wxA7mXErnqgrUwrup9k6sXmmOhRugjlatmIt8pf7Tli+1zQRx0QlP9t0N
	 IZPqvq/RCITRKaLbo9KH7OmwV4cNj3Ah4KnsZ+GMF9dcXwwSKsUXVg8ZsNxHELYBKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Js5o51dG5LtKrq2hStADtn2jeIXUbSmrwTpbVtP/Rc=;
	b=RLxj7BYMhx5TAyU6YHi5rAcglXTTBzBFtLEtwc9hv8zHZtQomdqXb1clE+XL6dTB9axA
	 bZ8oIs6Ps9oWmE3TaVUZoj5XeO38homONOTR6n/vua0S9x+M4nkeoQlC+niunqqybzxVq
	 pwP87rNPzZ6NQXizxSAYyvhsA7NOQJ+7bu0R9Fzbgw9e8yT+pBoI3c4LkIiBz+BrXkIYk
	 XCYq0JqjHrni9tIlfoCekd8vBPB8BWZvJUeHG/3sHgb27kE80WIbeyvDii523soZcY1E0
	 jxFvCrB4ZWyu1yKvDqZockuldRXx8KKKYG9qmDK5dMw27wZ0ijrYhXQ606c6nLVJlhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ursulin.net;
	spf=pass smtp.mailfrom=ursulin.net;
	dkim=pass header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=N92dHW8p;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B830B606A33A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 16:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B830B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ursulin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ursulin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=N92dHW8p
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so8667499f8f.0
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 08:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ursulin.net; s=google; t=1796142540; x=1796747340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Js5o51dG5LtKrq2hStADtn2jeIXUbSmrwTpbVtP/Rc=;
        b=N92dHW8pZ5je5+W/e/cOdLJSX4OvciJQldtWOBrrdViuq8KloNxHQ2D8AdNZi1W2ci
         z/RhzC9r4tfKL2yWbbIEFeEBU1hmyUKR9bKPa6nwmuE+K/TFQdL+P+fnZ3CbpyZV+UIq
         1+0G1UCV24Pf1LDhVf1Ov8o90nMMJzGdwrufoUOGWUOpECrK75tVVzz9c5hOcvrIoio4
         f6iZeI4xSs0866BHNJ9OhinCGpMNjaW8z4p5ImPA08ki3RqfXz4rPDf0LB37lHHI8uyo
         ADyj5cvP/YrN8YBYgQsm7xaZC6vtsFUgr9rLtKp4SgsLzLTrjTiNUK+/VXm223mFA0IG
         lxGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142540; x=1796747340;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Js5o51dG5LtKrq2hStADtn2jeIXUbSmrwTpbVtP/Rc=;
        b=NBv0MaBdHO0KV/QFj/cefodbfdvZ5yih5aAHyJSHEO/Xqnk1SjkyABihv8/iNC4G3w
         nNPAeepcB4A+3jaSU5VRR665ue4W8MRSJDRo811KUoYnXEgk0CoqbhUGNtsmAXpBzDwB
         hqR1h/mE7l6q8jiqKvhFFe/BN2gnfh2RaPMokJxHpGn7Jmthaf0e6G5TH/Piqfwc92N+
         pbRC8MCE2UeFR5oCqAtSi83I27nGUj+YOybzHDj/v0uZ1kMCjGMW8ncR/o/pA+gdqs4Z
         tCF0CjDcgPAa+BnLE7pFHF3cRXZFOP7Q3zB5hvpGl6T4lfMDNLa2Lo7m9HNzP5uEAV7X
         lfkQ==
X-Forwarded-Encrypted: i=1; AL+hErGnW1eowTz36VaGyh/RcgSIV+PRqQkPd8GxL9bd49dL3m/R8LmmSB9BErrMPvd2FBTKrlaCJv5AV2Pa5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9QsANI1BUC8Dnthraiw9YG7gix+SDSHehRVT465hOtVBaVarWU
	3iFB9390XgPlBYz2uF9fjaxrBy4iCXWulHcRqGCgzex5DVceFJxsWvysJ0hT9N+7OCE=
X-Gm-Gg: AZFdTZfyquLr/EYVU20CEIWPzjkS9r9GlIy4Mgpq3Hc17CfPEQncbJVUWw8+ZrtYOBY
	NIVhkSDg49nddh8pOMJh8XHlw1JBUPo4oihgtgmtle70+tzL3mm9vptgGmChtj9dano5UHCmUEc
	Zmn50TD55uXwbaCIJvzgllYK9J/mYnfOyS301s2UoWpvyLW32ZumHKX6hKTfxvQK6nQ7g44ElDr
	MQ+mMrvSm8QvAd8Rpo0NhtWcxzK9iQbKxc+bj+m8pExJSALV5qnkK/go2ddXCTcOlRt6aierDtk
	O5vt+0U5/iIac1W1fVFBVAwm+kece28M4r6gvvIs/ghp7r+Ht9rMvdHXY12pKfzmd6JQtAE3Rdf
	wAnPYECfa6gNGSqm4VDd36czpbY6lmoP8Xwryrw2Xos+3+iWiP11akgPnHZkwKliYM90o0ux2aL
	CRS/pKTBYNwGFbp979olFepoaweu6sE1BoZKhglYR7FAW8bhW7jndMhpbCbZk3gSOg64RcmtoWf
	hoOPlEyUPLTSEj4Hr/DBTuQ0mIuhTT/WZi81QFhspQiUGSYKmw7di8mqorwDI/sHcii3b/5ihTP
	VS6rdBjecDKplLLOgP24AOCfz4yr92C1Jey8rmtjFrwP
X-Received: by 2002:a05:6000:4a15:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4abb2ecfb9dmr72251941f8f.27.1796142539733;
        Tue, 01 Dec 2026 08:28:59 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm71646083f8f.10.2026.12.01.08.28.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:28:59 -0800 (PST)
Message-ID: <39c6db02-b9c0-4542-bb71-da0ca3efc166@ursulin.net>
Date: Tue, 1 Dec 2026 16:28:58 +0000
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
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>
References: <20261201-panhtor-dep-skip-v1-1-432f313dea0f@collabora.com>
 <e8831f94-a948-41c0-83c2-6e006731493a@ursulin.net>
 <20261201171438.504a0ccd@fedora1.home> <20261201172039.00326c32@fedora1.home>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261201172039.00326c32@fedora1.home>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 01/12/2026 16:20, Boris Brezillon wrote:
> On Tue, 1 Dec 2026 17:14:38 +0100
> Boris Brezillon <boris.brezillon@collabora.com> wrote:
> 
>> On Tue, 1 Dec 2026 14:11:23 +0000
>> Tvrtko Ursulin <tursulin@ursulin.net> wrote:
>>
>>> On 01/12/2026 13:58, Boris Brezillon wrote:
>>>> If a job is passed a dependency that's coming from the same queue the
>>>> job is targeting, we can get rid of the dependency because of the
>>>> implicit serialization provided by the queue. This will allow us to take
>>>> benefit of the pipelining provided by the ring buffer (no extra
>>>> MCU <-> CPU round-trip to have the job pushed to the ring buffer).
>>>>
>>>> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
>>>> Cc: Xianzhong Li <xianzhong.li@nxp.com>
>>>> ---
>>>> Some recent effort to improve job pipelining [1] showed that the
>>>> MCU <-> CPU round-trip that lets us signal job fences adds a
>>>> non-negligible overhead, and this problem seems to be easier and
>>>> more systematically fixed if it's addressed at the KMD side, so
>>>> here's a patch doing exactly that.
>>>>
>>>> [1]https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46172
>>>> ---
>>>>    drivers/gpu/drm/panthor/panthor_drv.c | 41 +++++++++++++++++++++++++++++++++++
>>>>    1 file changed, 41 insertions(+)
>>>>
>>>> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
>>>> index dc8d0191aef4..cfffb9e2dec8 100644
>>>> --- a/drivers/gpu/drm/panthor/panthor_drv.c
>>>> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
>>>> @@ -7,6 +7,8 @@
>>>>    #include <asm/arch_timer.h>
>>>>    #endif
>>>>    
>>>> +#include <linux/dma-fence-array.h>
>>>> +#include <linux/dma-fence-chain.h>
>>>>    #include <linux/list.h>
>>>>    #include <linux/module.h>
>>>>    #include <linux/of_platform.h>
>>>> @@ -591,6 +593,40 @@ panthor_submit_ctx_push_fences(struct panthor_submit_ctx *ctx)
>>>>    	}
>>>>    }
>>>>    
>>>> +static bool can_skip_dep(const struct drm_sched_job *job, struct dma_fence *fence)
>>>> +{
>>>> +	if (!fence)
>>>> +		return true;
>>>> +
>>>> +	/* This fence comes from our queue, and the serialization happening at
>>>> +	 * the queue level makes it so we can skip the CPU wait.
>>>> +	 */
>>>> +	if (fence->context == job->entity->fence_context ||
>>>> +	    fence->context == job->entity->fence_context + 1)
>>>> +		return true;
>>>> +
>>>> +	if (dma_fence_is_chain(fence)) {
>>>> +		dma_fence_chain_for_each(fence, fence) {
>>>> +			if (!can_skip_dep(job, dma_fence_chain_contained(fence)))
>>>> +				return false;
>>>> +		}
>>>> +
>>>> +		return true;
>>>> +	} else if (dma_fence_is_array(fence)) {
>>>> +		struct dma_fence *sub_fence;
>>>> +		u32 index;
>>>> +
>>>> +		dma_fence_array_for_each(sub_fence, index, fence) {
>>>> +			if (!can_skip_dep(job, sub_fence))
>>>> +				return false;
>>>> +		}
>>>> +
>>>> +		return true;
>>>> +	}
>>>> +
>>>> +	return false;
>>>> +}
>>>> +
>>>>    /**
>>>>     * panthor_submit_ctx_add_sync_deps_to_job() - Add sync wait operations as
>>>>     * job dependencies.
>>>> @@ -637,6 +673,11 @@ panthor_submit_ctx_add_sync_deps_to_job(struct panthor_submit_ctx *ctx,
>>>>    				return ret;
>>>>    		}
>>>>    
>>>> +		if (can_skip_dep(job, fence)) {
>>>> +			dma_fence_put(fence);
>>>> +			continue;
>>>> +		}
>>>> +
>>>>    		ret = drm_sched_job_add_dependency(job, fence);
>>>>    		if (ret)
>>>>    			return ret;
>>>
>>> Alternatively you could do:
>>>
>>>     dma_fence_unwrap_for_each(..)
>>> 	drm_sched_job_add_dependency(..)
>>>
>>> And no can_skip_dep would be required.
>>
>> Yeah, I guess unwrapping things before adding deps works too and avoids
>> open-coding the is-this-the-same-queue logic. Thanks for the suggestion.
> 
> It's a bit of shame those are not eliminated before being inserted in
> the Xarray, but that's good enough for me.

I cannot guarantee I am not forgetting some gotcha, but from the top of 
my head I can't remember a reason why we couldn't do that. On balance 
it's probably cheaper to do it straight away. Send a patch? :)

Regards,

Tvrtko

