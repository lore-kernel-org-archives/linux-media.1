Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126859;
	b=BHNgp/A2CCipTGJDCL53XHxNKWxoa9SliSJAgtIFSju6vkzBvrJ44+8ggdui6Q8eMvvs
	 zJ14SutCmfJsn5Wp0lmPSH5tnOZuagel3Z3y88myWV7vAYkwX6Lby30POA6d6jXiTkveJ
	 tryk55xZEcMHRWZK3sMLzbnJyFzDV9iRbVFtKSqdr1MIHS3tta0iZPdLv/4dcJaliQs42
	 OFVPbAzUqDbaYNqMD03pNrsjF87D7KEB7iaqosvTei8MxMrxosSBF+GRIzcFoeHYKNrqB
	 tNpg3XhYlHiJGts3Tlw65d7fruMKsoXWiX/SlKTFqRWfbQCVsHDkN10FAEr1EK6YMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ezzPbmuocDrVfT4eiUjBECWQJbG057I1SAwlqNLZ4hA=;
	b=JSLWaSpR+OfqbmpQxRTq06xa/3NSP6hIE2aUXgRJG3QVrFEdgODPCEoiUMomiLDshE6O
	 2BxCayXM1xn123mmN2E5Mw61b9Qj9YUQSDt+gOoi9izH5iobqs8VnQjsCKnrP/1bE3UQB
	 z3VS6IC0Zzk37Lq3FgULf3Thd45HMdSGywhGhYWVtzr/yeN4pHh7Wayc/eSEJHuGf+YcN
	 TsrKnYOC2h18g9ysDuZ+d/LU6R+MSlh5ygfrIgS3UUTZbXF1MAs80Wl98g5GYFhFc0hr7
	 Ep2xDXIsSZqwmueE0jK5Fn4v9l9YtsUWclzhtd5TKNVlhCdvRsnBc0VXeNm9WmnkPYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8q2H9mU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBHLR2Fr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48796606A31D
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48796606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8q2H9mU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBHLR2Fr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIag8N2774306
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ezzPbmuocDrVfT4eiUjBECWQJbG057I1SAwlqNLZ4hA=; b=U8q2H9mUo4GnYGpt
	fulEoE97C56u6TQRgGTwM9t4HhRstWHQG7nEZIg+mY7ItH1xpZQdQQwuBlm0nAgU
	0XvZI38zockrcx5DAjlQS4LhOpBvIP+Pzr2Du+Vk5lLdJWn6YTCnjXy8AaTF5Rgb
	JSKysKbLTbYf1OGH23o9z4VUKfcJsF3ayA4RFvfcczndmzYk320xSkpp1sj4BMLD
	lfkhvcXMGuYZiFZ/H5CzHwXK9b1V+LqkoaFTUWX5+OQ9/WGPHPODvbyr3SvNOgl6
	kMmB9034Kb/cM417pm9DCVgSWqnk1cTy58NCSwll6h9mX4vwrIrfY9zT9fwLg/I1
	C7MfAg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqst4u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495dd0f07eso519769085a.0
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126857; x=1797731657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezzPbmuocDrVfT4eiUjBECWQJbG057I1SAwlqNLZ4hA=;
        b=gBHLR2Fri/IBC9sMP2HlrOM3tBG/pYTMYwmZPj+gxYu1+6hbZD4r3fAEKRj6OE7vui
         +t3KV5rsuYiYeupyPKjY8XdMQykUHjfyGIYQl14enyGIMwv92B54ki/SOmDtzS+fDRkz
         v/FaR306FyA6n5lR20gqriRZewbMUtl8um32O7Df0eLvP6GLzEMFGruJbHqaQnlDuKrV
         Lq9MrMMGKdvBaZIOb2He0/oPDoyPcTVsts1jdKPd/TFA2UVZTfjSfIYXX44H66h7k+zU
         nRRm1rqdR7XApA7F4TabQZWqsR7DNZb3K/iPnWFB4RmZo6j8GGrfEcpEWS5XigT2mrc+
         JyaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126857; x=1797731657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ezzPbmuocDrVfT4eiUjBECWQJbG057I1SAwlqNLZ4hA=;
        b=xZv5Cq8ffWYjzLyQqvzF8Wb6MQdK3O+bjGUng0VkKRnYCM64q75anEBY6JtgfPuGJs
         qhvIdtabVHTqHLCC0BV6p0y+tfpNP1rxCbc4j6UdFY97F2QZDlo4hu6+8nZ8T71U+LiQ
         bjzKPTbam2Rpz9jZhYmmY0NwdXiv3/tscH4Cbsmy49h8Jq/4PHlbpYIBxO0BERjMloSe
         mI8ouu0FdKbC3hRW0bkVowZkq1M54Wp1lf8IMSxSIggWr1nZXdpxCZnToP3ZveMWDduN
         jiQfQbcq96YLymQ7NGb4iMrBEn0ZPoQdI0xYJMjhZr/RnO3X6Mk37Shfq+yzrcEjNcMF
         CwRQ==
X-Gm-Message-State: APuU4Z+u8Ggayc7w+iZuLw+BWUWtgdL0VnazRF4XW/pgvHTlYPo1o1ov
	VFLUb+QX8KQpsaOUTwDnvfZScBTiF77eQ8asy8rF/iKi8QmBnRZFnPs1uEXR/EN9jMtrVgMVQ6R
	RjFEGTEajfA2XVWhoPT80wjZlpBWySLOkqVWsgMadf7XlDSX28RYP0GMToSnQkn1Whw==
X-Gm-Gg: AZFdTZdBFtgkfRlaUHUTUagov6JmYFSjyy0PVlJ4E0QgAIjw6OAQAkWJPxKujocZPiB
	9DqLgIMXeFAs3vyxjfJ5pK/WGBVTDMyiROecShooujiuRJS/Dr9qIrjyes76WC9i1vkAgwGOCOj
	ua3LoHwg+pv1oejAUvM8SGnYFN/cutbQgFa1orbXzytbJqgNIgl47fIWtsC5WAIrxarMGbCMKkI
	VZeNXY6tQB3NPD2dQKY9+LD0XAArvxb2jC1APysSDX69mDmHHRGa+Fu/kkJ1VonWmcGpNSQREKY
	Ho7acJ3odxjIdn++jFyB8W25T8LET+BIe5j97onqDQfn3y6eTW7y+IinLBaXoewfvogpLdXVSvN
	B1xlMXvj/KOU9l2xyf+rQZUb29ZG5iMUDU/52PXC5nd67uDw4kNySVVNZtV5hnbiTZS6cFVzxbM
	1nwZhLy6RAKztVys3pzgdiao4HcbEunfrthrFwjuIX9/KI434PKjXVk1bvvoQftA==
X-Received: by 2002:a05:620a:46a9:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94b00330008mr440954585a.31.1797126857362;
        Sat, 12 Dec 2026 17:54:17 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94b00330008mr440952385a.31.1797126856902;
        Sat, 12 Dec 2026 17:54:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:53:55 +0200
Subject: [PATCH v3 02/15] media: iris: translate Gen1 profile/level to HFI
 enumerants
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
Message-Id: <20261213-iris-vp8-v3-2-5ad9bb1e08a8@oss.qualcomm.com>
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
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8848;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2Qu/ynuW6Vk8W6K559AcV2GUPcACkRMXryzExXgv+TI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq0drTsGP4pJ7K+NKVZs3OLABIzOSTZmOyy3
 FNNM1NeQE6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36tAAKCRCLPIo+Aiko
 1cuICACaDI1v2SDDtVzri5WQusdEiVxIP3Xs1G9fRzPN3gQqNWrAJOxVxSE3+JFigMM1IKKl0G4
 IuPBTU7r17oRaZtVkoNk1TaX6hYt/ydiF+BOyj3cItw2cWpNYPCBpL6KnyH9k98fut8U8zgtDmJ
 EmL3Vo2peli+957SaWLdTx+KPBwTosQYEDTpap9MK/LMN1GOwoo7vh8/lFPVTdhi2mHBnzqkZZm
 aqkaUMOSBGMVHeRWQg0gs63nuNU9Kqj5o58OLBlKFQlxSYGegM40CxvXiGTNLKBg1IXDSwM0Nc+
 4NC1wyc9MqiaxVWbRK6FxwwjYy0HydAREzw6QHT0Eg6AN73Q
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: W5YXAbfsfcpIsjrb4L5UEXmyOSz2-Jlw
X-Proofpoint-ORIG-GUID: W5YXAbfsfcpIsjrb4L5UEXmyOSz2-Jlw
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dfaca cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=OLIzNnV6KVrhn8Jq-MwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX05L2tq14h3A+
 bkbkUl3YPmVHjDdGabwvctxMF6OVz1BAYvVMszgRO0yyPTPdOQ4xMazzh+mkwim9Fi5e45BWM9D
 yDvNzK47XuEDJ8UibVF1Yb+BjSfrOgs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX60SORFD+YMT7
 j5wh2KIteNZPMKs1wDhJF9vj9b/KJfwxOFUDGVLKXuurfd6g+HKbT7iIe0W7MPu81QrcUFTAF1M
 oybjVqNojrNvfsTFlW+uaSWZCQruHz8drOtwjTl8c/wowN78VA8Fzs6QzaBvVqOOP1hVHThpl0P
 PmIqreRuLbxKDWEXcb7KbfCAT24YhtMOuPQMD2JzBmBh4i2sa24+pp75o0qKJVpGA94bBmDDvsD
 G8Cy6W7FDS4BSV75Si4MMdnZXoN9JI0qCVhfC7RllVCmQdSJR8GKA/8ra6e5oFUE55SPDhlZ/0W
 VIMi8deGB4wBJsFwTXYxr+7Dp4c7aiuabLx+UbGPss4VcKtAKeqNhc8KUAGelqCcW819Kc0JHio
 zr0y+/WuDt1X3b0zpUEJumQpmmvRg2TSaWFvEQvoJ669Lw82DseqzA7gHVLQ1ytgUfoYvUi33e+
 Imo6o70VrVjVHKKuw5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 firmware expects the profile and level in the
HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT property as HFI-specific
enumerants (a one-hot bitmask), but the iris driver passed the raw V4L2
profile and level values straight through. Only the V4L2 H264 high
profile happened to match its HFI value (both 0x4); every other profile
and all levels were programmed with a wrong value.

Translate the V4L2 profile and level to the HFI enumerants per codec
before building the property, mirroring the mapping the venus driver
performs for the same firmware interface.

Fixes: d22037f3fd33 ("media: iris: Set platform capabilities to firmware for encoder video device")
Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 109 +++++++++++++++++++--
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  44 +++++++++
 2 files changed, 144 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 47e9147a9b6d..ba0be31efa00 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -479,6 +479,105 @@ static int iris_hfi_gen1_session_drain(struct iris_inst *inst, u32 plane)
 	return -EINVAL;
 }
 
+struct iris_hfi_gen1_id_mapping {
+	u32 hfi_id;
+	u32 v4l2_id;
+};
+
+static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_h264_profiles[] = {
+	{ HFI_H264_PROFILE_BASELINE, V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE },
+	{ HFI_H264_PROFILE_MAIN, V4L2_MPEG_VIDEO_H264_PROFILE_MAIN },
+	{ HFI_H264_PROFILE_HIGH, V4L2_MPEG_VIDEO_H264_PROFILE_HIGH },
+	{ HFI_H264_PROFILE_STEREO_HIGH, V4L2_MPEG_VIDEO_H264_PROFILE_STEREO_HIGH },
+	{ HFI_H264_PROFILE_MULTIVIEW_HIGH, V4L2_MPEG_VIDEO_H264_PROFILE_MULTIVIEW_HIGH },
+	{ HFI_H264_PROFILE_CONSTRAINED_BASE, V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE },
+	{ HFI_H264_PROFILE_CONSTRAINED_HIGH, V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH },
+};
+
+static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_h264_levels[] = {
+	{ HFI_H264_LEVEL_1, V4L2_MPEG_VIDEO_H264_LEVEL_1_0 },
+	{ HFI_H264_LEVEL_1b, V4L2_MPEG_VIDEO_H264_LEVEL_1B },
+	{ HFI_H264_LEVEL_11, V4L2_MPEG_VIDEO_H264_LEVEL_1_1 },
+	{ HFI_H264_LEVEL_12, V4L2_MPEG_VIDEO_H264_LEVEL_1_2 },
+	{ HFI_H264_LEVEL_13, V4L2_MPEG_VIDEO_H264_LEVEL_1_3 },
+	{ HFI_H264_LEVEL_2, V4L2_MPEG_VIDEO_H264_LEVEL_2_0 },
+	{ HFI_H264_LEVEL_21, V4L2_MPEG_VIDEO_H264_LEVEL_2_1 },
+	{ HFI_H264_LEVEL_22, V4L2_MPEG_VIDEO_H264_LEVEL_2_2 },
+	{ HFI_H264_LEVEL_3, V4L2_MPEG_VIDEO_H264_LEVEL_3_0 },
+	{ HFI_H264_LEVEL_31, V4L2_MPEG_VIDEO_H264_LEVEL_3_1 },
+	{ HFI_H264_LEVEL_32, V4L2_MPEG_VIDEO_H264_LEVEL_3_2 },
+	{ HFI_H264_LEVEL_4, V4L2_MPEG_VIDEO_H264_LEVEL_4_0 },
+	{ HFI_H264_LEVEL_41, V4L2_MPEG_VIDEO_H264_LEVEL_4_1 },
+	{ HFI_H264_LEVEL_42, V4L2_MPEG_VIDEO_H264_LEVEL_4_2 },
+	{ HFI_H264_LEVEL_5, V4L2_MPEG_VIDEO_H264_LEVEL_5_0 },
+	{ HFI_H264_LEVEL_51, V4L2_MPEG_VIDEO_H264_LEVEL_5_1 },
+	{ HFI_H264_LEVEL_52, V4L2_MPEG_VIDEO_H264_LEVEL_5_2 },
+};
+
+static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_hevc_profiles[] = {
+	{ HFI_HEVC_PROFILE_MAIN, V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN },
+	{ HFI_HEVC_PROFILE_MAIN_STILL_PIC, V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE },
+	{ HFI_HEVC_PROFILE_MAIN10, V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_10 },
+};
+
+static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_hevc_levels[] = {
+	{ HFI_HEVC_LEVEL_1, V4L2_MPEG_VIDEO_HEVC_LEVEL_1 },
+	{ HFI_HEVC_LEVEL_2, V4L2_MPEG_VIDEO_HEVC_LEVEL_2 },
+	{ HFI_HEVC_LEVEL_21, V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1 },
+	{ HFI_HEVC_LEVEL_3, V4L2_MPEG_VIDEO_HEVC_LEVEL_3 },
+	{ HFI_HEVC_LEVEL_31, V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1 },
+	{ HFI_HEVC_LEVEL_4, V4L2_MPEG_VIDEO_HEVC_LEVEL_4 },
+	{ HFI_HEVC_LEVEL_41, V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1 },
+	{ HFI_HEVC_LEVEL_5, V4L2_MPEG_VIDEO_HEVC_LEVEL_5 },
+	{ HFI_HEVC_LEVEL_51, V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1 },
+	{ HFI_HEVC_LEVEL_52, V4L2_MPEG_VIDEO_HEVC_LEVEL_5_2 },
+	{ HFI_HEVC_LEVEL_6, V4L2_MPEG_VIDEO_HEVC_LEVEL_6 },
+	{ HFI_HEVC_LEVEL_61, V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1 },
+	{ HFI_HEVC_LEVEL_62, V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2 },
+};
+
+static u32 iris_hfi_gen1_find_hfi_id(u32 v4l2_id,
+				     const struct iris_hfi_gen1_id_mapping *array,
+				     unsigned int array_sz)
+{
+	unsigned int i;
+
+	for (i = 0; i < array_sz; i++)
+		if (v4l2_id == array[i].v4l2_id)
+			return array[i].hfi_id;
+
+	return 0;
+}
+
+/*
+ * The Gen1 firmware expects profile and level as HFI enumerants, while the
+ * client provides raw V4L2 values. Translate them per codec, mirroring the
+ * mapping performed by the venus driver for the same firmware interface.
+ */
+static void
+iris_hfi_gen1_profile_level(struct iris_inst *inst, u32 v4l2_pf, u32 v4l2_lvl,
+			    struct hfi_profile_level *pl)
+{
+	switch (inst->codec) {
+	case V4L2_PIX_FMT_H264:
+		pl->profile = iris_hfi_gen1_find_hfi_id(v4l2_pf, iris_hfi_gen1_h264_profiles,
+							ARRAY_SIZE(iris_hfi_gen1_h264_profiles));
+		pl->level = iris_hfi_gen1_find_hfi_id(v4l2_lvl, iris_hfi_gen1_h264_levels,
+						      ARRAY_SIZE(iris_hfi_gen1_h264_levels));
+		break;
+	case V4L2_PIX_FMT_HEVC:
+		pl->profile = iris_hfi_gen1_find_hfi_id(v4l2_pf, iris_hfi_gen1_hevc_profiles,
+							ARRAY_SIZE(iris_hfi_gen1_hevc_profiles));
+		pl->level = iris_hfi_gen1_find_hfi_id(v4l2_lvl, iris_hfi_gen1_hevc_levels,
+						      ARRAY_SIZE(iris_hfi_gen1_hevc_levels));
+		break;
+	default:
+		pl->profile = 0;
+		pl->level = 0;
+		break;
+	}
+}
+
 static int
 iris_hfi_gen1_packet_session_set_property(struct hfi_session_set_property_pkt *packet,
 					  struct iris_inst *inst, u32 ptype, void *pdata)
@@ -582,15 +681,7 @@ iris_hfi_gen1_packet_session_set_property(struct hfi_session_set_property_pkt *p
 	case HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT: {
 		struct hfi_profile_level *in = pdata, *pl = prop_data;
 
-		pl->level = in->level;
-		pl->profile = in->profile;
-		if (pl->profile <= 0)
-			/* Profile not supported, falling back to high */
-			pl->profile = V4L2_MPEG_VIDEO_H264_PROFILE_HIGH;
-
-		if (!pl->level)
-			/* Level not supported, falling back to 1 */
-			pl->level = 1;
+		iris_hfi_gen1_profile_level(inst, in->profile, in->level, pl);
 
 		packet->shdr.hdr.size += sizeof(*pl);
 		break;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 6981e6e84fd8..699f22cc7255 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -17,6 +17,50 @@
 #define HFI_VIDEO_CODEC_HEVC				0x00002000
 #define HFI_VIDEO_CODEC_VP9				0x00004000
 
+#define HFI_H264_PROFILE_BASELINE			0x00000001
+#define HFI_H264_PROFILE_MAIN				0x00000002
+#define HFI_H264_PROFILE_HIGH				0x00000004
+#define HFI_H264_PROFILE_STEREO_HIGH			0x00000008
+#define HFI_H264_PROFILE_MULTIVIEW_HIGH			0x00000010
+#define HFI_H264_PROFILE_CONSTRAINED_BASE		0x00000020
+#define HFI_H264_PROFILE_CONSTRAINED_HIGH		0x00000040
+
+#define HFI_H264_LEVEL_1				0x00000001
+#define HFI_H264_LEVEL_1b				0x00000002
+#define HFI_H264_LEVEL_11				0x00000004
+#define HFI_H264_LEVEL_12				0x00000008
+#define HFI_H264_LEVEL_13				0x00000010
+#define HFI_H264_LEVEL_2				0x00000020
+#define HFI_H264_LEVEL_21				0x00000040
+#define HFI_H264_LEVEL_22				0x00000080
+#define HFI_H264_LEVEL_3				0x00000100
+#define HFI_H264_LEVEL_31				0x00000200
+#define HFI_H264_LEVEL_32				0x00000400
+#define HFI_H264_LEVEL_4				0x00000800
+#define HFI_H264_LEVEL_41				0x00001000
+#define HFI_H264_LEVEL_42				0x00002000
+#define HFI_H264_LEVEL_5				0x00004000
+#define HFI_H264_LEVEL_51				0x00008000
+#define HFI_H264_LEVEL_52				0x00010000
+
+#define HFI_HEVC_PROFILE_MAIN				0x00000001
+#define HFI_HEVC_PROFILE_MAIN10				0x00000002
+#define HFI_HEVC_PROFILE_MAIN_STILL_PIC			0x00000004
+
+#define HFI_HEVC_LEVEL_1				0x00000001
+#define HFI_HEVC_LEVEL_2				0x00000002
+#define HFI_HEVC_LEVEL_21				0x00000004
+#define HFI_HEVC_LEVEL_3				0x00000008
+#define HFI_HEVC_LEVEL_31				0x00000010
+#define HFI_HEVC_LEVEL_4				0x00000020
+#define HFI_HEVC_LEVEL_41				0x00000040
+#define HFI_HEVC_LEVEL_5				0x00000080
+#define HFI_HEVC_LEVEL_51				0x00000100
+#define HFI_HEVC_LEVEL_52				0x00000200
+#define HFI_HEVC_LEVEL_6				0x00000400
+#define HFI_HEVC_LEVEL_61				0x00000800
+#define HFI_HEVC_LEVEL_62				0x00001000
+
 #define HFI_ERR_NONE					0x0
 
 #define HFI_CMD_SYS_INIT				0x10001

-- 
2.47.3

