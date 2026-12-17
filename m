Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=sMMIiGP6hVqXgeW8xw89rsF3vimk2lqjjvKzsf6pVjPtZW2E2y4+0CaYoh1SdrFwOHs2
	 +68wMzrJd4fbKsIyWviNcgdeCHibHdd3ySXGzGHKS9FYFE/tskByRKsLpCXkCyBURizfx
	 vC9k0zTBuFqG0xw3eVDktqM5v0WwUSuEBXSeoJdklFuzngKXrtbZL80tZu2KZFwbLh4zb
	 1/g3sOcffYMPBFoGvbCYIqxS1xd1oX0yjMtkEgMb6e8sZzr35leKNXA5NC++McXwqq8B9
	 Z2UbDmG6gaV4zi3STzt+Vv0fhixN0ygHOkORrjmDBXyko43fUvBtlHzLo4xtqiBv60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=NVQWlIOdTOR22EtSqIElnnCrg7M53BWaQME5IrusZCM7+jiYZ3qdf08XBZIt+uO66z3k
	 8FuU+KoEwKdoHqxscGGpecSGoIjY9h4RYXEyF/4XuCCv89a28N9DQ+IZWHSp7rWxJDWS7
	 MDBu5tUQg2ZFovQKyfKMEGs5Bn6rXJ4QuOOCDbFXgIJMpyO5NnqjwLsJ8FJ39pit2Byhu
	 18QSHMkriQvwA3FEDiXUShih3N1oQlaeVl1SmpBGrW+o7nHm65Vx8fDX2Mbp5e8QDZ1dT
	 Bpi5swW+ZnTgeS9N+veznTKsx7kEvE9A0eFVrX9ADICkUn2jc70OkLZo26Ow5JL0Zfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B7B606A334
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B7B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so332099f8f.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=yF5A5BU9hpbNOiK4Wdr5ohUGu+Kg+cyOK/9dNtpjK5NjqLalaePJTa4Ln88E9b1NTT
         nUwhn+X+bJx+3jf12KyGRAG/R15rRoni1byKtQTNSMETrBtoScb9/bQRrpG8ss2FOX4d
         d2/M0ipY4E4tULR1gBDa+ijEAqpytkRXmXN3EJYLskc/DFwxGqEgfm2jq9DpJf28GYIM
         DB2BMLr7b4WkiPRKxPfRviu1YY8++pR7AjIYFqo4UlLtwXKKSfuIptf+R7xrQ7+uXJ6O
         ZJSZsXOYzO6hisM+3JBnnjgrPrq0sP7IEXwjKa9x1nWIqLK5vyqNUHsRW5KoXOjeFYJv
         h+8g==
X-Forwarded-Encrypted: i=1; AL+hErGhl06Z7uWpWqio7jhCqkqtvCaVfhHiea4wy0LqGO45Jvhi/6PAs0/ze1pdi2CiQUgQQyTQkKSFX44fYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFtXWZoIR1c7HpzxsuQMSnH6sGwXhzuFK7qF3KKR67KjR9vzB5
	DEZHNSdvr39cHj2Adtk+tulRlFkmeLnmQsl2ww5YYPYjPScuipRU25oi
X-Gm-Gg: AZFdTZefYuTYYhZ9wMvpKwtBN2WvdBYNLZxJiBr6I0XKRzVP/ugouHyV6sybogG9Mhf
	4PWL8KKoIcHjN2MPniWeXDejGvKivISwlAHcXDKv2/6a01tzD2S2lgIx231/AuTEMTa+XLenWxP
	diym9A8TecBQIRuVvVEvlZt3Qd/VqHzEz8s+L9z0j2jtzxR2QGVpe6NBTE1W/3CgEDqKpASx1bJ
	ZDXwPsFJJ1GwAcRmnIoRgNdq+nINIMWFXRCQ3WZfxdRXGsk3p/utL8PPABw435tYVj7q4m/HlMP
	2QS/4DhJGOVuStzo7vtQQ99tNloqxqIGViGVCfa3N2M+5VR7LyLjA6s0w8dMH3ZSkFGoZXEaaHK
	cCyOB6RGu4nLPAffTrudhuVpEFKPamdzLlK6fEhLGMirKGB0WMighdI/xHj82EiuSokBCE5p9pn
	GzKcb8ml0pbpBtjd1SwT/QRU6HZym/jw0BlRdJD7H76g5IZN569Wtv3+IENI5eUxtd2hwx2DO7g
	6gAXFK5VW91DdbTPDViyRCrpz3u7gM9oR9567PWgunbZFWQFYFrMMJ+SUzkZ+M04bKlLVVR0vky
	iVIttaSrANeGR0di1hFRjx4qh9K0PAfppiKPZRjc0hFHGulQBIYq6SZamLmL3XcA7K5tSt8halC
	/FMj7v3k6kyCJQuqU8z+GDlh62CLhjYzE4wPpAEy8q95gZnj6OPvXYJtesKMwNLITmBOirgEsaS
	spw7EDoriZILXYdw==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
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
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


