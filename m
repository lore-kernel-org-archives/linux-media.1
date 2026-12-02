Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796172468;
	b=Ezo0KU+O0onaaVd1OxYZ6APTtfQx3hZmKBB18JWWl8s+7prU21vrKsPAYh/jYbqrZ3eY
	 q8PXawA5BDijbyOGxqzNURtpaQIWssB1Um+kGMIfYRmukqb2ip/3yixFUikNNur627uaq
	 o3yLfHFq6FkGcfFVLyGiFLcBnISrPMpdNQ66m19BMOmopdcCMrza/L4JAP+/FffAt+2LO
	 a3kTGGuMjdmakh8up1CyJeovNo5ECxwrl9jyTCqZZChHDyIARdYlJYab9vnWHZTuzKMwy
	 +Z+z1nvkD74WFvLlzYZLjdw0+u6XxPGCNNf0bXO+8lmhOYk65k4pullMcw4ULdsVpFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
	b=i+K+RAdkgt0nR4SkmYKpfLl+mVtCRNli1iDPpuGnqce6x6CVXdZmupIGxKO1fipz/Pbw
	 gX9r9iM3OXpH+FBWfFOIAKob0SNEjrkCBFm/di7X6ZRdCWsMY/k0JUWzwV1wdTVawp0xX
	 JZ2I2rRKHymxFAA+JKG7YEf8ewBf7QP16z1H3psU1mf1j3n9ZXAGyvgZe7W0u6n16s4LP
	 EuP3xIzqmgtGHWFaFnGJQ65bVa6KplHXPkzSFwITZD/MykVZGH0+9WALxwzHyceNv/dPD
	 uh0EjnpQsOiylabCaSncu+uL+PoWMyW54FDlDGVm8ESuetQRgKbXPmQEg+zR5KkfLlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfLR3JD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3946B60A261A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 00:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3946B60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfLR3JD7
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-53664b4860bso133446041cf.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 16:47:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796172462; cv=none;
        d=google.com; s=arc-20260327;
        b=cYnguhouw+GSlzyKyyDMLaZA/PPedx8XYIbgFTSiYlmVpDc05Og3vquwqk7IXTdcc9
         sqFf1r5Uz2DhaoOgwwopT+5XSplOwMwv+xcRPNht68voWTE+lBVlqYwqWixSRHai/iMF
         QrXvOWrqOXwK9+Nw60Pjh/uEHYeeh8lpW3AG4Txbd55/xKO810cJmJwgMDtaLmeDiiTG
         QxtejbaFKmfcF1EVUE2OeMvyedMcTe6DESu+ZKZPe12xhHcotLH6mkxZYF08P3mcM0lg
         O8xXpa2Ohkgn1Qzakvxpm0Rqhy2TymaXEaaqauTsd8k000Z0T5xv8FQWFr0YeTC7sGrt
         ZMIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        fh=TqsNQBjm5fzG0r0ptMrKP3TbWWXmTwq9iime9SwDYBk=;
        b=qpm+7981TNGSoOlxA2KG9Y9DXLY53JrIh0HiC2GRN6hEkYXiBiAKg/wqdp08orEUxH
         Z8jD/xM50br0j2/0TwsLGCoorBeQ2a7IeOQ8utdsifjp/S2G+mCmmyOXoku6S9ecKANp
         de5tNd4zL/Ye0xQEkGWGBVWhtU4IpmTLKt/5tbPSi8VqhyAxZDzv91eREjvGP0PgeImv
         fuVaADKdmK7E1YkfofjtFx+nAMe36CxZhRb8eO7PDo8zWNYuQ/9yz5wh4IHbooUgkP3w
         2crjHM3+ntvIiCjg9NLEtOpL3+uR54q86hXL3Xqb8XoEIDk3xMEjtSL1eLjrAede82DU
         V+gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172462; x=1796777262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        b=lfLR3JD7G/FbAQ7Q25enRieQFR7gz+UMv0Fk9NIeZgvUC6sLQYnQ24x5Z7eqEjzWq5
         UxdVl2ryP+ph8tEqy1edIVxhibALr+NxCbSaamfQccRn1yoOaSbOFujv9MRwpb9nQdpZ
         Yvz5savWuCto8R+UpXIlreSeve2yjN+CxzKaVvJEVDn6KWT3pMTRu9iq1b47s2DcLcKw
         cHh9cDxQQNTPmdkvY5VQ0sQsGHxzA0JA0w/ZXIqX6OKCTvDTqO8htZ6oz7d5KS8KFW6j
         oBwjAXn32KTdyOHaKSg1NQwMUOo5i7seAqsp0OiZ1D0PqN3o/yHi5ovIX+wWz7dNiOya
         ct/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172462; x=1796777262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        b=DBEhX4KH+vKVz1EoSKG/1H9++9mPY2SpXZdcHRH9vsCEuGFT6cFVmaG9oPBOgB8vCJ
         XIu+cq13mYT8YtpP+69O5/8VeF8Ho6+eRJLnwxi/D0JwSnJo9MmF87ItizFJ6zvXtK7Q
         UbkEB3+M5jEc/lkmncIfvHqxdeDz78KBB7iDPCfmJe3yIoP9+TmvnjP3G7Tjk5u1zkp7
         Nko5BEGmvLeQRI997r9/n5ybih7tbsfKsVoNcj+WhM+r1qOIAQKdZpJD2y0MokneqIUn
         Cid6sWw0BIkEGlDibRJ1Y/DlolJT8zQdTMwOU/07skFKACqkqFLMWTDmlWFRSquI4EHZ
         +E2A==
X-Forwarded-Encrypted: i=1; AL+hErEeZDx079oGXtADLa0hZxPpqzQniDXbCMFfBocCqsUFjrm1QNItfPtmAM+exdyCi2C3CiPsLhu184Vhew==@vger.kernel.org
X-Gm-Message-State: APuU4Z+3QK8KuF1Kj8NkGq1/E72U606ntfZoC5BVAhEMd6mkEjOBKWfS
	GMbbTPS23icmO3GXTsMAxQqZKw9nNfVHMcC591JjTNafZIK78lozRvzcrv7j85R87mPYoCGP8M+
	K6D8Q3vdgLOObGbEvOEAJSBcAESTD5zA=
X-Gm-Gg: AZFdTZeCZ7owT6yQ5BlQ6SJ6v6XIGprYE9g9B136JKTpkQ6JP/suyQLkuUPcdo4FDz7
	l4D9AyssXBs3v0ocSNnh3o3Kq7LochWyodWNALukCSpFl/TBCGuuMte1//hoAZF4xvpJ7otDNv3
	m4aexU60ka+Vn8Ua7ZkaRkaFlMhXX8tm33CSoIfWVZJZ5EiVsXVA9SiTBDiriSpg9KldnVTIKbe
	wgVbWVsz1vvO4+E9CgL34QcxXYXJyr15alQODz122pQWjJF8ZQhkwRtKf0TFFtGs7hAuVLXKSGG
	57n86lxZJbCQlwqqOGnT0srzpMWYlMvTnzTM/fFpuCn7z6zP7f7InEIBpArs04RtHhi/qhDzxwY
	2rBrCOrownCt0PDVOp8p2atpfvFqwW7frMcry/HyhkSRc/rZdLPz3AOjsV+TBLrtCHs7KEFJZUV
	y22yFvIp021xyHqypt+W/iRw==
X-Received: by 2002:ac8:6906:0:b0:551:53f5:7e4f with SMTP id
 d75a77b69052e-55d76a269eamr645222151cf.22.1796172462067; Tue, 01 Dec 2026
 16:47:42 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <awT8prWsj11TBdmP@nvdebian.thelocal> <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 10:47:28 +1000
X-Gm-Features: Aa3M54qmUPEoBGH-IsZUx4oBESfv_rPJJ2QJl1jfdsOqORh1OzgdLVC_fx7cFcA
Message-ID: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Sumit Semwal <sumit.semwal@linaro.org>, 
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
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 23:25, Christian K=C3=B6nig <christian.koenig@amd.com=
> wrote:
>
> On 12/1/26 10:33, Alistair Popple wrote:
> > On 2026-12-01 at 19:11 +1100, Christian K=C3=B6nig <christian.koenig@am=
d.com> wrote...
> >> On 12/1/26 08:13, Alistair Popple wrote:
> >>> On 2026-12-01 at 15:05 +1100, Dave Airlie <airlied@gmail.com> wrote..=
.
> >>>>> The problem is I can't figure out how to build that low level API.
> >>
> >> Seconded.
> >>
> >> I can give you quite a bunch of requirements based on what the high le=
vel DMA-buf API and uAPI has on functionality and based on what I have seen=
 on use cases in the wild.
> >
> > I think a bunch of requirements would be helpful, because they've kind =
of been
> > scattered across threads at this point and I concluded it was kind of i=
mpossible
> > to build given the constraints.
> >
> > In particular the one thing that PCIe P2P, IOMMUFD, KVM, etc. all need =
is the
> > physical address. That is the vendor agnostic thing below but providing=
 that has
> > been consistently NACKed and I can't see how you can make any low level=
 API work
> > without having the physical address.
>
> Yeah good point, let's start with that one. There are multiple problems w=
ith using physical addresses.
>
> First of all a physical address is only what the CPU can see, but there a=
re a lot of use cases where you need to access resources the CPU can't reac=
h. For example hidden device memory or even system memory where the CPU int=
entionally has no address for because of digital rights management reasons =
etc... Taking a look at all the use cases I have seen I would say that DMA-=
buf actually contains more non CPU accessible resources than CPU accessible=
 ones.
>
> Then especially for PCI a physical address is only halve the information =
you need. The importer can also need additional info to stitch together the=
 TLP, like SH, snooping bit, atomic access ops etc....
>
> Then there is the reason that we have seen a tremendous amount of cases w=
here importers abused the physical address and/or struct page pointer which=
 was unfortunately accessible through the SGT. To be honest I can't count t=
he number of CVE entries given to such bugs.
>
> There are some use cases for KVM for example which need physical addresse=
s, but to be honest they look like corner cases.
>
> Ideally even the exporter shouldn't work with physically addresses I thin=
k. For example even when you have a PCI P2P API which fills in your mapping=
 it should work with PCI BAR, offset and length and and not a physical addr=
ess into the BAR.
>
> > I know in the past you've suggested passing all the importer context th=
rough to
> > the exporter, but that is also a complete non-starter. It lets arbitrar=
y drivers
> > implement the mapping wrong and likely get all the life-times, which be=
long to
> > the importer, wrong. So until we can solve that I'm not really seeing m=
uch of
> > way forward here.
>
> WOW, wait a second. With the exception of the old interface which pins th=
ings down the lifetime of the mapping belongs to the exporter and not the i=
mporter!

I think this is clearly where the divide is. I'm with Christian here,
the exporter allocate the resource, then it owns the lifetime of the
resource. In order for it to have complete ownership of the lifetime
of the resource it needs the ability to remove the resource from other
users (i.e. importers). If the exporter wasn't to free some pages, it
should have all the information necessary to do so but traversing a
list of places the object has been imported and a method to forcible
unlink it from that side.

This directly conflicts with Jason's idea that I'm not giving
exporters the importers iommu_domain. I think we have to break this
deadlock to move forward.

I think I'm still with Christian though. I think you need to export a
"dma-buf" with a list of supported both platform and device specific
types that it can be imported into.

Then the importer has to give the exporter the "dma-buf", the type of
import and a set of meta-data about the type so the exporter can
create the mapping and track it, so it can clean it up later no matter
what the importer does. The exporter owns the lifetime of the object
and all things created from it. The exporter then gives back to the
importer a result of per-type meta-data.

for dma-buf the import meta-data is the struct device, the output
meta-data is a mapped sg for  that device.
for PCI P2P, import meta-data might be just the PCI address of the
importer, snooping, atomic access?, maybe we validate it can be
reached, but then we return PCI BAR + offset/length lists.
for iommufd, import meta-data is the iommu_domain, the exporter maps,
and hands back the correct table of addresses
for UALINK, import meta-data is some ualink handle, and the result is
some other ualink handle.

The common theme being the exporter has enough information to always
be able to clean up anything it exported.

If neither side gives on this I think it will continue to be stuck.

Dave.
