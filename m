Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634708;
	b=1n+FVeTjOhbZs1eD+P+eunfcmnusFRMf8kHSBDqQQwES47YXlSukQWFwBqFTrIxFK/jw
	 o+2AsZJMXIVC1NOnjEwEj71+ZgV2zXQ4mfIp22+qAsDxbdSnJ/iMcQ0s5kZtTF2JSXHaz
	 7jdDoFJeyBY1tkRbXdoJxIqvbsqgX5+JG9s/bnsE/zB7kAGlrQSGhAWg3lOP5q/09jCdN
	 U628LK+UPlbEaCLqI8Lbo3+s49SMgzmvz+O+KfVhkRujXyCnzZeXCductssHybkVzhv7s
	 ++cvsMG6x83V5YvanHWzjRatBbb5kYjwxjcLJq3tsRNRjgun2lrBlQMPqTyxanIuIsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
	b=rW+ZM7aadGZRS+YwVv1c7Gb/MCvSViGXE5OA5AEDMD5NBthbO54AhmEPfmEWMBvRmTYy
	 9Hhq7AgBFuNU8iJhHW9YJVaGd27OKCZbk4QHYlmPXjlqpTfrStKbhmvPGkVaxFwDcvgT5
	 ycy/BPHZCBMEdGdb/UBxxmOCO108+oKXegMc+58BWcO4UcvkJp7S90r/B9TFB2u1Ht+B4
	 vFwxwpFL/IM0TqT+pweJ8YRJWyRzMtvv7/sIqhNcHkBpwi3cEiak0z3eVRQ6ZSu39zd/z
	 0oJaDLeW8qvlQiEq6/v8Tuki7L0Cjp99H/pdvOeeenUCuSD9v8OWf5MitAo/+w2BM1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9iAmS+e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjsNxE62;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD03E606A31F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 09:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD03E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9iAmS+e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjsNxE62
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k4iA2373796
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 09:11:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=; b=d9iAmS+eR6zdyshL
	qiUpARpHzTmcMTXn+akiXsk+IVtj1BjulYr8UeR2o/drHc0e9CGm+tUIdeSWgSv/
	Bvfwi1qhYX6x7+nUuFIOPtAJYgwEd0Pm3iJeHGCui5F56+IGsswbpDVZpWaHyv65
	G1bsSHquG9y5EAa6FOJ3BfhWUWRahX/HbCqWIkq9+GCVOgMeFuztv9FW2wTVG6+N
	btmh0dfpBVFxA7ri9mgQBLADO6ayCjVRpraGW2r4pKin5vyMb+J2wmxO61FVYbBa
	/ok0WUBgoOfsSucZdMg0LnTVeUnTySdI1rYiEMBjU7wn7XruTyRPuBCClhGyCYEA
	EIqGQg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6nbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 09:11:46 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92179251e32so59217236d6.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 01:11:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634706; cv=none;
        d=google.com; s=arc-20260327;
        b=AH/dc1VSRHLQGpfMFZQCP05HSlLRZ+Zo+V92+v9MN4oIOEhamYoX8XVIz8RISDssxT
         Xa1XRDU0octBRU5w4Tobzgo6/o2Jbt0k3sgYXtwTD0JjFadgj6KiKu+nw5lCdNSp+Y0n
         94h30k75bV8z9TPvyyCFRVRBq/HXRIgbwhD7uusm/Iv343we7O5e8BeRw8Gkkydt7yCG
         AC6Xclhu2Od7LdV6iJVkRdBUgA2nvVZiWQCoiWPGcwjSpo6ia7NnSa2C55lT+fP/S9Us
         GPHc9RbfcxTBQes5+MYxD6eXzYMJB4yUNremwGODSh38YdZqnf3jfmM49ORPGwDBROGt
         Tduw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        fh=ewwXfYZF3Uys+WnJ6kyYAmErbmLnojTqn2Gs6m1K4OM=;
        b=IFV7C44k7NFDU05SprmnsVLRj/MU6z38eGN4dcvab0/L1qGwa57wb1eSd+aZUPeiqf
         wNPdNdHvIvLzxdnftSJh6RUCUpYXSI82FfrUcw4r1o5JzKWOQriVhJ7QuUHf3vAY/WV+
         Gl2/nHkZnPRZ2Bx1PT8+DZlc9QNhWjpvcMmiaan7nuuXzTpX8h/7FouqLC7WsRhnOc48
         pUbA1ISCell/dynDDwElYewsUy53BfewOYTbXPRqAWmlTopC7cC3K3nmgO5v4t96V7d4
         d2sdyU1r9Z/DI5k+8f5tCq19woUEXUBAcYN1/ThPfr7H6te44k8rX/R4uXh66jMA20j2
         Iuqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634706; x=1797239506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        b=kjsNxE62P7Z4DspIrrYiEzC7Q5btUajmRqSnjYlMzGnESLoSJk7NkyuarUtaiVIQ+g
         AR4UqFmxlHsHMx00hPkqw+Nng+GlX4/lHFT/6dJ4zl6aeNAMZ+TSmirciefzIqHZQzpO
         R4mLgqwVK0Ahino4+UvY2LnBnQh3GjJ1CdSI/Q6D+XfOvTxr8pE/bacZkpZygR/zg9y/
         BTDkve1mw2RvsGE9FStp22iaJBhqBcsR6+8mKl1+SxR9X6bTGC6TaK3/zaeB7uKKK/EL
         l/HljT2GJdcnhXOywiES74ilrgLimFTYT1t9kXBlQm1zybs6hACqHRRuYPu7+agkmkmC
         U/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634706; x=1797239506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        b=L8SuYU5NgWdTjrZmnXbGVJCeYk+zqBpTdwC2q9OpHnAwbCidn4XhBvqt9neYI6s/1l
         8vXqvYLoGAF51/uoGc+5eubuAgLVSmuDfz8rL2TyPNEkBtS9IY4STV/p1H8jaYzJtCrV
         MxgKcQVNkVPJSCaHpyN9d+6uwmtMUam/PXUpjAVqT1TiJKe/cbTiKplco90GfEWRVmlG
         jLtv1lavX6h2UDcLBw+9BwbW5AZAMAoR10ueDz6kWCr/xNocIGmofHZom2Lbg9vNocAd
         rmXXnVfcyb/sbbO3ahoQJRWWhJKgBL1tAFqOOWWXyMzkPI2igOLufwW1sPMFYQOX2PID
         NkuQ==
X-Forwarded-Encrypted: i=1; AL+hErGrciD7DUC+rHEWj+1lU/A+64oNXVtW2Sru6g9q7a/eItT14OWMaCvJ1traBV3GMDtf8oxjJyjN00H58g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YZFJ+tg9t9U3v4wKY7ceYlASZk/ofF+tOXM6TGV5AT7eoi6qg
	6Y7HR+GCjTbb1NYvc4sO4prPUE40aGAsorQwfCw2rxr0yOl4EB8F7lFVJ8PLp1EIFLxfr4PaQuf
	DW5O37yT7O4FlgQeK+CmgSVvANKoFLXzR37U1i6r02/ICR4aQQEm3Nq+9/q3Hw4uBfWagkf3WON
	3XSJyxnTkeY/mVM87cqGs6TopMaiTGYRatuJ9IYmdc
X-Gm-Gg: AZFdTZcrW1B4dsz1wmOPRYnw9SP2IdA0KieNlqAIURfvjatCk8I6SW+bz0QDwFTD8Vd
	xSrZBbnV2qEYNaosaCzfVsF/CscxRwgJZoRTGuabqY9IR/EJLWGxx3sn2q80/k4tnjuUCKiwUEQ
	mRkcBiKD60r1fvHk7A8eminZejX+xM2dXg8lgCg9E0Tg086aHBe0osbbCpxobq3XngJO35kIaP0
	qX7DI2kHPq4hXSVhrWnHkw7jDA9snO7mnMjnraic6+cFAdCaxpHzDWJ+h0peco/0DoTAb9gnmvL
X-Received: by 2002:a05:620a:600e:b0:94a:7754:5695 with SMTP id af79cd13be357-94a82692c4bmr1269812585a.8.1796634706089;
        Mon, 07 Dec 2026 01:11:46 -0800 (PST)
X-Received: by 2002:a05:620a:600e:b0:94a:7754:5695 with SMTP id
 af79cd13be357-94a82692c4bmr1269810385a.8.1796634705509; Mon, 07 Dec 2026
 01:11:45 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207002900.2387449-1-sashal@kernel.org>
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:11:33 +0100
X-Gm-Features: Aa3M54rLpBNp4I3vXTn_iR8dHvEV86XEua87dnCjaUJKqmJ4fuMZBPRxzihwFHs
Message-ID: <CAFEp6-1RnWyY_n-x2a+hwA4AByuGYthe0CGQCauYy7GjQZjZfw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX03SctUlsL3t9
 vWWCI+mM3xwzQ+0q60XXXKmqPovewxJZ2LL5xXQpQLjR2kWYXqXd6B1BhFsY1FXpv0R9B3OaMS0
 yEdSeXdxk0GoAR2+OkXuuX+i58S4S8Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXyikr9/x1WyW5
 DHHpJj3T+u1AKXRrcA6XfXfXxO8R0qCPGa3y56M5b59cNYp0K3HW3LjknQ5kZajdtlQH5pCpRfy
 1zILnX/OETOXc6PHk6i7c3MHRlO4Pmb1UUsH+OWaLjSfltFfD83kftOQHottsE5HS6Tf4NuDYqC
 N94owcVob4iKPd1VRRt43KHxEE1e1LC8L+38EPt5gTy84DoWmO5wV54Gle2gT/NSai6kakWFreb
 e/GMrWMSgSHbwlG14lcfIgby9IfTd9f4YtpSUrFaIPcB1jm0SU9iendMKuu3DkWK+9kKPXht+92
 XQzOQntV4+h3azyp55U2aUGivZPh2Y5ncpSm0CyrkXDYArZnsByPfuTw9NUj+p7hU0TyhoGWnCW
 vS5XC8PBl/irJdmo0tOu/7tqELSA+w3AHYKipG5yQd8UTphVDkruuG0PtbC9xMaSoGCHhRES72v
 fvdAWud41b1el6cMhSw==
X-Proofpoint-ORIG-GUID: 7OcrecpauCmKsXUZ8VzHQnZvMjWOTkDq
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b167852 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8
 a=qVRDvj91IXBe5As40DAA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: 7OcrecpauCmKsXUZ8VzHQnZvMjWOTkDq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

On Mon, Dec 7, 2026 at 1:29=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> Commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the
> highest rate") made the VFE code call clk_set_rate_range() and
> clk_drop_range(). Only the common clock framework implements
> clk_set_rate_range(), but with COMPILE_TEST the driver can also be
> enabled on platforms that have their own clk implementation, such as sh,
> m68k ColdFire and MIPS BCM63xx. There <linux/clk.h> declares the
> function and nothing defines it, so the kernel fails to link:
>
>   ld.lld: error: undefined symbol: clk_set_rate_range
>
> Depend on COMMON_CLK, as commit 8771b7f31b7f ("media: bcm2835-unicam:
> Depend on COMMON_CLK") did for clk_set_min_rate(). ARCH_QCOM always has
> COMMON_CLK, so this only limits compile testing.
>
> Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the =
highest rate")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp=
@intel.com/
> Closes: https://lore.kernel.org/r/20261204094159.dLbRDDa4-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Reproduced with clang on MIPS bcm63xx_defconfig plus COMPILE_TEST and
> VIDEO_QCOM_CAMSS=3Dy. With the patch the option is no longer offered
> there; arm64 defconfig and x86_64 allmodconfig still enable the driver.
>
>  drivers/media/platform/qcom/camss/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index 0ba39ec7fac76..c79a08f5db1c7 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -3,6 +3,7 @@ config VIDEO_QCOM_CAMSS
>         depends on V4L_PLATFORM_DRIVERS
>         depends on VIDEO_DEV
>         depends on (ARCH_QCOM && IOMMU_DMA) || COMPILE_TEST
> +       depends on COMMON_CLK
>         select MEDIA_CONTROLLER
>         select VIDEO_V4L2_SUBDEV_API
>         select VIDEOBUF2_DMA_CONTIG
>
> base-commit: c0aa6ecff92a8ec912bcc57c13982f8339def315
> --
> 2.53.0
>
