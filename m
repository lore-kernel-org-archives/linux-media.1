Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389277;
	b=HsfX4BmZT/sotUHGjg6e2atPA0h6JNn/c9Ph7ELZD5pGXnlsEXfUcmK0ol8eME7H5elO
	 eycOxrp6XU6U7AqY67OagVdXVyrClQ/j93Lv0pxGX51II1bFVflsOUowQqyj3yVxZ3aTo
	 s8uj/ktv8L2fupW9zsQtQiYRjIWkPDm2aCkz0wQEgQ+bl6GVkM6TLGvpQvtPWNoKK9TLd
	 7TUyQMxlCdmaSoe6uShjZG94d3osWcLcz0y+K9ae8wqtMWwnx1hgpv+Pszq85RFkbwQUZ
	 jqt+0Tmi3uh4sKKjKou12AJ3qYGkwVWDvNi9hy5Vs8OvepQKjtcsUAdEM8gxFp9PsRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
	b=3Rzzo6zpNTEhGikGsZlHJItrgFy8m7LbG2i3ivwllYbX+w+rL20aYC62GMV88yRkKmW8
	 ahACrvC81t6K09ywGRVrkh5Lvgu5f3rKHibKPT8BYYQ8lRCY3opXhgUIjrPj1JRmClvCC
	 TILrfzxRMMjMa4veOCDtxi3mY+WtPNE0guX8ZH7pEczRBTjXcR5x8oN7Z+x5ZIPj6qWD9
	 t0vwIfxrFQKSRf/ahOB/MTydqJzLcQpFPeHX48O5IhkyvmpKWc0Oy6M6ASOBItu1iI0Ip
	 IeKcppTnwtwYqVWTVjaQvHNfzTy3TInvMTvrtug/j+cMdfnaDgiyfHpmH+e8Fc7Bglg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Ir3UlkEf;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84243606A334
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 13:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84243606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Ir3UlkEf
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so1189236eec.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389277; x=1796994077; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=Ir3UlkEfUld+ZY8zxlPG2rBAI/GHT57IHc2ZDTzlM+QfSG9vnqaSIU2UxVrG9IijJE
         mgc1iqjH5gMjXMD2jAbEZtdaiFzfUPJDX25DFE9x//63FcI3qSvySpkXz0qlNiUIQF0v
         ttIV0q/UJDvr7hWhrfby+WBbkf6zhR+QzdguyeJ8kDuUbNfAjG+iV5PxVYf9k5ziZxyh
         ccyFc2K8vh6YXj7HJHysuLDe+Hk0jb6r39QYfme9udFAFh0xy8FLhJh9GYQfKkONhPKb
         F7vdOVCv99OLEjJ1iu6mswe8JWjs1ZdIo4rQprALQxh+LlwmLHf5Fp6RVCK9lUXUKtjC
         BHmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389277; x=1796994077;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=qLqHDsokNcVsSKOTMiSpWLT4LWR5XHMUrUVYTffLuRlMNjG92bBvrYuwdG9+9mVMxY
         bxk+5JrAtoCHuzBLynAU0kaeT9Oo6+4SwyQacBAnL3PeF649C0D0sruyuCP6gaKKtZtc
         17VXqPlMDU/qwig/mg/PmX96JwvZ6vGTNYi66iZynxwuiWO39tK2BC6CyJJSA90OO6RE
         oh69i9G8xqVTNzm6AM02Bw4WUEn33xZqh1ZlgFjrS0TJilB5nLSF+dK/tyuAM+kVXTxo
         1TjVPnvk6X1qfQG8dDC3XKSPuIRzVHaJylKRJQKAzlkGzmQnB7fH9wl+AxnFvo5vTiu8
         R/rw==
X-Forwarded-Encrypted: i=1; AL+hErF9im1E6OiPdQF2fRxePXjWDjyx4ZMy5jPKdbJjPcOzqgxvMwbGgCggjDj0cJoAzOqznyqvpbmOxMAz2A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8sR/UfNfMrALBsTFOnGIO/DnTTPsg7v3LSwMSH4PUnhygs7eU9
	FItFpJl4jLAHHy5mjgUiD7lbleol4EEH1wQmeW0cjAS2jGxKME/GE7oEqJTrE9xN7FY=
X-Gm-Gg: AZFdTZd5f2aOh4Z49Qxxikdog7m7fpKNs2aXZf/7ZC/xfZD2heARd961C0A7Ftb6eM1
	B2QA6Vns1CAzl1KJWmPai+uk3WvRYOIp6Cn7QMLn95kUn0m00Dthf96NGZHNmDk3KgjYwuBpmg7
	/+uT+TZb5iA3NRBVA1ilcXPS5NsYscPOznwcseBfXdSxNvKR3nFjNhUnGPy47XvGlAGi6FSYsrA
	tjGpvHyOK4EH6eZ+XMXsBq473iLg8z0UA2BXB1wsUSICwd0z09aozqR2Ut6LKeKD5is2j0Kgfh+
	k++Sn3I3Na8rE9oKuQ0XdllCLR/ZDMZXZMxR8OS0h7tu4hVwGzzU9y+hLyFMzBnVx4LFyU7ebuF
	qLZdNNLAUYHKCKvpYS8wjr2UTauepZ5VR0+PrvBSADQk+dz4oAx224TSVbnvoeVMOPf9Je/12g4
	anblZvx1GB+KkFXcI3m063Ih0BfBn6tjVWSR14QxZPg0zaX6gw0AmAiXn7c3D8/7OgFvUgUxaxN
	Rqd0s4ccz9ZZcLnPY2NueajtEuAbIRP1KlXYUJ8TTGwo10C79Jh0+SqpX3rvpOdppSdy5hfRqme
	P5k=
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr1912937eec.0.1796389276099;
        Fri, 04 Dec 2026 05:01:16 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm8031675eec.20.2026.12.04.05.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:01:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZSuY-00000009FUI-1gIH;
	Fri, 04 Dec 2026 09:01:14 -0400
Date: Fri, 4 Dec 2026 09:01:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
	Alistair Popple <apopple@nvidia.com>,
	Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261204130114.GI1074888@ziepe.ca>
References: <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>

On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:

> In the meantime we had a call with a couple of people and that
> helped quite a bit to exchange the different views.

Personally I hope we are close to a breakthrough, everyone has put in
a lot of effort to understand each position in this last few weeks, so
thanks to all for that

Waiting to hear the readout from the call..

Jason
