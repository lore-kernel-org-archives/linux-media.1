Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=wJwdP47WlS/BZO8rRIRy3AvbCAN1pMuKWu4DJCG3RRPkXM8Ujisd+LVWORctPd5+Zznp
	 WHt73UvvGf88yWSgCicsmZUMTB92WU7QUfaxWaz5L3fEoGwJMSUXRU/OI72O9bSIgpRz+
	 4m5obLTC+W5xx4/i4yjIhdhyoXFHJI6AomhoUoq06BwvJwRdYKL0QrfD78twilYIGOAYx
	 69JZGu9n7m5Xy38kD+UoTb1j1sYlZf7Fx155/AzC/LTWFqZe8ufekyHWXTaOqNBNFbfhJ
	 aPRWXw7BQ+A18pRMhbJqAu5teQprf/Di1WyKSew7p/sUsSahkdBhfB1xhr333hiTz0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=eg6zL2bW/bUV5HGhyYPZNzqq8jD/KuJ8VM9npysPhGVHIUlWh0RrVnnedKup+dWxHaQ9
	 YcsIbmHgLG0LTvz9vvlqCeAFK/riVHEvf4A3TPnqZr8KUZTWC2NpXPFoAuKmniQO8vmep
	 h7VfQUL0DX4wOl4DnSxCDDVHBNw1D98xsrzj4dQy58PchJzm4oi3rP/HY0riHfZOhV5N8
	 glL65iYc8/QQ9CmZCJVtrZdoXpWCkMlDTeioCOB+w3WjRQZgwBRd3w+lOzqEYo95NgAbT
	 QAJ+X8M3PxqX7jWHKXHvCGBb65vPqRgaoPumnPUZH/xKp01QiFJhn773JweXP6zJOHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C30606A32C
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C30606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec11376809so262891f8f.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=VIcNB8M7X7Dbylho9CAv22AQFUHTN51vx6QwMxV3zIzgtUqRJAhmILwm2Dvkrt22wN
         ZDMOqAu/1wy1XdE0r1C7UJB8EZJ7VgiLzyVj944ShkiGBslg94xHdAXv/w16EgRW9+TN
         DQUEotnJKX9XGTLy9y0ZB7SQ27JblAzdtgRv2e+e/cqjTUZKjv9zHK7hbjUr2/+X1TSr
         L2X8SW9cnKUQaTJCM/20+rrzU3+ZKXOdQwesNqGlMBQKrXNTsDuyBYT+4xV+usZ5xuo4
         nUYQt1uSC+QPtZsYrh9djRNFWnmeAbM/tngbKFpN9yA96utaIbOfp7Khmb9kw4byeYyn
         4+Zw==
X-Forwarded-Encrypted: i=1; AL+hErE3Vy93T0BZe0Qolti89pDQpu+K3W7huihU++ppbiKZKV1VwP4z2T3X9KgSPdDHbkysCZ6s/VYw/kSw6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpx++EePMtelRF4B6KkOd760zXJfv57fvX8k9mP5Vz+brKc1tG
	yTIMQ1RDLGEj48Sva/PnBFvp6vSIPSSwM4mo+V0EWPACPxKIW6pjBwfY
X-Gm-Gg: AZFdTZccyc3Pf/6dMe7fSmvVWdqke/mdGJZKDf5YqcDBP//sG2XWFmdjyPrnymySstJ
	lbw/JXlA1RqckFAzYwKSyvOYTp0wf81veplwu3rK77qs9WzGeVnif4sXbFr0LzeqodDnuL5u6dN
	o2uq2aHla+Jc4HQEQx8ypmWMYf8B7PNUjto0H3xU/SzGD7pIfrO1xFD9n1pf763ZrnouKOC2QeZ
	bHKP4YlALRpizHyqkjjOjaj7eU05iZtgMtn6dfkdP0wVVsR/qom7vUpsPv0jkG5EXxs1d/iN/88
	yiFhzek4QWMOINb7xIjmXzKfme9mftn9NumK7u48j85yHxkTycFqTsrEdGcPR117Ts2Dtl5bgdh
	cUaOy+qZ+KDWVhzTZA7spQEWGrfJGgjq/IFH5kypG9ENq6BPjXNPI7gY6IMypaKKto+fHFrAfZn
	Nbm7lvDDQ0p4BZ0ox3uoecCqBEJe5FhDtWnh7FjfxMDp2wiPuaM/Iq4r5uMuV12laf5aV6hRfXs
	AGsSkbQ7ese/cVxpwwvVO2ZbZqt38CuTIA+pcGapBoSS4BVgqH5UCeLaAPUlT7CpECn4aSRfGD+
	2jjcu5eP9cUrGFl3+ouH4u3rp3pgZ6lXMrpf68Qp8U6i2Ufumd7EgnCE2wATo3FQqqROc2rLOZ6
	hOdH3vdFEEuX3Zmd6RLf/xkhkI8ei7Y8BJu0LrFm2UB2kUgPz4ZQRjwkkZj9XMOWA1o5TXWWVOw
	8qKaTGN8AG90q56w==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

