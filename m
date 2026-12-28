Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455646;
	b=WeoYlXWV8sT8ZCMa2L0j/bJDMyj52t+VmQH7HpBhjtjPMB/JUIvMNlMDmg0YUzrEmMIq
	 p99bYMfQZ3+jSxB+v0WoKkrqrh5W+KIcWMICLZsYn+oB5pQfkfOiuDOgp1fkKriNXYOyF
	 8s24hW8SlWLgvD5nmIvO8yT5rfBxyIVkGoBFG7U432mBI/RHr/HXW4SXp6vi3xBpcP4fr
	 y/JK9n+9XZnRTZuz+hVsEUYGhN+0oFejC+EgpyqviB0q3IK9pyLOrh11JK8xZ/UoScBK2
	 UyWc/RoRV7Tpg+SGnruDgcUBl3a9WsDbX8FeTXMkVUrOP5fFQJydQUZXAh4uC9A9m7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
	b=fNDtnGMSQRljtrcPTjD1Lo0PV7eQCH73oUXaS2Yu9WlKYN5Jfc6suEOqSrotA4jGE33a
	 ZvfpnD5TZZhTxSsKIY9Kmo6VILBIaPELlQg6ag2K2Y7a507JRNWqbix3adZYGcXMXVRzv
	 nzdBozuC9ya9f4oDUhSgP3fnzNL+6En0DNph/88u7UV4AxedZsoyAYo76HjAdhwZ5aAmR
	 JcRnWdidqKp+hL+cJnDc9fV08Ou+9FYp+j4B4wrh61rYhkQ4joOAx13xXjWaKK0HVWEau
	 m2Hdz3WL9MrrZizoISCn6UesTVEuZquxf6SpsSxA7X0l/KbF022MIniehhlupOgVNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm8FM5lV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87CE606A687
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 11:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87CE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bm8FM5lV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pL29381489
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 11:00:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=; b=cbizKO7hirOWb+2S
	wo1oc3r8e2aoHroo7oPs1E4nElpanl7+5zmxZMpVcYIs4YWC+kCMgwUgZnllDVfe
	k/vlkW6VFpAsaliTvRirlXew6aYaTKYDmq7IcbyZyi4Px3z2Uoaod2dgQa+V02Mo
	yFcAem8pA/fYLgNavwywzVIWt3lS40kqsO5XgEVgUBJ8xlbtehJj5RbR6DcZfUgO
	+oQCP9i2gnf0GQQcJifWFrmJvFyawXWryDeq3DSQ1vXXB9Rzo70xpl9eVYT46awg
	zNP5GdEkXXQ6jYffjLPTpOBDnFnOJkEsvLn1UouHIJTcKRkKPu6S0O30M7UiOkmb
	zJcF7Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns4xff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 11:00:44 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71b09ea9eso80943595ad.1
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 03:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455644; x=1799060444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=Bm8FM5lVCAYkZFoRta6Fp67Sd69UqRs1ftPBkJJYM8RDOmGUvtA1CAUSq7v3nmOkv8
         gmKu++iUYMJOgGNITFAglHkV6goBzdM/GIQi9PxPsVvs6rr09mpjtVbgx08hnnfFagNz
         JL0+T7JWogZEy1DfIFJz1H3DjSk5yND1zJpzzllrmQofkVtkiz71clqZsUTt6hJM0SqY
         AVkQz3l76VOLJkyCfJSV0vtSuvyYZRfRhY1r46GsuVDaS0FHTfSJPNs1WztawgTx5Z9u
         NJW9I8wH9WraOP7Mx5l2B1K73gHtD1chm2H+fFNNQ9eHIX1PnRVgLQfevZMaTUwumObM
         a3Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455644; x=1799060444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=lAh+Yzxrf4NdpqzeeaxrryPvFv0cU7Q+dvHvZMNvWfAdbH/0uHz11Mg9ulLVAWKjJ4
         PDikPH9wCyllUq4IIYT1rSVT80jaDjb81YiPViVMAQhYDKuPm5ieiF6yREDKa3+RVoHb
         KsY1JlvspY7SVNB99hFsPX7abkD6b1TxHHXEOTttmESzhc1RuhQimE6s91UwcSZmxMYP
         YS1uzSxdb6rL1VwCPhF68k+0cryXrTlCT4oo2AhuMVWJqMn9J1Gw9MiocahOKtRCKFdW
         V0EQV96ERaqJKjdcptSMeRk/kdn0G+okSU2Qjb2vZU1B4NrPtaMpKlIWK4NQjUy/LbDB
         jZHg==
X-Forwarded-Encrypted: i=1; AL+hErHvJjRjGs/Rwj+BLx7Ly2oOgaAKTc/muvsZG/a1NBpjTmG3K4zhX2+GUJH+bSFsPuZem4K5+yvs7b9FEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGF2kCUz616KqrXi4zKfrhjryiRc2V6XgKCIHaykzJBuWuJR3fq
	KlCGhTV67U3hWPLzXIEH6kuveWm0v2J7cDZMs685QKnSU6K28Ddxb/s7GImCZzulfb6FZXNjpGd
	9akI28dyowf6AHYM/d1/MMnopRRPdsK88K8i/cg7tqHUS0cDAjN9U204oMbIhw5gS3g==
X-Gm-Gg: AZFdTZfatMxGbvc1FHlPbCwOdzOsTrjYelCX5Bx8P05wR2k9MYx+czHlbFT6uIu0nw0
	9KQz8rh3sf5rtX6M1GhmUZ7Vb7Vyo8kDvMSlpWmL6KJf4EUiy7tK3QthTSx33247SiTPKYvUKNk
	wlIVPboADSP79bYeNusd/PhsYDpCgtI9fBh4gvH/vNOVql0MJiRin6uLcAjD3oqqPjHGHpI+KvJ
	miWlhAWneGPuqIdRhb7Kg3ED3L3OdQA1Msuun9nNv1gRrCqJhRXFQcb38amBIApEutQlpoJuVoT
	3qOVyOPXxZR/QI4qVnkvZ9Mo5tni3gNxCpC33zFV2WrsOxIADq3Nmz8qHJqHW6TynRTRDbHitwz
	ALsTDlse9dDomJ48fYelW27fDfkMx8SSx/EOldZeYj+eEKN1xGS6zwaWlJ+oMbcKdlH2xwijlAr
	+UdoM/wSm/NSA78BwC
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164922385ad.4.1798455643647;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164921935ad.4.1798455643139;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
Received: from [10.204.100.88] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm150473055ad.74.2026.12.28.03.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:00:42 -0800 (PST)
Message-ID: <9b15c52b-d8cc-4717-ab7b-a8dbb2d91784@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:30:31 +0530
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
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel
 <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX/UnjRYYqxBCo
 NdxOlVVb6rzryZgvCyE5y7fCuPw1vccrn++x4Xk3qGyenB3A3xwU189lVsnzhhcekr8lorRyPOw
 GFXThIfNovy/XIaQW/MfIkPhpcz0hD0=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b32415c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=0P34rZEz5xlu6CPbOlUA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: p2LU6IOShGEen6W_785iEwNifoxxr0pM
X-Proofpoint-ORIG-GUID: p2LU6IOShGEen6W_785iEwNifoxxr0pM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX7u/CvqILECb9
 5sDdUW5iFErFU6nqI0lqWpLiA3oD1f7QY2daM1K2r1Smu2oxdNbEaXJnFX9uEatF8+8cDmc6zKw
 3Bbawz7O7BBJYUAWC2qmcgaYROCGfUr5aDKC0y73L4oi87zVUSux+xvKsj/61MgV+Qe3IKfW96W
 xNl5FMWcDkSE83DZw19NdI6CfEa6T6vn6U4W/VtBVSBvm3c7LgtETlc3SodDVhiqLYq+1z8mjZW
 NkP5SdWaOKepjtyDLjnDvIoReVLnx6gOzLXJJ7zaaH53+EcQ07f8gE1XmvPXId7mLB59w9dj2Mu
 2RlQbsg1k3rRxE2Jfi8osJcTjWbEDqtfDi1yshpEb+X+uq9ae9WlJ7XJ8XEYHvn3psVM6XDRaP6
 059d1VyuGsb4QVQ8GoswueSJfo2XFY6FRTpt+TY/98hMGy8yRBcEH+sGPJqbbvk48YNAdJdpZdV
 HhkXMmqfpLYkabAvxfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Hello Will,

On 11/20/2026 4:05 PM, Vikash Garodia wrote:
> Vikash Garodia (4):
>        iommu/dma: Keep reserved regions below the IOVA rbtree anchor
>        iommu: Use resource_size_t for reserved region length
>        iommu/of: Make OF_IOMMU depend on OF_ADDRESS
>        iommu/of: Add support for "iommu-ranges" on a device node
> 
>   drivers/iommu/Kconfig           |   2 +-
>   drivers/iommu/amd/iommu.c       |   2 +-
>   drivers/iommu/dma-iommu.c       |  32 ++++++-----
>   drivers/iommu/intel/iommu.c     |   2 +-
>   drivers/iommu/iommu.c           |   2 +-
>   drivers/iommu/of_iommu.c        | 115 ++++++++++++++++++++++++++++++++++++++--
>   drivers/iommu/virtio-iommu.c    |   2 +-
>   drivers/of/address.c            |   2 +-
>   drivers/vfio/vfio_iommu_type1.c |   2 +-
>   include/linux/iommu.h           |   4 +-
>   include/linux/of_address.h      |   2 +-
>   11 files changed, 140 insertions(+), 27 deletions(-)

I have addressed your review comments from v8 and posted v9. Could you 
please review and provide your comment/RB tag if good to go.

There are multiple media patch series which are waiting/blocked on this, 
and this has been there for a while now.

Regards,
Vikash
