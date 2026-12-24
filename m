Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138234;
	b=woJM9Ci3c2AS0bC3UIBoVS01PLzBmFiS4TYMdK7DLgUwgmFWtLrMlZyQ8Dw7hwPmjbJS
	 GO7opJiEpkMfYPjb5gG4JeWtVXJ07kimdQdYOw2t/w+lmEYYF7cZd5CJ2HncH9Tne769Z
	 rh5+/MVdrwEw4SdyTos8yHTA4xykL5be3xdjnZh2C7mTIRi5SdpYN1FFXGuqTgJRrquA+
	 53RccygUGtXFlOABpIyFNUDor7ET3hy6t67ToWQ/i3FOm6iW5uZxRcK21XsyiPGRr8Stl
	 Bt3zqth+gNELHjkl5Am/+v4lLkTSTN9jCyFHPZdiIDTP98JKuTQB1xdaC2vSBvbp6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1OZtuHeEiB1iSObQmR5HbbRykivy//IDAcX/4BhLEH0=;
	b=sqdTsIV5hq4giaE98E48wFhyCvF9G770Fj1th3tm/Q7srlERYcw6pheBmwlav5UNN3V0
	 MCa8YJG8Jwyp2lBFI6Na0WHEf/xA89sCEr/lIJ39MU2TW/EGEWsFIX0tJFf8o6mxcxm84
	 AXRsgUjRWuLMAJtwxPmHuPAM6Ybo20Wl56/33DAo4WuwU3rNyBgJT6Iejt+k9AaIouKhm
	 9gw+XydrogzMUjSBWnL4FgtXz04rx1noTqsvkP+iHLtDdqX9PS5n0KIbMwTYpGCcYTJBy
	 XLE7NfPDr7Sb/9G1oWU5TaAV46Bka9ppBbK59mjvPEofrfDqyRVlkcDxxh1Ml7e8GBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGV3hLSR;
	arc=none smtp.remote-ip=209.85.160.67
Received: from mail-oa1-f67.google.com (mail-oa1-f67.google.com [209.85.160.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A94606A31F
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 18:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGV3hLSR
Received: by mail-oa1-f67.google.com with SMTP id 586e51a60fabf-46556b9e02cso2406583fac.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 10:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798138232; x=1798743032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1OZtuHeEiB1iSObQmR5HbbRykivy//IDAcX/4BhLEH0=;
        b=fGV3hLSRmXO9CzfvmIsSL5F/feJPV3ZUDOg3r1Ad7Dy0urSZzDYFO1bcP+GCdXCFce
         r34Eh8+v+p0w9/6eGW3pzD1w3/YN2hdbci91NDpCh6b3J16ELEAH8/+ykET0t4whO9Wz
         qx8o6Ei+BHavbXZEoHsSbccIje8nTUUh8VZjKpk/sqI/IiNVCYWwQh0AadJM7BDpZhnk
         ts+GpU6HRhXjaemTbsck0fIcKsOeY/zYR5L8LMxdI8ku2wCyHNUZZYCXuyrK3HtUrQE0
         8Bo/G/Ar5s9UyjbEDubyCtYFrSryst5i58ulrBNRFSliOr4RgvyqXfDfU5DoGTZ8vbNq
         W68Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138232; x=1798743032;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1OZtuHeEiB1iSObQmR5HbbRykivy//IDAcX/4BhLEH0=;
        b=DMAzUFhZriDDHpRi1WMvuRagU6fvMKWPXdh8JxYDhtGSbrPbXQKBD6HgRGPcesUgiF
         /NWIw/LM6ZR1iLYc849UJHIzzI46LKmLzDYiM70PKq2N7YszouiAFAMPUl1aTYLai+DG
         BeUyvg0ahR7vCj3m/44AGRqWngvWLgK7tqifvt8gTbFEIVf5FEkfuv2zF0aRMv9UeYEM
         beWClLNv2ZL3FWwtcXz/iiJDJjJqDad6zE8SvY84u7EsEZ6kr7ZOluFXa/HQEG6MbnPK
         7XpA6++oxspSeRdhiy0xtp/wtOHwcdo1QM16THQkKjiIrb4YWUI2YOQVicvtAKTK7TVh
         8hPA==
X-Forwarded-Encrypted: i=1; AL+hErGhiBQ71xFiuts1eSarzK6nLL111+3DXtyVOb3sW9/pGVACROkRvM8kkCLDBYdxkaspTSQ+LjYOhKED1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/54G8Af+4Nc3h0btMLQhpRznl0me/CYkfkO1QOD001E4zeO+q
	r0QNb1QdCF8LLqV+6/ktH1goZ6dhUcZBVRE9IhQWHNKyfQ2R6CzTuEz0
X-Gm-Gg: AZFdTZfxYa1woG9fzIk8vJGYyZsGPOSiJa8mO/Fyk+62qd4g8QXQ3xbJclx09OmLzKX
	L1gJ6Q42iN5sDmFpHzyYS2lXZrSbS+TdVIbUgFc1qoatNXSc6dXlbkO4trGhwPLbWO0KUYtNKPw
	1wrzDK4THw4S8hExXY6dNdLwnj5Xla86727vekL4E0RiR4yl4L9YCADWM6X9WPtUipZOF4AAj39
	JPMay9atPS0LbvrdkyvZRt222fPGCL1dQ+I/VgF1Hrw9cKxv0R3MaCgPC+hsC6/MHTkN0ZxDZ6b
	xUpp3BJuJrajNJ6biThtJyknoJ331RLKB5DbqhqkgYXOm7H3CzXIzDLzHCdb8c8mcWmfklEYblW
	hC7+uY8LwqpllezRJxOz7TDO9sn7YbvDc0MEqrPTo34DKeFX/+BpOmw5/GcXPIDz0QuMsPaAVdv
	8OCpVu+wCtzUmQbYBWmdMRwRGYO3sc14f59urk+qsSOuV01zwJcdmd5xrC2p8qw3yMnJQLbSap+
	6JRgpnG4BOwa6hoCtk8n8K72ANoKVqQD2DDTkzN1zqlPpAkzzO71MZGK2eigN2eSfBtGcWROWol
	qaEFOGvR4QIAWMEYycwfOdSuW0qpF82j8MllCgKqFgN2lMF3O+SHCfktgPraEbomg2Zagz6rRgR
	jXQ==
X-Received: by 2002:a05:6871:b2c:b0:514:9348:5343 with SMTP id 586e51a60fabf-519824a21c3mr6642193fac.27.1798138232559;
        Thu, 24 Dec 2026 10:50:32 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm4056818fac.8.2026.12.24.10.50.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:50:31 -0800 (PST)
Message-ID: <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
Date: Thu, 24 Dec 2026 12:50:28 -0600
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
To: gye976@gmail.com
Cc: Brendan.King@imgtec.com, airlied@gmail.com, alessio.belle@imgtec.com,
 arpe1618@gmail.com, christian.koenig@amd.com, donald.robson@imgtec.com,
 dri-devel@lists.freedesktop.org, imagination@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, luigi.santivetti@imgtec.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 opensource@mtcoster.net, phasta@kernel.org, sarah.walker@imgtec.com,
 sashiko-bot@kernel.org, simona@ffwll.ch, sumits@kernel.org,
 tzimmermann@suse.de
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind
 paths
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Gyeyoung,
On Sat, Dec 19, 2026 at 04:36:05PM +0900, Gyeyoung Baek wrote:
 > This series moves allocation to the front and release to the end,
 > leaving only the application itself in the apply stage:

I tested this on a GX6250 (MT8173, Amazon Fire HD 10 2017, META
firmware), with drm-misc-next merged into v7.4-rc7 plus board patches,
and KASAN and lockdep on. I could reproduce the bugs without the
series, and they are all gone with it.

- With a kprobe on the GEM free and on pvr_mmu_flush_exec(), unmapping
   the last user of a BO frees it before the flush, 20 times out of 20.
   Mapping over it frees it with no flush in that call at all. With the
   series the flush comes first every time.
- With failslab on, destroying a VM that has mappings never returns.
   With the series it returns in a few ms, with no warning.
- A map that replaces the last user of a BO gives a "possible recursive
   locking" lockdep report on the reservation lock, because the BO is
   freed under drm_gpuvm_exec_lock(). It is gone with the series.

Four processes doing random overlapping maps and unmaps next to a GL
client, and a KDE Plasma Mobile desktop, ran without any report.

One small thing, VM_UNMAP on a range with no mapping went from about
27 us to 81 us here. That's a debug kernel and one run, so take it as a
hint only, but it matches Sashiko's note about the flush on -ENOENT.

Killing a GL client while it renders still causes GPU resets, with and
without the series. That is a separate bug, and this patch fixes it on
top of yours (no resets in 10 kills):
https://lore.kernel.org/r/20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com

Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez

I tested this with the help of an LLM.
