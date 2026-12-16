Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462965;
	b=U3a+g+ObIlbFK32JGyygj/p2zrNq4YVdpJl7abaCvcQ6PxdfCOvLabvJ0f+ktGHmS6Fk
	 LLGs7+B8ElJZJoptW4L5596maiZPvjAu2zhiOjoZKovbvV0aEEbBAiPabzWY7oJrUKo4f
	 KpPx8lH3963kGThurO6kSuIlyahHUHWr4xZY5KQuVyRx8lwdJAKm3uWQiVjjLSs3F4mtp
	 DSgd1aMfSoe+wyZhDrmo4LT3lVYvAXey7MBNMyX3vXSqwo2v++POT/7+neI7Mr2XTg851
	 rodVhyY2gRNkFk+y0zXUVPZogOCbQfG0WwNYpt9vCF8XUlRx1w7HeHoCh0KATKY2kRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oyvaF589hy0YhnqKA9dpa9/21zdae4d7xiAjVKawmFo=;
	b=bFVinghlN9Q1t34E/X03XX2COEQDFerA7WdnCFS1qzK4/Mo2IS+UkPuW5+MjeUFPVc67
	 lFmslNKG9w30V2+704CpMCBj/p9Zb0BE9i75chh6OjGysFZ9jRnQQ9YCRq3BHmjQxI0uK
	 KmT0ldCErSm/QcRiDLUsTbRHiHuEtOY5nt3WPNrU4Pq8d7SLJvFGFC3FSKAuLXXg+jIOC
	 667uscLqcCy/AVuNs6/s4LA1kDGn+12qysvL86wr0I3O2TaxFys5iOMhelJ1b7SWBkZ5T
	 XM/FYt6iYyKxLAaJzu+W40bmlbjgZcSWPSxe/O29XigxmSpb54Z9tM6hO91SLF252VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DxzEyC4V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvMvbfBw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC6060A260D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC6060A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DxzEyC4V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvMvbfBw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gIJ325222
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:16:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oyvaF589hy0YhnqKA9dpa9/21zdae4d7xiAjVKawmFo=; b=DxzEyC4VzyTEbnxp
	F0oUdwWMMBfwH2ssgsaiYsMHmCrm9JDgJ6W0AcdQ42yDApE7AGQDTeIcSOo/jvAq
	HZnBGvgahGkDaNbZqPnYZS0lUpJ5bAwvT98rCelVD4JWDRKOoQYOCDEI82942RN8
	N1CUrU9VOlvLAiLJ1izxknd8eWyWmW2KiFFNKNyG5Os+H57KrOom7L9UyxtFvfN7
	+VG3SUjKJas8B75BJbaWR2zD/idt+C8wFS9+BXWOfL9zBnldcKPHN9Z9Q1IbanSu
	62z4R+SbwBDl1tZwGP8dhq+XkOg2IZfMo9Hu/LB3O3nxegfTt0n97nF3zMYlVrKl
	CoF1pw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abn22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:16:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso34036085a.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462963; x=1798067763; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oyvaF589hy0YhnqKA9dpa9/21zdae4d7xiAjVKawmFo=;
        b=gvMvbfBwko6VcrDK5QcixtCUxmAGL07YQLHalrfktDeHE0DATJLujGLVp0THD2QEBD
         7qQZo3GwFd3RDARs3QiIbh9/Z0JXhyx+BJpmnInnYIj4hnrp0E1zsAq1Ytb5YMx2sSx1
         6phffYBXQSPB8nLWxTLOwm3AsgLQW7ff/o2+rznY/+xilgyNQwVo/Ron+VS+2FoEuH+T
         REgOysVEn/6rKRwG5D/zveLK+5FKJrCvwpk5RIU3xBtXe6WvXQrbsomJ1vqEaAt7a2Ug
         Yyhe1rYq+mLzGXMDXqjvF0KCs489msMMyp/Ctm4dNdaIwZJsUG+/UfdoVs5/SK+y+GiD
         SArQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462963; x=1798067763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyvaF589hy0YhnqKA9dpa9/21zdae4d7xiAjVKawmFo=;
        b=x7osZOqPMhIpUTA3WrNS5UNY4yelRD3mZZd1NpfhWOSWrehhxtAVcIn5+vPWGCDy4d
         nEJb1UnnElx5IkhjirQCVd/XfyM8AzmUT7CamZ1jUhcjaGnQFNaIcy+XLWj9fLdAxvyK
         WZHU+ce2A7FHH+WkEJOwkgOdfmMzTk/KrZidjLAgNHBwYtreg4KtQEXnkO8hqQuHWL2X
         whVzcFbBRoQoqzWim8AwrE8QUJDEIN779j6I1qxzRvi85ffDalSoCQ+ethSCdl2GFGiI
         v/nv8n62VSTntdXScrhlhTLwjVWYAqYDiIXLOsqKSXXo1E0ngPOVQODslt+VDCDjAfyW
         LPSQ==
X-Gm-Message-State: AB4q+uEErV+x/5HNp+CLUYIsXVKvDWva5hrfoSELtIlTnES6+66Rb6Hv
	TW9UucGKDjw41lHzxLTDHhelkvrqLolNPRi20IZjkEp3gpXdzD/XR/vGgKF9wyO1Rr1KNTLjC83
	hciuNPzt7Z6kb009CFASM/oOd2edrfsHnAZH1VjUdReR/cLOmG1pqxVeZ/TYvfg2UYye/1NHgFQ
	==
X-Gm-Gg: AZFdTZdIHoC5seil03+2siKa2hkeyyZSNywsotOzQgL8BYtBlw07mluTy0Z+OxPQwz1
	XZjF8rljtNlJ0xj+YIMHctoxrjiwapT86R4pGt1X+S+tc0DtzpMjf9/KSefSicDY92+C0KFQvmV
	g7fQcnzNA93fpcWLLXa+FSpzvxSeVnBseKTe6xr5HnxnwvPmWIP5sV9S1TN58sOTdqinpmkrs2v
	pbIA5bxzzFBDl+B4JW+2+qyomUPl75boe0l+5cvi9cxk2JAf11FFUakX+xOZGYQxn7vm4Tvagcz
	9GM9shBnzMu+tYxCs4edir07wfDzKkse8kscVQs5HTh9xbTK5qj1/S+GJlu74Z0Yyv8C77k4Yb+
	VdBfnI4vY87uIfwXepLJp0XrsD2nOz/grH6G0S4AOII4VZOWNhSa2wafstEQB0/VbiAwcwKzQFW
	42dB0bU02nc/h17du9rSjJW497jlFpifPL5AlYYMBkl2Bl34avDKUuvPMszTuHNgXJn+JMyFSx
X-Received: by 2002:a05:620a:a88c:10b0:93e:592d:f5a2 with SMTP id af79cd13be357-94ed761b258mr62042585a.11.1797462962625;
        Wed, 16 Dec 2026 15:16:02 -0800 (PST)
X-Received: by 2002:a05:620a:a88c:10b0:93e:592d:f5a2 with SMTP id af79cd13be357-94ed761b258mr62037285a.11.1797462962020;
        Wed, 16 Dec 2026 15:16:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:16:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:58 +0200
Subject: [PATCH 27/27] media: iris: report VP9 visible-size changes on
 AR50LT firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-27-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=19638;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Xv54wzUVU/ymXvyQb7gaB6PmoSOmq76NJo3LrijE4o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxt2DzX4Uk4Cj3S4kk+2Sgc5+Cl1e3q7/abib
 r3WaJSKA3uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbdgAKCRCLPIo+Aiko
 1eyFB/48SOA2GyHIXMPfyyoMZkTSe9Q6XCavAQ+Etc8/s4Xp7BzIHVKtentduIsYKYMaEHby8li
 fb88dgVNHqM1+wRvir+EMDc5u7+hkv3nPsBEXDA88M0j7wAyi3ARM/sFegxMJsfnyfPxtJ0ADBf
 ju5Oa2dXENhPLLkF29rC7iXQ9cbjUtKT6HWN5xqtYDiJxdqf8OkiOfUUsrZF+daXMmL5Yi9LM9z
 SVxdVahtr4Mj8jFCombnq3b3grTluRfYO5oiyzuWk/AfweWf3rX52A/uJPFMRWAAt4i7+dcu6En
 eZ9N9MEDO1ghWKowzBT4Lb7lHg1sZd+7N6YxqMQ6dBT6xxRe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231bb4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=T7Ju2IpopX1xBRQFf68A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 64dbkaeS6fDdYJfWkMdX8_6kea3WO7BC
X-Proofpoint-GUID: 64dbkaeS6fDdYJfWkMdX8_6kea3WO7BC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX51582r5HvcyT
 mUZMS/fbqjKB1qBXx52cEyJmiEMrdD/SDRhzlSegELpuuBW8xp1aXTwugPL3kcXbrhTsyyhyDmH
 KKslwcsPGf0bR6oZfCCPBkuecVF7AnU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyNindvTYXfnd
 zjBA3Zkj3Dsl4++OfaNhFSom4zIz9+qsFP+T4jfbHRDk4cIF9+fvXXNG5o+kiYHRxGDuh7RmK/k
 UnlUpw3mhmGwE2TfRZAEKCxdXj8jZHSw3ZAtBisqTi0I4N0wGMJ7euOQPyIuJpCl/R2deAhpySV
 tiTBarg/vOaiR1jF09EOmUtrlq/u7sigshQ3/lII/SmWaMlqGZricUctdByExb0j8FvEipQFbu4
 IF15EI3FTMbm/uAVs+9yP3qBaZXvjgxYPFKNBFjDC9BVT+lFgZsFIAAtvebe2nEFIi89HcYLSOn
 +jedMJrcMy17x9y2KuZ7yjj3cbstD5QlPo0GFDSeKkMDVmZEkaykJ6YOvfs+lJG3bhh5HmRbmvL
 x6Tybt9B989oGaEmJ9uYgOxrdrUYC2PW3+GHjH7BIPuUSMFc+ZOtB3yz5Ukjc1uoFdSmnBhLkX5
 neOhAfrjV2wd86EiGkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

The AR50LT firmware doesn't send a sequence change event for a VP9
inter-frame resize that fits the current buffers. It returns the smaller
frames with the new size only in the fill-buffer done message, so clients
keep showing them with the old visible area. Streams also start that way:
the firmware reports a 320x184 sequence for a 320x180 stream.

The change can't be pushed through the firmware, as flushing it while it
keeps decoding crashes or wedges it. The frame layout doesn't change
though, only the visible area does, so handle it in the driver: update
the crop, send the source change event and go through the stateful
decoder sequence without the firmware, holding the new frames back until
the client restarts decoding. Frames held when the client stops the
capture queue are copied out and handed back after the restart, instead
of flushing the firmware.

FFmpeg sends V4L2_DEC_CMD_START before it dequeues the LAST buffer and
then stops on the EPIPE that LAST gets after START. Turn a LAST buffer
that is still waiting to be dequeued into an empty error buffer instead.

Fixes: e53f8feb2e40 ("media: iris: implement support for the Agatti platform")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  37 ++++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  47 ++++
 drivers/media/platform/qcom/iris/iris_instance.h   |  22 ++
 drivers/media/platform/qcom/iris/iris_vb2.c        |   2 +
 drivers/media/platform/qcom/iris/iris_vdec.c       | 246 ++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_vdec.h       |   7 +
 drivers/media/platform/qcom/iris/iris_vidc.c       |   1 +
 7 files changed, 361 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index a84c16fcdb6b..955ac1ca6019 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -3,9 +3,13 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <media/v4l2-mem2mem.h>
+
+#include "iris_buffer.h"
 #include "iris_hfi_gen1.h"
 #include "iris_hfi_gen1_defines.h"
 #include "iris_instance.h"
+#include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
 
 static u32 iris_hfi_gen1_buf_type_from_driver(enum iris_buffer_type buffer_type)
@@ -190,6 +194,7 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_flush_pkt flush_pkt;
 	struct hfi_session_pkt pkt;
+	bool crop_cancel = false;
 	u32 flush_type = 0;
 	int ret = 0;
 
@@ -200,6 +205,31 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 			else if (V4L2_TYPE_IS_CAPTURE(plane))
 				flush_type = HFI_FLUSH_OUTPUT;
 
+			if (V4L2_TYPE_IS_CAPTURE(plane) && inst->drc_crop_only) {
+				struct v4l2_m2m_buffer *mb;
+				u32 fw_owned = 0;
+
+				v4l2_m2m_for_each_dst_buf(inst->m2m_ctx, mb)
+					if (to_iris_buffer(&mb->vb)->attr & BUF_ATTR_QUEUED)
+						fw_owned++;
+
+				inst->crop_last = NULL;
+				inst->drc_crop_only = false;
+				if (!fw_owned) {
+					iris_vdec_save_pending(inst);
+					inst->drc_crop_stopped = true;
+					return 0;
+				}
+			}
+
+			crop_cancel = inst->drc_crop_only;
+			iris_vdec_free_pending(inst);
+			inst->crop_last = NULL;
+			inst->drc_crop_only = false;
+			inst->drc_crop_stopped = false;
+			inst->frame_width = 0;
+			inst->frame_height = 0;
+
 			reinit_completion(&inst->flush_completion);
 
 			flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
@@ -212,6 +242,13 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 				inst->flush_responses_pending++;
 				ret = iris_wait_for_session_response(inst, true);
 			}
+
+			if (crop_cancel) {
+				iris_inst_change_sub_state(inst, IRIS_INST_SUB_DRC |
+							   IRIS_INST_SUB_DRC_LAST, 0);
+				if (V4L2_TYPE_IS_OUTPUT(plane))
+					iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+			}
 		} else if (inst->sub_state & IRIS_INST_SUB_LOAD_RESOURCES) {
 			reinit_completion(&inst->flush_completion);
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 256bf720cf06..bdf2cc700c68 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -183,6 +183,9 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 
 	inst->first_ipsc_received = true;
 
+	if (inst->drc_crop_only || inst->drc_crop_stopped || inst->nr_pending)
+		iris_vdec_cancel_crop(inst);
+
 	ret = iris_inst_sub_state_change_drc(inst);
 	if (ret)
 		return;
@@ -207,6 +210,9 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 
 	iris_hfi_gen1_read_changed_params(inst, pkt);
 
+	inst->frame_width = inst->fmt_src->fmt.pix_mp.width;
+	inst->frame_height = inst->fmt_src->fmt.pix_mp.height;
+
 	if (inst->state != IRIS_INST_ERROR && !(inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)) {
 		reinit_completion(&inst->flush_completion);
 
@@ -399,6 +405,36 @@ static void iris_hfi_gen1_session_etb_done(struct iris_inst *inst, void *packet)
 	dev_err(inst->core->dev, "error in etb done\n");
 }
 
+/*
+ * The firmware doesn't report a VP9 inter-frame resize that fits in the
+ * current buffers, and it can't be flushed while it keeps decoding.  The new
+ * frames are laid out like the old ones, so only the visible area changes.
+ */
+static bool iris_hfi_gen1_crop_changed(struct iris_inst *inst, u32 width, u32 height)
+{
+	if (inst->codec != V4L2_PIX_FMT_VP9 || !width || !height ||
+	    inst->state != IRIS_INST_STREAMING ||
+	    inst->sub_state & (IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRAIN))
+		return false;
+
+	if (!inst->frame_width) {
+		inst->frame_width = width;
+		inst->frame_height = height;
+		return false;
+	}
+
+	if ((width == inst->frame_width && height == inst->frame_height) ||
+	    !iris_vdec_crop_fits(inst, width, height))
+		return false;
+
+	if (iris_inst_change_sub_state(inst, 0, IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST))
+		return false;
+
+	iris_vdec_crop_start(inst, width, height);
+
+	return true;
+}
+
 static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 {
 	struct hfi_msg_session_fbd_uncompressed_plane0_pkt *uncom_pkt = packet;
@@ -556,6 +592,17 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 
 	buf->flags |= flags;
 
+	if (inst->domain == DECODER && buf->type == BUF_OUTPUT &&
+	    !(buf->flags & V4L2_BUF_FLAG_LAST) && filled_len &&
+	    (inst->drc_crop_only || inst->nr_pending ||
+	     iris_hfi_gen1_crop_changed(inst, uncom_pkt->frame_width,
+					uncom_pkt->frame_height)) &&
+	    iris_vdec_hold_frame(inst, buf, uncom_pkt->frame_width, uncom_pkt->frame_height))
+		return;
+
+	if (inst->drc_crop_only && buf->flags & V4L2_BUF_FLAG_LAST)
+		inst->crop_last = &buf->vb2;
+
 	iris_vb2_buffer_done(inst, buf);
 
 	return;
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index c206a501e71e..849769172db1 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -50,6 +50,13 @@ struct iris_hfi_session_ops;
  * @first_ipsc_received: the first sequence change event has been received
  * @capture_setup_pending: capture is streaming, but not set up in the firmware yet
  * @drc_sufficient: the last resolution change fits in the current buffers
+ * @drc_crop_only: a resolution change that only moved the visible area is pending
+ * @drc_crop_stopped: capture was stopped during a visible-area-only change without a flush
+ * @frame_width: picture width the firmware reported with the last decoded frame
+ * @frame_height: picture height the firmware reported with the last decoded frame
+ * @crop_last: empty LAST buffer returned for a visible-area-only resolution change
+ * @nr_pending: number of decoded frames waiting for the client to restart decoding
+ * @pending: decoded frames, in decode order, waiting for the client to restart decoding
  * @max_input_data_size: max size of input data
  * @power: structure of power info
  * @icc_data: structure of interconnect data
@@ -103,6 +110,21 @@ struct iris_inst {
 	bool				first_ipsc_received;
 	bool				capture_setup_pending;
 	bool				drc_sufficient;
+	bool				drc_crop_only;
+	bool				drc_crop_stopped;
+	u32				frame_width;
+	u32				frame_height;
+	struct vb2_v4l2_buffer		*crop_last;
+	u32				nr_pending;
+	struct iris_pending_frame {
+		struct iris_buffer	*buf;
+		void			*data;
+		u32			size;
+		u64			timestamp;
+		u32			flags;
+		u32			width;
+		u32			height;
+	}				pending[VIDEO_MAX_FRAME];
 	size_t				max_input_data_size;
 	struct iris_inst_power		power;
 	struct icc_vote_data		icc_data;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index bb3acb846a7e..53bc790f4c5d 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -342,6 +342,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vbuf->sequence = inst->sequence_cap++;
 			vbuf->field = V4L2_FIELD_NONE;
 			vb2_set_plane_payload(vb2, 0, 0);
+			if (inst->drc_crop_only)
+				inst->crop_last = vbuf;
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
 			if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
 			    !v4l2_m2m_has_stopped(m2m_ctx)) {
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index d77e9f6e6488..de05f99614fe 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -366,6 +366,214 @@ void iris_vdec_src_change(struct iris_inst *inst)
 	v4l2_event_queue_fh(&inst->fh, &event);
 }
 
+bool iris_vdec_crop_fits(struct iris_inst *inst, u32 width, u32 height)
+{
+	struct v4l2_pix_format_mplane *pixmp_op = &inst->fmt_dst->fmt.pix_mp;
+
+	return width <= pixmp_op->width && height <= pixmp_op->height;
+}
+
+void iris_vdec_cancel_crop(struct iris_inst *inst)
+{
+	iris_vdec_free_pending(inst);
+	inst->crop_last = NULL;
+	inst->drc_crop_only = false;
+	inst->drc_crop_stopped = false;
+	iris_inst_change_sub_state(inst, IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST, 0);
+}
+
+void iris_vdec_crop_start(struct iris_inst *inst, u32 width, u32 height)
+{
+	struct v4l2_pix_format_mplane *pixmp_ip = &inst->fmt_src->fmt.pix_mp;
+
+	inst->frame_width = width;
+	inst->frame_height = height;
+	pixmp_ip->width = width;
+	pixmp_ip->height = height;
+	inst->crop.left = 0;
+	inst->crop.top = 0;
+	inst->crop.width = width;
+	inst->crop.height = height;
+	inst->drc_crop_only = true;
+	inst->last_buffer_dequeued = false;
+	iris_vdec_src_change(inst);
+}
+
+static bool iris_vdec_copy_frame(struct iris_buffer *buf, struct iris_pending_frame *f)
+{
+	void *vaddr = vb2_plane_vaddr(&buf->vb2.vb2_buf, 0);
+
+	if (!vaddr || !buf->data_size)
+		return false;
+
+	f->data = kvmalloc(buf->data_size, GFP_KERNEL);
+	if (!f->data)
+		return false;
+
+	memcpy(f->data, vaddr + buf->data_offset, buf->data_size);
+	f->size = buf->data_size;
+	f->timestamp = buf->timestamp;
+	f->flags = buf->flags & ~V4L2_BUF_FLAG_LAST;
+	f->buf = NULL;
+
+	return true;
+}
+
+static struct iris_buffer *iris_vdec_first_deferred(struct iris_inst *inst)
+{
+	struct v4l2_m2m_buffer *mb;
+
+	v4l2_m2m_for_each_dst_buf(inst->m2m_ctx, mb) {
+		struct iris_buffer *b = to_iris_buffer(&mb->vb);
+
+		if (b->attr & BUF_ATTR_DEFERRED)
+			return b;
+	}
+
+	return NULL;
+}
+
+/*
+ * Holding the frame in the last capture buffer the client has given us would
+ * leave no buffer to signal LAST with, so keep a copy and return it empty.
+ */
+bool iris_vdec_hold_frame(struct iris_inst *inst, struct iris_buffer *buf, u32 width, u32 height)
+{
+	struct iris_pending_frame *f;
+	struct v4l2_m2m_buffer *mb;
+	bool last_free = true;
+
+	if (inst->nr_pending >= ARRAY_SIZE(inst->pending))
+		return false;
+
+	f = &inst->pending[inst->nr_pending];
+	f->width = width;
+	f->height = height;
+
+	if (inst->drc_crop_only) {
+		v4l2_m2m_for_each_dst_buf(inst->m2m_ctx, mb) {
+			struct iris_buffer *b = to_iris_buffer(&mb->vb);
+
+			if (b != buf && b->attr & (BUF_ATTR_QUEUED | BUF_ATTR_DEFERRED)) {
+				last_free = false;
+				break;
+			}
+		}
+	} else {
+		last_free = false;
+	}
+
+	if (last_free && iris_vdec_copy_frame(buf, f)) {
+		inst->nr_pending++;
+		buf->data_size = 0;
+		buf->flags |= V4L2_BUF_FLAG_LAST;
+		return false;
+	}
+
+	f->buf = buf;
+	f->data = NULL;
+	inst->nr_pending++;
+
+	return true;
+}
+
+void iris_vdec_save_pending(struct iris_inst *inst)
+{
+	u32 i, n = 0;
+
+	for (i = 0; i < inst->nr_pending; i++) {
+		struct iris_pending_frame *f = &inst->pending[i];
+
+		if (f->buf && !iris_vdec_copy_frame(f->buf, f))
+			continue;
+		inst->pending[n++] = *f;
+	}
+	inst->nr_pending = n;
+}
+
+void iris_vdec_free_pending(struct iris_inst *inst)
+{
+	u32 i;
+
+	for (i = 0; i < inst->nr_pending; i++) {
+		struct iris_pending_frame *f = &inst->pending[i];
+
+		if (f->buf) {
+			f->buf->flags |= V4L2_BUF_FLAG_ERROR;
+			iris_vb2_buffer_done(inst, f->buf);
+		}
+		kvfree(f->data);
+	}
+	inst->nr_pending = 0;
+}
+
+static void iris_vdec_return_last(struct iris_inst *inst, struct iris_buffer *buf)
+{
+	struct vb2_v4l2_buffer *vbuf = &buf->vb2;
+
+	buf->attr &= ~BUF_ATTR_DEFERRED;
+	v4l2_m2m_dst_buf_remove_by_buf(inst->m2m_ctx, vbuf);
+	vbuf->flags |= V4L2_BUF_FLAG_LAST;
+	vbuf->sequence = inst->sequence_cap++;
+	vbuf->field = V4L2_FIELD_NONE;
+	vb2_set_plane_payload(&vbuf->vb2_buf, 0, 0);
+	inst->crop_last = vbuf;
+	inst->last_buffer_dequeued = true;
+	v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
+}
+
+int iris_vdec_release_pending(struct iris_inst *inst)
+{
+	struct iris_buffer *dst;
+	int ret;
+
+	while (inst->nr_pending) {
+		struct iris_pending_frame *f = &inst->pending[0];
+
+		if ((f->width != inst->frame_width || f->height != inst->frame_height) &&
+		    iris_vdec_crop_fits(inst, f->width, f->height)) {
+			ret = iris_inst_change_sub_state(inst, 0, IRIS_INST_SUB_DRC |
+							 IRIS_INST_SUB_DRC_LAST);
+			if (ret)
+				return ret;
+			iris_vdec_crop_start(inst, f->width, f->height);
+			dst = iris_vdec_first_deferred(inst);
+			if (dst)
+				iris_vdec_return_last(inst, dst);
+			return 0;
+		}
+
+		if (f->buf) {
+			iris_vb2_buffer_done(inst, f->buf);
+		} else {
+			void *vaddr;
+
+			dst = iris_vdec_first_deferred(inst);
+			if (!dst || vb2_plane_size(&dst->vb2.vb2_buf, 0) < f->size)
+				return 0;
+
+			vaddr = vb2_plane_vaddr(&dst->vb2.vb2_buf, 0);
+			if (!vaddr)
+				return 0;
+
+			memcpy(vaddr, f->data, f->size);
+			kvfree(f->data);
+			dst->data_offset = 0;
+			dst->data_size = f->size;
+			dst->timestamp = f->timestamp;
+			dst->flags = f->flags;
+			dst->attr &= ~BUF_ATTR_DEFERRED;
+			iris_vb2_buffer_done(inst, dst);
+		}
+
+		inst->nr_pending--;
+		memmove(&inst->pending[0], &inst->pending[1],
+			inst->nr_pending * sizeof(inst->pending[0]));
+	}
+
+	return iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+}
+
 int iris_vdec_streamon_input(struct iris_inst *inst)
 {
 	int ret;
@@ -402,6 +610,19 @@ int iris_vdec_streamon_output(struct iris_inst *inst)
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
 	int ret;
 
+	if (inst->drc_crop_stopped) {
+		inst->drc_crop_stopped = false;
+		ret = iris_inst_state_change_streamon(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+		inst->last_buffer_dequeued = false;
+		ret = iris_inst_change_sub_state(inst, IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST |
+						 IRIS_INST_SUB_OUTPUT_PAUSE, 0);
+		if (ret)
+			return ret;
+		return iris_vdec_release_pending(inst);
+	}
+
 	ret = hfi_ops->session_set_config_params(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 	if (ret)
 		return ret;
@@ -453,11 +674,17 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 
 	q = v4l2_m2m_get_vq(inst->m2m_ctx, vb2->type);
 	if (!vb2_is_streaming(q) ||
-	    (buf->type == BUF_OUTPUT && inst->capture_setup_pending)) {
+	    (buf->type == BUF_OUTPUT &&
+	     (inst->capture_setup_pending || inst->drc_crop_only))) {
 		buf->attr |= BUF_ATTR_DEFERRED;
 		return 0;
 	}
 
+	if (buf->type == BUF_OUTPUT && inst->nr_pending) {
+		buf->attr |= BUF_ATTR_DEFERRED;
+		return iris_vdec_release_pending(inst);
+	}
+
 	if (buf->type == BUF_INPUT) {
 		cur_buf_ns = ktime_get_ns();
 
@@ -514,6 +741,23 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 		vb2_clear_last_buffer_dequeued(dst_vq);
 		clear_sub_state = IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
 
+		if (inst->drc_crop_only) {
+			inst->drc_crop_only = false;
+			inst->last_buffer_dequeued = false;
+			if (inst->crop_last &&
+			    inst->crop_last->vb2_buf.state == VB2_BUF_STATE_DONE) {
+				inst->crop_last->flags &= ~V4L2_BUF_FLAG_LAST;
+				inst->crop_last->flags |= V4L2_BUF_FLAG_ERROR;
+			}
+			inst->crop_last = NULL;
+
+			ret = iris_inst_change_sub_state(inst, clear_sub_state, 0);
+			if (ret)
+				return ret;
+
+			return iris_vdec_release_pending(inst);
+		}
+
 		if (inst->flush_responses_pending) {
 			ret = iris_wait_for_session_response(inst, true);
 			if (ret)
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.h b/drivers/media/platform/qcom/iris/iris_vdec.h
index ceb0d9133a5c..c1a186c85a09 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.h
+++ b/drivers/media/platform/qcom/iris/iris_vdec.h
@@ -15,6 +15,13 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f);
 int iris_vdec_validate_format(struct iris_inst *inst, u32 pixelformat);
 int iris_vdec_subscribe_event(struct iris_inst *inst, const struct v4l2_event_subscription *sub);
 void iris_vdec_src_change(struct iris_inst *inst);
+bool iris_vdec_crop_fits(struct iris_inst *inst, u32 width, u32 height);
+void iris_vdec_cancel_crop(struct iris_inst *inst);
+void iris_vdec_crop_start(struct iris_inst *inst, u32 width, u32 height);
+bool iris_vdec_hold_frame(struct iris_inst *inst, struct iris_buffer *buf, u32 width, u32 height);
+void iris_vdec_save_pending(struct iris_inst *inst);
+void iris_vdec_free_pending(struct iris_inst *inst);
+int iris_vdec_release_pending(struct iris_inst *inst);
 int iris_vdec_streamon_input(struct iris_inst *inst);
 int iris_vdec_streamon_output(struct iris_inst *inst);
 int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf);
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index efc2d9c4b895..dbc7ccccb048 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -310,6 +310,7 @@ int iris_close(struct file *filp)
 	vb2_streamoff(src_q, src_q->type);
 	mutex_lock(&inst->lock);
 	iris_session_close(inst);
+	iris_vdec_free_pending(inst);
 	iris_inst_change_state(inst, IRIS_INST_DEINIT);
 	iris_v4l2_fh_deinit(inst, filp);
 	iris_destroy_all_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);

-- 
2.47.3

