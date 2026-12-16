Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431035;
	b=zHwsf7CcSe6dTwMjn8/wDlyYX8reX2OLJtM1yJoxLLMxm9qUOvPQv8s1PyXb2y5rkct/
	 ZrH6e3PRdk5v8BdP65HvZL7w0FxXLUAw8Zb9wvPAqjGY6zyzEhmT8698mqRocH48UiU86
	 Qw7dWj0PBMptwcwxDK27CHcY5vxvT/tB6HQnE1uy2VVvMm1uZPXfvHKOC9q/eo3aj5lTZ
	 OUtW4KWabZA6g26Q9y0ODyYiWw3tx/FJNMg8+OSeXu3L1uJ+efNXeEjGCWrZvCsm6IH6s
	 XOp3xNmziRpHHr92T52Vvwcvo8Sy0bALddRVDI83MLiLmMq4YCYEjpjHdZAjlwbWliQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=;
	b=2W50OehzA4pGPj3rH+kfM8UwAHa6EOjmLUp6je/F5ab6UXoQ5mrZ/WCFTO53V4HUDkZn
	 mGxJ5E/PKlvtkm4u3FzT6ZM+/lamKn6QUnGLkmvDPdnKL5rPqj+WJPnJZsXjE7cFOfp+Q
	 m6T/a/cxyaOnjz4RmnlmjKUCZ4is/ep/ViYeF+cvOjqO0Qjx0d1QySKQbaH71o4wJOc7O
	 QOyTyvw/9bFXsCL9pg89oglb6bWN95q72CTyrZaTQbL+B75GcVj1RwHzo+bfhqBqnDHVT
	 1ijDudwlWpM0dSNUG+jyrLft+k4P+E0dHrBHDOS/T7VY3tMzlZAFC7/R3/utF+Eh68w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ea/dp2yQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLTeb4SA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB6E606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB6E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ea/dp2yQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLTeb4SA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHpxR2686825
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:23:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=; b=ea/dp2yQtPgMjgNS
	qVwfLnhZ8705wHD7Gfy2Ovq25NRd1KJV3sFJWphWKdO97ZiOdk/SDY0vVxlq4EHO
	PVAhI517fppZH/YP3SamFDxJS6nyZMaqz9+F36P7pmCwSg0PIjOIdp00usfYO1RT
	sAS90quXXIHtVeNapnGkAWdr9mXw62XuNxz4Gc7+pOk/yF26iNohE/80IORg2JPc
	wweDSLoiLRmDhyQWPSY7IuGtq1dHkc/LWFovRID2swU9oHzMjMlXzHQVKvKqVjy2
	Oq4yY6zKA8L+Bz74VK7Wf6Jqpg9JrPROPniKYKdhpcaC2RyeJeCb2m0KgOyBmmuR
	Ygj4kA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr0vx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:23:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so455067785a.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 06:23:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431033; cv=none;
        d=google.com; s=arc-20260327;
        b=eOxM053TzqOOV/QfzFfnC4iXx1hO1UuvJhByp3x2SxJkIbSK9mNbZdat2mrW86x3+/
         JOy1+3qHlwkxhg/jD7OWDfC+AKmQvj07dj9JnOKD36orUoJbAtE+SBnMzSxE5kqjcpNI
         UujZpyV9evsQ0df8LZn3VAWs7FOdZUoumuhB+pIwbut19RPTnZ4L75ImB9wKpldB0bQT
         Ljo5afRZsPrKZIb7iaEAP1PAaYlqJa8R04YqEC5R0ldEh7LBOwPvn+g7yIpFKYzHSn83
         jp8QnkY+7BEukYZ6zf3cQLRrXmf4DshWCb3FN7ZsmZO21pLQhGGAGNwwmc9mWICkE7yj
         nLXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=;
        fh=3BQRn4Q6y5LhR4zg9jEKN8As+QjKqS7/4Xbig4m56dg=;
        b=JWPr9S9uu5cPdj3S5U157cl8u+6NXRDO4XkdEzamd5STpHQRZ7rftgmUGy/+Y7d0Wx
         W5UrLt5d6RL9Iu/QaYUREju847xt0HZZVmpLE8Xa81ksLze3chRuIS3WD9QY2BnewtlA
         VjTDqG01VRJ69IQoDyBHtTE66D/L4FfeOyUtjkeoTJFkta+Q1c/69W6lE31zGVgLf6OR
         BD7c+M3reOwM7l89yPIEgmXbA7ECKtkwJajxyIpzLLzrl6QjcEunaZMXb1nhytF9fNcl
         N4edrTnkE9QzDcQmHPoPEyUmPkh3BW6tlzgpvO7jNkzdb6/1d/I1R+PaCLCjCdIA9dqD
         XNTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431033; x=1798035833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=;
        b=FLTeb4SAin94FVJ/7jfwzDwA0b1ccPXJ3aBy0/Yi9fPA18D2grWkyxjm9VIhStZO3Z
         vu2/HGrfA0Oj6x9sWe/Kpw5hRRq3y6VEDw5nS4wSJKWPumphHufUg3rmbS5/DUB/I/sf
         ZzJbYQ2DTuCUGyGzp9wtqzgsuXRngRLCuO/eLyBnzNEjUZQzJD8v19Q9fWY7c4bdTAes
         jqi+ae/h4J07GFY/QqR/H4aXOWo73mh3edyFHHD8wyCvZtHpTr2ccMMDnJ1j1nev0FZa
         SHyGTep7Sc8C5eOHV3Xj2Oy8wuOrGfoYtpBmGZDDKFG1uoo9jaEVFv34Qs3XJ7yTtu/g
         SlbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431033; x=1798035833;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6BxCiK2T6JpPQsP3XVO9paGh8TNfRh9EVbU4S49DLU=;
        b=zrBewG2/faMVfWrevB5Pxo3R2KryxOmb4jjREJR9nUivQKxtD1/Cy8oL/dfY18Tpgg
         8KQws3tC/8WHDgqT65+JI72mvUT2Ap8V01GOHDBCtSAKIwU7WVjr6xJjQ1Rqr2Z7cg90
         EHFV6hKYThvsdDaVXxcu09VP7WPM6Acqy/kGBuaJSBNynEHjDrzBqLQHQz9G2rdJpuom
         aXpmnGHNsq9TqJJbcDHGEKqYyZIhsZ3eInm/4CyIQhAb8oJwf5DB7MDjroMHSdAKLcc9
         sMaIYo+b0YH48IO0Wt5FyTGM0afQbZ1sEq0G5EcgdHPlwZNcbfd0NzbYDUJILhuF6Jho
         hT6g==
X-Forwarded-Encrypted: i=1; AL+hErG5I4eI4nq7ltOi8t4HNOmD46ngZD5fc/bj4XGcr1t+dCcnCWPcZh8LOpaSKODmcnyIaUCAMkjA6LsxCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9wrX19dX1sdXfWObGV5daA9DdHon63SRJ/GHS/toSMtRZlb27
	1FvT0fDImOxE9Gl+7ropSRBkgz9ClsUC2x6BBGqhgL4i+fFex+C1nGH4W/nl/tMCbQnoErpu0Ln
	MJ9kEmOlHuFTF+Cmbqhcw6COe7i8UnXmADmLIbR2oNI+DvT98RpYI4IO93qFNkw1Mw6DBmneaTW
	APagrJK4pXhInF9ZNc4df20jE1GXouUGpjd7YYTVJj
X-Gm-Gg: AZFdTZdJAdROGwltbh7bfiVcazeG35ik++4NBULe7ccfU2srKa7BxT5KPJ4H45T+2x4
	ebji+OXKX95MtZxdQwz8WmnqPItuvBopaZaEB1/LIwKizMFgxnc3c50G0NXyihyJLQsk5x6PNX5
	7Zi6EQ7qxR4xj+uI3PxEHq68PPHLAaZeXh76YOAEVo3GEbgf9Vq8yzL7iLpxJG4qfh03lPJ6Nv2
	716gcVrm2zudYPVNqZd5j9vJMB7eiExuFNeQnEZt0WY/R6cy9uLaVK/Ew78rBpQ5rTDHYzdxRcB
	N2TrWlaxiQkDv3GbUqQZXoKqManPTf6MLBfYWWE=
X-Received: by 2002:a05:620a:9489:b0:94a:cd76:a468 with SMTP id af79cd13be357-94d4563f08fmr347860185a.4.1797431033295;
        Wed, 16 Dec 2026 06:23:53 -0800 (PST)
X-Received: by 2002:a05:620a:9489:b0:94a:cd76:a468 with SMTP id
 af79cd13be357-94d4563f08fmr347855585a.4.1797431032649; Wed, 16 Dec 2026
 06:23:52 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
In-Reply-To: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:23:41 +0100
X-Gm-Features: Aa3M54o_ylv04iBQkuDAfk-GzeLXKk76oM9p2gUibFoJjOCuwF0JMMbgF0jUdUw
Message-ID: <CAFEp6-15BPEYeNArdbHheJv4axhVdvqHxrP6X+GFndLthJKXgw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Do not use legacy CSIPHY mode without hw_ops
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b229efa cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=EJR7euBHmShzj2ZTARgA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXxaH1rdZll3uI
 K9ayx83BTM82T4eOQs8/9bHOpfhdrlYYic/ZNA7lSEmcNbfe4fHfzw2sSM7g63c78amIs0PwY15
 OmUVl1dpOzA3gby1pwGtm/LDwWLHsJg=
X-Proofpoint-ORIG-GUID: UHBvJjdW929rmlMwgN2htHayVOEcwuVl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXxZYyeOf6hkyN
 Hs+GLikjnm7ZLAy0m7UH8xraDMwQ+WZEd8w4wRwDM47y0nVC3OqKY+wF8oTZeDDoSphTs0xYYyZ
 hojWSp0ft/SSn0+8pe6xZvJxJKRZuPvVMMUU8EsV15IkKQ+9WfIE7YltAWL6QlcPo83ZmLtPOPk
 F2wjSjmYtq8z023GQnjhBqHwmAMbBKb5+fTOkJgwkSP8eLwTGJ/SeD8FyAJbC4i5OQb89ycG3an
 OOf0sYWwz9tHBvq+TJUklVF++wsEIFFwsQ9FQukFop2qAyLn0TSWHaSOPVOBFx9TjqWyb2C5zOh
 xLXEVngfbUI0atQWYAKAUnir3cl+wAN8vH9ElQDos0ry36IEpgSwxBz8LQRO/EuFslRlhpvWCof
 33GIpJwCflc3Tt2v/oOxS689g7nZ+e3NBUIuq8QroL1V5AhsNOqHNusaoE2LjqoUN4yLdRMeG95
 dN7lKpbYd4jlUfuBg2Q==
X-Proofpoint-GUID: UHBvJjdW929rmlMwgN2htHayVOEcwuVl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160057

On Wed, Dec 16, 2026 at 9:47=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> When no endpoint is found, e.g. when only the TPG is used,
> camss_detect_legacy_phy() selects the legacy CSIPHY mode whenever
> CSIPHY resources are provided. On platforms whose CSIPHY resources
> have no legacy hw_ops, msm_csiphy_subdev_init_legacy() then
> dereferences the NULL hw_ops.
>
> Only allow the legacy mode when the CSIPHY resources provide hw_ops.
>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada15a0c0ae49ce2b39b10268369e1c824..e767be52d5057dcb666845864=
39d6faddaa72fa0 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -5369,8 +5369,9 @@ static void camss_detect_legacy_phy(struct camss *c=
amss)
>         struct device_node *remote;
>         struct device_node *ep;
>
> -       /* Legacy CSIPHY description implies the provided CSIPHY resource=
s */
> -       camss->legacy_phy =3D !!camss->res->csiphy_res;
> +       /* Legacy CSIPHY mode needs CSIPHY resources with hw_ops */
> +       camss->legacy_phy =3D camss->res->csiphy_res &&
> +                           camss->res->csiphy_res[0].csiphy.hw_ops;
>         if (!camss->legacy_phy)
>                 goto done;
>
>
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-tpg-fix-b1869aaafb25
>
> Best regards,
> --
> Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>
