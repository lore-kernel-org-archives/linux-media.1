Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797667346;
	b=osjgPGHt6uT2SFrKSeLyJlQ+FAdvTlJA6tN1+ntxVog1ZohVKZV7HBwQ+91lNC5Zk4ue
	 HI9l1A00z3yVi+MlctryClWq7r+Nz9P+R7GgQgB2UyZNf2/fdrQ4VkKwzLp9fKrqGKkgk
	 3WJqcxOtKE73cdSyrAaF89RHbHWH1oC7ExAWNJ5l5FC5J2U+UCfrWkAGrgRqXhzVqVyZh
	 LKsWRGRRDO6UzC7Oy4NalIf+2aL8VNbFqykfD06InYVxlI9XDCnm/B3tRJqoZRvrUcJPY
	 z19CaUrcc6vk+N+1ecIGt99OjTu0to+8pYWghx/MTpFtjPjAFtk9rzOulvB8vWHeeHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
	b=K0jZLqQ/Kdhy5BX6KfirLtUnrCOZm6lraMmAVCqiisQSjufnt1KD1/Pbp1btP5PdaYNF
	 15NcTPGAszLEij2mG9pFLxXayrXNrxKXg2RwqD/MIBl0meQ+Vu7w/BUEkY8yufDb8Qqga
	 BEIGEjRR3cPKuN6RZEi6V/Ns3YGlEJcv2PXJTQr+FhPLpEecARTcYdLB15s73olQQjOJ1
	 x0NWvLkiD1qlhlCkRYMaH4aO7K3P53p1qKkCjXmBBgh8uc7F3gzFdFVtpnAPwq8P3oH0b
	 psRMf1jVzZtKZejRCPYA1mjrWclokqwkxFpkFozmFpABSLgO9WgeWXezrhqzZ1o5xjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgU8pk+a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCF7606A331
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 08:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCF7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgU8pk+a
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7c5cd6c67so26942467b3.2
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 00:02:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797667345; cv=none;
        d=google.com; s=arc-20260327;
        b=Yr0crGzSbeOMdxBQhAQJ8vIB16kDve95KrXQ4Fs3CA+zZ6rgU2hVEgeYTtszel48fa
         /wbHicwOMGw3mGYtHGS5kpH6UXcNVPHJllE6rwM0TXzcyNOVYgTHrg0iwaJMfPutpPkj
         XNaaRv8Vr6fT3hpb4QWqexsrmMB03epM8arrgNz/o49Kecqc7alteigb+1Qt2OboiwT0
         EDQBbs5U/Y+xf1Sgn/XUzdVlb7qe9hoiWOGTlXIQT+mRFkQotk3O7znYhVQaU364ukv5
         wbul/FbPI55NMbgxYaE7+n7xiGrUj3+oxmsbHUsc34p7JvXbvVrVVgGz7dMVfZ35eeMv
         +gkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
        fh=KdsvzQLETvuMeFJP5F18t2D9GjScppfDr8qjF0q13a8=;
        b=X+2jGo+Qg7s4cstcOK/CHcY2fOl+/ji/htAIDXRDLq4Wn1Onpc3HWvFqx84vDjTWAM
         kf9ZO5jpi6wp3lQrP2HwThP67pRmkaFQkn5RCJda/HkE/RI/YtnuWxSYBzKTYn/RsdLg
         rmBQ6mf7ynSNkgjRKFwAm3PiKba/ifv3T2b9hKRpLZqf3w0pxvs/d7LgjogbeEhCBF6H
         feefNmpbIIxIQuMyYjeEsuHgv4AdJS6NF5eGikKxN6BsJi3/7tiRZyMqMVXeoZ3rYwBK
         ub5ILnN4N7ngZUGqizETRROx8OmbDIFZLEbj1hwqxMI6j54ISyQThFUtxhiFG6XCUnjx
         eeBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667345; x=1798272145; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
        b=KgU8pk+aiS2qlYnsSVNiuX+UEtHO33i57pRHGbSDveSzwiSN92vUatsQdubq056+w2
         kzeEWfxoMagmNF69xZkZwmnhRYtESW0i5+54e+rXatNiylMmUyyVLHK1Ulq3Wpqdbqj4
         v10P9IQEA+6RkuN9BVlSL3G6wCj2yvZhJ9uM9L3IGTbjKcFmQLv+O+odzoQzyEL0TNMz
         3rhUv6WCNPD11fAnffaK2Q+2fmHxWrsqpF2XdY6NUrvmV+7BflcUmNHY6Lk7UisLVXtV
         apDU2ecsY4Dqm5rmeJgDLw7ndT6efni1CKEaG/JsoTB4dES83R+fWZ/YuwmXvCGkeeyc
         tyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667345; x=1798272145;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4Srg2tO5LDMHzDlkpWFab1gFHqQabFLnPvLNzJ3yEck=;
        b=tvzg++tSXlkEQ18aUEwGBpmnyBI+uZtAsgpuza4iQgdo1i07nVJIIVH/Czj57ZM8QN
         /UReUVLZCxifDuLTKXX9C2jgRin27MKgUWAxmCwpt5CFSOGkOOfAfxRhxipmMxFwqYDv
         m5Ii7M9VrEf5kzicwDskmlhG24MKN8vPifJNH8tnHxOjgczgBcmkqxMnEHcN5QIMa3eJ
         OMFbqsK9pU04y54KOhoBMjo0Q836ZBQSa216i9ZPePt+VXF17uGyXKOpmFrTqz9VKi2V
         G9c+aWo+fVM+SAmQ/2KsMHEpUmPUgLOsawnMoZcz93EjGr0YoNd+gl4Ss7PQlp80PWZt
         oO5A==
X-Forwarded-Encrypted: i=1; AL+hErFCkP91NhHfMz01BvO4XDz/YfUHm6UpbWcMdyoGi++rE+Q1erFicO0vBdwy/vZ9JHDA65zqE3tejpJ+aQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7tgR8LgrAN9bv26AOU5OqVpfCqiwHmE+6fXhURnMZv9W7Gn67
	XRZr8BYewM4J/iwE3F8ePI0J2WRvDxyiNk8bv9dC8BSpkTIykW+h1HnZ0TL75RdXwP3SSHNkmzc
	HePOyK5psgsVUVDBnLKwJY5EDmM4P+Rk=
X-Gm-Gg: AZFdTZc+LhBqOAUldtbjokSTFrrQDD/bPyuXZ7LMbj0jwEkoYi9617i54xmjuor4s/k
	PNyXOiB9qt4f2cxzsVN9EQn5WVRww/+DkE0BqRRG2Qt3ZwgX4xzbRjiDCIaMWqoP7zc1AjJi8Tz
	DwtXYM/4SQ2/etCcy0lOEYCRVVVDQc+j6YSBaL+2NrVXU+/PBbRkvuq/XrhuagVQNhkX8igDfwy
	wxF4jppMtQa7boF2eZjomGCOdzPA8Kv6xfCXelBrtcHErNiew2C1bjJU1VrcGeze29zH73SBmCe
	Bsu90cxLck7/IBa80x6Rhyd5cc9TxoBaCrQRbFW0BhTLqa7H7PvjCok3oxIXfcZKyZIxmYW1gie
	738agkMiFAy2GvDp1Kv2pRn9E70Rizui6p220xBSbVMmdkWsnkX0j8l58noPjQYh6Wrz2SxlFG8
	e91wXF+B8=
X-Received: by 2002:a05:690e:23d1:b0:680:ab94:103e with SMTP id
 956f58d0204a3-681d9e81fb1mr219643d50.25.1797667345244; Sat, 19 Dec 2026
 00:02:25 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com> <20261219-pvr-vm-bind-v3-prep-v1-4-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-4-fc2a400f9e83@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 17:02:12 +0900
X-Gm-Features: Aa3M54pCgRimdw28gK2ly23-nVvNzZRwOJwepuIKZ1nwJ1ELMQTrmuQ9O_JpbnA
Message-ID: <CAKbEznubEXDKxWGcF-NrtMT0wBJk1soC1fjz-ZdwLeHVv=_Gfg@mail.gmail.com>
Subject: Re: [PATCH 4/7] drm/imagination: Fix UAF of removed VAs before the
 MMU flush
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
	Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
	Jiwoo Kim <arpe1618@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

> The unmap and remap callbacks unlink the removed VA right away. The
> problem is when that VA holds the last reference to its vm_bo: the vm_bo
> and the GEM pages can be freed as soon as it is unlinked. But the
> callbacks run before the MMU flush, so the GPU TLB still holds
> translations to those pages. The GPU can therefore reach the freed pages
> (use-after-free). Defer the unlink to fini(), the release stage after
> the flush: collect the VAs on a per-op list in the callbacks and unlink
> them all in fini().
>
> Also fix a missing flush for maps that overwrite existing mappings. A
> map can also need an immediate flush: when it overlaps existing
> mappings, the overlapped parts are removed. However, the flush
> condition only checked for unmaps, so the flush of such a map was
> deferred until the next job submission. In the meantime, the GPU could
> hit a use-after-free. Flush such maps immediately as well.

Sorry, I missed polishing the commit message of this patch.
The message I intended is as follows:

The unmap and remap callbacks unlink removed VAs right away, before the
MMU flush. This unlink can cause a chain of frees:

  unlink
    -> if it drops the last reference to the vm_bo, the vm_bo is freed
      -> if the vm_bo held the last reference to the GEM, the GEM is
         freed

As this happens before the flush, the GPU can still access the freed GEM.
So, defer the unlink to fini(), after the flush.

However, maps defer their flush, so a map that removes VAs by
overlapping existing mappings reaches fini() without a flush. Therefore,
flush an op that removed VAs right away, even if it is a map.

-- 
Thanks,
Gyeyoung
