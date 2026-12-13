Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126878;
	b=0ksMCIKflE6WCIEDmyP/Kx9Gd+AsP5gvjp28WdIEUQ2Pr2xKhxet+YVEoaFFA2Xva4ay
	 dqXQZnsYO61Vd1ISiXNpj4U71XUvgZmcT7NqmIBiVVoMgHqn//ikqUIWj+YZlFOFzGM+v
	 FU0UWnxXODKTg52BncwufuEYJgLZN8sHDn+LNDatnd5OpmpMII9ql8ekW2OXImgX3sKWF
	 fs1zRzg914M77TuA0fG6x6629QmR6gFnyp6U+9+0wlVjzxAcMEyTZp5NWQ+fgGx9axlrA
	 +wOYxMT0LoVhkndxOfzqRZICGkS+FYCSYkbO1Qzm1Qi24t2sgwxLLKWEFICKWuBEU2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1ySXiwIj8MgnBMkJTgF/q0kHmp18EH1C9SuoKEdS9e8=;
	b=OAjJ5NDBadALhacWqx5GivtjPaswzE88dh2r9eJDLahOS/2msmrwBfF4pbVJQTtZTQbQ
	 fPwNraEEkTsABNjTzaMKea6w3v8gKIuUftLGJw3Ib0fqUbzPnWEtbf/ecsGJ9289CqLAi
	 n/6+DTAiAU8tqwELFLR4Dlg+YjWQnmDGShJ/vL/UBNEszi+Ib7nhi3lyxs2yPGp8dcmpP
	 VpFVPWjt8PRyf7fkxK/j8AtZIzawK6hUKSVoIul2Isnhm44+L/AVUTyXPujJ6uDduNxLQ
	 gucIpRfu032XYif3XN02hnonEGTvN/DvL9lZTaMEgcuWUyUriYQFSNf+hMufJSAnblA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Os1xodYq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJY+j8fa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55718606A32D
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55718606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Os1xodYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJY+j8fa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaXlS4138330
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1ySXiwIj8MgnBMkJTgF/q0kHmp18EH1C9SuoKEdS9e8=; b=Os1xodYqF0MHc53m
	2LQEgfjSk6m2JsggvHCNH8f7O+Nn4kgl3iOGY8wEzzm3NZLTzIRqfgWcKBNVsU33
	aNzbqI406GtXMHDtTpskNtazwmQGinuodHoMOSXm2JL6s5opTvQkLMHMO8PjDvU5
	XAOBt/4Z7vXqwAjTf9W4r21nClbOqkqkhUjiSLfafS8R29GfcDMN30mwku/4ZeJJ
	Hefdpv78CV7Le4CGMVupjh+MqkuomwxZlLU1TCoE48e0eLHVMRGYy2yKbUKNsFlJ
	FOvFOb+AtvUmJ/t/3IlbJVD3k2dyN8Sxk1bHa3oWJLrSc3hGXWjOhYoGdXyf+Pzs
	pJSHfQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31t32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so577509485a.2
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126877; x=1797731677; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ySXiwIj8MgnBMkJTgF/q0kHmp18EH1C9SuoKEdS9e8=;
        b=ZJY+j8faBwLk3LYcTZHIATw2dzxL7f11/UZ6JOCsyd1fhPEjCINNyPNiSFQlPS4cjm
         HnT85eIUGbYQ7ZMaVghJ28/x4j1kdhisSGgDM3cvsCM8tVsFwq8o81g0mllSI6dXdqKj
         IA5TaiOiMdX8ei/aHXcX2U9aDhjeJpG4jJp02bnNL5aYzqnVpWT/pdtoyFNxGfIdhWCH
         zf49ESeZTv528IQhGtEegKcCMCwpeANl+84Ao5Kwbnsehzp2tILzvUQSke2doLag5fir
         Kr9YdnPfMlStNvgkzjCs7CE1fTJClA//g7QQHp1TL5zLNP9XYknB9OaCUhFPeqgmUNoi
         uzVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126877; x=1797731677;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ySXiwIj8MgnBMkJTgF/q0kHmp18EH1C9SuoKEdS9e8=;
        b=UqXm/6jwwGGkgGqFnHdNv03t8GwvKrJkt7O6+TrMTkhMtbibje2FTLbZyFRcVk/Rec
         8EuFN9ldP31gs2/OrmvZKpzE0kLUN83tyxzBGvh7lXxp+0eSXPJ9kBJbf6HdFl+5foLB
         sjmbgU8uOKu7Uab6aQvq4mujgw2NUM9btBeHcJFl7Xpb5xzx6GD4mcjYBgVjjl5ehxvN
         q5ovC2xvPFwOXmDr6Jf0ob/PB5Uxu6UBiLebgCdiE0X4CpRS8Ovrfj+gIYSqZlzLA6yj
         6cZouvJs6KA3tWF9d4WHhquHe+DjPlocXnur7A8YmTHoiPEBHmCk+K3zQK4fIOpz6TjM
         hY7Q==
X-Gm-Message-State: APuU4Z9Y+pwNpXuWWyS4HS6CYl6dAq5dN1QkGzO/5rDDNEj9nscIhpcI
	w54uiC+NY/r8mLcWWQRoq18SeSz3ZImkKYtefJYBvj87lGikv/WkCtpJzrXReKNL9dC6LiTLeet
	s3+q5Kdxz3HxBMoXTtV/gKP/FDEIiaekPR22RaMtVqUs+7jk/CJgnnXtBEMPFr1lRSw==
X-Gm-Gg: AZFdTZcn2ffQjRuNEqRj3ZxayplrmvxzlF8KIbh/1sv6vt5HHfpXXgXqYx4RyIS75t5
	z5J8Xh5NrlZ3n5q113uZUu6iSSyJm/vB/bOXF48H/I+x6iR6OAyYKJFyAe8fSdB23zNJW/U+CNn
	DP6oMvPjo48dPw3vE1kr/z3YVJqSqhXtEqmZZIKZMOTrljqGm+j2mEL7m1HOhIc33gDYIgsXxc8
	25uSn+rVam6cGd/yIo1pqXApYpO5un7VIAAMkfcgvXCBK96cdVjJLsJBLjXJHuhQcu6kKmR9JeW
	OI4NcYXty+t+SCoxEBQyP8uN8yyyToWMQz1I2V7KRaMTP+e8ARKnhdulmw5XXFYx87KqrPKRFxn
	6OG0QTxWvH3eR1KUmbUCieu7Ku6Irg/9/VWr+HfjNjTlz/oohbpkTYMuxBsD1lBkWgolYIHF582
	1erVsJ4MQvD52ezWtQxlgjTjUlvTJepba1AnYHc4RmXl9MoGMoekJex2dpcxK8kg==
X-Received: by 2002:a05:620a:371b:b0:949:710e:2ccc with SMTP id af79cd13be357-94b003c2caemr431035585a.77.1797126876435;
        Sat, 12 Dec 2026 17:54:36 -0800 (PST)
X-Received: by 2002:a05:620a:371b:b0:949:710e:2ccc with SMTP id af79cd13be357-94b003c2caemr431033685a.77.1797126875980;
        Sat, 12 Dec 2026 17:54:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:01 +0200
Subject: [PATCH v3 08/15] media: iris: add VP8 decode support on Gen1
 firmware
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
Message-Id: <20261213-iris-vp8-v3-8-5ad9bb1e08a8@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12721;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4cM626KZoLiUiaqWQPnOAtYu66ot1aGZ7XYoTdMBEsM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq4ebpMJvERnvYODQ1pvOvokyqb7tqKRwr1r
 mubl+zUKUOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36uAAKCRCLPIo+Aiko
 1cAtB/9ZFkAcN6N8Ptqst0+gkXtLsR3FkVyDVyQ8tV6yDr/VaupTbHlu2WUDiKvI9zGfIt5Xgnj
 rQtIyvACxwR6OELA5spmmDXqDLax+6O77bB4Tn2/6GFodGlm4SRObtLxD02UuxKaUNSIixuQyEh
 Z2C22m1g0vT9U3/rjPDYytqvJ5Zn2vEE7wujQ4LV/d0JZdoSYSEyBiDhZFtupdLVL/jFEFuIU5A
 HBSMbzHi/mLstQSxhH9VRPgBZW0Vc4p2yzAEv8lWeyuW0r14y9kv0CQSbFi9nYebji8BEOqsZPi
 omcy3ftaIERpAsHqLMLEj/ItTo6kMzINOzfTSr99hODtVvjx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: ntNF3fzh0Huic5-w0fuEyq8mUDsJBOYP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX7b6TBp6gm9gB
 AkoU6hPElCKZL/pN55Rr+TCt2MYkRyQc+I4008q36vXfz0ijl3HlDUl/Y+KHYHYm3NTnlVkis29
 HMaI6Mj+TH3XdpfTxG1ix6ZqbUXQGpU3J+qtud6rMAoc6Q+/Y5nfnjBkWNVJX51jjDtZvi++1cf
 q7ty3FwBb4/GKntcWOf7alRaL1v2wJK9RSsHbf6f7VcDlCBz+LZektyrW870n+rAEPuoSHlPdk2
 Syn7DNy2IIiq6gDz+1iOE6Zq7Ues3bIWt4X33D2SdSXjsVxcj3ik3rp12El6xQejxN0OaUo6gVf
 ihTNDrhKLpEfruw+06GOjVic4dd6wd34Vob53vDsyhMaWeZbg12/EErOfVrsW0f9rtDXfRHExx0
 3IDqYsPslz3svtPWJ/dmxZJMZz9haujVtyzRAfutQZGJ0phi/ozjT3iIEOMdvlw9mJEVf2tkrBD
 7BY/VNkw/mPYS+C+Kqw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dfadd cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Ex2nDQDjGBhtS52QN80A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX70n82ZBZiz5b
 D77mz9nIs37oE80UhWYKRBWYKwAiD1vxaK+3n4DKNiA8haGrQPCpwqAbjy0eC4RTmOC/lKzca2X
 6KLtNfhbXBoBy8WfmTeynIV07XuD634=
X-Proofpoint-ORIG-GUID: ntNF3fzh0Huic5-w0fuEyq8mUDsJBOYP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130007

The Gen1 firmware supports decoding VP8, but the iris driver never
advertised or wired up the codec.

Add the VP8 HFI codec code, map V4L2_PIX_FMT_VP8 to it in the Gen1
session open path, and compute the VP8 internal buffer sizes (bin,
collocated motion vector, line and probability-table persist buffers,
which reuse the shared VPX helpers). Advertise the codec through the
Gen1 decode format list.

Register the VP8 profile menu control read-only and fill it in from the
profile the firmware reports with the sequence change.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  4 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 ++++++-
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  3 +
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  6 ++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 36 ++++++++++++
 .../platform/qcom/iris/iris_platform_common.h      |  1 +
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 67 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 +
 8 files changed, 140 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index f1903e028ea8..9c787339c710 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -29,6 +29,8 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return PROFILE_HEVC;
 	case V4L2_CID_MPEG_VIDEO_VP9_PROFILE:
 		return PROFILE_VP9;
+	case V4L2_CID_MPEG_VIDEO_VP8_PROFILE:
+		return PROFILE_VP8;
 	case V4L2_CID_MPEG_VIDEO_H264_LEVEL:
 		return LEVEL_H264;
 	case V4L2_CID_MPEG_VIDEO_HEVC_LEVEL:
@@ -180,6 +182,8 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_HEVC_PROFILE;
 	case PROFILE_VP9:
 		return V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
+	case PROFILE_VP8:
+		return V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
 	case LEVEL_H264:
 		return V4L2_CID_MPEG_VIDEO_H264_LEVEL;
 	case LEVEL_HEVC:
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 4b38af68625e..178de720246b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -30,6 +30,17 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
 		.hfi_id = HFI_PROPERTY_PARAM_WORK_MODE,
 		.set = iris_set_stage,
 	},
+	{
+		.cap_id = PROFILE_VP8,
+		.min = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
+		.max = V4L2_MPEG_VIDEO_VP8_PROFILE_3,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_0) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_1) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_2) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_3),
+		.value = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
@@ -425,6 +436,13 @@ static const u32 iris_hfi_gen1_dec_fmts[] = {
 	V4L2_PIX_FMT_H264,
 	V4L2_PIX_FMT_HEVC,
 	V4L2_PIX_FMT_VP9,
+	V4L2_PIX_FMT_VP8,
+};
+
+static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+	V4L2_PIX_FMT_VP9,
 };
 
 const struct iris_firmware_data iris_hfi_gen1_data = {
@@ -842,8 +860,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 	.inst_fw_caps_enc = inst_fw_cap_gen1_ar50lt_enc,
 	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen1_ar50lt_enc),
 
-	.dec_fmts = iris_hfi_gen1_dec_fmts,
-	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
+	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
+	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index ba0be31efa00..1f210a9a9a99 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -105,6 +105,9 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
 	case V4L2_PIX_FMT_HEVC:
 		codec = HFI_VIDEO_CODEC_HEVC;
 		break;
+	case V4L2_PIX_FMT_VP8:
+		codec = HFI_VIDEO_CODEC_VP8;
+		break;
 	case V4L2_PIX_FMT_VP9:
 		codec = HFI_VIDEO_CODEC_VP9;
 		break;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 699f22cc7255..07d128fe96ee 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -14,6 +14,7 @@
 #define HFI_SESSION_TYPE_DEC				2
 
 #define HFI_VIDEO_CODEC_H264				0x00000002
+#define HFI_VIDEO_CODEC_VP8				0x00001000
 #define HFI_VIDEO_CODEC_HEVC				0x00002000
 #define HFI_VIDEO_CODEC_VP9				0x00004000
 
@@ -61,6 +62,11 @@
 #define HFI_HEVC_LEVEL_61				0x00000800
 #define HFI_HEVC_LEVEL_62				0x00001000
 
+#define HFI_VPX_LEVEL_VERSION_0				0x00000001
+#define HFI_VPX_LEVEL_VERSION_1				0x00000002
+#define HFI_VPX_LEVEL_VERSION_2				0x00000004
+#define HFI_VPX_LEVEL_VERSION_3				0x00000008
+
 #define HFI_ERR_NONE					0x0
 
 #define HFI_CMD_SYS_INIT				0x10001
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index a1167ce524ff..88d625589eab 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -12,6 +12,41 @@
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
 
+static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
+					       u32 hfi_profile, u32 hfi_level)
+{
+	struct v4l2_ctrl *ctrl;
+	u32 profile_id = 0;
+	int profile = -1;
+
+	switch (inst->codec) {
+	case V4L2_PIX_FMT_VP8:
+		/* the firmware reports the VP8 version as the level */
+		profile_id = V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
+		switch (hfi_level) {
+		case HFI_VPX_LEVEL_VERSION_0:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_0;
+			break;
+		case HFI_VPX_LEVEL_VERSION_1:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_1;
+			break;
+		case HFI_VPX_LEVEL_VERSION_2:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_2;
+			break;
+		case HFI_VPX_LEVEL_VERSION_3:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_3;
+			break;
+		}
+		break;
+	default:
+		return;
+	}
+
+	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, profile_id);
+	if (ctrl && profile >= 0)
+		v4l2_ctrl_s_ctrl(ctrl, profile);
+}
+
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
 {
@@ -161,6 +196,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
+	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
 	if (event.bit_depth || !event.pic_struct) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 47bca539d50d..13f94af2a9d9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -131,6 +131,7 @@ enum platform_inst_fw_cap_type {
 	PROFILE_H264 = 1,
 	PROFILE_HEVC,
 	PROFILE_VP9,
+	PROFILE_VP8,
 	LEVEL_H264,
 	LEVEL_HEVC,
 	LEVEL_VP9,
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index a8170e5fa9e6..8d5692c82afb 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -293,6 +293,11 @@ static u32 hfi_buffer_persist_vp9d(void)
 		HDR10_HIST_EXTRADATA_SIZE;
 }
 
+static u32 hfi_buffer_persist_vp8d(void)
+{
+	return ALIGN(VP8_NUM_PROBABILITY_TABLE_BUF * VP8_PROB_TABLE_SIZE, DMA_ALIGNMENT);
+}
+
 static u32 hfi_buffer_persist_vp9d_ar50lt(void)
 {
 	return ALIGN(VP9_NUM_PROBABILITY_TABLE_BUF * VP9_PROB_TABLE_SIZE, DMA_ALIGNMENT) +
@@ -715,6 +720,60 @@ u32 hfi_buffer_line_vp9d(u32 frame_width, u32 frame_height, u32 _yuv_bufcount_mi
 	return _lb_size + vpss_lb_size + 4096;
 }
 
+static inline
+u32 size_vp8d_lb_fe_top_data(u32 frame_width, u32 frame_height)
+{
+	return (ALIGN(frame_width, 16) + 8) * 10 * 2;
+}
+
+static inline
+u32 size_vp8d_lb_pe_top_data(u32 frame_width, u32 frame_height)
+{
+	return (ALIGN(frame_width, 16) >> 4) * 64;
+}
+
+static inline
+u32 size_vp8d_lb_vsp_top(u32 frame_width, u32 frame_height)
+{
+	return ((ALIGN(frame_width, 16) >> 4) * 64 / 2) + 256;
+}
+
+static inline
+u32 hfi_iris_vp8d_lb_size(u32 frame_width, u32 frame_height, u32 num_vpp_pipes)
+{
+	return ALIGN(size_vpxd_lb_fe_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
+		num_vpp_pipes +
+		ALIGN(size_vpxd_lb_se_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
+		num_vpp_pipes +
+		ALIGN(size_vp8d_lb_vsp_top(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vpxd_lb_fe_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
+		2 * ALIGN(size_vpxd_lb_recon_dma_metadata_wr(frame_width, frame_height),
+			  DMA_ALIGNMENT) +
+		ALIGN(size_vpxd_lb_se_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vp8d_lb_pe_top_data(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vp8d_lb_fe_top_data(frame_width, frame_height), DMA_ALIGNMENT);
+}
+
+static inline
+u32 hfi_buffer_line_vp8d(u32 frame_width, u32 frame_height, bool is_opb, u32 num_vpp_pipes)
+{
+	u32 vpss_lb_size = 0;
+	u32 _lb_size;
+
+	_lb_size = hfi_iris_vp8d_lb_size(frame_width, frame_height, num_vpp_pipes);
+
+	if (is_opb)
+		vpss_lb_size = size_vpss_lb(frame_width, frame_height);
+
+	return _lb_size + vpss_lb_size;
+}
+
+static inline
+u32 hfi_iris_vp8d_comv_size(u32 frame_width, u32 frame_height)
+{
+	return DIV_ROUND_UP(frame_width, 16) * DIV_ROUND_UP(frame_height, 16) * 8 * 2;
+}
+
 static u32 hfi_buffer_line_h264d(u32 frame_width, u32 frame_height,
 				 bool is_opb, u32 num_vpp_pipes)
 {
@@ -943,6 +1002,8 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
 		return hfi_buffer_bin_h265d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_AV1)
 		return hfi_buffer_bin_av1d(width, height, num_vpp_pipes);
 
@@ -976,6 +1037,8 @@ static u32 iris_vpu_dec_comv_size(struct iris_inst *inst)
 		return hfi_buffer_comv_h264d(width, height, num_comv);
 	else if (inst->codec == V4L2_PIX_FMT_HEVC)
 		return hfi_buffer_comv_h265d(width, height, num_comv);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_iris_vp8d_comv_size(width, height);
 
 	return 0;
 }
@@ -1014,6 +1077,8 @@ static u32 iris_vpu_dec_persist_size(struct iris_inst *inst)
 		return hfi_buffer_persist_h265d(0);
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_persist_vp9d();
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_persist_vp8d();
 	else if (inst->codec == V4L2_PIX_FMT_AV1) {
 		caps = inst->core->iris_platform_data->inst_caps;
 		if (inst->fw_caps[DRAP].value)
@@ -1094,6 +1159,8 @@ static u32 iris_vpu_dec_line_size(struct iris_inst *inst)
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_line_vp9d(width, height, out_min_count, is_opb,
 			num_vpp_pipes);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_line_vp8d(width, height, is_opb, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_AV1)
 		return hfi_buffer_line_av1d(width, height, is_opb, num_vpp_pipes);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
index 2085e316a6bd..684b459c0cad 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
@@ -66,6 +66,9 @@ struct iris_inst;
 #define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE_AR50LT (32 / 8)
 #define VP9_UDC_HEADER_BUF_SIZE	(3 * 128)
 
+#define VP8_NUM_PROBABILITY_TABLE_BUF (5 + 1)
+#define VP8_PROB_TABLE_SIZE (3840)
+
 #define SIZE_SEI_USERDATA			4096
 #define SIZE_DOLBY_RPU_METADATA (41 * 1024)
 #define H264_CABAC_HDR_RATIO_HD_TOT	1

-- 
2.47.3

