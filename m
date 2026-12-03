Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342161;
	b=jiicYL0iERYqR6CLYIzdqw8+sIpNMeOo1ZfgYLRBp+EQZ+KyEF9Ij02SkvqiEYo8SXBo
	 znuelzdGROZlmynDEtSFcOzDlWiuX1lSgwj4ML/3h6QTRID+zw02fpo/lFUbmi1zn/ANF
	 OTOVW0j+MS99n83HRuw3e25bDjsrTAERpFro9EOAxhgMRQUN2rdMsz7EJMqb6SDHAKF2L
	 hlWB3tZOGDWW3iEVMPUxm06tAyyaXNxVqhHn+V7DEMSF4A8vdtGvyN2DkGEAggWzT8R46
	 6Ml+TA4pXGzbmsyf/Lwnca2aeU3SinbiyLUtkGo6qNgkVKvOMqYwVQxVc0kVobhnFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
	b=bbS8vrUS8+Xlbo0+JrnLxQub53a/mgJwWNb+Qi0BK0rQqDVMjxwCb6EDpoXPXyx/7hR6
	 I9s/G/s/EBMl5Z9KlEHBoPTmyOjZyN/x8tXiMneiFpq2qdojJhlmGHhqojrNHiC2hVVk7
	 5Wzwy6vNjaJIdIjbLvJ6GnsFkp6QswsufJ9lAEQewdF5rtPsqM6Hw7vR3U7/au3Hnc5yR
	 EbRbLjGlqnw8dkTSS+DeTdHf8bFynC3hp44zMsKNRKBNMOj1UOW5y+Dwh2A+bOOVrvDDb
	 Rl8OoyewVZ2M8/WP3VcJ361ZWnWgISyV2IzfFBBaGfDIwpjuEMwtRhplKDlWhbXpAvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkIx+IpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDABySKp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CE460A2606
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 23:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CE460A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkIx+IpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDABySKp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6S521682985
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 23:56:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=; b=RkIx+IpX7/zY2IWn
	vdXN+F4fEjAw9qmkxguYbDpbZuV0eQ8XVW/eSk5tMaVhl7eTTrY0EftInqo+xHY2
	g4Pi5kes7AXRndhrHASTgZjahgau+PxQuUnkKbJ1MZeUXEJuIl8awo1ZrEKTJAs2
	wYtQmhELWxu7F+FIPYecR7IsgURBRmRtTyBhJoKP/Wbnr0M7vj1weCr9UpwKeQf4
	uH7BurdlFytdpbPgouHtgfifj10deYs2icGVGYBLqp8xAyorhuSOrJ3G/0pirTNv
	JwmRUx0Ox4sdh9wXjX7SpHuwV/BIaq1D92fjyIXUGK1+yM/+ioxqc7sxh4pm0IBq
	ld+W4Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21rpna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:56:00 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30c58d35c0aso63233eec.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 15:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342159; x=1796946959; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=FDABySKphN/fO34OuMu5CcUzxXXPS6u2+JQ3KN45Q1z4fxIMLBIEQFg7dNPc7N+Gvv
         6rHXr/crcy0yF4vF+zaBS/YthkrLwdSWZ5mo3lHMblJ5O46SUSt/FC6M2PKQqrF4d1Yg
         YTvN9/1u3AVdHjIWzjQKNX2ZE8ashjyXska5fbhnB/8ZRsmi+2AqwWi118M0zVBMDPlx
         E1DbIj68PQo/iyACcjkBWPhsrgv8JcUAt5wZeAFU4upW5ZCMnuYsFwsKo15BVlIA51tL
         m8u/2YEk9xqtHILmd4BQpuPfMd/AwxDHVTV0XbWieNjnqKhLipaqX9nejDoP0dx2ylhS
         ZilA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342159; x=1796946959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=UmOxDRzwEm2bGgPhy47K42JFf7kyyoBWv92L5NDzWZsEKSqPxU0F/q+22GO1ePPRDu
         5iGwLaWMtyATEcl/R482epm3okIzV5pnnVTQq95IQYS/M53z0zF4Cvzb1i0/LGAwCCFv
         SZW5vWh7IZhQOia0zHAxM1hUwMVuFLYtCyLdRp16U8/NLDThi5vz9gk263Igv/BTqfkS
         U0A9eutWe6MynVwUkANFqhZ2TaqCPdDdAUGQ0dBFs3R1tN2VPWbm/dQ4DQ0iMZtnvu91
         q9Do7WQvAKkmihHd7i91cuPfDq+QPOnTxgJFzta8JRDwdoomIxgZFDWvRC2X5izQH07L
         T+MA==
X-Gm-Message-State: APuU4Z97fX+EHoeGwSERQX4M5W1fU5/OqrIU9bpvrZ0M8FElM6vVUogp
	4inpf+42nwUuYXf2kIOvINvjjp0wVfV2bXMsgtcQt2bXcaC9dxis45hZ2DFcYLmeLrMQx/ZiPJs
	mJtOdLBbOvXgR8B8YtQKBwStFWgDaQqe8m0i0ZtdBqwpRFaPuHTy1PW+nnez2BR1Eug==
X-Gm-Gg: AZFdTZdAixg532vTUcc68a1tcuuGVu3r/xBPwIR+x1b5DS9MC5spsg3ns837zy06Bwm
	fxQEaCa2crsmKO0bSYLSgrzDYRmG1FNRbrzgHsB8gbZ9L2XdL/iqyA+XnRUg/jpPAdyIIoWMAw8
	E8H0dCJc/Gg8uQ43KBqaL1KuWGoimQ9oBW4mPC1mj/UEvYg44jCFfjToOjS/UWiGEl8c0uUIOXH
	IWErb9hRvNCVTNswVJb90Yt/tRaxzXlHxnUMpgCRQWdCPFMCKYQdS09YEsSFwwhjmjV84xMb5yT
	6kn4pUiDYw2m5je3rAtpmMywHP+pcbXi+jK/FvDg0CxoL8dkFgRBnLCWZtdj877t1N5GWMTeuX6
	etmULvvciEOcZ5lpKFk48QPC4AyaSdW3QCAhbU/c2S6oQGX9/Up2IeGVwWI1S/p5498XDrjSY2Q
	GRgQv8B5eizPP2A7Y7NIWjThH7ZWJDK9Vf
X-Received: by 2002:a05:693c:65c4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-3875209c343mr534761eec.2.1796342159294;
        Thu, 03 Dec 2026 15:55:59 -0800 (PST)
X-Received: by 2002:a05:693c:65c4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-3875209c343mr534728eec.2.1796342158756;
        Thu, 03 Dec 2026 15:55:58 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:58 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:55:49 -0800
Subject: [PATCH v13 6/6] media: vivid: add VIVID_CID_S8_4D_ARRAY control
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
Message-Id: <20261203-enc_roi_enable-v13-6-d10229418161@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=1950;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=phTucLpL9q/Ln4EuspmbLUgrEFTjSDEVwhc3zvWhwqo=;
 b=pPTqaOCpxKtjtWhDNRh3OYG3cMM63BMDIpgYFMNyar1Z5Bd/NaOa020W18WZRxqhr3/yafAvL
 YnIkUczBv5/Awa+0/tJuhtGqoKJBOC0G+WdwSCbrLwlULQFLYjA9rwq
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfXwhQoNSpaoPeF
 CADMKtJhGEAqk5xfb+rPeG2GQr2AbpVdig/XyyCo8kYyRvaeD10Y+f3WpgwOiPDeMYN3dijy6A8
 xmwAKCWlmklLtyGuf8fM6QUOk/MvjtqYcrukrt7rZN5bmjvSYVOJtTVKj1tklfv9XUN0GGSHjX5
 VpXE0dhz4ijLwvIZx2PDZktThKpg36UmXcJvIuX+U7Hv+U6kp1ogoOluTgrI8TbO5UXXtvNZtqX
 59EJEZlnNR7aTDsJttGlu3MKBkuPJh6eiBydOf8FbHGUw/5Cj05RPJ9dPNmc3d/RQUuSHFu3qLU
 AizngGTBTCaQQPloX5VtFbv+U/pBQbZH5v4N0Ylc8i5aK9p72dkv5Ty1EitdSiZSNyztCcbZR+Z
 Kc1Sl+CbqYQgYciMwIxvjQ4qxV8SYxQil/6txCbjlT3Scbw3al08qgtnBBkg59PsE6swLVkz0Fw
 iwmd4C7GMrCCB0ucdlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX4eF2n807e8V8
 uOTHy99qmjSeJ5XMXUMt+GilK2DS2XR6W57AeCRMUFBTNgjo8AVgS5h0lKOTRRIoNwXL1D4Yhfy
 JcR6dRrxc4mXUvFM8afAcJJekeUNHA0=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b120190 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=sfkT7zIqho72fKKtG6sA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: s9vYWZaWHHHdRQYt2MgV17pl-Kfo_DrE
X-Proofpoint-ORIG-GUID: s9vYWZaWHHHdRQYt2MgV17pl-Kfo_DrE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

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

