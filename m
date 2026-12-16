Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462963;
	b=NvIVJY0/DB2LHuKYhCH92U5JsfCTAd0OAEHd5Avlr8+ALUAk9roWuKOtFZgvXEAlX8mW
	 +Mu9ry2epltmih2WjruGzics+a/AlrxGdUtXOR+zLU2ipgIX9Se0bchFNZlHXzds2pLSm
	 PU/NvTLkn7KSIzzzC8kldyEZaE3bSMqAKuB4+WhFbsxZXNN3w5LpjnLBknr9qIjh1gHw2
	 YawAhzHq4M/CSkKm4DVLW4ImtncVSFgBh2ZAu/gvEGe0fqWavXulc0ZFA9WJLTFfEV97c
	 2b1o0BalPSOB0ctZkLZo53fto6r6V/uG5qkqGSS4J6NxgyrCPl9MHxINtnGWIb+legw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QbouOWR+8JTtVRR0nfCvxAZZwDE1Wo/4ThcLUOOrazo=;
	b=Kaf2A0sVsbtbNtgMeXq8Z/+h6376LEVA0p+QIbIieaakr9frfWUbFFKEhduTb7w95W2M
	 QAw49dVvo4WGEZmWK2jFI2rI6AXqKxL8McsgzI6HLpB7tdimgXob1NTvLYMh1pF3+7PSb
	 NOdPCLVPImJU1nvfpmaa2bvtBccV5ZO/ngaPQoXZfJZnMrFaY2M20qi/u20185l8tqXow
	 LiqALUqQkh0omiVp3LNfxv+oXZIvw6jKmfCXHjO8nI8BPRGNoqHPYiUBiFsH7ioZheVg2
	 psKJYsEMIve3tDAxgU2+u919omL61UmcQMXQtqrPEFgxQTfYVcM4itAFqtx0XDTmRtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zfpf5A1r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MKDMrxLP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9872606A6A5
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9872606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zfpf5A1r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MKDMrxLP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6mrL325328
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QbouOWR+8JTtVRR0nfCvxAZZwDE1Wo/4ThcLUOOrazo=; b=Zfpf5A1rcqllREQW
	9RfCgXz0mkNoilJ1sL1nktWYrU6+OtRIfxxkx6Ies9dMU5Q9Ea5woMIdVC9rcb0P
	KM502DjTKLs/XH5KuLGf82Tr7gbK3ieUqcPjaLT+MyS0pozohbDzogYN3Xong+lz
	0nBUkx1d2xx8cEcHsaY9Ao8G/HLeecD9I4D7dPseXkGS9CQr3yDM9czfMpnkPGxb
	4MyPx5CtZvflKgaK/yc+THs6wdm1N47W1cAWlZHKLavvZ+YHRS8J6B203yH5Un39
	E2TLyz/jeKsruSlUiiqR0tx/fz2ypes8WbzMzUFmZ2AxXPZFRsBRQt2Cn+mGXKub
	tWfMEQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abn1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:16:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3969a2a7so29864085a.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462961; x=1798067761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QbouOWR+8JTtVRR0nfCvxAZZwDE1Wo/4ThcLUOOrazo=;
        b=MKDMrxLPZ9gR8DsO1wPpEzumNaruuuJXd4/F37rfE/4G4xmexx84sF4HKgo114zZdo
         ZRaQHklbW+o8ciqRiHtlG8Zk4Naxmt3MeG5l5kmjgxXm+7EQUXQxbBQ+5BplNFL7ZysY
         4mjtjRsI9CCwCvVa5MufQ02VaV46T5x5WIM0KPXw1La3pIVZvBS8QB9/BkbgIaCpwpI7
         0t8fRdpmj4IaD40LzQpmlq+aDcBMvD7cn+gtZ1lBrzN2KdqIW3NM2m4lCnQtqb0LTCzS
         DSRs9sHadFk5PgdsfyE0CglOj8m7oH1XgaSonte6AvXVqFWow7uOghOMvEadlV9uUAte
         YVtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462961; x=1798067761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbouOWR+8JTtVRR0nfCvxAZZwDE1Wo/4ThcLUOOrazo=;
        b=QFkltV/iqBzxs14ejgwrXv1J9qHD1g02TRwziNuQFqetNRppINLzOGpC/q80PXJY00
         zvHSmx03BDBQNeaFabYE0ujT2eRzvPQ2BkqrZJMqAbyuWQjvAXD6MzV1/ZsZI0C1AgA0
         hBsOAq3pyYpJZsDZHmuLEgXr3y1W9OmsL+3NyQ0sn6C48f8ojCmVTsSD7j/HhlqWOkRH
         qZ15rybEwA5lbQ8VYZO1YnPY54iVTSPCtZrEhMY+ug4gUCA8vlu8a920bohue2lugfkN
         kNCA2mOqtZeeoHbS//toewBxatoO2eMa8GdVjxPouMyrXyTP2v+jkIlhcE0bIzOo9jjM
         vcVg==
X-Gm-Message-State: AB4q+uHmtb6eqKzakAdgPJziWdA7Lfu0p5FaI2U6z0EN4WOi9DJXbcJc
	j6BWeXcOOWsOAH2oGyGRjCDZ+0TNXqzd61JaJawFix/dYzzApMYRC2l6AI4gwoAKZzgHbLO3Q7d
	o2kTDyKd8UB9qcPCkf2V31TWenmk9xU+KgdAaPnQqZnuOQ4zFDneAGlZHH4SLTtO+ow==
X-Gm-Gg: AZFdTZcy97PYc9hgJEdCLZObVwn6xZU8v3i3/O3coJz4TfKLOp2g4QyDe/vHWC6VJ9g
	+MXRWnprXnkxCT2EKHcDjYhAqSPitDwWGKIJAKgznzy5HUm4yT4TcF6NMe3R5dOu7PRsgdbRkcC
	nGG3MzqKNnSIsgyXb4OjXv08jhc8nxRlxjF48wnCnQU4MQ+Ym1wa9HvDpO/0/tjAuvN+H0mw/zU
	8zc/btAM/Td6kUQAOyhqIAk9gU8Vw3/OW6G3XCtL/DNK/3PDOUxj33U3yIsLwPZMvuBr9kyPuPC
	yiDW+PP+ZHE6yCE4nXLCqoAag4XKOSGmb7lo8oJlxUeFklFJzEYns7zQZHx/jRwxh7BSs0+J7eW
	klQ1X4m6nV4mwHo2nA8yqtnI/GYplVqPDx5hPBv1gOFu6jqJ/G2wOlC5Bmxc0exasKm9mn3jFJ3
	/tBfnBVHnpO7VUakr4wnMfTMor+4cvKPguPwVDUWn75jjr9IkoaOZG09Cj9Zr/mqo80Zi8IkGe
X-Received: by 2002:a05:620a:4001:b0:949:5e61:97f with SMTP id af79cd13be357-94edce1b263mr78112985a.69.1797462960926;
        Wed, 16 Dec 2026 15:16:00 -0800 (PST)
X-Received: by 2002:a05:620a:4001:b0:949:5e61:97f with SMTP id af79cd13be357-94edce1b263mr78105785a.69.1797462960414;
        Wed, 16 Dec 2026 15:16:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:57 +0200
Subject: [PATCH 26/27] media: iris: decode streams down to 96x96 on AR50LT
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
Message-Id: <20261217-iris-gen1-fixes-v1-26-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
 bh=K5gRQnosUufesZZszXtk3XYFKDPzyIZmtsXl7Iz3dmY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxt1GZheMzT2UCoabxXnvcAUxVBfObXd/gPUo
 fUvZK0w6HOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbdQAKCRCLPIo+Aiko
 1ZWuB/wOgjyKarhaVQXvRnAxGeVs68NsxH2k6ZJVNvBw7N8HJ/oqUy6lASLc09uU9uaUawbGuZV
 OVPn5q0ffNsNxzqWQ6mfghypBhdewwC3HyLQ2WjsLVAY6D6LGAOQU5EqTgUMBYVPJksgNiMsvHz
 KGsAwB1fZGD+PHNOdiJWPS0ATHDtOPr8RnSi0zSy7h+sfU6ZGaahAMLE5zkflLXYOl0nH62XXw2
 btKrlBJRIYnBLlRupqHnOk22mAEBm0HuOt8so3CbodViXqQZfoLDAvP4mozXiozIOj4NtLlde3C
 YQJiYBgqGiRHoBNpvI7kLznooMDaBROyBksBIoHcPM1duiOO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231bb2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=XtCv2XaKaBfMw8MkulwA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: r2r3-GUpdJ4kf013I8I6ISlw-nCjl483
X-Proofpoint-GUID: r2r3-GUpdJ4kf013I8I6ISlw-nCjl483
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6psYXqe4qEB4
 uuQZmwQCiWGCVaQBoNs+0NuX6i7eXER62vtsOoVhYk8OIlKlGKhIss5sqnVG/EtlKHv/QGOmPc8
 HfoFHRHJZXbrIogjyzm9Sa2njmUnPKY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3vjbZVGdERDo
 mKreW1VUeQ7/jtqew9i85v9+NoCojKSreiFotj1zegLB4CiAJmdmBn8RlnLYvfSWbVvlp/ds18e
 Nglo7OfchNMn4Cdvv4fzBV0qEXmaKyiu6g4pVWcVJy2CMhZW3uo20VNLCAoeG32oGXApJvxDtKe
 ZrlWrzEss2BQAWrLqaXxo2XhMenrxYnIbARcVRhIPZ3tstJkbPCBPHcB9BP4WZlce+vnKqOB6zJ
 +IlfMffqfFcZ+p+dGr1zSyOKozb0BTzWvnCZxW2dabG9uPoe/d8egepvAXYC/5k0qzCJFJr6HuV
 vr0oQSMnLHYmu6v8PbrJMem+18ctxHS4ND/ADD440p/J72HZqvim1n0cTdZSrpM3draVknK20rs
 cxIg72Tdne+j9aUEUZbq/lZ1h9MNrEmPhcFrDXBdEqGDZF0JbnsHOT5zx7TrCRKJYT6GW7MjCP+
 VWaqutVJ63kzWsnKMSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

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
index 595e934a2078..2437e08dbfcd 100644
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
index 6e0a09bc756b..bb3acb846a7e 100644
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
index 0f4513864684..efc2d9c4b895 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -411,10 +411,9 @@ static int iris_enum_framesizes(struct file *filp, void *fh,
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

