Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339784;
	b=yTOZIkzrh3oKZD5ccx+FVyx7yYpPQb4gEycgJyUu6z1iLT2fqRXeXdHMSBEFRo9vCQ8h
	 ZThGL2QuFqMEfdSilnZ+DlkzxddlDpVckhrJt9jSJP7u27Cr0DVUyiHF9rtRS3IK/Tywm
	 f6xYOpINiH00uEFuPil7QpeiU06aGQKvMpSKlRPdoASLdW6GTgk1XH4Z1DrSLdDrbxiJu
	 4O4rzYzOuQaAnyn9rHyEyMTUtDUWyGRatpaYWPEZoM2N9WaAgnedxbq9pblwtbhkVSnCS
	 43trJWpYGnxzP3CQSBWC0Geh2s9zaLcTINjgzYT2GV5+7XlFLIKs1OXWDRw+ysYpZYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
	b=Aflnjj89xnpQI0N5pv6SKTHoqXK2XtqsmRD3L5UWvlfz5P6z8eJv6uhJsIQPmkidHHeF
	 vnIKWMxOtA677VqIzwx3AbG4mikLRhYzBR9ITPFgXSPcDxyuGQmmLO50lqod8CCpeC90a
	 S3fDBQbCbPeWmmvnMbVAj/7B8TXcOIZqvFutBN3Sksi1sqJZIu3hioMftqaLMw3HfSdAw
	 UJ7keqrD6mXasRBPiIa11HVHD9XSUasCLSstd2YoAJZjAu7iNZyMV9rLzudsEEM35wRiF
	 IcDEBowQUrCOByxDDU3sNNBoAqEeIak5mGTqm25NvMvYwujBw7F1AJKjxd3/IZGb2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="OU65u/yU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwMJXRcJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8692C60A2617
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 23:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8692C60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU65u/yU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwMJXRcJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6G8d1682706
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 23:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=; b=OU65u/yUkUF1jqzL
	bnn2GfBDijwU5SvQjsPSIKKeJ/4jGUWVz15abbWMEgSRtQCZsz00TKGAEs/OWVdJ
	ckQcUM6Q1c7Wd64tZSHW7kChfFaGo+tOUywyUOAMQixVEqnj69hK5aurw8Uv+cXn
	xyB/Au6O2IAHxdxwfZwNQZBLlKP65zckqueI2fsnY8am82jj1I/qvcj9ryx3hQCh
	ggxX0eUp0Bd6htvrU6XD2oAB47p/FlZaZ1ea15pE6FHaZUEBD7j5Pc6stvgW7/mQ
	14FrRiW2oN6u6QPNJ3zcqhIrA+Z7Jdt24/D2HbsR4y5v3K9fIoPwG2TW9YAWmXdx
	K3CkHA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21rjs1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:16:22 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30c58d35c0aso58121eec.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 15:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796339781; x=1796944581; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=PwMJXRcJzRyPqyBSZvyJXzI+s5+wPfSI2qzkBOh4Yzx4kdoTB51g71EZ6P2XlYHKx+
         whTrIgCfJgbZLuVF4EpVuS/DDpZ2h5O/AO4NIPvcqyfyDVJIi6IqyCK2ThsbcWAw1HaP
         l8XsRifoZDfKpEig+w4UY1KAssfVBqiN7dFhKFen6b7oP+718scoojwIGFBbw+sUN7JL
         7CgxMeBUnwRRkjaV5epy1NV8D39OvgdFIAHPbJR4yI72prhH6P31WrQH1CTeBzFJ4rGR
         SmzqPDIKMiqY9GbcnebUpGsM9bfIxtCQNJ/2MIcWL90H1hrfSIz1+xjNcC+BhytTJ78e
         E3Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339781; x=1796944581;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=YZp3EDlqbWNxTI/WdDcTsPW6UQVnl4kEm/gmbUBOxKQnJV9U48XBoBD9rNLEbA9PJ2
         dpRFS9l3p4ZHgv9+k9xEEIhiB39hfSTPGbWRJnITCFTQHdp7anmeyFPoafpaL0LxlCPV
         PdzHkoXzWlnU9nNlrCxeYe0hhcU3vvG7NBOHb1mdsq4viocVv6j9LyDkuyX5EEwHj2Lb
         9JsoGmhQZgJr6LwcW3ogiBeLU3X1YNNirQP7i4ttO8GiAWKvyMBVW60DAACl59KZaUc2
         dhpt6ep0qgUTFZRsnGKkdaLjIPFMirGGaKIzeTVudjIzITB9C1O/UAno+2lqRKoQsd80
         +H0A==
X-Gm-Message-State: APuU4Z+dPDAk8W2NYrM6bZnTe8O1agmNcdNucNBR4cNer1XSkLlRbN55
	ZckFr18D4u/g03zplWGekXdrHcGHDdaDrSM+1Lwkx2juwBiEUpD5QAtwgZByoV0fkrSR3EGiQXJ
	l2eSBAz+rU5V/W3P4w414js0LWqxfvZ6RpeKlOdQ+K3pYx3h/o8PLE9CDIrlvR2FiiA==
X-Gm-Gg: AZFdTZfItEA3aJyJ5SQ+xeZyJkLDJfLrTVOmILf5W++0w6fSOLbydh8Rr/ihXDPO7+R
	178EdtigSPjuXbPNRE/gNRd5ZlQyvSgbsYbV3I/CFB2CSwzYTcZxVicV965bA7pIAn0wyINwhze
	5sZWDQxHhuhn1z/QV1hA8ACl9KlbJoBZqQhS7f4LJcJ3d2AiGTI1Fve/9jViW7OVtgU7+Ml/tZE
	4bm1/qc1ShqcV1fHc7lhLa9h6dfgyOb6UZMqyINWmTn4Xm/UqOvFwKKMh0jtwxZi4iJArBf/RUC
	T/v8heyRyCrkBs5VBe71KsbY98eSfdJ3MQ+5x4jNy036emOwm+aavd7khQZ9gVHtf6qjmor8Srz
	R1QSTOoeu6B9ACPKkdbT5+SYdQKfNAO4Ha3VeTYyXVxwN/3a0uS5yn89JkBVaXNKaB3uY5VbmbT
	y2FTij/WyF7DmSt/kBpz3O5CcQ1o9lJVykeA==
X-Received: by 2002:a05:693c:80c2:b0:384:cea9:a109 with SMTP id 5a478bee46e88-38751e5b7c4mr459951eec.0.1796339781187;
        Thu, 03 Dec 2026 15:16:21 -0800 (PST)
X-Received: by 2002:a05:693c:80c2:b0:384:cea9:a109 with SMTP id 5a478bee46e88-38751e5b7c4mr459904eec.0.1796339780479;
        Thu, 03 Dec 2026 15:16:20 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm756186eec.25.2026.12.03.15.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:16:20 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:16:14 -0800
Subject: [PATCH v12 6/6] media: vivid: add VIVID_CID_S8_4D_ARRAY control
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
Message-Id: <20261203-enc_roi_enable-v12-6-ce5c12d9a6ec@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796339773; l=1950;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=phTucLpL9q/Ln4EuspmbLUgrEFTjSDEVwhc3zvWhwqo=;
 b=giPbiaqgsbUgXuKZywLBK2JhZ6NO6OWm2GEApwoODuFEGxIsdXL6V2bi2/hfKUKtLMvM512yh
 SOIsFKPiM9FCaygEMSr7BmOMkTKyiMCl6292nhX8DwYiDnkwK3l9G+s
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfX0Q5UFob4Hz5q
 gSv0NrZiORYXzIQFzHg+/7XsXq5ctK9bUMxePMrhU7YLKtm03ly7PpdX66/+59w2R8kDXk/tqUJ
 qJ4niN7+9P2a5D+4U1vx3Lbtsq6DR7q/IhIaPxGUE/nTcdBu6dO1c7Z35a3TgTUyFrSQDHkbzLC
 Lhpm/aiw3ZGQlmwdPZH5fEP2UrBWfgVIMi9z7D5iaG+QFh9hYQfXjYFca6V3xWEbq+XLR3zLxxR
 8K0+BbPFPw1MNbO1RNLwJGJys852W0/Gk165mpeQt/CBHhgkGtqtRZ+jEoDAzsvwjg1ZKvqnE1v
 6y2u+xO5VprjlzIDKsd6Xv9CGHfHBVmldHXjIe13eUUZfmmNIPkAyMMtFa50+nAHg18XwW7Neif
 XY6cWXwp7IMsFVM8yw1EcoBUVWG279KfM7U8ckOmxgxrdYHQZf5d8v4OTihQRyyNwQCuYkZYCRH
 pEsFKbaASWbfKuR4WuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfX6tJiiMM8NE6d
 70z6f9amrhkqH4QtO6HpUcaZxk1DdyoJ4OL2KiJAZU//xT+CSfxCAmbHF3dsDjXdx/Z8Q7FukN1
 RowhuqCE7d8lTrjE8ggqIkLmNbQdtVc=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b11f846 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=sfkT7zIqho72fKKtG6sA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: jtJ-pc2Ggo4Dtk9gMqiLN6URYdWwmKNu
X-Proofpoint-ORIG-GUID: jtJ-pc2Ggo4Dtk9gMqiLN6URYdWwmKNu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030092

Add VIVID_CID_S8_4D_ARRAY to the vivid driver to test
four-dimensional arrays of type V4L2_CTRL_TYPE_S8.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/test-drivers/vivid/vivid-ctrls.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-ctrls.c b/drivers/media/test-drivers/vivid/vivid-ctrls.c
index a8a134b36720eb56683fa6b3175032a090db1a2d..60ceb4e1804c24cff93afac9a59ec180e539093e 100644
--- a/drivers/media/test-drivers/vivid/vivid-ctrls.c
+++ b/drivers/media/test-drivers/vivid/vivid-ctrls.c
@@ -38,6 +38,7 @@
 #define VIVID_CID_S32_ARRAY		(VIVID_CID_CUSTOM_BASE + 15)
 #define VIVID_CID_S64_ARRAY		(VIVID_CID_CUSTOM_BASE + 16)
 #define VIVID_CID_RECT			(VIVID_CID_CUSTOM_BASE + 17)
+#define VIVID_CID_S8_4D_ARRAY		(VIVID_CID_CUSTOM_BASE + 18)
 
 #define VIVID_CID_VIVID_BASE		(0x00f00000 | 0xf000)
 #define VIVID_CID_VIVID_CLASS		(0x00f00000 | 1)
@@ -272,6 +273,18 @@ static const struct v4l2_ctrl_config vivid_ctrl_s64_array = {
 	.dims = { 5 },
 };
 
+static const struct v4l2_ctrl_config vivid_ctrl_s8_4d_array = {
+	.ops = &vivid_user_gen_ctrl_ops,
+	.id = VIVID_CID_S8_4D_ARRAY,
+	.name = "S8 2x3x4x5 Array",
+	.type = V4L2_CTRL_TYPE_S8,
+	.def = 0,
+	.min = -128,
+	.max = 127,
+	.step = 1,
+	.dims = { 2, 3, 4, 5 },
+};
+
 static const char * const vivid_ctrl_menu_strings[] = {
 	"Menu Item 0 (Skipped)",
 	"Menu Item 1",
@@ -1740,6 +1753,7 @@ int vivid_create_controls(struct vivid_dev *dev, bool show_ccs_cap,
 	dev->pixel_array = v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_u8_pixel_array, NULL);
 	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s32_array, NULL);
 	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s64_array, NULL);
+	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s8_4d_array, NULL);
 
 	if (dev->has_vid_cap) {
 		/* Image Processing Controls */

-- 
2.34.1

