Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798085275;
	b=NK6bzg+ja0U0kp8TSqXlNV+q9MC89JvZ5bZFVzZevateFlGOw7xIP/5J2y7HCGaC1qpT
	 RO8KocsybYc85gMzSotwtdcmeouZKgCD2PQ/3QUWyH7iwan3g1LunR6Xn/1Q8mlyaWRpr
	 5Zotq9JZMz9GXTVRxd+WdiipOuwlWx5/p6sjVQL/xxbdaTshfwfESHAAQ7FZXxv40k6XH
	 c4lNT6NLsTERepue/yWIkGuGme/g2P2+32XHEdzy6+yIIppD4y3AuDZZU/s42Dhf3SP/Q
	 BmFXeXLVFNjerlVKafy+2olhPhTM3IKHNLr0FDjoe83XVRf+pPLgRxxkqI0qzNH38+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
	b=dColG8bNkm+vNUQDGDpLeqHynDVrjeOljjL1s2kzDQ+7SgL51VMG1twHI4+4nXQp5gVA
	 n1ouxS/EAhKNC0ILM48k/tRR6+iuGSmf+pxfa7LQRcyg+Cx6RhVSSUBHO4LTDMi+pVdNj
	 TGHazaYOrXJG5S4Iwt1971MC0CyForlRmIvDFO7p8ZteEcA3cPRr3Qm7slBzDPXlW1Iyr
	 gGMXM8duR5X8gBK2pu3FUkmN6pNuPwHWTw5q2zHLjvpcSaPCaUTvK7VmqKmtQs+p9ZAoy
	 2UoAOqYU2+VTKrr11B0RL43b5PoVTlp288tyBGzZFWkZpI2wsE2o/hKlxp7dRouZe+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyNUSUr0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13093606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 04:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13093606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyNUSUr0
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681fc996204so2247049d50.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 20:07:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798085274; cv=none;
        d=google.com; s=arc-20260327;
        b=gBXCFSpSXOyY5i6TZU8YSeBNVc4w1tt3xR/nh5bvOT7CVpiviQktTKHy/yjcHyIKmG
         /7qWaalhwBEIMHxUe0LtjdoPeYni6wYAdGMm/xyzwTleY5j3dWECffftd0xJUJT0zYtg
         MKR014rmtav0EaQa9eEQyqSjIWJsNWTrU/rQzjQajlGzDv0qjVlzR/3b88ivUntbfPGl
         Nhx9Dlm2LAK1AbbkXTJl8J6UTRQILguG8MDY0casA+IQZeZ0urG6PG6i1/PYr2MLuvY1
         XCg0fE/AQpPrNAszoKUkAHZPpACct6h/LVrlE36Fd5N0RZsAeKM2RUKPzPwzdqy8sxR6
         kuYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        fh=SmnvSjbFHYeuW0/9ykv+6THUfIw6EeOthurJz4l7OAo=;
        b=Xuy0tuOa0/K4XSUnEZJkj54hp6kb6yv3Be2YEQRWpabghKf/lQPvUyxm57G1srbh/D
         itNXJXe8S2bA8yJMsgLCzBfP7EbvsGh4VkGpZwG7ESCyKRzIQKu+QeGxctOxAR3pH2gq
         Fd0OcSME3q2FvbAeS1YOJmyCBRTgpnAsC3HxoXPGVCCP1T8nEsCFP23OoQ4/O7X55SE5
         +puZ6SqcO+9nI1HjcLstPmBXNVgS9avWzfYmQTD2QCX2Yghtbi5nCHsmGogLWEmZasef
         hoAsHfej9jW2CLxWh9XIHhyW686FrFKKTX3HASfDgmrnf8I/2dPWJ1H/+RYSa1qQ1O2m
         4QCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798085274; x=1798690074; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        b=HyNUSUr0NUw3dpkMuFnezIg+TiBNmQGlA1X+o/X3WUe3Rc4fo703mMMBMmbRqaCIhO
         Edc3lOh0Hq3HGrRiy87XxDKFVsyQnOT5zBuAsEEHIDC+om9+34SnWs+kWDiEdeU8gIjs
         kzyn9p86jt9E9/6TVG47qUSl//ovlaIUjF1/ADgO48eccXbW3PlrRXCOcMfzBSMBDKIU
         K/93rKBw7mRo/rbvmwO8G3Sp0pa4GmZSw83mCmKGStybM81/4sfSn7/6sZXjV80Z5R+E
         VxnYdVuwdxjqaoJkG2BFynt+RqWVKzuKPGxSZFltwZZTe2kHBDO+E160S8ocMKcnRI95
         jzvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085274; x=1798690074;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        b=DDo1ZObKeStBCl3lQShL7gcXEIRcE0RpQ2bw6y5pIwuiZK4yCNqInJq56Xh/1Q4cqa
         WXGhXJrXOl3pUjlhQlo9hn2f/P9IlPU1/IfCScGnrygfRUOvEPUAnRQ7iT44d+wd6fL0
         u+DdyjDNZeRX9zS6WBqVulRIFrey/Pf56mjAlnNyk2yR1LpaHoJUS6cfbd9dEDb69N70
         XCQumeDikNbb+KFi8kzFC2hF+sSEBrFHe0naEW6xmGEQY0Fq54ZEZ4MITGvXLA2cQAAA
         zFDSmjw0SfVsyKwftCxJNNL2UC5vQ0qAJTTgA2e+i5lc+CIaxlOwwutxFAbwVnwo9baq
         bePg==
X-Forwarded-Encrypted: i=1; AL+hErFqp6yRMPD/9wkWOf18cCl9XD3gfYcyGHKoqbUD2cIEY2JygG2v0ABi5ZVP9PyjyLMwN4jYotpNUoQ2aQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLvhdAi1UTZjLZDKEBFwezB4GFccAGU44kuFcuMc8ykaBqsTvQ
	LO1WtrVuXqilD9rcbn2cVSuUqvVs38GaW2N0qrdy7vZEXgTLeBasaq095FOhbwI7r/SHT5n9eGU
	DFo4ORQd2Z81OwWAFB6QzccrEC2zTnGg=
X-Gm-Gg: AZFdTZfMll+y8l4JCK8+269TuGAz9U9YOessk/3bgib9l+Awc9oaYm9WW5gQEwmZqkJ
	kwaZ0w5fH7qlYjSHorgtK849Zjq9yeQTRNgeBmbLFglb6XZbXVMIGpKMkFz8C1BUy0I7ftmTZFp
	LL8B5Wb6D0SNEOieUfu43xUCyQs6MbYxjVeToBSx5qrHVVEHbpktDq/7ip8ebqeqkQ2Hk/JKsgO
	nccyauw2xX0p2w7PeS0jXFjkY0mTdUby8lsbV6XlhxLckDJYUujNyflloo7eRPF4gB/tAHQs2Lp
	QobT5w9nTW5ibvADcztdhKmQzXmLpZrqPHUWmJ/LfDB3N+oZ+K6fcmnKgT7IxOb0lRVT58YpVua
	2h1qeN8Pyk6zQhTegRkwROKYWPXWhMsJ4fdDCGhYyLlGdrkWOGOlLWq+FNWqyC/arGsuTGD15hW
	X6GYS80ui3udMI+mLybQuLvWgMuGtN6Djh1hWFh2Z7Ba/0rEMzNUKI0niRq3q6GyqK8/zrBg6//
	Rny0EeViqF1zLX5rIHuW2Qg4qAyvLIrO7Iyjpo7Y+Q=
X-Received: by 2002:a05:690e:4106:b0:682:15c7:8e4a with SMTP id
 956f58d0204a3-68215c79296mr2105883d50.100.1798085274049; Wed, 23 Dec 2026
 20:07:54 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 20:07:53 -0800
In-Reply-To: <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
References: <20261218062521.515-1-luob87709@gmail.com> <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 23 Dec 2026 20:07:53 -0800
X-Gm-Features: Aa3M54qg9rX5giehAas-pcM-tYF1Yq_CBpKf6aPhXFdShxS97xSqkYwJKXff-II
Message-ID: <CALa7h7F=PGcmfoPiKt7Ws7ER7Si5MU2rXxbkPL8cb35UizCUNg@mail.gmail.com>
Subject: RE: [PATCH v3] dma-buf/udmabuf: serialize sg_table init and map bidirectionally
To: "Kasireddy, Vivek" <vivek.kasireddy@intel.com>, "luob87709@gmail.com" <luob87709@gmail.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, 
	"linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Vivek,

On Thu, Dec 24, 2026 at 12:48:34AM +0000, Kasireddy, Vivek wrote:
> >  	if (!ubuf->sg) {
> > -		ubuf->sg = get_sg_table(dev, buf, direction);
> > -		if (IS_ERR(ubuf->sg)) {
> > -			int ret;
> > -
> > -			ret = PTR_ERR(ubuf->sg);
> > -			ubuf->sg = NULL;
> > -			return ret;
> > -		} else {
> > -			ubuf->sg_dir = direction;
> > +		struct sg_table *sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
> You are ignoring the direction and unconditionally mapping it DMA_BIDIRECTIONAL here.
> It is not clear to me if this is problematic given the mismatch between the direction in
> dma_map_sgtable() and dma_sync_sgtable_for_cpu() below. Can you check how
> other dmabuf exporters handle this situation?

I checked both DMA-API and other dma-buf exporters in the tree:

1. Mapping with DMA_BIDIRECTIONAL and syncing with a specific direction
   (DMA_FROM_DEVICE / DMA_TO_DEVICE / DMA_BIDIRECTIONAL) is valid under
   the DMA-API. In kernel/dma/debug.c:check_sync(), a DMA_BIDIRECTIONAL
   mapping explicitly permits any sync direction (`if (entry->direction
   == DMA_BIDIRECTIONAL) goto out;`), while a unidirectional mapping
   triggers a direction-mismatch warning if a later sync uses a
   different direction. On the execution side, dma_direct, dma-iommu,
   and swiotlb all apply the sync call's `direction` directly, and since
   get_sg_table()/put_sg_table() pass DMA_ATTR_SKIP_CPU_SYNC, mapping
   and unmapping with DMA_BIDIRECTIONAL does not perform extra cache
   maintenance.

2. Other dma-buf exporters that maintain a single cached exporter-side
   sg_table follow the same pattern:
   - drivers/gpu/drm/drm_gem_shmem_helper.c (drm_gem_shmem_get_pages_sgt_locked)
     maps shmem->sgt with DMA_BIDIRECTIONAL, and
     drivers/gpu/drm/panfrost/panfrost_gem.c
     (panfrost_gem_prime_{begin,end}_cpu_access) syncs that sg_table
     with the caller's `dir`.
   - drivers/gpu/drm/panthor/panthor_gem.c does the same:
     panthor_gem_dev_map_get_sgt_locked() maps bo->dmap.sgt with
     DMA_BIDIRECTIONAL, and panthor_gem_prime_{begin,end}_cpu_access()
     syncs it with the caller's `dir`.
   (By contrast, dma-buf heaps like system_heap and cma_heap don't keep
   a cached exporter sg_table; they only sync each importer's already
   mapped attachment.)

Because udmabuf caches a single buffer-wide ubuf->sg on
ubuf->device->this_device across arbitrary read/write DMA_BUF_IOCTL_SYNC
calls, mapping it with DMA_BIDIRECTIONAL avoids direction mismatches
when callers alternate between DMA_FROM_DEVICE, DMA_TO_DEVICE, and
DMA_BIDIRECTIONAL.

Thanks,
Bin
