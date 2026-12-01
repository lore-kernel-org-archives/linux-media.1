Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134843;
	b=4a1u8cPRJqinU+GVH5zMm4gkQIE2i3TPDv9Qi8/njwAa0Fg53pDQSQ8jZf1KyPBo1qpd
	 KIX/sIvf49bMbmQohRX4Nkf/6pfpdsIgEBuPrjLuwoLLupu/D7tjlzXhlhhA1/KKEWGQ3
	 cMBpOPRnS/vATdSQy36yyPdCC92o12uFwozYyCcr01d9BLO7alS0SSSGQTvD1Ct+cnw/V
	 xAuwSHdQkVEq9xxD+wzkCE7bwtTJKZyR9JqaLwmev1vU3k9yQcwGEXpNpo8IymSaUxq0Z
	 buMMF5RYe6YkPjwvUEVaCQcDGqyV8Z039Xq2PzKkdjV4vJpKuAfHmI58Nndjm+cR5Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
	b=g6aVzoxYmTWHZslEqZn9Wqp1T5myYql/WjStpwk1RIwPNa5PLYgWPHMZskHcgDKdiAP4
	 E99RgU+Pijfv9+N9i2KCVcEt9rTBZl6eeemEqUauXjzhZqG6lQudyTl698aa+PSaxYqTk
	 2afKisPIRNqWhzB9ace67s+f9KzLK1ox06DU8I5clcd3ZqWO0kb5EbQ4GG0BfUYFiXflh
	 WnMVejOZ5o74Ve/kpLrP87/4KLAx4IrRhw/41t+aKTLHWWlYRJwcH7wUMfZF/hWMeTX/J
	 B1+MXiL9WRovPU3LqOugnXsgZiaohlcfXzIO43ORNHDuvYYxNZZpADI+zM2xP1f63Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASbKrcu0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbPrQXf8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14779606A322
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 14:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14779606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASbKrcu0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbPrQXf8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D3cdq3377632
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 14:20:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=; b=ASbKrcu0UyvDYpWG
	O5z2rdEyoLz8CW9JyWCjHt3ZbRxqqutrBl23DFTdIEsMhBe58ZQM9pcuAog9VF7E
	71j0GZQIc1bBfb8KTibWs7tTLfQrk0nDAsJeMIApNgqYG6KqtM3foEkYwha8BLMV
	DV19ko4cJ9CHCM2YlzWwQ00We+sn/WwXYA+5197GLicRnVKElWxv30mfIg8eNAdO
	vmjtSZ0hsFa9pMCvD9xX9lTeHszRex80zi+E9vKgbO5GYuf2+VqWIq7Ll0JLrAZy
	FxEGyaPaPyOmqGD/6OfnJj331DLqMB3wdodXQgqKvfpFFumyrWyDeEMfqf/39qkP
	sMnPWw==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hhdd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 14:20:41 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4ab90cdf747so14606451fac.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 06:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134841; cv=none;
        d=google.com; s=arc-20260327;
        b=CSgeT4d2yyaXRlewh5xpkwIMCbeTT3xaOu2GYmo5nUDfDEnCnZtOAtIPf0Bv6U5fGa
         VKrA4mVQF9ZC+Lmel/ll3eVNtXPDfZSDK4Zy8z3heNsFrycLYaiW6GiDS0id2JqM8C4b
         8ovOII4nbWfjLKZolPWwtJv7F6xLQfFCinzeYWZF8th5RCVjS0N6kJadjhSZBamXZXXM
         NLadNT1FzRmQs63F371l/R4fn2snaIB7Sf5eHBM8TimW8LpXNwpAfsG8TBqpjrvgGV7A
         OfuhlSsdUHroeTET4gX6XiVN6Xio4iWPw9r3xj17zWBrErVgEcbQsiKY4jgwBmLWD3tH
         Ebqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        fh=z9U+cwUcDzqFu6r1xR2mzO8EgsDhBAI0cnGV/tog2xk=;
        b=eojV94+ZKv8EGG3LTk9cb8FXe8OXK0CaytynIjanHnIijWSRR2KXpsVHLcAg67Xusc
         KGT3mu7WQFMyyWV6jYbzyH156jZ5uOcWqXHtBbeYp/N84Dqi/Q+1b65trWukPkfhrh5T
         YrqBQ7mJgmWZ/gUazaABf7Dindv8XGnD/OWuX0sBTWzvpEIfKohNk9gw7IEsNHbi0ljd
         2nXd3QlRVdP6RWtpbQHPsnodgJU7LXC9QqP2XE8f4dGVjittDig+QunNSHXYKlrkNxVc
         uK/10hkaxoQr7hNHU/FAbrFuVRucYb01sPiAO9ha02dRiCo4SjfJre/ewMn9LBWMdex6
         pTQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796134841; x=1796739641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        b=gbPrQXf8oXULIfZ9Oy7Gm0GF4vyH166ap5M/8X+mbZV4yaof5tKONfRUNjNiE/31gL
         +sjLmau+hD8ugstA5idz0X5zsNC+hgLqv4a6zMwyhSq0cR2n/KoqweQG/ctprKDlexKv
         JSbsp1h5b6flLgPLjU8BeabBzdDPb2hLgaCxjzVEYeKrrRblFYXSllyRTJyv3x04a0e+
         hu52PtvF1nvD+DX5zBIt/dHg3WolJFf3nfEtxwOtwUYSbnmU97fQEpN6qy1Wx/zFVDjF
         /Cll7NTfxsV+avBolXTtcDQ6pqnVYXeDqCueFPUFtuEhMA8R6R5oLjN1INpSAOOHtwG8
         Draw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134841; x=1796739641;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        b=BrYtq9tFkvl+eDiIq2a92xO2fhnkssP5AljP1+IL/nbfU9pkAn9VAcYezmabkETT3e
         nCy7MjbmNhWKpaYyg5+jy7V0VFNir8SHOdDXBx9PcBJBMCkxzP1hWaRSBNc4Kn4wSCPt
         wIsSiSMyJJMglhlF/T3xovFdtYLU5psZJufWbosuVKjviUsuDAuhhlTGWRplABs0uOWN
         5ZHK4n4/a3CsQsrkiOiwi/zk+YCPWUVIwwsdoe0gVfye06SbVZ3lS2Ix0MkxxV251rzz
         qc4zuJn+8X/Rlxdq0B2ioerndpUwz6HIWXD7SiI6LQcVq9a41YVoWCJiOjEM24RYNpVy
         31ug==
X-Forwarded-Encrypted: i=1; AL+hErHJrKqwoLadrjwaFgwnbHEM8sWhxiqHUvW956yE2Ub4i7oR0/tjpS202Ua2iwodnBHreSjZ2S5mtd3CWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0BoeJq93lYg2y5zTLd/dE03iiUNwdqnnfVeCq+draoyXVoEzs
	zBDGtv1H11btK2HXSB/fFlJI5vA9VeKVlQGJFQV3kEogYnW1OrtD0czzmLgiJUQZojn9zl0Qd/R
	gZxlhw0/F4WIOB7HlbNmpBJlmnl7QaymBbAoqIwupGs2HfFvQFxw19JT5T/iP3Mf2PyatBqYrGz
	yZ/9cJcKtnSz2Qdlfm7AKPNmKxVlYuy1Bkpr2Wcw9T
X-Gm-Gg: AZFdTZf2SMKIfQv3W53Lky1bTuIhvo4ftWZxRkWU5hIjZSSY0H6kkLiWNKkPEQ1noMg
	AtSd7ZBT/jP/+DWDF6ImIW+FW8OCyq4wA7xx3yGqHBWmIY0qm+po/bqHwDNa0Z8aR9JQCzdFXJI
	YXhb09D4XRx/gS2poKiGFHclfj6KzWGTHYKWpcfsYGzzKbIEMh5NxIMh5OpmXClcsOBfgnHZ8bB
	Qt7TD9kw4H58DBRfK48ogsh1ok7o7Cr4wXFBhx2BEPzjuvjSSmagrqdANsiadK1c8Xwi0nlPTM=
X-Received: by 2002:a05:6808:3026:b0:571:d883:d551 with SMTP id 5614622812f47-579789ceb9fmr27247506b6e.2.1796134840940;
        Tue, 01 Dec 2026 06:20:40 -0800 (PST)
X-Received: by 2002:a05:6808:3026:b0:571:d883:d551 with SMTP id
 5614622812f47-579789ceb9fmr27247475b6e.2.1796134840253; Tue, 01 Dec 2026
 06:20:40 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-1-e4b6ad98ce9c@oss.qualcomm.com> <db12d1dd-d4dc-4272-858e-4a338410e352@oss.qualcomm.com>
In-Reply-To: <db12d1dd-d4dc-4272-858e-4a338410e352@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:20:25 +0100
X-Gm-Features: Aa3M54pFzHBA0OmLCCSuBhvFqnH76zp-LeSEb10fXzUELk1P6sf7bAPyQH2TMMI
Message-ID: <CAFEp6-1J5_MqRR2_dsTYPfuUK67xBKDE0vku+QPrsw8p7373Xg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] media: qcom: camss: csid: Add an operation to read
 the SOF timestamp
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: -WPqrZ9HTui9Rp1mIN-PdWdj7Z2p3XZ_
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ed7b9 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=n8IlR8rfZ27013JM:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=i4Wmwefv-WSC_MBCiJoA:9 a=QEXdDO2ut3YA:10
 a=1zu1i0D7hVQfj8NKfPKu:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX3uYVRY6veuRM
 FyaEt3a1VyUCSUxk3mZSD7c97OrlbWg8t0XYE2uQn5Ul/uzLfx/D5WOGWmSNUbLAqk6Fq1R+l/K
 OF7tQukY50PoWXaH/8cdaSdtPxmyuqk=
X-Proofpoint-GUID: -WPqrZ9HTui9Rp1mIN-PdWdj7Z2p3XZ_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX8GIkLLuaTDgP
 /MiLRP2VfLAk1HOPArrI/TA5qe19RrAYEARiQxQbzgy7K0LkQlKPMUU/Zq04FDdl9TkY2Z087vo
 IK+eTauMaOPzlF4xbOq1d8PpavtVpUAtcBTmAV5UhWgY5Mqyke/crqIs0Q4BBkTIbed7//EJTth
 tCMtQomHWRq79p5jQ2h/SIknw9W0FOcddJnNGXI8eI6bWnR2D9lRY2uHLM/mwMUWuW3zdrZFj57
 KEgAU0Lh1Eol85Oma2L3EmIzp97jeupyDtjfjRXG3DbORI3IJnvS9qizm6f9WToamr+wNTN8Lnj
 EWk9x+bDxFjiqGrLbhDb8xg8NI8k6h2QVQ5q7OqhdSdMgexzmIlWvu67OAg5cpy598XPOntSSmF
 UNm2mWMkajXiXDe2nyBgwPlPS2ULEMHQDGmLoAoqlHgb4gAUFj/zZUhuuLYe5A4gLhNhEOJUyEs
 oMjg0Wx2okfYkxf9zjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010056

On Tue, Dec 1, 2026 at 12:19=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 11/27/2026 6:11 PM, Loic Poulain wrote:
> > Modern CSID revisions latch the global timestamp counter at SOF. That
> > counter is the ARM architected counter, so correlating it with
> > CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
> > into the time the frame actually started, rather than the time the
> > interrupt handler ran.
> >
> > Add a hardware operation returning that counter value and do the
> > correlation in one place, leaving a CSID revision with nothing to do bu=
t
> > read its own registers. Keep the result for the frame being captured so
> > a consumer can pick it up the same way it already picks up the SOF
> > sequence number. Revisions not implementing the operation keep reportin=
g
> > the time the SOF interrupt was handled.
> >
> > Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/camss/camss-csid.c | 112 +++++++++++++++++=
+++++++-
> >  drivers/media/platform/qcom/camss/camss-csid.h |  19 +++++
> >  2 files changed, 129 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/m=
edia/platform/qcom/camss/camss-csid.c
> > index 588122beec854ae5b78de9997b68c7a81d4207e1..436478fe1f65642ff11ae37=
07df726d619801a8d 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.c
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> > @@ -8,14 +8,17 @@
> >   * Copyright (C) 2015-2018 Linaro Ltd.
> >   */
> >  #include <linux/clk.h>
> > +#include <linux/clocksource_ids.h>
> >  #include <linux/completion.h>
> >  #include <linux/interrupt.h>
> >  #include <linux/io.h>
> >  #include <linux/kernel.h>
> > +#include <linux/math64.h>
> >  #include <linux/of.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/regulator/consumer.h>
> > +#include <linux/timekeeping.h>
> >  #include <media/media-entity.h>
> >  #include <media/mipi-csi2.h>
> >  #include <media/v4l2-device.h>
> > @@ -37,6 +40,16 @@
> >
> >  #define LANE_CFG_BITWIDTH 4
> >
> > +/*
> > + * The CSID latches the global timestamp counter on SOF. That counter =
is
> > + * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
> > + */
> > +#define CSID_TIMESTAMP_WIDTH 56
> > +#define CSID_TIMESTAMP_MASK  GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
> > +#define CSID_TIMESTAMP_NS_MUL        10000   /* NSEC_PER_SEC / 19.2 MH=
z, reduced */
> > +#define CSID_TIMESTAMP_NS_DIV        192
> > +#define CSID_TIMESTAMP_MAX_AGE_NS    (2 * NSEC_PER_MSEC)
>
> I am not sure if we need to move this in to per csid hw implementation. B=
ut as of today
> all of the hw use the same timer/precission i think i am ok with this as =
well. Just do
> add note.
>
> > +
> >  #define MSM_CSID_NAME "msm_csid"
> >
> >  const char * const csid_testgen_modes[] =3D {
> > @@ -779,9 +792,11 @@ static int csid_set_stream(struct v4l2_subdev *sd,=
 int enable)
> >       }
> >
> >       if (csid->phy.need_vc_update) {
> > -             /* Set to -1 as we want to do atomic_inc_return to read *=
/
> > -             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
> > +             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
> > +                     /* Set to -1 as we want to do atomic_inc_return t=
o read */
> >                       atomic_set(&csid->sof_seq[i], -1);
> > +                     atomic64_set(&csid->sof_ts[i], 0);
> > +             }
> >
> >               csid->res->hw_ops->configure_stream(csid, enable);
> >               csid->phy.need_vc_update =3D false;
> > @@ -1370,14 +1385,107 @@ atomic_t *csid_get_sof_seq(struct media_pad *p=
ad)
> >       return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
> >  }
> >
> > +atomic64_t *csid_get_sof_ts(struct media_pad *pad)
> > +{
> > +     struct csid_device *csid;
> > +
> > +     if (!pad || pad->index < MSM_CSID_PAD_FIRST_SRC)
> > +             return NULL;
> > +
> > +     csid =3D v4l2_get_subdevdata(media_entity_to_v4l2_subdev(pad->ent=
ity));
> > +     if (!csid->res->frame_sync_en)
> > +             return NULL;
> > +
> > +     return &csid->sof_ts[pad->index - MSM_CSID_PAD_FIRST_SRC];
>
> In the multistream patches i have added helper pad to port which does thi=
s
> conversino maybe can be taken as part of this series since i belive
> will be taken before multistream implementation.

Ok I will look at this.

>
> > +}
> > +
> > +static u64 csid_timestamp_to_ns(u64 ticks)
> > +{
> > +     return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTA=
MP_NS_DIV);
> > +}
> > +
> > +static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 t=
icks)
>
> Some comment of the function will be good to mention that if arch counter=
 is not
> available it will return just the monotonic timestamp.

Ack.

>
> > +{
> > +     struct system_time_snapshot snap;
> > +     u64 delta, delta_ns, now;
> > +
> > +     ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
> > +
> > +     if (!snap.valid) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: Can't use hardware timestamp, no c=
lock snapshot\n",
> > +                           csid->id);
> > +             return ktime_get_ns();
> > +     }
> > +
> > +     now =3D ktime_to_ns(snap.systime);
> > +
> > +     /*
> > +      * Translating requires reading the counter the CSID latched from=
.
> > +      * If timekeeping is driven by something else there is nothing to
> > +      * correlate against, so report the time this event was handled.
> > +      * Below CSID means clock-source ID.
> > +      */
> > +     if (snap.cs_id !=3D CSID_ARM_ARCH_COUNTER) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: Can't use hardware timestamp, inva=
lid clock source (%d)\n",
> > +                           csid->id, snap.cs_id);
> > +             return now;
> > +     }
> > +
> > +     /* How long ago, in counter ticks, the timestamp was latched */
> > +     delta =3D (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
> > +     delta_ns =3D csid_timestamp_to_ns(delta);
> > +
> > +     /* Fall back rather than reporting a nonsensical timestamp */
> > +     if (delta_ns > now) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: SOF timestamp predates CLOCK_MONOT=
ONIC, ignoring\n",
> > +                           csid->id);
> > +             return now;
> > +     }
> > +
> > +     if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
> > +             dev_warn_ratelimited(csid->camss->dev,
> > +                                  "CSID%u: Too slow! SOF timestamp is =
%llu us old\n",
> > +                                  csid->id, delta_ns / NSEC_PER_USEC);
> > +
> > +     return now - delta_ns;
> > +}
> > +
> > +static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
> > +{
> > +     const struct csid_hw_ops *hw_ops =3D csid->res->hw_ops;
> > +     u64 ticks;
> > +
> > +     if (!hw_ops->sof_ts)
> > +             return ktime_get_ns();
> > +
> > +     ticks =3D hw_ops->sof_ts(csid, id);
> > +
> > +     /*
> > +      * For double-buffered CSID registers, the CSID configuration is
> > +      * only latched on the first SOF, so no timestamp is captured for
> > +      * that first SOF.
> > +      */
> > +     if (!ticks && atomic_read(&csid->sof_seq[id]) =3D=3D -1)
> > +             return ktime_get_ns();
> > +
> > +     return csid_timestamp_to_monotonic(csid, ticks);
> > +}
> > +
> >  void csid_sof_event(struct csid_device *csid, unsigned int id)
> >  {
> > +     /* Read before the sequence number below, which arms the first SO=
F */
> > +     u64 ts =3D csid_hw_sof_ts(csid, id);
> >       struct v4l2_event event =3D {
> >               .type =3D V4L2_EVENT_FRAME_SYNC,
> >               .u.frame_sync.frame_sequence =3D
> >                       atomic_inc_return(&csid->sof_seq[id]),
> >       };
> >
> > +     atomic64_set(&csid->sof_ts[id], ts);
> > +
> >       if (atomic_read(&csid->frame_sync_users))
> >               v4l2_event_queue(csid->subdev.devnode, &event);
> >  }
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/m=
edia/platform/qcom/camss/camss-csid.h
> > index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..f7c0935ea25cee5ac87cca4=
70803a7391c12f9f0 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.h
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> > @@ -111,6 +111,15 @@ struct csid_hw_ops {
> >        */
> >       int (*reset)(struct csid_device *csid);
> >
> > +     /*
> > +      * sof_ts - Read the counter value the hardware latched at SOF
> > +      * @csid: CSID device
> > +      * @id: CSID src-stream ID
> > +      *
> > +      * Return the raw counter value of the most recent SOF
> > +      */
> > +     u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
> > +
> >       /*
> >        * src_pad_code - Pick an output/src format based on the input/si=
nk format
> >        * @csid: CSID device
> > @@ -179,6 +188,7 @@ struct csid_device {
> >       const struct csid_subdev_resources *res;
> >       atomic_t frame_sync_users;
> >       atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
> > +     atomic64_t sof_ts[MSM_CSID_MAX_SRC_STREAMS];
>
> I think we should group those two in structure
>
> struct {
>         atomic_t seq;
>         atomic64_t ts;
> } sof_info[MSM_CSID_MAX_SRC_STREAMS]
>
> I believe it may grow in the future. I am not sure if _info is needed it =
can be just sof.

Ok, looks like a good idea.

Thanks,
Loic

>
> ~Gjorgji
>
