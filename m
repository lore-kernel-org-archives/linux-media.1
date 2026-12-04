Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406574;
	b=C1XDHT5GYgldv9x2CiWh2hGlUmpj5IRAl/WpIZIJY7HM0HO8bz23Ma6Xm2gJzGugGkLl
	 M8D442IBe1r22L2C6m9UDcZp6+5aUsGJR7kmR5o/MC6wFOtzVgkM5VYz6+5FaIqPJ5iyf
	 KROya8wvS2/NZ+vMUj4nOMng6vfVyL+RwO7R0niy3vpm8VX5Gvrmm0wvDZ3h5pJrFPZhP
	 muHUpLx5j8+WAfMbbbcGfDeg+TXcHLSNGPbALnUoffxRP7vmP6/hSRyuvQhZfkhijvjrI
	 G3NpUvbCgay4wPAZqE+D9cdUCPJJLnUQYrp4Z6F8q2TN4UVG7ZlUKSdhP9saaJiK8KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
	b=uuwNygtiIdMG7Na6eKola84eMn6CeJtA0yO1z8kW1INGBJW1RqP8BP0Erhn936yj9bT8
	 zyovNzmHK4TxynXC14r9zDSLHu4sb6Z50HUQZn5dDBP4PCSqismxOnV3ZR5Jdn7H/LvwJ
	 RK3jcWYQWOJZcd21dQl9Sz/6ZqUDLDK/SQYvns+rGWAgyVawAhLHig5vGII3wgHBUHXID
	 /hsCs4NlHWwGrOZu7y8zeQmKFrUVFJ7x5AoiSO6c7VlmeInT+mydEVMFMrxi9M+WrQ3Ok
	 ob0l1BSYcU+uvh/BxtEbqAKTmPCEZqcnt0dkJ3GTmLJ9AUdLdZcA2QLyO3eqSP896CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JRIyu6Yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C186606A32F
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 17:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C186606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JRIyu6Yr
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b33e2ffso49715e9.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 09:49:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796406572; cv=none;
        d=google.com; s=arc-20260327;
        b=K1NGQh35QGPNSp5sTFUWJLzdXtCdUNQwI1IhiM/kdeVDEi2Kp895+oXCaPXqX090ra
         3w/vBFY2oBw6iYACz5OHucafk443vAnoyzdCda+bBrZiO5tWQXW1qGF5IHIEezxFdIot
         HZJeIH5StFB2T3QS5NcZ1vVjXrUSGAnSEeW32VZAWJR3S1oRQyjoM7iKUK6urXRSFAKk
         /dskMZ3m7d1zLu0XK4a3AUzdhbnbcqGnaVvo3naa9BA83mWu+WZHkS4OruvrGiuj+MGI
         Q8E/+wirg3W/iroUja8gw4HN0ixu9yKpKi46OkRu8g+bAoRsHUEaUsIJVLSSHHPzCNre
         3zeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        fh=nn9mMiUUyTvFvrmjNtSCNuqAaDvrfF7zGl+efzMnCG0=;
        b=FJSmTwdnwBzjuULpLTDViDNr22aOjGeW1DIfoRIQuVCKp1AjYWBjW1Rzda0PxzoyQo
         VE1UHRHCt/nBmd3/pfruXeDLane0shF6Q0aglnoUw1aAi8iBtijDIfc1zTDTA3NMH/a1
         7gyutOQXhSYTJYuQvO+Y4okHSdhgf/4EDZ9A2aMpubSpbGVpJ1vIz3nYRXxvlknZUoEp
         lycG5KoSKm7gYz4l/KqEj7QHkEbYiHU7nLNAPIVfSt0G7T1+T2bxG0msEkVNNZ7SMaCq
         b0tWwe5dujJglaX1L5eIknHlaJWrefme53Wq9X74ULkUHhPgdAyISkrkgo6yUMztqJ6f
         BFww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796406572; x=1797011372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        b=JRIyu6YrZJiGvngni13OsVWWGAEw7httbUqk3fPMeW3sEHD8YvMXqhCuYlNIMndRRA
         t047jut8vrZQm7ul5mt2PgoCHyQvx7cNhD1AW3WeKIN1PSVdLrixp001JSQw++4s/haq
         YvmTZyvWl/muS5y9SOQkDFLqBEXSStxFle5prJjy72NYNGlO9qvptUdFVMJQ42mffsiz
         FEXV9aHYY4I3i0og7rvBgCEnuqdOkAbhnz1U2UlgSkqgcEvsN2bS1Bltee/jQUb6iN3c
         wQfJie/vT8GALDjve4RsJikM6qc90qpjNNbYRWf3Fn27r/VUCzhwsiEB26tyKoMd7cN7
         XRig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406572; x=1797011372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        b=l+bBUI1688T4X/ueWBxYJwsDoCljMTM6pejvm5j2j6NEp7A6eDrnvqfZfQSTGle9h9
         EJaG8aOWrhWOsq9BstZvkDV1k2iqg/gDgt6xzPj+zCAyxwDsuXhCRrgBUN1hEF12W2Hu
         f+ifZ8HwUyKpYDJVZAFKCgHiJmN3mKaq4xqosjFGjDK6Qgf/2o7wxmHzsBT4n6u9aFyd
         49sworSe4V6F4wpCw5k+hEbuvPwzeJEw6J3RoB9Jnk8CPEFMgwZvMxOHBJEfueYJwr+l
         sg0JNhDWGzSImV8CBs2CwOulPeE9odRQQa1T+0bfLYJIXrYoGysaPd4N/JV/GwsRoEey
         vc6Q==
X-Forwarded-Encrypted: i=1; AL+hErFMwRiGnVmil/hVz1D96NwN1mMO9AZAfjkhsORJokMHjGwb3swgLGxwLQDaowRwkrtWOYhK9hSMnl07tw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Vkx+E2w3NQ04NrPujXJI8wG84ZdAOMcwp82knHoq1ik/Xezlf
	Pd/GFINWghZmLweKTBmoUT9hrhc3pCQmdtVTOt6ktLIO1DtSGxlcc+SRmVMDY0ZajLS+xYWxdsq
	UZV/beJV42eMLnSC7q4I6YVIz+JpqfVpuPQ0a/XQe
X-Gm-Gg: AZFdTZdLYtMLwSP/Hn8JRQmrQSgStSym8ffthMt1Is+Mbo1NNuyI/F9ex0tFBgTDOTG
	AQ3+wrIy7WndUzBKPeQlHydFOSGBE8wFCThTByaIUAs6hHeSGxDkYkfkUH9xJI8oHRfkUg2U9da
	zNjnJadv2D3bKdVFFSUcExvfZWUWycaZ62iKyCsxpG6OKdBM1gZ1ASeJUQXyyHaXSbzhStcu9op
	d8x2CgluYnWtO54umlb0pzMz24ho6YVYcbJfE2JZrS3Gz9+PZCmK4225ebZ1inLQ+rfaM3Lc9Q1
	/DdMJmuaug5dzT/daUkxJJnbgs5NR9X3X3sdrfLmxsSnVFI74VJMeKuH79RyZq/o+OBd4TH1cih
	hN36ltVHJB/pLBKDPiX+95k2g1csBJSP34YAnuN+tFfmx851DTKbz8PM0MjK52KBooTHDLpJYXY
	+D5QpXpF9IevvJiA==
X-Received: by 2002:a05:600c:56ca:b0:4a1:fb0b:1c9c with SMTP id
 5b1f17b1804b1-4bbf108d33amr52105e9.10.1796406571657; Fri, 04 Dec 2026
 09:49:31 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev> <20261201-feat-udmabuf-huge-pfnmap-v3-3-144cc7a48f09@linux.dev>
In-Reply-To: <20261201-feat-udmabuf-huge-pfnmap-v3-3-144cc7a48f09@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Fri, 4 Dec 2026 09:49:19 -0800
X-Gm-Features: Aa3M54oC24xvby_64ZhLriKOADafRpMPkrBTO3C0oOodL6DPGGJjjUnl0zp6pgY
Message-ID: <CABdmKX3RoRrL25TLedNf-y6J3kVrSm6ppho1_t0zPSGGzx98hQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] selftests/udmabuf: test mapping a huge page backed udmabuf
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Philip Yang <Philip.Yang@amd.com>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Natalie Vock <nat@pixelcluster.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:16=E2=80=AFAM Qiliang Yuan <qiliang.yuan@linux.dev=
> wrote:
>
> udmabuf maps the ranges of a buffer that are backed by huge pages with
> PMDs, provided the mapping covers whole PMDs at an aligned address.
>
> The existing tests of huge page backed buffers only map a few pages, so
> they never get a PMD mapping or check what is read through one.
>
> Map a udmabuf of 8 huge pages, sized from hpage_pmd_size and the hugetlb
> page size so that it also fits 16 KiB and 64 KiB base pages, and read
> back what was written to the memfd, with a different pattern in each
> huge page: through a mapping of the whole buffer, which must be PMD
> aligned for a 64-bit task when THP support is built in, through a
> mapping at an unaligned offset, from a forked child that inherits the
> mapping of the whole buffer, through a buffer that starts one page into
> the memfd so that only PTEs can map it, and next to a mapped PMD after
> THP was disabled for the mapping with MADV_NOHUGEPAGE.
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
