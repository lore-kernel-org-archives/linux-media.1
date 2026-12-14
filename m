Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240911;
	b=edQgpdYhwL1lyPP+Re4ngx7HGBRmmwtIuIF1YwoiicbbF7ZtqohhN9ijxMW+5kxxjzPa
	 0mZZsPGH9epSd5XQgZE1GXFIctcMn1qI3hbbQ3tFZJnZyMB4duGVRAxvYy+b/eNroUJi4
	 RrVPcAwhAuXIxNDRIoRg76bsptQZLddin0D6ZV7DliR4SXs3cUQpsJszui3fxZlfLIRzV
	 C82lErLOWbeZYkh8pdr7kEMLUMjaHEd/zvX9Q0x/YqHp8ICluY8t4gK8VekR5gto5S3A5
	 /2uwq4Hbj1wcqJ2hdZkLAEqYF5lNSzq59DeZ8kmSCieCjSgUpdT2ziwnBQhYBnAR2yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
	b=tJSV0c7SQT5JBQqwoaDCBSKSsOyObHBTijuQ9vWKjKuznNmi+6Vg7yACWCVEi5XngLRk
	 MG9KEZYDy1V9AXBd3OQJrv0QvZb0Yr3qv12vhjdBS81Ld9Z6Ksy4C2D3/A4Fm7VFjrnyb
	 YItAdOX3j4VIVj9HXlwyvIEni903Vmv7O7Mu6TuAxi50/eLLSMjdSbG1ZWtx9bHjT3lYf
	 PiKrTTwDeVttYMimBNs91m+zOuHp1lMumaDcMKZRF3DiJm0f2Uc4ents3KhgwSmdQahif
	 gSKlsr5FoVQJXyWoItBRfmNWET1DiAKNCTQbRDNefYePOzTGYXxV2IDqwLwrX7QOObw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/bfHGnf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGZedNKw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3397606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3397606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/bfHGnf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGZedNKw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VAmi115328
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=; b=T/bfHGnfaAua8WY3
	wsVRdNXqWCclegnsKlwFRZbSQ6pfWPcWbvgLYAVJSwRolDn5tTWKdJqYWvztGYz2
	RNdConY+C+XN2kT8pv9yCe9h0XpCQKOxPreHw5aSTJTfWFGLAVQtJ/n/k05UkhfQ
	18yHeQCcywk+Yg1ya9bPqhdfi8l01yPgLi1sXagBP+yukyYxU1NRAX8Y5wrbEVAO
	v1zzaWOfyn62kPBlsyrP1mTYyq746RjwKP4prCHb/uoUaetPpikLH5Kye/6GmfbZ
	Z8XxO5O6IN+Mw97/OCu/d3+UgU23VdLlvDtVwVFey+pe2dEwrzkbkARXlf5I39rc
	ZdZA0g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshhnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:35:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639f5so557107285a.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 01:35:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797240909; cv=none;
        d=google.com; s=arc-20260327;
        b=CBa8s/aq2Nxac5JnmBobZMPWdITIK9OFHPtHAqnheTmzx1D6L0Z7a/5xdgx8F3rPtR
         5TRY+l9GFCVrsWA3DAHr1zewv0eIw4Wk3L88oNQIlF1D5EjLCdJJn3Wl6Q389AarwfMb
         +Y4tqJHGqHcl1ErUVIAwIvJBBafwZYFWNn4hqQK4aQoxktCejmX3VPyfFuxg7VoU3F65
         X0xE4k1hFtjXahvjcPT4PWmZ9uykqnzyE0pfnH3oS5yCavXabT9nu0JXC/2iW0PbQbOc
         Tz3yf7FkzGjKkI9ejiCsGf1hBzOUj/BX7lO9ftQ+JN3n4uGiPtYzo0DhZA3RGzc7xu/H
         LM+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        fh=blSDJY9WE/KgBnPWpwHl/OY1737j8eG6/3PFi3/0wkU=;
        b=Tow4EyRpHBfqUVHaWzga+HzW7vOM80gqJ2wb37V8Q0NuuMaZiQjWIXOvgrZe/Y0cDJ
         7ka1PnuegVYTjw+yxCFJqvWmRe4LN/cfx4irgCEIu9Wtrrno60TYEXd313FWKVH8eKkt
         JwbLme/TLQHVuWjAxxmo8lon+sQgFnLcnyK6S/wX1JPUF/5quN1xho9zZLHIcUrep8FC
         NWhx9ixIijxKCXqCex3tolKnGrqWRp+mgeDdhPje5ib4LXGQOt8Dx0fYXCF3gs1RfNy7
         vbys4AfIU8dqByw7hSzmtJYiyr5M1k1HIoE5Z9UFuJJuBv4de0abZkSKvu1xxM5RXC7Q
         RoLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797240909; x=1797845709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        b=KGZedNKwuhYgxx6YMt7HEKec38QRlopZwBdErADdBL5fXKVqnGZJFSkbfql8VZWdFp
         dhsxAPS79kzWT9sbYYbNTz/ssLu9GAyU2mg4C4c9IxTVYfnnlOvOSbK3VSUIfQuDzQnl
         pL3feY0p7Eni+IBKzkRLnehTqpZtU8q+RUIvI3rFEhCvYmW1RnnhgrHFnUdFjyTJI2J2
         1FgspKsW3zRdm9HhtdwR+j37Zx9y5B84OAKVrBgVZogcEGg6CyS3CjPRc9lHUuZ02y9/
         DMjkjUdyDHPGWkfWZLXsIMHx6dD3QanShPCDa68V+heFGhGUgwTXT2UtTWGwntCSbbbH
         Fe6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240909; x=1797845709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        b=PnHCh24XbbxBmLUNxrJ9Oase9uRcjwajkHjkHb7gKnvwRmysqt/E1q8Ydd8FZMFiL1
         WOYP3PI5H9T2Ck0m2kbLKGsH/pELl8L+HZOJa+9QliMWbs1JevdQ6f8LAl1xy2zHlcA5
         Zc0ecAJK/uKary7Qw+3Cf64Xw8hz39kf6Zk+T1aBJQEhgRQBslqE4hjypUy6Iy7mdzRQ
         /m1f8Snptv+tLcGMRjrx+s3SLsv1+BnsQeFk0p8Md6jxUimUHShpo/U3wTt2d8sxuYdS
         tDMZbl5Y1ul0xHcssgMqEYWYC7z1rdURH8OxO+b+4vNOY6IptBzaUNYsxmcNsVTLDy4g
         0K5A==
X-Forwarded-Encrypted: i=1; AL+hErEsHNiQvsssUXsFq9CsM4F2L5qnGcPKvCM4ZvQ2TQyZCWDkvfgrNOKRIwkiIsNkmw/1jgSG1/XhFykh8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/ISX3+nlaNcQ0NW33II4JBRKdWvs2qiGbqoWPPHg7u26zGa40
	YBqLjfSci2ohKqQHOb7jfbSkQBjj3ZWOFCM5FALmL6TEpoGd0Og4JUGWPlZ77muFBZihy6RJEcY
	0mc2ATIapm7F11akny30CsyqfJE9OdlBBLMWc2B3w30uGw8eUbIXjYhZYplSwDUecB80BA9OFhM
	A9+VlIqvurQpATgnhaDPZu7MfySiDOcoeWYfpqsjBa
X-Gm-Gg: AZFdTZfQtg+gzyD+pCo82mU62jYvR9ACTeR/JLPgsXi9YN6FckyMMKK9XS+3QiYd7Wr
	6hg9oX6ItqBIGzlES+544hmc/9LBHcvWIkA1V5tJ3IiIvFCYhTxDx9nrnJj2nLOyXifuAYBwPfS
	XVWdG32CFWxlkg+a/M7UR/3WLX0AqPgkLjXA76+S6IG9BatCbsUZD0Qq64P9BRGY1XXSvHAboUO
	HlI3TYLV9tOigFvfQUv+E8kxY5/j3sb7sjaNiJNhaiqTwnzDdi8Ng1KpHXYk6ncud+X90jsakh/
	tfWmR8W/N7ayJEYfrgXYMLX8PZDSQWRqwsMV5C0=
X-Received: by 2002:a05:620a:370c:b0:949:78c0:e186 with SMTP id af79cd13be357-94b0030b03emr1212731985a.25.1797240908934;
        Mon, 14 Dec 2026 01:35:08 -0800 (PST)
X-Received: by 2002:a05:620a:370c:b0:949:78c0:e186 with SMTP id
 af79cd13be357-94b0030b03emr1212729185a.25.1797240908437; Mon, 14 Dec 2026
 01:35:08 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
In-Reply-To: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:34:57 +0100
X-Gm-Features: Aa3M54qpYDGP-ts71KH7m9Bxa4CDy-28HQrO-uCM3lCYBANbfQXdwusRFYUYYH0
Message-ID: <CAFEp6-3-Ldb6RGSDhYCNCZNVhZBaj5ze+Zu1Opz93PxpKawVNg@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX8hUmzc/ZlBps
 mBBIMXVG3IfgQDMS1XHS+w9kM3cTv87gJNwwXzcDFIDR7Bvv1a+7/Ths9WmdXAxSMxovu2EWp8B
 oOKekYlz8h5K1UypCHPdsAoXLVhwJR8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX3oPq986mmG/u
 Gs0MCdRqwIDUzl80bSp9EnFKR0x4794g4fENtVm+/V5UgjMtay/BdpNQETDCIb4GC72ZdS4Gjzu
 Zwu3yO1xL6pQgQ1XDHHMEz38oc0WGgvW26Uu/0z9JwXZAV/AdOuEhq6nEBoOFk6D3o5ZQ1HA9Nk
 BqzJgadlLuW+XPqD1rNFjc/Fc6llqAr7CNTOPklAdB76Ags/l2HX+6x6PLUr5JkOm2LceGy6dgu
 z8bWWJg+LuAs+hDogMbnvVrr0JwHuPVP9TOKK1LD5cYlCI4G82dGUHHrhqJkt0cl+/Bnw85qODr
 rUpTzNlUOUH6B8abBzIJVkC2x0qjlVNsrUadLx9Rqtkz7+TpTTJB5SsXxYgfJqQLlymWzKbrcSG
 Z8HJBWKc1FOK0IFpuguQr7sZaXNufq5H5NWtssqLssFaFZbRWWy1Id+lWWmSkiVO26HCHqPmz0u
 uuHZWKcrD0clhJ1TrFw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fb84d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=fqbsm8DkluLp54hRO2IA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: NjtmQiLGbWrEwi6jHgpvvZboaM311-85
X-Proofpoint-GUID: NjtmQiLGbWrEwi6jHgpvvZboaM311-85
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140037

Hi Lorenzo,

On Sun, Dec 13, 2026 at 11:59=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> Commit e4a73365ec8c ("media: qcom: camss: Add PM clock support and
> integrate with runtime PM") registered shared CAMSS clocks via pm_clk.
> Because pm_clk_add() prepares branch clocks at probe time and
> pm_clk_suspend() only calls clk_disable(), the shared camera AHB clocks
> stay prepared while CAMSS is idle or suspended.
>
> On Qualcomm RPMh platforms (such as Kaanapali and SM8750), keeping these
> clocks prepared pins parent RPMh oscillator clocks (bi_tcxo) requested
> across s2idle and blocks XO shutdown and deep sleep states.
>
> Replace pm_clk with clk_bulk_prepare_enable() and
> clk_bulk_disable_unprepare() in camss_runtime_resume() and
> camss_runtime_suspend(), with a devm cleanup action and a
> devm_clk_bulk_get_enable() fallback when CONFIG_PM is disabled. Also roll
> back previously configured interconnect paths and disable the shared
> clocks if icc_set_bw() fails in camss_runtime_resume().

This means pm_clk is useless on qualcomm platform, instead I would
prefer to help me on the following:
https://lore.kernel.org/all/20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcom=
m.com/

Can you test and review the change?

Regards,
Loic

>
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integr=
ate with runtime PM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
> Tooling note: AI assistance was used during audit and patch drafting; all
> changes, build checks, and runtime s2idle verification on OnePlus Pad 3
> (SM8750) were reviewed and verified by me.
> ---
>  drivers/media/platform/qcom/camss/camss.c | 69 ++++++++++++++++++-------=
------
>  drivers/media/platform/qcom/camss/camss.h |  5 +++
>  2 files changed, 45 insertions(+), 29 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada..18c8fa66d 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -18,7 +18,6 @@
>  #include <linux/of_graph.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/pm_domain.h>
> -#include <linux/pm_clock.h>
>  #include <linux/slab.h>
>  #include <linux/videodev2.h>
>
> @@ -5970,38 +5969,51 @@ static void camss_genpd_cleanup(struct camss *cam=
ss)
>         dev_pm_domain_detach(camss->genpd, true);
>  }
>
> +static void camss_disable_pm_clks(void *data)
> +{
> +       struct camss *camss =3D data;
> +
> +       if (!camss->pm_clks_on)
> +               return;
> +
> +       clk_bulk_disable_unprepare(camss->num_pm_clks, camss->pm_clks);
> +       camss->pm_clks_on =3D false;
> +}
> +
>  /*
> - * camss_init_pm_clks - set up shared CAMSS clocks
> - *
> - * Clocks listed in res->pm_clks are shared across all CAMSS sub-devices
> - * (e.g. top_ahb, axi).
> + * pm_clk_add() prepares branch clocks at probe time, which keeps parent=
 RPMh
> + * oscillator clocks (such as bi_tcxo) requested even while CAMSS is idl=
e.
> + * Manage the shared clocks with clk_bulk so prepare/unprepare tracks ru=
ntime PM.
>   */
>  static int camss_init_pm_clks(struct camss *camss)
>  {
>         struct device *dev =3D camss->dev;
> -       unsigned int i;
> +       const char * const *names =3D camss->res->pm_clks;
> +       unsigned int i, count =3D 0;
>         int ret;
>
> -       if (!camss->res->pm_clks[0])
> +       while (count < CAMSS_RES_MAX && names[count])
> +               count++;
> +       if (!count)
>                 return 0;
>
> -       if (IS_ENABLED(CONFIG_PM_CLK)) {
> -               ret =3D devm_pm_clk_create(dev);
> -               if (ret)
> -                       return ret;
> -       }
> +       camss->pm_clks =3D devm_kzalloc_objs(dev, *camss->pm_clks, count)=
;
> +       if (!camss->pm_clks)
> +               return -ENOMEM;
>
> -       for (i =3D 0; i < CAMSS_RES_MAX && camss->res->pm_clks[i]; i++) {
> -               if (IS_ENABLED(CONFIG_PM_CLK))
> -                       ret =3D pm_clk_add(dev, camss->res->pm_clks[i]);
> -               else
> -                       ret =3D PTR_ERR_OR_ZERO(devm_clk_get_enabled(dev,=
 camss->res->pm_clks[i]));
> -               if (ret)
> -                       return dev_err_probe(dev, ret, "failed to set up =
pm clock %s\n",
> -                                            camss->res->pm_clks[i]);
> -       }
> +       for (i =3D 0; i < count; i++)
> +               camss->pm_clks[i].id =3D names[i];
>
> -       return 0;
> +       if (!IS_ENABLED(CONFIG_PM))
> +               return devm_clk_bulk_get_enable(dev, count, camss->pm_clk=
s);
> +
> +       ret =3D devm_clk_bulk_get(dev, count, camss->pm_clks);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to get shared cloc=
ks\n");
> +
> +       camss->num_pm_clks =3D count;
> +
> +       return devm_add_action_or_reset(dev, camss_disable_pm_clks, camss=
);
>  }
>
>  /*
> @@ -6500,12 +6512,9 @@ static int __maybe_unused camss_runtime_suspend(st=
ruct device *dev)
>         }
>
>         cpu_latency_qos_remove_request(&camss->cpu_latency);
> +       camss_disable_pm_clks(camss);
>
> -#if IS_ENABLED(CONFIG_PM_CLK)
> -       return pm_clk_suspend(dev);
> -#else
>         return 0;
> -#endif
>  }
>
>  static int __maybe_unused camss_runtime_resume(struct device *dev)
> @@ -6515,11 +6524,10 @@ static int __maybe_unused camss_runtime_resume(st=
ruct device *dev)
>         int i;
>         int ret;
>
> -#if IS_ENABLED(CONFIG_PM_CLK)
> -       ret =3D pm_clk_resume(dev);
> +       ret =3D clk_bulk_prepare_enable(camss->num_pm_clks, camss->pm_clk=
s);
>         if (ret)
>                 return ret;
> -#endif
> +       camss->pm_clks_on =3D camss->num_pm_clks !=3D 0;
>
>         cpu_latency_qos_add_request(&camss->cpu_latency,
>                                     CAMSS_CPU_LATENCY_US);
> @@ -6529,7 +6537,10 @@ static int __maybe_unused camss_runtime_resume(str=
uct device *dev)
>                                  icc_res[i].icc_bw_tbl.avg,
>                                  icc_res[i].icc_bw_tbl.peak);
>                 if (ret) {
> +                       while (i > 0)
> +                               icc_set_bw(camss->icc_path[--i], 0, 0);
>                         cpu_latency_qos_remove_request(&camss->cpu_latenc=
y);
> +                       camss_disable_pm_clks(camss);
>                         return ret;
>                 }
>         }
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839..a3a4ccff2 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -26,6 +26,8 @@
>  #include "camss-vfe.h"
>  #include "camss-format.h"
>
> +struct clk_bulk_data;
> +
>  #define to_camss(ptr_module)   \
>         container_of(ptr_module, struct camss, ptr_module)
>
> @@ -126,6 +128,9 @@ struct camss_resources {
>  };
>
>  struct camss {
> +       struct clk_bulk_data *pm_clks;
> +       unsigned int num_pm_clks;
> +       bool pm_clks_on;
>         struct v4l2_device v4l2_dev;
>         struct v4l2_async_notifier notifier;
>         struct media_device media_dev;
>
> ---
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> change-id: 20261213-camss-clk-bulk-pm-0561d2efdf9e
>
> Best regards,
> --
> Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
>
