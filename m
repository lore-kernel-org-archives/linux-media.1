Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797152204;
	b=Huj2hcjW745trNn5reT4Bp88I4FaYVTPdbubAvlJ5X6lnwnTIv42LGE5aYI91xPN1QeP
	 bmDyWvaA4ho9EP4muY1dm8xqsd/nORjkdzESBFSbcmVAmh1xlaF6s5+/X+/G/D7LURr10
	 G6l6pAfMY2+8k0lsduoRrh7GI9rOxhJsSjzyeEF/DDmng7B0TIZ0r6sDpVuPJAOZOv8C2
	 3/BRPL/1ilqojmYsuEyavKPDt7gPqbE34C3a5CamYPAp3nVCNi6MPzNejWZfCGe5yIBli
	 7KVaDbUwl9olZFD8mLnkasoQa7/tktp7jWy6g9JvcNhIJLe11rFQ/oOOGGmqd3logJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
	b=4EvNDVNJwCb2fFTSxxGBv/eJwjEDhO3ZNUYr6z7ZcAXy6wqg8Aa4OmDpCrLpAgMQ0VMR
	 hLvPeCU4p42UWOJaKcOTjjQu59oEWhrSzpzV5mSr86wx91yqNbJE8iPQB3kiSL3I17iq8
	 4zewvS4z8cjbRyjjOfA/nIiC2bFnRq/7IL3BqIFjX6w2RUJ2LhOFxS2J6tLQw14r97yfr
	 dco/XW9mJpFc5wZPe30bQDOP6CkzizGuu2ci8EQRMQEmGaIW7zsZDkyRIggn2oSjB+rVm
	 8Czt0yCKsbBhhhMtDNeHP9IfZNqTJW5N7YNXjPNIrwlvV19rota3Hetnq86KICv0i3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFW1AqN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8GKnpok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3619A606A329
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 08:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3619A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFW1AqN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8GKnpok
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaK99443537
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 08:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=; b=RzFW1AqNkB6o+m9i
	E26zmiuiS2WpK5/J6Ty/C4Bt/XC7xrg+vlWmLo9EnlXbejqictPbY32f73OAEozc
	wTXi995UFMFaqxBjpEOagHa0HRKUB5ktNT5UW8FlpMsETACzRcP4lLsBr2FPkx4E
	GUHOB0Ey5zG24ljlckAKcdC3j1vbukqErcYMKibAWLGw7dGDdhWJuqliCniBEfE3
	XwdGGhLIv7bxw17FNVvdOjZ1iQo3HqG1wXpI7fzt0GwZ8nf1nEU2C/WqzbJn2pnc
	Z/11vmKyk7EfzYDNI6QkUNU/4r+aAFIZrUBgNcyizpIIcLOEQbpTpXXLrNxtOJiX
	F56Zag==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2bk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 08:56:43 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b37620eb73so2754506b6e.1
        for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 00:56:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797152203; cv=none;
        d=google.com; s=arc-20260327;
        b=FvZPtZw5IrYuZ+CW3IddMLjrL3ZrGSqewCoc8Ec92ZsLoMVDKeSCEDwCdU1gIRSEYd
         xsSFe64fnl/oLRwTsuZXUK5Som6PjJlfQJZySk4ikHgPFy4Q8mV21UvRzf7zZ0bA5ow0
         mMilbU7T+5oOsWPwFvHSASdHOXi8spDzI6coVu8e2wRttkDmWhfKCBwG1Ji8o6ReY0IU
         1prcuNUrnU4fEkXc6WNhpVsVm0IEkvLwShv1zWHbA07b/ovslFW/qxnQZkCtallHBq+g
         wXqPWkifr0nVweHTZKC47PhLNqjg0f0ZZUzBGBVzj9WVoaaewyw6cBI1fEV/BN+y29+9
         rYOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        fh=nPfZGw+UIntgT70rZyZL1SwXSqPweNIdyeoMQgnuaYo=;
        b=VlMrAISZBKrJoeaKdUkCXjC/aQeSpfgyPYxMdkxrXHq1zay3ZKasVBImf/gB07y10d
         52faoFul1N15yckZHZ62Gx2r9aXMmraePWXGEZA9lTEY2/v/77V76SGX/r17sGROluHy
         sxZ/99hCJCSQ0vrT6oVEvp2GEauQ3hrjF9ggVZQKIWm0l57xTqqLBhV66xQ0k5jDw5+3
         I6Ar72y0Cgdf7s7mxdYUAc4ES6agGiOpCd1C+beni73yVodf/UOhayoWmR5EPrA6lA7b
         7UgiHVkTWXyI5H6s/ttlmG9YvoYJVSUIO+NOtVgM67BVh2ZdhwhpCtJkr4GMPdf0/2yl
         +VIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797152203; x=1797757003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        b=P8GKnpokoMss37iNqBSwsEDcSODuxH7CpGB54u1Xalh5Q5EfBpfMAbbq+BDHQ2KQtb
         lX1cM8lA23sLdeBKdctUqelGsYprL6+5MeZ7Cs8w5EDTOhj3B1KKQP0M8YFK1F+3/JH2
         jZomdyJ9xna99tx5auD/b6LDztqnvTKzbkh6o4gWH2Z3C3mpkpxnAqA/SnoAqxvRryVD
         0oeNhc53+LTPUcuGFYlb+GbXvPqNpb4whAE75hMiUv67idX1KgdliJg/v+C4qCOn+6Rt
         m7RDGPQinujjQClh6Se6P716yuf79RiAzeY585dtD31/WkmviWBnSD7HT97BPKbqvLI7
         FXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152203; x=1797757003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        b=Sy8NTP18Qmh/I9ILNoV/gWMmpteIQ3R1hozzNUjsdFzLSAB9WBtQgSafYa9nznJ2dD
         RZeqdARZyU4w3lHwxLliTbmn0ahtvy4hzYl7tsqa17e81Gmo54rzv4OYEsCFWZnKffuC
         EXK0UolsI8pRaoegzRMweYFaCkH8bsHBDfNDdZgRoCXAFrdBZWlXGawBZ63ZdCCI4pdE
         tca7ghqdVSjRr9psbBdx9NY5M/J8ydAKyeCxu7xVzKGnEXwCMVQhq7RtwMAOOqUVRl7y
         Xooo1TgQtF3IOlaxyDB0R1WYtm0eSz6LBGsUUDD3JYFvoBLHlc3a13Nxdu3q2nKwlcKa
         iKwg==
X-Forwarded-Encrypted: i=1; AL+hErHS7mVfhwYVEVK/mkqTA5I7awsJoqoTu6LMu+kVWH5ZbxguxPcTg5vLhNk0ZCY1+L0TXR1jXVoxG+XUXw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pjtrHTkZt3/0J1w6mDjWklvSEs8Rju3j27cY+TUW/+OHHu3Jm
	LkiFFDmxjX82jJ5mPTCr2Kko/RU3Iv7SR8khZXE/12Pni0RugSXQu23XfXFzj+XMg3wLB1+an71
	bSDbZte1DqhFdAyzQqe+XdDQpiGFW3rHtLXphLFbxsu2UbzXaUN6UDg7xO3BYhRf1H9HYZcPLuz
	nq6k2YexyZOewq1goQo6Ke58v/CiwTAoowsiVObE0p
X-Gm-Gg: AZFdTZc/22M3PbfOQLR6KbIj/FKTa/6phzZC1e6EnvFA9D3jdW5PawCuwQioOsPvpQB
	5cERzkaMMT019djIslgphEgRQPHKN3ypuDx0H/P95siUPhRmhogFPar+4A5ba+H6HrUGqPoJU80
	0xjHpoyb1Ywx+VwMym2MSdUOjtMsQrCf/mHoM8hAdiv+N/3+gz92LW92eFbdflXMLP6fLGvdUft
	ZazDzaK2317gRL9tAfavk/E1RVKfXx3ubovhPxAA1LtRlVhUnaa3vKS2ElGCYrAArlWhGvs8Dwt
	ncDQdm7woTsMrslanx4hiCrm1SMC9lxvXHEzaJI=
X-Received: by 2002:a05:6808:2393:b0:4f5:e13:95e2 with SMTP id 5614622812f47-57fe97ce3e0mr4611664b6e.9.1797152202503;
        Sun, 13 Dec 2026 00:56:42 -0800 (PST)
X-Received: by 2002:a05:6808:2393:b0:4f5:e13:95e2 with SMTP id
 5614622812f47-57fe97ce3e0mr4611656b6e.9.1797152202074; Sun, 13 Dec 2026
 00:56:42 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
In-Reply-To: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 09:56:30 +0100
X-Gm-Features: Aa3M54rjYGq-3080B0FeE5VMwVEbkIIvuvtXVpM_8rtNMMQJ5C_WJR-liUV6_6c
Message-ID: <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
        Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1e5dcb cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=RElRddnkzZJVTFZSb74A:9 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzNSBTYWx0ZWRfX34SGN+rtIocz
 pMw3p1cEwq2TP5P1k5FjvO2zaHuQfOJ3yyixa2b4gLsoXlz3iOrdUZ8S+9HB3cFpY+lFQPUNBQR
 896DDEIZHKmfjeNsZpCXah5ZeSrCj+TbJee2uU7aTVeVgDxuahBa9YgcEVSladGe/IqanOmcrA1
 Qk/majIHXTYGaLuAhKT7ExBplQvUaMcTRC4q7+3zyBNtChNfGSIJW9BrpRSUgx6p3q64KBf56Gp
 qEPFmoA/7bGCr7Sv9G3DxOTMmdWryYjhrC4RnYIoHkDiMIStKRhOISvvVfzbZ9vhkZ3Oz7kNRrg
 Cg7LqVRCLYnAm+4GvB0kj1VOok7WOiAvFYWND1d8+raVm7GC463+2VJknHRRZpcUBnUDkvmUnWl
 NVNwqd8KlH5cO6nxUH06oWLc+GFJibCJeXFg/N1bUNxLwMfmFxOJH6Ezl8ugLFah6PsR7ejXeX8
 KXfemVhYO0zkr+asgtA==
X-Proofpoint-GUID: MLt_DQTx3L7M8qZlkH7JgNcbDI6CdIhX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzNSBTYWx0ZWRfX88xboRyiBbbw
 M7gUi6gSapUreovLgVBCFo5UxCoHtnnvVzfgFncd+qdJtIvc8KqnxC4RtfdJXJnwMV9Ik7/z1R+
 yYLoGfPBFKS4EvwGXwsFytn4fGONm58=
X-Proofpoint-ORIG-GUID: MLt_DQTx3L7M8qZlkH7JgNcbDI6CdIhX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130035

HI Bryan,

Adding a few more people from the libcamera/framework teams, as I
think their input and guidance would be valuable.

On Sun, Dec 13, 2026 at 2:35=E2=80=AFAM <bod@kernel.org> wrote:
>
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.
>
> The problem is contiguous buffers derived from vb2_dma_contig will also b=
e
> uncached. This causes a massive performance collapse on some older
> platforms which wasn't immediately apparent on newer systems.
>
> Revert to the previous method where IOMMU is available. We want to retain
> the fix for non-IOMMU systems as the over-run is definitely a bug, but fo=
r
> systems with an IOMMU which is literally every system since aarch64 we wa=
nt
> to keep the existing cached buffers since the IOMMU handles physically
> discontiguous buffers.

That's not quite accurate. vb2_dma_contig_memops does not imply
physically contiguous memory, it implies DMA-contiguous memory,
physically contiguous without an IOMMU, IOVA-contiguous with one.

vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
at all, it is up to the device to handle the individual segments.
Our hardware can't, which is also why this patch only programs
sg_dma_address(sgt->sgl) and hopes the rest follows.

For MMAP buffers iommu_dma_map_sg() happens to produce a
single IOVA range, but nothing enforces it, and for imported DMABUF
there is no contiguity check at all... So a write engine may write in
unassigned memory past the first segment, which I agree is not fatal
for the host in IOMMU case (still a bug from sw perspective).

So there is a subject here,  rather than switching allocators, we should
keep dma-contig as expected by our hardware, and allow caching.

My understanding is that we should set q->allow_cache_hints =3D 1.
This lets userspace request non-coherent (cached) memory at
buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
then let it handle the cache maintenance operations.

From a userspace perspective this makes sense, it's up to e.g.
libcamera to know when cache maintenance is needed. For instance,
if the CPU never touches the frame (passed straight to an offline
engine or to the display), there is no point invalidating or
cleaning the cache.

So I think the proper fix is not entirely Qualcomm specific, the driver
should enable allow_cache_hints, and userspace (libcamera) should
request non-coherent memory when it actually accesses frames with
the CPU, e.g for softisp. The same issue applies to any vb2-dma-contig
driver on a non-coherent platform.

That said, given we lived with the previous approach (incorrect
use of the SG list, but nicely cached buffers) for a long time, I
don't want to block this fix. It would be good though to mention
this limitation in the commit message, and to add an inline comment
saying we rely on the SG table being a single DMA segment, or/and
even enforce a single segment test from the code?

Regards,
Loic

>
> Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
> Cc: stable@vger.kernel.org
> Reported-by: David Heidelberg <david@ixit.cz>
> Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ix=
it.cz
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  drivers/media/platform/qcom/camss/Kconfig       |  1 +
>  drivers/media/platform/qcom/camss/camss-video.c | 20 +++++++++++++++++--=
-
>  drivers/media/platform/qcom/camss/camss.c       |  1 +
>  drivers/media/platform/qcom/camss/camss.h       |  1 +
>  4 files changed, 20 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index 0ba39ec7fac76..1a879c65ca70a 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
>         select MEDIA_CONTROLLER
>         select VIDEO_V4L2_SUBDEV_API
>         select VIDEOBUF2_DMA_CONTIG
> +       select VIDEOBUF2_DMA_SG
>         select V4L2_FWNODE
>         select GENERIC_PHY_MIPI_DPHY
>         imply PHY_QCOM_MIPI_CSI2
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 678d1cae8daec..8b0c20e4f8f82 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -14,6 +14,7 @@
>  #include <media/v4l2-ioctl.h>
>  #include <media/v4l2-mc.h>
>  #include <media/videobuf2-dma-contig.h>
> +#include <media/videobuf2-dma-sg.h>
>
>  #include "camss-video.h"
>  #include "camss.h"
> @@ -154,10 +155,20 @@ static int video_buf_init(struct vb2_buffer *vb)
>                                                    vb);
>         const struct v4l2_pix_format_mplane *format =3D
>                                                 &video->active_fmt.fmt.pi=
x_mp;
> +       struct sg_table *sgt;
>         unsigned int i;
>
> -       for (i =3D 0; i < format->num_planes; i++)
> -               buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr(vb, i);
> +       for (i =3D 0; i < format->num_planes; i++) {
> +               if (video->camss->has_iommu) {
> +                       sgt =3D vb2_dma_sg_plane_desc(vb, i);
> +                       if (!sgt)
> +                               return -EFAULT;
> +
> +                       buffer->addr[i] =3D sg_dma_address(sgt->sgl);
> +               } else {
> +                       buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr=
(vb, i);
> +               }
> +       }
>
>         if (format->pixelformat =3D=3D V4L2_PIX_FMT_NV12 ||
>                         format->pixelformat =3D=3D V4L2_PIX_FMT_NV21 ||
> @@ -712,7 +723,10 @@ int msm_video_register(struct camss_video *video, st=
ruct v4l2_device *v4l2_dev,
>
>         q =3D &video->vb2_q;
>         q->drv_priv =3D video;
> -       q->mem_ops =3D &vb2_dma_contig_memops;
> +       if (video->camss->has_iommu)
> +               q->mem_ops =3D &vb2_dma_sg_memops;
> +       else
> +               q->mem_ops =3D &vb2_dma_contig_memops;
>         q->ops =3D &msm_video_vb2_q_ops;
>         q->type =3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>         q->io_modes =3D VB2_DMABUF | VB2_MMAP | VB2_READ;
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index ddf85e1b8ceac..3c47136da246e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev=
)
>
>         atomic_set(&camss->ref_count, 0);
>         camss->dev =3D dev;
> +       camss->has_iommu =3D of_property_present(dev->of_node, "iommus");
>         platform_set_drvdata(pdev, camss);
>
>         camss->csiphy =3D devm_kcalloc(dev, camss->res->csiphy_num,
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9..bf823b2bbd8a8 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -145,6 +145,7 @@ struct camss {
>         const struct camss_resources *res;
>         bool legacy_phy;
>         struct pm_qos_request cpu_latency;
> +       bool has_iommu;
>  };
>
>  struct camss_camera_interface {
>
> ---
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> change-id: 20261213-contig-buf-fix-cced00135b79
>
> Best regards,
> --
> Bryan O'Donoghue <bod@kernel.org>
>
