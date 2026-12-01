Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796097955;
	b=ZMz69m91Y/brvtS/odmaXzjSf67IZqjPFo3HqRRI1bbzGo9sHvBSiQvn1DGr7jogOB7z
	 +o6VFKRqOHDalQFfnXvd2FpyPwsp6KfWh8kkKXztE8dLzoS28QbXsOmfoTeP+QiAzoQWR
	 dGdKIuKcegi3ZTm08v6UzpBBNa8CY3wQxM83hiWMN3IYFxvLSqOkWzxsNZtcJMKq30+ti
	 rlWaW0xYEqw1U5dNC9Wj9Y5dfyp4CenGv/vANtafDsH/9rsKfWSQOsvu/k/0swsBbqpws
	 b55kADSIXaUz1wIjLISq3oZL2K6QxsMMTH630d0jTwBf2hXk+72OEgTlJ3aKJY91U6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
	b=Q9xjHpG56Lf1hQoXUwQmz49KXFyx5/U+itxvFV1pvnvnymEjVJR7sCRx2BlEkW5po574
	 13gQEww+3SH4+ZuLc1AKOBZisK8j6XIHz5+67bdrNOBVe06YJLwn4j4R11bpfvk4tCPJ3
	 XQsJa/cJUzz2djl3xeKQCMxiyyPydPOzT+K4R9EhII3gLj5yWzNC0FOUyXK6hXGTJ3kLX
	 ffShUqidPs0lsdWElIhZrXtnv/ga10rth6GF6JSPoSmZRpwTV0lcS2RD2edpGYlxGpiGs
	 SXZ8hzoQYAYokXW4yCiGMboA0b5sF3sq9PBSyRz108WiLRJ21icajsc5SPSxaZK+fGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moIeUUMi;
	arc=fail smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC066606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 04:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC066606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moIeUUMi
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d30c054dfso109437691cf.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
        d=google.com; s=arc-20260327;
        b=nxBrQfeOyBmm6S3aRtzk0mnuMAhvkJdAL1hRGpY8nUZUxvPHlxZrGqKVKznzH4TWFD
         ec35tAXCRBgHTra0g7kRXkSd/0afJXFHe60xOVsntyqCT/tzzyBbe6STD99bDq+rYhhH
         aI+8lF/Kwzn0FivFMdGyRXEgy/SNCHXE8sXcIAd20d41MX6afT/SeXs1EL37Xha43TFf
         KnzQOZmSjYGXvjGApU7IlcukbxBlYvpzncPDN723BYCnilU04p98wpI15inLMFarYxBN
         AjYzG0to14eaVw79+4TAYM8N90xhfKQIDdRTG3Rks95d48D+huQ2fGqUS6qE9vtyi7DX
         IwtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        fh=Uzponspm6XdUvfVEeBvna8NVubde7H4qyaOU/JYI2mg=;
        b=pk+M15oSFCRs+0wJ+upKx0LhMjZeHF+xJNNqAMQvORDz4704+XQnxEQQZdfjDNqCKO
         2VZ1tLdW9thBowWQkkzAix6A8zCQV+5n+V5qNiyp6Imxn1yItrH+HC9tvMIRV2WKW8f5
         eXX7WCEW+AbmMzZ+pTT0evSUvE/6dKoVzco4cKtJ0+K4g0cY7cAw8xFdfbMLgVEkqjIb
         H7I46bfRgHtlunSmHIbqo8asHfdnySD5eFyAKg4Nz3xF3HJ4guYXiOtohAdMNsv3vT10
         RwrBISF83pqINjT9+Rqt4ckj5GeeZjiulTq80FKMbuXUIwcVKE01BCm97lpfTjvf2sQk
         cg7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=moIeUUMi8J1+INo1ci0FZG8LJhDS70mxviSvprxOEhV5uZF0FkzlSgKSewICzQGCRd
         VVj+oBVO11eFFtW+GubJcrpjPXUir7JAyK6EWU07amfuG/MSvuOCJBmzuoDTKErfcz//
         Ox6v0gSJ+pVesUaS6nFt5o06+EXYu8y1DB0CncyEcTCs00wBN0nZ9lEo17x3OepHqteB
         gJtVNiLojUHDiWdVVFLkT+Lfm8yWavNvPwSTZeehSmzzmITrhdm94D0DAGQrM6kQ4LxF
         r9B4zYoSyeDJSpjKXfwSCXmSeXdv5z1mhwMrCGBUCj2oufZGXe/q5fcfQiQGz1jlo/Do
         FqSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097954; x=1796702754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=M9Faw+4Ou4xi5dnoBwCKkWFK+Ak+OR0SJMZU+ot/DN96EQNIiI6IUHLLTJoiWPU16Y
         dBfG7xNURy00jalJrOmi0beNg6K3EfmwodU/2x6yu3XcyaNZ4UupulhkM+54YQVBLtPU
         BVh8qg/6kiaGNdXJD/SrsA5hriwR6/dy94ioKiawo/5yTYlnbfDwgQ+tPweuUXfm1Hya
         d/0W7d4rp6Qaw3BXqHE615ogIvayr6jGicfO79HjJF+1wSQ44usgMltl9nFmwHdLNU1k
         YNDYz40xlgUrTJ4u3xVhseqqz2cj9Bi92qpFLPA483fyeTa5sLMEJ0zrFdAppWp+05YR
         1Leg==
X-Forwarded-Encrypted: i=1; AL+hErEMtDsBp8LgCs5lf15wrPsldIJEL6XaLfFqRSUK4rRRcnlTmnkDAmW9A71zGDGExcO70LZZeOXLehJn9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ugCc+UgMtfzgG0EQaOo4zt4B49eOyq/htXM88wir6OL446kQ7
	s6Az162QbiiUHzonqyh5zADi/FVv7k0hl6q715FsbExODKtuX51nAtQ9EJclrR8kfACh+6qqiaZ
	YtLJ6YU42rI/+CSOdR6qeXRP87DZOsHs=
X-Gm-Gg: AZFdTZebDd95JRoCcB+ejn8lW69s2XquXSBN4ab8X284Z1cbiQlJlkDWx5/miY/aUea
	w7OqUaYrVWYsdvmBT8uRpClTFi7W7CAURpkTHIvxRmYjHlf4XNnIKX5by78Q0GWUVlccbakcdaJ
	4mwZetzc/jxwATwcToDfANvdVWeyzJNTiKB6nxFRGP+fASPIYpLl0J/Aw9sQuNeHOveVm58bxFA
	ZC1UUm1oJvy9lS3uwXYhGIIH4acDa49VEvTsgIn3SjeIsBged6Plz8fIfjly3CBmZzATujbQmHh
	cw3g2x5MEMiPDUG1WxGf02CaORGKYierAyo0hCzHFmwMgQ785hmkYCSLoPc5Qv6qMvQ09Dc7UfV
	UJVvcDuBg16lRAk0S6Zc1ApbxLkoEN0/ijoncWd5hVaxzS50XnE8aQCjtGISnuqu9BUe/zcsoke
	acbS0Nu7e50H2qzo01sY1phmRCLNy7RVa8Nc4y6XZmz5M=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com> <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com> <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com> <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com, 
	chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.
