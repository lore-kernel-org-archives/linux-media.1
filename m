Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251872;
	b=5HrKaM3160JbeSgTDOV7sPyTKbLyNsO5BP02GXZu1EPwos3W24lG1f36mLCqI38GqYBA
	 zubPBjCxEreDCRx32AahwtSsv86lamlCJEYKjj3zHW3ppWVGdTPRCIR5rRCyiqYwCYH17
	 E8JtpSuZJtxgQGU1V+AOQwTdWbe0YXesQwyc6jvcx5yR3aLMEHfMbgjHdAV/R90j4w0vC
	 MT2o/2E1vVz7dz8fg4p98wlsc+WfwlAFf5dCmKuzZhU4jJh/fH7QT5jgNiWKOGQNG/uke
	 fdEKc2q4WYlIV5aTB+K8WWtqW5FjuYlLLfApJ99N6wCzYxvbTmOuewGjzZBLPzRY9gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IMhnyazy7LHdw2xlbfJuJkTn9wIufmgfoZkL54Tmz/I=;
	b=bVnAu+1qg8zO0a64RxEaJ2nlLTYec2IJwNhZbzLBdwDXCiC+SN0sFppqDRtsZVxBlxSA
	 wc93pAUM89Pqg9I0JA6t8AMzkDGuqlOGuphEecW9CA2g+rkqvOiLpFWew+jzS7jaRpoRR
	 ALA6y89Z2fJ+vkgixZHHTJSukfV1pvVok7EKA+nqmbWV/4493rfGOvWxaz0C4KVqNL/52
	 mVlSLYWwamI2v3hJOYrcoCFIjTFhYzMhmAamS8UIFQbv8dO81pH0hT/A01+axsPfgjRdc
	 i7h4Fpq5CJCFxXDpr1r7+dg+Q6rgiIbMRFS9D8XhzaCNja0e9VqqCG5JbamE1HgCC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwjyrZh8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCfh0XKT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD67E606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD67E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwjyrZh8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCfh0XKT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKrk1197363
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:37:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IMhnyazy7LHdw2xlbfJuJkTn9wIufmgfoZkL54Tmz/I=; b=MwjyrZh8xjvuBKKc
	UoCtnusWzf0VrqizXxJj9XPTcQtGGnzdQCfEgZ8w7E16DoSznPQh7mZ28Y8zQoL/
	PujfQ7jJ4kOtQ3h3bG2GbUK43fbzidAtZaD2n+zdwao/l5tcPVPP0tdDrZftwwuf
	6kpB9EMJqC9Qs0qCyh40uv/bEVOFSdzaYNSI7fGbEStbVyzMvcsKNlr4UAobL25r
	gRhBdGINQKMwMh6w7WH8WAVIOK6fJnVWTChhsFHAV+/OQqLpkDcaez3/8++l2LO1
	+VCOm5eilPt+Q9/BtvJnBfIE9A4tIQYCzozs/WIw7BkT3/xO7ld/vYleAra0UOOI
	ceNcdA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8acp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:37:50 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602505b32aso6543391cf.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 04:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251870; x=1797856670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:to:subject:from:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMhnyazy7LHdw2xlbfJuJkTn9wIufmgfoZkL54Tmz/I=;
        b=GCfh0XKTcIqW1M0AAYDesrw02CH3qmLd3e2JFZaGdUNkMZeoNv3X+FwtThWkX9+gud
         UJj6C15uHo6qLeoGsiQ/JU+WB4KSzD6QhjUkMD3h/URJPMK1wYKhojaekGSqWvFuOZCa
         FfzL9xqIrPA34IsEQtz9kNv7Mdzti2ASzKNmZkfzSdjSeXH2v236CxVV6w2zszl4F5Dj
         UG38HsReO62aGXzAe0oIYIpLq1fBVkWq6+FqRCQA/eRQ84M7om3gn0nBCDUZm1OIjSPM
         CSlXjYeI8euFPQ+z0f6m0Usnq9wUQ6ix4smWLaAuvP1pO2eD2MGWWlcRysPsbcT8We68
         93EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251870; x=1797856670;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:to:subject:from:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IMhnyazy7LHdw2xlbfJuJkTn9wIufmgfoZkL54Tmz/I=;
        b=q8PFGp8gLGLjaNUBmUNTKso5yl2Yhe4Uo3CVfCT//SIxfnkOIBSOnfzYcbJNnFKlr+
         fFz+LZQLqQYVOkm1KsvcGpekKKJRAtUl04918nm1r1rOaK6gtfIL8sq0gsxstu7C4dAC
         mfhGxLLiH1UcQDjMRHqnprqXUB+O1A2HJ9tZY1yPH3jVJq1BiSvU/HWg1ivP5aC/VCEu
         z3CS9va1+6UexCRXeTUPJrZqFRvXgDYFWOSXJV0VtaP7ZzGbjNdUpU4ukT7h4DkPhOxH
         5vmxW6mjpECR1P2JRgjXmMoKLQ+2Xbp7aj51Jl83LWsrTaJ3KVFNJ+LgbstDfQJtgFvM
         H04w==
X-Forwarded-Encrypted: i=1; AL+hErFPBks1Pj48XK4xm00ic7XYK212BtV0UX1Hzj9RbpaJp038daJR9PObYy0nY3RrDomafcgAnFtf3a0MCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KCj7/opKpCOOEdQvmSzuhAYGCGQBcG4udS8DRF9iCaKKzQ1gZ
	Jch/6gbz0uB+i6KJfadIf3Y+GGD8fWKFsrJVQcA5KuEUQ/2iXGt5iIB/a4PawCIBQsoMoJ1/f4k
	pwg+8Th8fV1+O1NWOOXGO5zgTLszymS7dPOn/+JZ9QtmlmvvX487t5RXXuRBjhWKiEw==
X-Gm-Gg: AZFdTZfBlRBEC0X18dctUVCtbjrR9SNUYZcyOu71bVkrsNFsQhfjBc71IVXmJ00ShzB
	BPOxUL4BeA451oEHkwQSnThy+VSH98WgIeoawuvjwe7h6H97icUfm2LdJZi0m5IsIQu+dTCk0vS
	X6KbIGu5580TdSUZSKo9qhWWVFV1zsEMkFnnnY/KGWkH3bGPIMGyIZpfLdN5HJHd5DyJH4zGZ/G
	nUWGGgeQQEWdJsjOq3kinfp3X7ibLmLlQWhGk3CzJlIkQXdcYHhwLfQdrk6ezoQY+Rtsx3ul0P4
	veLgpPfQWWouAjSmu0i03q+iQ72UHQMfVg7pRLZZG5lzXFIejcmW9ku8AGjeYbRPbsSC43ZUMJK
	B9qEULpXZ/u/teeYenVm65PFIjpgTTJvLbbucZIQ1LEw9R9H+Ls67v7ZVqN/x6oE83FUHDH4H96
	vGDyMPOA==
X-Received: by 2002:a05:622a:14c6:b0:560:2144:8d6d with SMTP id d75a77b69052e-560214490b8mr60427251cf.75.1797251869991;
        Mon, 14 Dec 2026 04:37:49 -0800 (PST)
X-Received: by 2002:a05:622a:14c6:b0:560:2144:8d6d with SMTP id d75a77b69052e-560214490b8mr60426631cf.75.1797251869302;
        Mon, 14 Dec 2026 04:37:49 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017892b7sm173986966b.20.2026.12.14.04.37.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:37:48 -0800 (PST)
Message-ID: <5300ea45-add4-46ab-a8a4-8cb46ecfe3e1@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:37:47 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [GIT PULL FOR platform-qcom-media-for-7.4-fixes] Please pull
 platform-qcom-media-for-7.4-fixes
To: bod@kernel.org, linux-media@vger.kernel.org, mchehab@kernel.org,
        hans@jjverkuil.nl
References: <20261214123353.45355-1-bod@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261214123353.45355-1-bod@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4W5js4cJ8eYI
 SlTN6VRP6+ywgeELlHWTHpgH82fAxrmzQlK3OwToxljkmSE34erMjTWkvMYXm3ou1y1OfLX8YuP
 sTInTtv63SOhP6hyG04bJX1wdPsXcQn9owUs1PoYlBYfgwKzXmdm0lZ37CqUTGO1L3fAzM1YaVj
 6AGyhWBth0/ZyWuTadISiKzujvIO05JZCHACHNlgvBvc+EZ9Ojg7bDIKvHINAV0fFhJl3bC/d/X
 VxHOJl6rtYKjuiaARgJ6kEkrftXEPzlV0G29+5tdFn4Bw869fqmwBc/P2Z6mPV34U158rLFaqSA
 GYDo5VCr2hUCWRFuJ/FmPsqzds+weIKBHT315GMtABrSvqKNfNn4xHccFTKyOtCqYDFbMFXWUoD
 r52pgYg7aM7KqRYce2wmv7sQRulFFpwcKs7wCevzykpHBnldshI+T7qdlr2gJ2q1dzDlgrxvc1R
 /6m+g28qgK17IPxvE2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXx1v35xS5YMbY
 N4F4A9sLzLBW4o/jbwRC2lwtnO+/W5m+ol7E/Li9rrdH3aTvqQEUMOHgruk855naz/kJ9E0OEY7
 J8/xZEMYyUHdReHu6hcFRB6RKuSr+VE=
X-Proofpoint-ORIG-GUID: 3aE5cI1kwVQcxODWNIqp6uuKo0Ry7POK
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe31e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=e5mUnYsNAAAA:8 a=VwQbUJbxAAAA:8 a=XKegNd9KOy-cbyuHQwgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: 3aE5cI1kwVQcxODWNIqp6uuKo0Ry7POK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

Hi,

On 14-Dec-26 13:33, bod@kernel.org wrote:
> From: Bryan O'Donoghue <bod@kernel.org>
> 
> The following changes since commit fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa:
> 
>   media: rcar-fcp: Request the shared reset control (2026-12-10 16:18:08 +0100)
> 
> are available in the Git repository at:
> 
>   https://gitlab.freedesktop.org/linux-media/users/bodonoghue.git tags/platform-qcom-media-for-7.4-fixes
> 
> for you to fetch changes up to 3b448e3ccd449ed2497275a9b23081a07814008e:
> 
>   media: qcom: camss: Revert to using sg buffers when IOMMU is available (2026-12-14 11:29:27 +0000)
> 
> ----------------------------------------------------------------
> This tag contains a partial revert of a change in -next

So I guess the tag should be "platform-qcom-media-for-7.5-fixes" ?

As this applies to -next not to Torvald's current master branch / to 7.4-rc7 ?

Regards,

Hans



> 
> For systems with no IOMMU we converted to using DMA contiguous buffers and
> decided to bring that change to IOMMU platforms too. Unfortunately the DMA
> contig buffers are uncached by default and will require as-yet not fully
> upstream cache_hints to allow user-space to signal a buffer should be
> cached. User reports of a 30x degradation on some systems as a result.
> 
> Revert to the previous method for IOMMU based systems. More work will be
> done in the next kernel cycle to verify IOVA contiguity or potentially own
> our own IOMMU domain and hand out/map buffers. For now revert IOMMU systems
> to their previous state.
> 
> ----------------------------------------------------------------
> Bryan O'Donoghue (1):
>       media: qcom: camss: Revert to using sg buffers when IOMMU is available
> 
>  drivers/media/platform/qcom/camss/Kconfig       |  1 +
>  drivers/media/platform/qcom/camss/camss-video.c | 21 ++++++++++++++++++---
>  drivers/media/platform/qcom/camss/camss.c       |  1 +
>  drivers/media/platform/qcom/camss/camss.h       |  1 +
>  4 files changed, 21 insertions(+), 3 deletions(-)

