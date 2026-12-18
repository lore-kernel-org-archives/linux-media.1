Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587690;
	b=iMWhBvKnFrrEPHGszuRPTfmi9uC3WW4iUAdNdzNKuGxIS7W/PX8SSIiKt8Qal3+QFOyz
	 TJ1ArCrs/Ykiyyiys/8HKw0SGYMi702ee3hCc+g4IVIW79p4Kg/Oiqs1YrYRStL1udb1E
	 27UCXsgTSJ9O6kezrXThWWjJfwzdSSdfGNyd7LbVFN5v0tW+U9jyloOdIYENMxVEv64T2
	 iWvsxW5fFZ4j3SJxWmM0czjlYrYY4eiVoFfHRXPuS46PskYsTtgzGw1+z0l72mSPC7MQ6
	 V40PQZApfFKHR7ob3OI97stgrnR83s4dLhhr9ktji4s9WjusSvTveNGem/QKkwxAd/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
	b=fBKIvYVIr2ZnFi9tOeL0jQRCf3Ugrwc9pwfap0K7uUqGfcvsGc177Udd0oe4RXSoK39K
	 5dW7bqs58SUVw3skpEpBNkJTfmU7r8dGltF8Ms3h8twm4hOlvUDrXuRvp1+bHf68zZJgo
	 W7SsWG29dlF4lZN34WiGwcEJryEYJmxRW3tVYm+LuEqIKIZD0cPS7KuzpMvACFWhyWJrQ
	 qK7/e6ODpHOg/2ZH1pLLUGNrN4xDqdIX1QGVATv32M9Zp/HpjvnLmmh4TFn3oNWW09FEX
	 KnX26dO3iCfNVtqWGhkKKZTVSWJ5SE4Lt1I5hi1Iw561naLt+D5akpzuQuCfB+/Y/3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XrJdAtEs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwIx3tEE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C56E606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C56E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XrJdAtEs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwIx3tEE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pw2j1470343
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=; b=XrJdAtEsJQdyx4FP
	+J8JP3dw8pjeMxxhw3Zv1A07qk6SvXxvoXwn1HFjPF+S37QS+3H0qsHKeL/sAXkd
	rolOfuKMXBxK4oLUOyljM/zEW6Vr3dFruGD6IHixKFwMsyUplHZYWbht1eyL1IFc
	HznwCOqttZ45OTWzZ590CyVMSAEadoMh1WgrDEhQFGjoC2mKICnHXQyjEMfhCbs0
	z6Vg8gghqcKRk9DGHn+27UHK1XF5/EO1vyV92EexUmSVvlmAFVDk30RAyUtNewoa
	wyXowqz+XLdwlmGZujlWs1iQuQadNQ7g9DCJ8Dna5WEIpydgRZP+u2mNfkX738xo
	4YGz9A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59p74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:54:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so426869785a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:54:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587688; cv=none;
        d=google.com; s=arc-20260327;
        b=DwzrkWbp1NywQSLsCn+I3PN//0DyvE7WEDMdnr8QzWtIETA+8iHjKg0+FdWvI7tNb+
         Le7zFDBz0kyE5vC3TRS+U+tq7j7H6wOtGOa0K7Ji+gu9BZv9Np02uWGHx24DXF3LcEMA
         JF64PaoGLKGarmJGxJJUMRXI5rCM35cs6faj/Mgrb0Co/pTtquuBIatQbjZHbv0M0085
         v6w/UTBzsEQf+Xxi2LM/u+pBLoPW2UgRtCNFT7sQEpriS5w87LWgR3fZy0hIAi0qppe6
         hCCmWOXLX25HI/FYb71qNT1q6L3goB3POe3T0/mTf1VMvzV5NIvNPS5kyvWXMMeFDLZ7
         R5HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        fh=FULl23V89VQU+wU/c/WlKIo1hnaHpJPX+eOOfpRL8kY=;
        b=PIwA8apoO/nclixlucbNkvJ9nPQp600cGylL8GS6yuofdiDIX052wFiJXvEcKGPOl/
         HSwjCqGjbOusUXju5hAr2KyUprsb/RHc6El41flkeV6Yx5iDymZasmyrITsXympVqzI0
         8nRINkCvK8ZWXo0c3w/wppk1hcMd/qM9unVgcATHfa5hKSyvWoo6iNoYLTDrfEeagzpR
         9dX95VwymYzSBD11/rFsiJUBx0gWnuK97f70AcMsbVH3VP/wCZ+/A5MnXTnXUfJJizbh
         Le60a4/wVSZMwy15t0SCW3ncK+dx1BmZtWUJRcvhpesxcA58FjygbgilT32jFhm2g18d
         1G9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587688; x=1798192488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        b=RwIx3tEEWkdbk2gg8Cw1vLubvfl87obmvV1XYm4ygeRrwEeX/k4u5BvDn+tnaxEZlf
         L49LIOQceuq7Afm/l65PdI4Ni3FtlzurVa3L/QLduKSDa/fxVvQwQxRrc9mj/jb+dcxA
         uXyMb6TJdDzY6Sx0ZyIRmc0Tre5y691mjbHhAynfWfMk0RGArQ17MfpgdeVQeUFaAfnM
         B2KovCPA70t1ALX+v+Zh0KOYjfaz8dt7GLXG4M4PKqixXr0ktCHmzH9hYYkOh5ctHBdv
         1RnztyQIH+UQYB++eA8SFTLepBde5q4sX2S6p6CqYh3c1tIqBMLEDXp0ab9sa4JriGLi
         tJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587688; x=1798192488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeTyawpJZlDUinkp7ha2iiqcv+jDO5K+2j3v6LKdRuY=;
        b=bs0R0MBuikaCtvvghRJijHLofC1fRoX2FdYHF+2MTW6SWsgr1myfrY7qF0G69lLVLS
         b52o3hbH8o+SdYwICyYuyqUNvIia7/2e6GZAbevJz1WepHpguTPnmpB65OQV9WmJ285c
         LPZgAZrYgHCsT4omaQy7NXovEmfGrFkkKIkcBXuSVkit0PuDOmDG+T6o1bMP2kG4ZDyC
         qPabJqw2heAJvCBGvOBDVl+u9lj92jtwsAddGVLH2XW3HuIL6BzLYyqecCDUDoLCJdSq
         FrujDMti2GThm7yytLNeyLgc2K8tviuinePq+2itH1uz2BoUEe2IZPiuHOnNed/H88JY
         lPeA==
X-Forwarded-Encrypted: i=1; AL+hErGHWnOidJ8Q/W+jYuJS3xSwAzAeZf/PTWPxYLMNOUlcqJiRx6ApWAPXdfcQ36MGlcJJg1z+Ln4Dvl/KPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ7YDWdjAZuIJsSbFHdUTd8NszRMqc84byTmqH2EORmVJ1q63x
	sVVqMhlEfqblkguB9H8NTsk/qQUaEGGK5ovhNEJ9ObtlBMkvd1TTnYyDITwoZvDEr4voNrNuLnh
	FvXJoBhPnDi9c9avTvx8HEFb3PWO+XeT9Ea8zYIzrOsF9qwVbpQrDhV7F8ByplOagLtDmbBWTJo
	0Tn3Jf/o5EXwUL8w3xr9V8EB4AtuiXowriZoSvxPhn
X-Gm-Gg: AZFdTZePRPuwgkTNxXGomReCRfCW1LTGuq2zTrpM7V0Xt/9cyqQFTwTCLR0ykP6dydO
	y5R3vLfCPXV4bpO3HtNTLic91cdTnZxtuPKibr5Lw2uVPaQF3/P935Ty4Yh8c+jtnwzxAU7gt7w
	ZTp8nLzSZwXecRrc8K7G7T8VHwyRWmguXTS8+Xs8cA2PbyjfjG3dZ1Yg2WMC2h67WVjFE5+JFnG
	mbrLTTRVo+leTimccFB3q8vpXgJXn+GK2h4z7FQ2iQFL5qSZ2RGbKjwVyexiYqSkuJQHdl2lWeX
	p4wXGTdp26tDIjTcN1486nyPhfaizWY9zXhMIzU=
X-Received: by 2002:a05:620a:8c85:b0:949:f895:1845 with SMTP id af79cd13be357-94f1374d8b2mr587572685a.74.1797587687598;
        Fri, 18 Dec 2026 01:54:47 -0800 (PST)
X-Received: by 2002:a05:620a:8c85:b0:949:f895:1845 with SMTP id
 af79cd13be357-94f1374d8b2mr587570485a.74.1797587687167; Fri, 18 Dec 2026
 01:54:47 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:54:35 +0100
X-Gm-Features: Aa3M54q_ggqamFAJq4VzrHf-86n6h7aLM_zeUagj9xRKWAXrB1Nbhf0OkJEkpbk
Message-ID: <CAFEp6-2kDO=05vCEhm=BBcQtba_njzwXHMC8-g66sfX=DeBmxQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8e711v58bo7+
 X/YGUpsP9A4kpTrLwkgCf2E6kN6GkjgmH5S9OAfBjqReiGA2mmx/tOzEUnBu2MO8HIrcpz67WvA
 J1hUxnkq0kVPOP3Qc0/kuih35nNgd0Up0mhL5WtRsbZxpxGdHB+vhwxn56CvIgolJKKOi9hdwAD
 9VoO4h1AGjQe1XZToIbf4uEMoU1WER+jl7U3Htyy6ws888kEJn4Jvdvk0Ue2O5qMxPyxrfDNYNm
 fMWZW/3YYObmEy+Pyh2fDEHWKf9izjVpq6vsvL2H1OMtMjo7yutmVCfEGhrCQG8OzoofWikkt0r
 cxeQbwnAXyM+zcJDartIW3SdU7jk+5Z2SG9Ek7YYSMFbkYxZ5jptH6rms+TLqrsUNTAZS5IuEaY
 3sfEn+F63RtEA/9jkK3rXVcHhp5x7w4YJULaYzhmMcjxwynaXpNNLNBPHmYnx2xU+qzLrbxP9Fz
 Q507SPW8cc1sNEF0vSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX02urBA9z6Vfc
 nPgZ7ZY49syQFmrNIk+jHQe2rOZ56XTBAuBnY9JtQguejiul5YsTgRoL2K+TCI+WmaZm3oD3ASp
 G86BGEMDzcpMI+gZD5291FeeZ7ods9M=
X-Proofpoint-ORIG-GUID: Nh3CfsU4j4lVdQLH9Wx6A-iQBGsXJ9a3
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2502e8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Qvl6eIKdKd7qciIbI_UA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: Nh3CfsU4j4lVdQLH9Wx6A-iQBGsXJ9a3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On Fri, Dec 18, 2026 at 10:15=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> Hit the following crash during stream-off:
>
> Call trace:
>  vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>  camss_buf_done+0x48/0x60 [qcom_camss]
>  csid_isr+0x230/0x4e8 [qcom_camss]
>  __handle_irq_event_percpu+0x68/0x2a0
>  handle_irq_event+0x4c/0xc0
>  handle_fasteoi_irq+0xfc/0x1a8
>  handle_irq_desc+0x3c/0x68
>  generic_handle_domain_irq+0x24/0x40
>  gic_handle_irq+0x54/0x140
>  call_on_irq_stack+0x30/0x48
>  do_interrupt_handler+0x88/0x98
>  el1_interrupt+0x38/0x60
>  el1h_64_irq_handler+0x18/0x30
>  el1h_64_irq+0x70/0x78
>  cpuidle_enter_state+0x294/0x518 (P)
>  cpuidle_enter+0x3c/0x60
>  do_idle+0x158/0x2c0
>  cpu_startup_entry+0x3c/0x50
>  rest_init+0xf0/0x100
>  start_kernel+0x7c4/0x7d0
>  __primary_switched+0x88/0x98
>
> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
> synchronized on this field, so a buf_done IRQ racing a stream-off can
> see -1 and index vfe->line[-1].
>
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
>
> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe =
core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

The same issue existed before the move in 10693fed125d, but that would
require a different patch for stable.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/medi=
a/platform/qcom/camss/camss-vfe.c
> index 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0=
b569aea615b3e9c 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
>   */
>  void vfe_buf_done(struct vfe_device *vfe, int wm)
>  {
> -       struct vfe_line *line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       struct vfe_line *line;
>         const struct vfe_hw_ops *ops =3D vfe->res->hw_ops;
>         struct camss_buffer *ready_buf;
>         struct vfe_output *output;
> @@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>                                     "Received wm done for unmapped index\=
n");
>                 goto out_unlock;
>         }
> -       output =3D &vfe->line[vfe->wm_output_map[wm]].output;
> +       line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       output =3D &line->output;
>
>         ready_buf =3D output->buf[0];
>         if (!ready_buf) {
>
> --
> 2.34.1
>
