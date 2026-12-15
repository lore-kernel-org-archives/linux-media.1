Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343028;
	b=G0TQQDwzhfWDGGXSW8Cr3nP1nRIVMb39q669o82+JF3EkWj13ZxOcRxd4rrr+QTGcZ2P
	 tUnMtY2QoEZs2lwHRbunOpP5S6UhO2K2EDANGUOppt0PC5GixSQJIDshtiSYTO2deaUO0
	 O75D6J1EwFDmF/L6k0RpKl1Ctx+UT6B1/oHZtTLK1ep3Nn7Op5AMbOILHGrfS0taPsvYv
	 WnsI7hPGu0ojEyGEsA8UVl1qjEtAEGiXvwg713xXmb2pl/G/Sk7wMzsJeB1XlEu9UbO+4
	 B4N+hzUMhwx8oWitpyHm0pBKZJElzeIk/DBo/2l0R3VTj2Nf9/KbqvkgXTkW9amVNLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
	b=sh+0t+ATE8p5mFtSL4RrWTe2NhbLsbegC8DB2DPRItCK6SW4tj8YXEukGJuyGCiX7PIX
	 JYA33K7FuZ1NMjtxc136M0OINc/VW36YzrpVu9pfnC0Lkq1N50dAfCCZXG2cC3Cr444Vx
	 trtfy/w1ToPnVy8/AdHsokhdtZ43DHBBWqKPYzNdVRiXe3IG6WZGK7scl/2IxhunIVOOE
	 3oN3lkrbR5FQR4HXBbEVfP1UHPuiwFC3zFH5MTbZ+38yXwU94/ibRaZB/AqYy0YuprVcg
	 0CJ5YxP5gElCdTAL8581zkqDPhqBINdyDf/2c9aFPVnnSaslTCWfHSTe9pCLVFLr1pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWouihHI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPyN+yFt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB306606A68C
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 13:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB306606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWouihHI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPyN+yFt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD244A2573056
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 13:57:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=; b=SWouihHIyC0uH/mB
	+OFc5b5m7J7Cmrv8rYGqtUNFnWos/4SL/k/W6OS0sRiqOZBwdbM/FkwNOgDhEH2E
	sGFSN5XOz+UBRCJcQ7zgE8JMT97J3j3s8SGcmsK58pdHwjZkXc/5xYHOVTvZP6kN
	E0abG51hrh+LI+zeAiXuHGatE6cnFrF2Pr/KCTtQG+GjLRGEcVNOcIvNsPV1ZDaA
	8DotVxGZpJcLWHUZIlzyIGwn1xfCxduhp98EcdoKXoWzmrCE7NJduzItPZiO+rFs
	PEQFkUxkNXNplK33uoP4uTGDsE5XSfGws3AKnZZQRRBopBAtv/MJOThIyKdJTdit
	cmku4Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy427vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 13:57:07 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso165879385a.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 05:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343026; cv=none;
        d=google.com; s=arc-20260327;
        b=NZzDyuo4ik5HWiqObhJ+D99xVFzr1ZItewGr/vL3uaAHIssVNLevVWrr3FrYEHNXCw
         wWSFvZJj4PiH4ivyXFjtSOHKSHawvhzS7kaDXQl0Qu0BRWivhh0zEKCIPdrN5J/WATK1
         8akxrN2efBTGrTMt0/SIY4q/bJGl0sKa20avbc5pOmoR63hWMJLJnLzmbBVVyNf27K6h
         RXYCkejRssBu6BYJwR7Dr7SsCzQR49pto8UeRTzuq4ydyYOw3cJTzka5j+QJwOMdXduu
         VB8IuwkaUvERaJhJvKqNgBkIdUJU1MnYtH2RHVbwYKVWAP6L7gae90a3o3njpurGquh/
         3D9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        fh=52JnoPLoYWg40IuUgxca0NQDUnEJIaVnJP0YQ3l6ko4=;
        b=IKihxff63ZFrl0GmMWRfx0xCllSkwAgfGJtlRjgdG0D1SChZTnVYAcNt+nF76S9KYA
         bt/13+0rRnsY17o5C35G/jpl/LGEUDX94EtUz8TdCtz1V9spkh9IF5G0Tyl0P+TSwdiC
         SX7psJteP4qAp5k8HcAkB3INohTxxjcmkXFTT0Y6NPXta5KtGbyHuty3y5i+d/yHPGxv
         z1JprtxSHRcjhi4BMSTmkAon7bRkpLd3MqfLg6i/CU1X8H15ThJIQssmc32r+MCrWoO+
         83ZCp8YDwbJ/obDD9O3/UmZW6/syItMC9S3rqDjj6YW7H9AQD71vMIKac4fYc+AGm2Q8
         YjeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343026; x=1797947826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        b=YPyN+yFt4eey6eSTdD5BdHCrDcoEISe2no+CRnEFmbasSZDF7D+xdOBQo8PCFRAb+8
         jkWW3H10xlmrLm9KVyGTkTtgz2TWRIRiUEuDI/Qe5MOZPkM5jCii16ClN6QT16sjAMSZ
         AVq7ntZgcfhHWOLYG7ImWUGpWsRH1uUFQPzYVVw+3u3SR50dFi1BeDHjmgz/WYpj1x1z
         vZIuvWUaN29EhNusiNoDv1aAhWfkO/KIIIjzbhUkSy+Mx74OyFwdlpwWvtAHufEge6zQ
         eY6bVDTUvunbi1z8mi6ybJYMNidI52ckBmXjJorO1IKpczpCxyVEaSWV5Maj4BqUbzSs
         1svw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343026; x=1797947826;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNEWbh+wRnu5ue0O1BrsN2jnxCW79FvJ3bItPhQE5kI=;
        b=onZLfSdDhNSqPEHjzAmmJicFE5Z9UTYUy3nTTgda85m6BsAE/lG5R9GSSFT9qZcwz+
         fgkb/QmVvK9EDgKwx7/lhikBKhzQvFqKBAbisOOjg7isfP3rK0wFxobXw1Y6RkrrmUBj
         9my3pZ6vrszj2qxvInvhapwowZkh3G+pSPVOCkqNI02G4HcsqVOAgVL/x3uIjcK/vfy5
         y3xgAl7qYFoB1i6PgUvUYnvU2y7a9cxz4zwxpy0FTY69wdDd3ocMaW69yMKqSTMderlT
         kiRTytBUF0lrZRYfaLAFIxxpnWKwzI7LSg1ONVyzSSyahvzR1jD9Aw8tFyaD7YvqBAr0
         7NvQ==
X-Forwarded-Encrypted: i=1; AL+hErEhpdhHsF0UXXO6iiAgnlZEdoLL3VIqmZoFB5QXGE6QbTmO5+I9fe+Wd2cS2zm6U0G7dw4sHg0RVPVdGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uErG9yn3MAPoGNJ2xpr+5rPKFzGAJNIw1YRuw93E/8a+35hQzEt
	adDsVrjSDY9/wAT5dZtTVfm9sTexAlto7zspzevxAo2VkDbl92MQoZ+8aMVbJmqRfsRrGkaB3Zo
	/798gh8h5Ri60AyM2VJeyWd8v7tAmxGTLkN7nNwhILYsWhO9ycE4SkrLSYpYQBpAlrQw2EQ4qWR
	d7vowyCjis3Nl2jYACdnotzimOQ/qptwjBA9383DWd
X-Gm-Gg: AZFdTZep0os978iNzMn/8sIRTPmwFhbPAg6s3jT5jHLb9q75onJ/jhwkB8/LgXtPude
	kIPLEfMdzFEQPfUSXm0VOM4rlM7JjAiXPgP5pGOd2ve2iAh7eFHcjNWorJTbuz3dTn4xe4auThz
	ehakCv2oO4yIZ2p2F7KQicmMgOhQ17xarkKLu/nGreLMCtqtHi5b2A1BxmeZY1v3um/eY+QPR43
	cz/uDdPltqN3ECaeUGbclorRtKN4f6q45nSPoyF9gRi+pJbXPWHS0iCX7RnX1h0DmGu2688darq
	K5xpcsn+YGsWDkKrSabnXEenilyTVNo+CVvSZ+8=
X-Received: by 2002:a05:620a:459e:b0:93e:c12c:f148 with SMTP id af79cd13be357-94caea9090fmr414649285a.82.1797343025827;
        Tue, 15 Dec 2026 05:57:05 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:93e:c12c:f148 with SMTP id
 af79cd13be357-94caea9090fmr414643385a.82.1797343025252; Tue, 15 Dec 2026
 05:57:05 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:56:54 +0100
X-Gm-Features: Aa3M54ri3mwGYk4tynS6t--ljqoqhbu3VBLJpOAMvbZry6_UpAYQ1pk0803QLGk
Message-ID: <CAFEp6-2aYfLewS2YrCz9YKhf_4mZUedpVRoMhaexBd5RoY1R6g@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b214733 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=ECIv0Nutbf0X9qXfpXwA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: JKs850QqK2VkNbP1VBivaFSJFderJv4S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXy+lIXtZ4VuNs
 YOWCsfnKcO5B+o0bnAVfXhL1ZuAIz/WFMo+IvP+zlIXA30al/GVu6r0gjajaCwUevsy407CRkEw
 9OxmHk2rXQyShTBst4CIuD1E7s9RKgcAofX2addxMiq57yS3qOFsjG+WkHi/LjOD5t0Qta13jm1
 W/+OpiGckM8IuQJxlTeIOnCKKNyEWQf4D3AKmkWFy+Ka8s+eicOzjNFl24Ckf3weezpkh0H2BlH
 DilmR0go7ghnSII90sDk+cGYUxHkItZak1lHQ6EcW0vLX+MAXar5cN67DvZPzGkUgMT1gCs03xy
 24tdys29HcC8NpUssAZNrlpnENevXIyxt7VeAA0IitASJKMS1jQbfgE2BNqb062FhPD+JDcVqYE
 +r+x2BveXq9td3k9gozFmSIAjfwMPotZ2uUjSmXp/qxT7x2f8UeYYTK223FD6CRMG+LQkuq6LXI
 Aop+v5joCD3lwZEa7QA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX/eoLw5NE90/O
 dY5uWyUg3EG2ZRYm2iMd0pAVf8HWRJ/p/w6a02r0hQ4glu+ldirWcccZ6K4VfKuzrw/jO207oz9
 Exd6cbq2k9CkpP5ea2sdTbBcEI4nli4=
X-Proofpoint-GUID: JKs850QqK2VkNbP1VBivaFSJFderJv4S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On Tue, Dec 15, 2026 at 2:12=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> camss_runtime_resume() enables the shared PM clocks with pm_clk_resume()
> before voting on interconnect bandwidth. When icc_set_bw() fails, it
> returns without calling pm_clk_suspend(), leaving those clocks enabled
> on a runtime-suspended device.
>
> Call pm_clk_suspend() on the error path under CONFIG_PM_CLK.
>
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integr=
ate with runtime PM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index f0125792e..09949434a 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6540,6 +6540,10 @@ static int __maybe_unused camss_runtime_resume(str=
uct device *dev)
>
>         cpu_latency_qos_remove_request(&camss->cpu_latency);
>
> +#if IS_ENABLED(CONFIG_PM_CLK)
> +       pm_clk_suspend(dev);
> +#endif
> +
>         return ret;
>  }
>
>
> --
> 2.56.1
>
>
