Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594995;
	b=d9XMfcJUB0W2uJ/+kLco3m3Pfdz9ZuU/7cTiowoKnYXmOyZ+YmRB9WI/Zjvx1p8nlZ64
	 9aN9tLhHrihFS93IkHySGdNzNhsAxZGrKs+AsiNxAdbtYl7VEq2AxVKlNvi9lBxwM8WXL
	 u6BnQai+14k6RZdwMf7iN6S3Yx8f4OKVDBzTuk5cj8oTa/6k2RvMGfGvZp+UjTqM/K9C8
	 OT77RsZnf6aEDnmLQrziYrS7BIl6zKlpafZkgL+8XR2ZoOjWqyHlWv0nq0A293Maeb8Dy
	 D897fpo5H6uDCHvcvi+65BGDzy79DWbDXOx46RV3hABQ9vrBbJo94dWnhlXsWvod0Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l1N84wLiwzAlndz3jP2UObEzr/eYsMfzqqsb5lZ2hB4=;
	b=YKbNT5d4zItsa+6wmBRp7zaylRlo2Jv/Qj1Glwha50bSdpDqSDjqzFmq1GnE03dHxysz
	 FJ5EOCO2bDPqv/+J9605Y+vKUf9VA+KoiNfoaM1rsFKpHjzrIuiPkpTJbjoR/Hwxd/2JY
	 RjNy19O4g/xctWhe3wsuQAamyioFtIXfQIzA6jiVDRCskI3twGvWQ3cdGQgnfm/IZfmrw
	 fHDKUVWKFC9K7x/jSiBXO0Phe9KxCl4n//iwoLGcoGXVX+BoA11toHOsObMlKD59yg1JP
	 kTwglcfh3/0zTqsfestAJh7b1z+9wiWhhnFbH8mAS2h62nn4eHVDaqyM8jFDL18bqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez94iujZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOrZw7DU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFC2606A6B7
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFC2606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez94iujZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOrZw7DU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2i0173377
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l1N84wLiwzAlndz3jP2UObEzr/eYsMfzqqsb5lZ2hB4=; b=Ez94iujZ5239QAM6
	Bqlsy77l0UzwhWxVQnyyRpysFUCti094dZr7SHreT4/+PYa1kPqDoP+Qsm+n6joS
	ncddZP1nFB72QZwiACqyMoKb1Y5ffyvd7IPU+llNoNk9fweG9dktYtk3R204H4iA
	o2pbRv4/bE7tazWS8u1KUWuRINzJu9OQzgb4xT5BQ0DxvrhlOnK+/rZhD4Lmq2DR
	d0HaucrkIEte9vhfsDta2KsPYWIaEF8VK43HXnz1L0kfgKA5BF5NJzUUpBU1J407
	F077OkZLC/Oxni/gaSEv4PTDCF6cB8IqlOSzeguHReaGay4OkvwlMEAT8P4a75Eh
	RMOmrA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmk9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c92342b0dso271869785a.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594992; x=1798199792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1N84wLiwzAlndz3jP2UObEzr/eYsMfzqqsb5lZ2hB4=;
        b=eOrZw7DUYSTBT+90A+u76sBfbxT2BN9oLN294xp9kHxGQc8e4gR/KlRueV1LDKUzC3
         Ym8kTn27cQ3suzL0UFAERpKn1KBtBgMuHz7NhVHIyleciWxuKdoYt2Cjs+Bmf3tYeBtj
         2eZZ0Li0WXBKoHeEW+v6q/ViVSCZMcQTJ/pYcyLmDce9kLjEgMrjtmIUbIAYM7S9xyjq
         9tFHF9zGQjgTk+BfuWyRhxoKhjtOJNHN1EOj4oqBnHFIudie+dZ5pFd9TnpOCN5QF2qJ
         aVtBs1oCX66I5Z6prDOCBW8iYkasp+oiskDnD95EoViv6U079KOUpqHVx0ZDsyIzJxH3
         s46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594992; x=1798199792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1N84wLiwzAlndz3jP2UObEzr/eYsMfzqqsb5lZ2hB4=;
        b=E+mA6qnqjYrYQzYv7a3jMtSSBv3NiT8cr9mtVcOuKGfEozAGyMEAfOmaprz/VCOgf/
         KuOK0kD5rI3ZkSj1VWaKHV9JDqLaoe2v74T+PaabWRhgEXNeXKK1jCZcd+bR1Rxh9jTi
         F8BEHlvj5eqdpoxdt5WwkbVHAXFeOaQ6+JWpYEgzAPcFPbaDb/AbcJG3cX+/kuLk6RFK
         IDCvsnwSDMxYJ7tx5QmR+vgU5DhX34A49UbTduZX7U/O16Qc45vIv9wrtpDuxPgTDCGF
         Is9N/UnQ3ed2oQ3mGkCQQbcbu4c6aOOYzzXnmqX9GpcTM8nC83FvfGlXcHkoRJqolfnM
         T++w==
X-Gm-Message-State: AB4q+uFmVPNEcZbVExCvd3jReau8z2tl9mVnXjLnfXtSCrs/JxUu5f/J
	Am/nJaVT4+VNokjoW+sn8Z/7fTTFOOEaj7PeDpigwgOMPJJVPOoksWU3v3S5qwBsjmXr59iSQBT
	zHlvwOTFhlJ7lFykDncjq7iIbOuTlPo4IPBYhn+sJh7KLT8eVbEBKHz2msArv26qCxA==
X-Gm-Gg: AZFdTZeNrfCj5lZALJhQ19N/5NW3j0zIRsc13le/EX3zFJxrU48RZVKDrmOn6T7lfBB
	zS9CRmWVahmtH2nx2V8tfcD4xFou7+/pONvYylNU2x4Q7wEc+ZxiXigIYuCcTomZ6av26ihvsKJ
	smLpYXljfiYmJc95Vknkd5UmlmOnf2KM/VKG4hPNDC0G+u+/Pek+d09NGX/yvNgCMHKxey+PQaM
	Wo4WGv8d1O0535DuvRFLxEQGiyx3LnOIo+TsIVwg1KevGqdnTSSqNQ23lvBo63wyRoqgMqtQyql
	ulsnR3Rv2T4FFJchwZmQGBrLnn3pdul1q75R8v1KLEOCg28b8XcRuwy1/oq7ewtt1lQIYXtTp4e
	2SzBz4RTcb9FKZVDyvnh2UZwdLymvLItZjRGuqZjRkSKN7zi/C1nQ+JSmOW0q+LmGzDuwLw39uG
	R0gju1ZveV1pyHRF2EXq2KIVzgCjAlquL2rtli93XNbBRf32fu09Br5QGH4Zr7kM7u71myEMz5
X-Received: by 2002:a05:620a:4152:b0:94b:735:c063 with SMTP id af79cd13be357-94f11149d16mr1026960385a.26.1797594992133;
        Fri, 18 Dec 2026 03:56:32 -0800 (PST)
X-Received: by 2002:a05:620a:4152:b0:94b:735:c063 with SMTP id af79cd13be357-94f11149d16mr1026957685a.26.1797594991564;
        Fri, 18 Dec 2026 03:56:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:45 +0200
Subject: [PATCH v2 22/26] media: iris: allow level 5.0 H.264 and HEVC
 streams on Agatti with Gen2 firmware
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
Message-Id: <20261218-iris-gen1-fixes-v2-22-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2763;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0a13qxcZCiLdVYERlkCo/cBuQbaU6QVHA6/HOcZkBpo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR88imTAnMJN062cG0nmp+Mwp3OWAtuWLDnGD
 rQWY1YPk16JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPAAKCRCLPIo+Aiko
 1XB6B/sFwKBCcGsXUjN+IcKGM2mDgukpqbYHTZUZI9JbCAXs9866fUgzrS47eX2pSUXLHKgZW50
 gbSVz8xATzGAv8dVPL21AEfvzECZzivq9iIbWY2e6zyrGS0ekDCwradvOBeSn04Yw/zrFqdXJPr
 h+O1pZhXpHcm+5e/lhsuW0Kq91IwzdZa0O6M3VT37q7WwujKJDcFJcbcGcyw7uRMZI0IKrPdwN8
 a9it9TGqmJ0u9ZDGBaXWNhwzuXl64cKxcG89K8KuTiWKfSW1cW3bDsn0nbEdES/uTP+kPYxYjJO
 Ot/0lLK6EwLn49iwFale0SWW02hRGcKBai2qUB7SdJIX9rgw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: dteu-2Y5-v0hKUpQcDekxGYlQSjQOSj6
X-Proofpoint-GUID: dteu-2Y5-v0hKUpQcDekxGYlQSjQOSj6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXze4SXMgzoWbG
 bsT2Y94kPcUwxtuhO0ZZ5N84Hjgjl95s4NylLnCXA6kL6xufuKEULT7OOc+pZYlx5ShCKoWDI7S
 hrhhIXDQ72ITi3Y7YWrV4fNOmavmiGLyLuZ98VyUpsSOTButmNFG6M5gusWX7+a6mWGC2CYcibC
 hNFJlMs3JhshVw1NztKobENKasycPHW4dfR3huWReepmVDluNHkvkghMqKmBaP771Y6PGWfDGMi
 pT6dtrdSkueYQCUdoWqWd3g0yZifwz6KAtMdDeF5M0+YBfIYCXsszBEpM4zuwpAOItBdU3gmiT7
 oTKTVnKbTt/8ygYlzsUP9/zju4ESnxX/Qw6GY22RzyLLXEJilOwsvmbxaD4iah2nDcxxbdOQ3dZ
 NU/dyU3ik1CIE0Hgy6BJh9WD98Rp2GkY+bs10EC2sP0xl0/6AWryDM0xefjxyX59CSqYvWdTuk9
 BcWdQCGmZRA7dklPz0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXw2c9W3baJU5o
 zC+Dtn+vvg0F1LrgMSxzLxRiOcW3xfHaMXxdKdvVHOIHw2zOTurn7WDbUVIuDB8FZXE9p7hHxTE
 nom9zyXclfKiZh83IMowMkn4BoA8hVY=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f72 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=5B8AXa6kyQ7LqHi1x20A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

The Gen2 decoder caps on Agatti cap H.264 at level 4.2 and HEVC at level
4.1, the latter being the default rather than the maximum of the vendor
driver, which allows both codecs up to level 5.0 on this core. GStreamer
builds its sink caps from the level menu, so it refuses to link any
stream signalling a higher level before the driver sees it, even a
416x240 one. With the Gen1 firmware, which advertises up to level 6.2,
the same streams decode.

Advertise levels up to 5.0 for both codecs, as the vendor driver does.

Fixes: 4278c4e87a2f ("media: iris: add Gen2 firmware support on the Agatti platform")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2..4346c64775dc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -2094,7 +2094,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_dec[] = {
 	{
 		.cap_id = LEVEL_H264,
 		.min = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
-		.max = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
+		.max = V4L2_MPEG_VIDEO_H264_LEVEL_5_0,
 		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1B) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_1) |
@@ -2108,7 +2108,8 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_dec[] = {
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_2) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
-				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
+				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0),
 		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
 		.hfi_id = HFI_PROP_LEVEL,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
@@ -2117,14 +2118,15 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_dec[] = {
 	{
 		.cap_id = LEVEL_HEVC,
 		.min = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
-		.max = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
+		.max = V4L2_MPEG_VIDEO_HEVC_LEVEL_5,
 		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
-				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1) |
+				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_5),
 		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
 		.hfi_id = HFI_PROP_LEVEL,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,

-- 
2.47.3

