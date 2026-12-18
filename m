Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595001;
	b=OmVXeiUo1MgsTT0sc/xi5CjK1BjWfKsioxFntNJKY4lN+tAmH5DufxX1jVxz0r+YWsPT
	 UfBzJhKfaSSgMZmskOqEoX1trLrAT8C/1eIc6zhnqiuDeJJtxbVdUkSnrTgx0mr3s4Oon
	 8kztI+UKjYxEOssGCP0kYKeIHJpL0NdNen464um64wmEWYXHULTYdjOw7GLfiXkPkfwBf
	 ejbmkzQIYXEBt92/hE4vCoLLrhtsHRC2W6OSj9I2XVVjyNmtOGyXNG35EZgToavQrYmja
	 2ESMl7FrRSeo5xzuIWsHCeWzJTEPoZgYT/DIgMF5tQkMVBuNlxAmr/2d7uXdniy//+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
	b=Uyz9vyNPQ0K/9RFW5MPHonTcNfpO3rJ09C5YMfn1e2+pPFZ/ALkDQGRX0nSlFj0lX0O5
	 l8yOn9lbtIQ4N9zxqVWowmn5rVczHUNqEu89B7IiAhz4MJG9oEpnuqb4MviCtNzv4b6JE
	 tvCisPINJ1gwlTvsULSrOWoDAA/6Mh4lvjq+o7iGrZGpXDeguqNtjlQgY2+A3bKCi/29U
	 CdyHDCpU3CJLQuMxs6MN+AIeV4UJ+GIwn/bGcP6nwlmM6xfm2EBYd6GqNEyRPQ6XYS7ci
	 REEEoSoWZl+qjF5rpkh3YJiN9QnmjQRwJU4K/3nEB6PR6m5i0jWJpW4nBU91Y0JUWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmGG1qa3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1a9QUcQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1257606C36B
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1257606C36B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XmGG1qa3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f1a9QUcQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfs501523778
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=; b=XmGG1qa3Fa567I2E
	Z7mw9+xhWTlrPHHWM/Xr4Qazq5rwiy1iJXPFkaaNSee8eMvv52Lmd1zVjPjmUWJ5
	U+fe3EvOPhFtP0q0lplr/6ITyzPYrDycz90XvPoR5Y2nSZBfpfwYd5IJ1ME4ryM6
	srzK58ZVYWuBsI96gjZ9KVaYUcM9UpjGNHYo61vGicc3rwimLDDx1oHRSoMGEsLh
	wM7gH9Yvpm6gedEwIiphuCIa+C82YuaIqlnAgONjqgh5AcDbZ8Eq4yGyXQkVUSgr
	w8oRzG6jwdR6D3FuSCqE/DLsADLh7R+a74fuYQWD0fhYFYuD3aZU5P1gfIcaVHpc
	g5WOXw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5huggp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so334288585a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594999; x=1798199799; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
        b=f1a9QUcQ8WRG83isM5X4uYiFIhWIEyr+5ijsl+BRgyR17OzPz2j0p1AQErDGeLPZU5
         xD6GL1md8S8CT0Z2bCZnC4zZr/hF/mIrcAeJe9SDhVFLA+ew60aD7loYlefteiaP5SVl
         jHlfco+IktbjrtCPxWuEeT/lOx63E0ARRiIlh4CSq7x7SDqEqQ0Fet1IfTIWHIRX70h8
         sQVieNRL/1evC+1boUyIfDZFZjMyjx4utoyGs84xI7A4/3UcXwl1inBMbfuyz0KjoHci
         WRh362HcJIv8MXlbFDCtgrA4RbbYQod8xg6R8deDn9LkoDB4Mk8kpGwWuduJngXfF87M
         H4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594999; x=1798199799;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BewyWTt15xl7JMyzhQ2J+RL7fwPCGDFHLHrJh9UJHOE=;
        b=lPah8N79fYYaPIs7D9tBEMtATE7uWiMJ5RK3fvBfno5h7OlIAH5h4HVIE98iiMiv3R
         iwJAG+pgpGEBvkbWSgvttXGqfOcRBxNnoW7PjdhRy5Gr0VsspYkuhcc668Lx2sifM180
         LdXXa11kvSdsvbUpZu4LKQ1mydkJ/LXeeQIAynp9vchtwV6rYhXIQN437PxmhZW+fQ/O
         BJZBjqEDSiQ1hykRp1mkYAYUurdsGoun78ItJ7osT/amwlonM4gB/5VIYgsti8lfRppg
         6M1QTkTFYtbLvD8n8okIxBJenEABSnCtRPwJOv3VDAc/cUFSKmxvbWDLKnuZXEkMET9I
         7RnA==
X-Gm-Message-State: AB4q+uEOa6EttRAj2/o+wxCsToz2MGUXcDrFdZla38jF0HEx1RcvFBH+
	CaQHa8usid7lwf33Dlgz/yHYpxxT/VPLDbBbfodtqXaMA2UMSZoMfQqAXRSJx50bbOMR3dMPY62
	K882TBTcy8QbTwVzhsK0wFVMG/FuwxJCTw01tWYNJ7eVoNCZyi27sXIQ3ZOlck1GQjA==
X-Gm-Gg: AZFdTZcanHQjW6mfpT/Vy3ZAq9dWMCSsrJRt3K5QjCcOvmPsTkGOk6THa6oIuQHjQY8
	tTIM0xqufn3AhBP7hacpUT5uNmgyF/11HJedewlLk3o7S8CbE2u96e3fR9XymmQ/FmDjPEYEoFE
	I/w27WxA8B2QWm19Qms8TZAEUxP2HS2ZLJNCxg/RdT7rN0PlVqY/Lm1lJMlKRFQOQS/s/Gb/fwf
	X9zROBmwPx2BTBTWEVqHPXuVnBx6XClbtLEL1arDjk8YyBLz6z2AK1wlNDrSSOCgLmisby90aTY
	+/SAoGlMQIWGRP418dkqz4GrEHt7yAtfrbUwszX6ftTnp36/ZU1K6ZWCzMFCnzrVuHbgRZ4UWMw
	8y0URFkCBLvA30sFD2Rufm4SA/mcgAF1kEPg/EedqN0T/Y8eXd0NDBCKc8i1FA7Aovo5l+JgY4D
	N8u9FUH7DpKcdC0TQBGvJW3YcF356ylSA/hRjArBdmcE+jV8j5aJcbpSMlj/aoVR3l9Q1nIdIc
X-Received: by 2002:a05:620a:40c6:b0:949:3365:7402 with SMTP id af79cd13be357-94f11149d91mr966975585a.17.1797594999051;
        Fri, 18 Dec 2026 03:56:39 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:949:3365:7402 with SMTP id af79cd13be357-94f11149d91mr966972985a.17.1797594998483;
        Fri, 18 Dec 2026 03:56:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:49 +0200
Subject: [PATCH v2 26/26] media: iris: decode streams down to 96x96 on
 AR50LT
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
Message-Id: <20261218-iris-gen1-fixes-v2-26-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5329;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+3xgHhi4PxASilANLXbhwSkhdtwKJuSqPtjk5ZxUp1k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8+YfAwRPkFr9POwpMiW6lAhb9ESX4pnNALb
 Q9gEFnWT4+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPgAKCRCLPIo+Aiko
 1Rd1B/4jTVuzOEdV2dR0BX5q0GN1X8PIn76n2AuS96I3+P0i+KVaJ1zr/CPGmng3SqWklEg8s/3
 cImugzBNibRbMdO7fFoLqQRuNsm6YNPhJbSUN6Ph36CGcpUJfgDc+NVKqY32NDFzd41URMeC05G
 TzNoAYty76A11rToKm6HBAmKbV3uKZcp2wLtdcAyjThj0XE3fPwBvp0jKcZPM1oZ8kS5ghscqrv
 FicaO64Q2/h7EjXYoD71IWZmCtXF1xCX9IlTPvw6Ks9mlfeDm6vORg+YIVtwq9NtaBJ6NZqBPyI
 FbW1bvk5Nr/aczIGDJx20CjHXmn4lfjSK/uie3sbwWI7JTNR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f78 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=XtCv2XaKaBfMw8MkulwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: hFkB3mvPgepRlAIt0LRpbjT4ViihXdiv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX//9KSllIDzLY
 NoUff0RD9JgnesCbQ+/0T4TQB5tGAkDEK8/RnK1ZLgiAf/ONIZdVCSOTGr9C0GndQmAskBsIE4x
 78o+BuFaLYX3s+6NCqbvvbOkv/ogGVgLczZi3WfckwbfFWSE7AiUL204S3Q+mbbat6zoLYv+eto
 o9NET16zhMWFWnEA98Xp2p4IXaPR0gyGYfhX3Nrn4214dJTOMabBsGAadfvSzUcBWE87AeacPOP
 /1bLVWuyXN77SFdKwgVC8kB+WfiuL+VeRA8wZNrpjKTd9lEIDELplbsK4C1HgBeGGz+ao0twZ9c
 A4FRvggOBJpUpP31PeAtcJHaOm9KQrv4lvafq3UK8b6iDEWR3+kXU1RzH9yzNggS09ensmyckJ3
 9jgil/NRkA4jX095dDk+PXcXgjYHddnB1tqyTA9EF2igxSvRgvYVoScHwasz5IJyY9iN+42F+AP
 3O7C73DpNuiGMZsviQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXwsZIPXXfSrag
 ZcJtXhYzK4LXYbA0dSMvdFRv+F+d/FkSFCSeUfXdHTrwlX3YIONq66dWsihOTLLrAq/o0brDXJ3
 ELM79EzVdG5tGrW/fI5jzXfGQDmQu7g=
X-Proofpoint-GUID: hFkB3mvPgepRlAIt0LRpbjT4ViihXdiv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

iris refuses to decode anything smaller than 128x128 on AR50LT, but the
decoder handles smaller streams: the vendor driver allows 96x96 for
decoding on this SoC, and H.264, HEVC and VP9 streams down to 96x96
decode correctly with both the Gen1 and the Gen2 firmware.

The encoder can't follow, as the Gen1 firmware fails to encode anything
narrower than 128 pixels. Add an optional decoder-only minimum frame
size and use it for AR50LT.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_platform_common.h     |  2 ++
 drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c |  2 ++
 drivers/media/platform/qcom/iris/iris_utils.c               | 13 +++++++++++++
 drivers/media/platform/qcom/iris/iris_utils.h               |  1 +
 drivers/media/platform/qcom/iris/iris_vb2.c                 |  3 +--
 drivers/media/platform/qcom/iris/iris_vidc.c                |  3 +--
 6 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..f8d25dac7fb7 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -117,6 +117,8 @@ struct platform_inst_caps {
 	u32 max_frame_width;
 	u32 min_frame_height;
 	u32 max_frame_height;
+	u32 min_dec_frame_width;
+	u32 min_dec_frame_height;
 	u32 max_mbpf;
 	u32 mb_cycles_vsp;
 	u32 mb_cycles_vpp;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
index 43460b82ae77..7498c4049f68 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
@@ -75,6 +75,8 @@ static struct platform_inst_caps platform_inst_cap_ar50lt = {
 	.max_frame_width = 1920,
 	.min_frame_height = 128,
 	.max_frame_height = 1920,
+	.min_dec_frame_width = 96,
+	.min_dec_frame_height = 96,
 	.max_mbpf = (1920 * 1088) / 256,
 	.mb_cycles_vpp = 440,
 	.mb_cycles_fw = 733003,
diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index e775e3ebf59e..5c070ab9b30b 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -32,6 +32,19 @@ int iris_get_mbpf(struct iris_inst *inst)
 	return NUM_MBS_PER_FRAME(height, width);
 }
 
+void iris_get_min_frame_size(struct iris_inst *inst, u32 *width, u32 *height)
+{
+	const struct platform_inst_caps *caps = inst->core->iris_platform_data->inst_caps;
+
+	*width = caps->min_frame_width;
+	*height = caps->min_frame_height;
+
+	if (inst->domain == DECODER && caps->min_dec_frame_width) {
+		*width = caps->min_dec_frame_width;
+		*height = caps->min_dec_frame_height;
+	}
+}
+
 bool iris_split_mode_enabled(struct iris_inst *inst)
 {
 	return inst->fmt_dst->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_NV12 ||
diff --git a/drivers/media/platform/qcom/iris/iris_utils.h b/drivers/media/platform/qcom/iris/iris_utils.h
index be23acc0e848..b6e61e7c9758 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.h
+++ b/drivers/media/platform/qcom/iris/iris_utils.h
@@ -44,6 +44,7 @@ static inline enum iris_buffer_type iris_v4l2_type_to_driver(u32 type)
 bool iris_res_is_less_than(u32 width, u32 height,
 			   u32 ref_width, u32 ref_height);
 int iris_get_mbpf(struct iris_inst *inst);
+void iris_get_min_frame_size(struct iris_inst *inst, u32 *width, u32 *height);
 bool iris_split_mode_enabled(struct iris_inst *inst);
 bool iris_fmt_is_8bit(u32 pixelformat);
 bool iris_fmt_is_10bit(u32 pixelformat);
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 16402938aae0..c76c5b1be74b 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -37,9 +37,8 @@ static int iris_check_resolution_supported(struct iris_inst *inst)
 	width = inst->fmt_src->fmt.pix_mp.width;
 	height = inst->fmt_src->fmt.pix_mp.height;
 
-	min_width = caps->min_frame_width;
+	iris_get_min_frame_size(inst, &min_width, &min_height);
 	max_width = caps->max_frame_width;
-	min_height = caps->min_frame_height;
 	max_height = caps->max_frame_height;
 
 	if (!(min_width <= width && width <= max_width) ||
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index b15bc7e5ca55..c839891a17af 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -394,10 +394,9 @@ static int iris_enum_framesizes(struct file *filp, void *fh,
 	caps = inst->core->iris_platform_data->inst_caps;
 
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
-	fsize->stepwise.min_width = caps->min_frame_width;
+	iris_get_min_frame_size(inst, &fsize->stepwise.min_width, &fsize->stepwise.min_height);
 	fsize->stepwise.max_width = caps->max_frame_width;
 	fsize->stepwise.step_width = STEP_WIDTH;
-	fsize->stepwise.min_height = caps->min_frame_height;
 	fsize->stepwise.max_height = caps->max_frame_height;
 	fsize->stepwise.step_height = STEP_HEIGHT;
 

-- 
2.47.3

