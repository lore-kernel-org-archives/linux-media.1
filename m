Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126895;
	b=ttqKqlwJbQIV6siAK+ZxAFnS7iPp3psIv0lCMSVXruLHTPfEyiMySIVelPBcgHKdiBkV
	 4JgL/Ifj60Zqt3oC1+l1/E2sJQQ6rFdhwMFmtcKDlbrZSHReI4Lafwdl+lbzCUUnzEO+m
	 jDVJNfNfVoolUZFMOZMHjei/c/tozqRYpJpwAmIxxj/npTVkJDwvMFieEsHSM5rdKNf8H
	 OxxO4dNwCWyczfe8qGT/J5JebEu+uypL5Ivowl/2MvRzl+Gsd5alrOz/kVqt/jM0TB+JG
	 iQP2cKYCxdWsR4a+L1or2Mx1qmg0SbKXN/KeoedewQZjh+t+pZQvxsEzLrDGTNbgskw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UEtXkyvh3nvhaMAiC+n0tHF+xgV14/uFs+h5jeYWqfc=;
	b=Q3wZJjguvC/gluzxs59IGCVnUVcyi1OXt39RsMj5GvweP0fe/zH4+wAZ6/BaIALMiYOk
	 A7aAOiatkYfXoCwcYxlaVoi203Ra1HndD2N0kXbtxsn+VJFLJy5IuAijJQEnqH0OVwcdw
	 lRrEKJlH5YJ93WfHRCTXImnoLgVO1+X4xiRU5N5beybsvGuT4O5zN57iORT7pVZhnte8D
	 4Mo5t+MrKXjWNdx7rv9Fj43iJHrT16x1J1tJnUNzRxaK5/hRYeZDbRzIeVGcui0na0ItD
	 CWL9qWBd/koAsvGWoA+ETzLxNpLltR4zFWqH0L8x1Rijfn2bGhiKOCcrCvEt42j8uaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkBZCB6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b7ExKFIW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFC0606A31D
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkBZCB6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b7ExKFIW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaiP53861483
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UEtXkyvh3nvhaMAiC+n0tHF+xgV14/uFs+h5jeYWqfc=; b=fkBZCB6OJ+y7e1W0
	G1a4Ry0vec4so8cL8aqryqoUKKtlX2ZKKHXlMv8KV2YEbi6Tz9A08cp31N91Vqfl
	DoDpxalC0dFiFhRbRTHsAmj+eT4OzipyIyRYquXz5FA0aetLFwLL+iiiJIedcWKv
	uvM4uuJ5/XNruDXlGSX2JYBdL44Pnxi5T69O+VSMyQHl/cEqy6yO82rWPkYGIta1
	zzfmISaqv6ndRWIy85STeoHVhrYNTkQYqBPCulWnkc0kfoNw2GPgm2Tl01hA+5L4
	lgHXSo31nQib24A8XYtYe7qFD5XQ3/wyW1i3kHsSD9skaK1xeqJD2diwQI9abWhe
	9Y8V8w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9sxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:52 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923c1fae708so29228556d6.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126892; x=1797731692; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UEtXkyvh3nvhaMAiC+n0tHF+xgV14/uFs+h5jeYWqfc=;
        b=b7ExKFIW8LFNyRio7H+NCapcggu6xWg5tDR9ePsPhLBg13UzDGekJEs0gFtcT1kTuc
         PgPIXhMZlb2rOzssl6vP+EgQZt8B+D7lpPLvxDy1tyTYXGfzkaRz6vQSkK+aqx9hXDTl
         RueqDIXwXoKaafppuak/YxY1vrARO92HvgVHHKzgGpsVKEf1i2vPvD7FJBFW4WJMvaRQ
         HsBl2ILmfIyvEIRL7EFNqDv6pnJR+Fjgr25svKukQpqYmNQte3G9bkk7R+m1Dc8/iCIv
         Ef4y0uCX37FTYyCVi7bj+TB1qxw+jWG6tq59Kt6geummDo1O30x8W72TwO2TCEhRX6H3
         rXZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126892; x=1797731692;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UEtXkyvh3nvhaMAiC+n0tHF+xgV14/uFs+h5jeYWqfc=;
        b=fgbAt2yuRCCejN8UEOoZdkKLuo5TE+xTQNhk5qjKEyi4PMI0vCELzHcSSK4bzR+gna
         oO64KOa5udh66pAsL0qsoDO1HLAjI0hIh5TgNpQOOPZ1P3wHrFq0D4Ry7VUgvLMYhnqv
         tP5GvwxBY7So02UR3FE24+3fwhdxaPyusCnKiBsNVGTVRF+CI4dE3jM5fLDIgvy78pE+
         WPySkdGK2aDFqGmV5ZqZHOR3/YjieX9QJ5T+8CTbB6Z/rrYVBhHwwmwvsOqfe33ls+1J
         N0y1vpKL2IBdqMIejBFa/5XG/zFr21ULIhAhZGo515eSRcZxkDJ88tEmMCXfU3scIKX8
         pFkA==
X-Gm-Message-State: APuU4Z+1i2bM/dVtXTCI746ucFZnJUO0nwinBKPJPkI7kDIKz9v3J7HH
	56KMtNwKMHvGnLFc7IE3/teZkCTjRyTYw9o9ePiBMMO/J7Zk75DClYMDwh41FQKpHigE+mUen/u
	/zYQp8TxptKuTEJdJWneWDauWu/AseMmaY84j2lTQa+/YueP7fdilqygn1E/4+Ww0aQ==
X-Gm-Gg: AZFdTZccA37SCVPiuu6Otf+VvMvqUl0kYsrx4kD7A4AaFoHCUyfMf6tcE8QvjFwNyUZ
	YXRRhSorJVopC8+AmRgjAdJtkkGx1I+Sb779xop3qHUgbHKlA7GxJOLzyInRk9wha9tQK9UvPLr
	DdJM8Zpy6btcX98xY3Yb31Y/NWWzbiB3qEQ553wYmA605S/LarA0xgUhNHbYpJ369uOFWATre+L
	Q8nXKVK0nu6wnQ5LYawIYpV1Ly/3PORR+2K82RO/vHI4OdJtY6G/cH64ehtkJoliZhT7Zw6WSg3
	js55zPZDVwrUBlQK7RQgSBMmYuuE2fmZWM94WAc9OdWo588vP1uhMAGXCbAxidTWIf+Fp5n1xxV
	PgaxMRTJlqgisXFqFI7O8ZYhh9kf7WRO6zP0GLcFdS28qn9VNQw4y/vKExR2YuXvUWQVnClr13o
	j5xMo0ImTZm7xEnO3uSIDd4tRuPp8W55N8a5IdEFCzILYJTqXt93iVjsrGwpAtzg==
X-Received: by 2002:a05:622a:4c8:b0:536:723f:5de7 with SMTP id d75a77b69052e-55ea6a58d7fmr65396071cf.4.1797126892254;
        Sat, 12 Dec 2026 17:54:52 -0800 (PST)
X-Received: by 2002:a05:622a:4c8:b0:536:723f:5de7 with SMTP id d75a77b69052e-55ea6a58d7fmr65395771cf.4.1797126891755;
        Sat, 12 Dec 2026 17:54:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:04 +0200
Subject: [PATCH v3 11/15] media: iris: move the encode format list into the
 firmware data
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-iris-vp8-v3-11-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7249;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MFuCOySCmqw5dC1xAQOJFA/PmdRdrNuoCLvz8EaNMFE=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bsr528zOlHrwqvu7q9q3GSvzWj3nE3h4riXzUJyQbrl
 X3FrEQ6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRTcns/9PnCb9Ji30S++xk
 iHDZrXNGE2byed9TEtJjWZO/x3Wv9fHpaxSbJnbk7jmS0bpyitXfHZbc1dnZt4+J6wTe9+j22mC
 117v6w/7dW3m/W77hcUrcwqu1rilCeoqmpb/et6fSTfPrUlKaZE5dMX+eESPTmqlTGtnnZHWpMt
 6k9s5KGZHVS63+7z495ZtKyoaKOf1R2/S+bswxEVF5t7ftZUDklZgmGzGp3Tp6kzSP7+VeZ3hBw
 cNMbrJQbqnVhppNZ9llWQOvtbdffFId2rM131fqetXWVwn3Oa9OUnhmeUKO17hr0qtL3T1Bk2LC
 wn1jNiv4cE961BLzM2/P0o4LOzcb23ze0ehgvXlXmVkHAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX3BqHMT6ye52Y
 3jXzaUYhX4kM/4CFcQKyj9nqqWKDIHcfCQX+rslD2GNepGty9jmEORdQdxse4y/7e8ckWuVvDhs
 PlwrnhTL1Bi0yEjA0aPPR+9GYYu5GfOEga/8YvrT3FKug30X5woq1q6CR0AvAQ67bjTyybTo6OI
 sQGAZX6tLwVAAq74bXRhGRluBALp/jvUBknvhFSFeNSr0ErrpR+e3D1KFPDNFuonsVwLDaQzULj
 IknCz5TWtfOQ+DzQkA/ElukUXEZmg12xenRdIEgov+fpPvQz7dZ4jWmLGwW9Bv8PLqvVo27x7Tq
 fJfpEq129FbJuLqgyoIdG7W1ZoXiH3Uo2Jv9nFxGs/7/MF8qRe6nC0N6Q9d0EpIj7IVgAEHJ5Ek
 xTMWK8ou0VzPGyysR8e08EZnf4xfllabGazNsYJHcBGtaWvHZ7bNETC85BUUyKNNZvK2pmWTWEg
 veTG9pOkKnbeR4OLVTQ==
X-Proofpoint-ORIG-GUID: GgNZVbiYFzmR2RGlT1q0WTgUvMLtOSnb
X-Proofpoint-GUID: GgNZVbiYFzmR2RGlT1q0WTgUvMLtOSnb
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfaec cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=HL6VEwRMo4r7e0D8wfkA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXxQi0Sxu1HXUt
 ToMnwxDmPJLV89v5UmLJX8fQ3DpnTvG2UUA6OcYyviozgSU48L7HPCOgi2cp4dNvrEmBDo+6ewr
 snQskbX6FOqVQa01e8VKH1RzzMYD/3I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Like the decode format list, the set of supported encode formats depends
on the firmware generation, but it was kept in the encoder's built-in
iris_venc_formats_cap[] array. A single static array cannot describe the
different format sets the same SoC exposes depending on which firmware it
booted.

Move the encode format list into struct iris_firmware_data next to the
decode list, and drop the static iris_venc_formats_cap[] array. Each
firmware data instance now carries the exact set of encode formats its
generation supports, so the formats advertised to userspace always match
the running firmware.

No functional change: every SoC advertises the same encode formats as
before.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c        |  9 +++++++++
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c        | 13 +++++++++++++
 drivers/media/platform/qcom/iris/iris_platform_common.h | 12 +++++++-----
 drivers/media/platform/qcom/iris/iris_venc.c            | 13 ++++---------
 4 files changed, 33 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 613ca0497716..d3f579f43153 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -467,6 +467,11 @@ static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
 	V4L2_PIX_FMT_VP9,
 };
 
+static const u32 iris_hfi_gen1_enc_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+};
+
 const struct iris_firmware_data iris_hfi_gen1_data = {
 	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
 
@@ -477,6 +482,8 @@ const struct iris_firmware_data iris_hfi_gen1_data = {
 
 	.dec_fmts = iris_hfi_gen1_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
+	.enc_fmts = iris_hfi_gen1_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
@@ -884,6 +891,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 
 	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
+	.enc_fmts = iris_hfi_gen1_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 539e5352763d..604f172797a9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -2126,6 +2126,11 @@ static const u32 iris_hfi_gen2_vpu2_dec_fmts[] = {
 	V4L2_PIX_FMT_VP9,
 };
 
+static const u32 iris_hfi_gen2_enc_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+};
+
 const struct iris_firmware_data iris_hfi_gen2_data = {
 	.init_hfi_ops = iris_hfi_gen2_sys_ops_init,
 
@@ -2138,6 +2143,8 @@ const struct iris_firmware_data iris_hfi_gen2_data = {
 
 	.dec_fmts = iris_hfi_gen2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -2207,6 +2214,8 @@ const struct iris_firmware_data iris_hfi_milos_data = {
 
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -2274,6 +2283,8 @@ const struct iris_firmware_data iris_hfi_gen2_vpu2_data = {
 
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -3165,6 +3176,8 @@ const struct iris_firmware_data iris_hfi_gen2_ar50lt_data = {
 	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen2_ar50lt_enc),
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
 	.dec_input_config_params_default_size =
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 5709f6dc2996..a949feb6202f 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -283,14 +283,16 @@ struct iris_firmware_data {
 	u32 inst_fw_caps_enc_size;
 
 	/*
-	 * List of coded formats supported by this firmware generation, used to
-	 * advertise decode (bitstream) formats to userspace. This lives in the
-	 * firmware data because a single SoC can boot either firmware
-	 * generation, and some codecs (e.g. VP8, MPEG2, AV1) are only supported
-	 * by one generation.
+	 * Lists of coded formats supported by this firmware generation, used
+	 * to advertise decode (bitstream) and encode (capture) formats to
+	 * userspace. These live in the firmware data because a single SoC can
+	 * boot either firmware generation, and some codecs (e.g. VP8, MPEG2,
+	 * AV1) are only supported by one generation.
 	 */
 	const u32 *dec_fmts;
 	unsigned int dec_fmts_size;
+	const u32 *enc_fmts;
+	unsigned int enc_fmts_size;
 
 	const u32 *dec_input_config_params_default;
 	unsigned int dec_input_config_params_default_size;
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122..91749e580d5b 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -80,11 +80,6 @@ int iris_venc_inst_init(struct iris_inst *inst)
 	return iris_ctrls_init(inst);
 }
 
-static const u32 iris_venc_formats_cap[] = {
-	V4L2_PIX_FMT_H264,
-	V4L2_PIX_FMT_HEVC,
-};
-
 static const u32 iris_venc_formats_out[] = {
 	V4L2_PIX_FMT_NV12,
 	V4L2_PIX_FMT_QC08C,
@@ -111,8 +106,8 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 		}
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt = iris_venc_formats_cap;
-		size = ARRAY_SIZE(iris_venc_formats_cap);
+		fmt = inst->core->iris_firmware_data->enc_fmts;
+		size = inst->core->iris_firmware_data->enc_fmts_size;
 		break;
 	default:
 		return false;
@@ -143,8 +138,8 @@ static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
 		}
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt = iris_venc_formats_cap;
-		size = ARRAY_SIZE(iris_venc_formats_cap);
+		fmt = inst->core->iris_firmware_data->enc_fmts;
+		size = inst->core->iris_firmware_data->enc_fmts_size;
 		break;
 	default:
 		return 0;

-- 
2.47.3

