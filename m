Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126853;
	b=J3oOru3JRgCZ5I+9iI1iT1BQdpLZMP3FeSnQNtU+w0PorPo2x/SdMVuobpbejxGv5G3i
	 0lgjPG7wM4ndgyai4XqK46NoI3G/j/dAaIVH/gZWp9o+ijE39alYvsMR3nkLmgqgQfGdg
	 cHr7vSdE41+YTv4RN44NA2QvRQrHdTPzJ6GUcLqRr72kYMER8P4+19u+zC1dRMeSr9+il
	 xtHto9vZUyGLPP/+n5FWqKC2U7TUW9W23Im6qt4dtzCCBTEoN/r1RgW8BXLWJkIbVdLwV
	 RM971gxVi0/r9mDa05yJyIaFyNz3S05O2Y9aWUHD2uYbjyP/Ql91KjDZFU+Mo0mbalg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
	b=ZmneefVdN0BLWTHug4EPFyRpxB3pI95i+xCaKDEtwpbsU3feeiGtGhAIms4bXFxHPKhM
	 Z8OXeqqJWhsXt6mmWLRO4VnL24kDAshAW4jsNKEpRCOhxw+fcPk4mYYvqoyItEBe1e6wO
	 WEritbeZOJG0tfa2Z7UCB3Z3QjAiX5I0k5B56y8xzS+9CWCk2yGeErsY1BTHw4OKgB+Ms
	 QPcgkTULb7vQKyZaNP+aOmNp67QYuj61FSr7gHMEyF0r+ilf6uCvWFd+Ze93H6I4Pn2od
	 YZ2RJK08Uj55qcjKKCKcSwRY9IUHkvLeO23vmOxcCs5k/imdquSZwsVDxd9PBJyfNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lYO/7gBE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KLqe5U+g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DC5606A685
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86DC5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYO/7gBE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KLqe5U+g
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaGYC2221865
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=; b=lYO/7gBEK9vkp+3k
	PLfjIHTvglU5dyiPpRLS+xylQSW0Wr+ULlIjPyHuUTqaTUcY5swqAGIrUuEa5Mby
	uo0hbIO9da1+ETfo7kIr+k6JmtVQj2gFdOFWR74NVV2/l1AS2Fhoy2ScehhcYBC3
	TPP8Y55BDoTiX0XCVUIUY+qeK0wdjphkMdiA+Pw9CYuQjFJ/Bl757HCZ97Tw4enS
	4SIXJQLNORr3cDfMq+vGiIugXo+Kn/EvMIpimLOsFmihLj+TrlVySfmbheYabpWx
	oov33tHy9OrdL8ICgFNmc/SQhngMdIy27PloBLBKPvqJiZepY41F04EgmtZkUxNk
	X20+9Q==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhuf2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:11 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923c0d7e5edso35574276d6.0
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126851; x=1797731651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
        b=KLqe5U+g/9mlV3TVelMrZb/sxY3DiDfD+62u/qFVOGse1Zv3SxBzrClxuEGbFIs7gf
         QpT9TUIv9PtQH3msaq49XkEyeaeAdEXlw/5TOyB50YKzHzgZvbuMdilFUTTcdzDnJ/tj
         q5MCMW51Qacy7pfYVrPBiQjmSGvSQD/cA8FAiOVwpV1ki0o6YWmBj1puenOXmh9OY/Bc
         0b6f6aXOxpApxdNsGeQ8F2XAidsWbern952QYMZ3mqgQpOyhbkVr21MgyyfXaxhO5MYh
         rdRAp8LNp8kC1KBJFxX0++LqPfuO86WcCi9gJQilg1sj9gi7Q3/9GyFUE90xkRX4po4r
         QSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126851; x=1797731651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYA6dh0SfwSJYJDUfVodnoc6iE/oNgqh6sYsmBitjNM=;
        b=WIn3aplYaNUmRwT0vviL06OLuvMt6SwR4XJ8LlfgRkE85zrSJXARrT+XS1XfLyFe47
         MaoG929mKRSTCYctal0vUDThblKBdZeVMwUxO901WaXAiC9xJz8iDGQt8/k2n25yjWfb
         M9yax2n6S/aaBkTzDWu2+VHGd/i/G+NfRxbo6x/ZwUxxopx+HU7GfCl5lGugp/LtftXZ
         6d2cjy4ER/QbVcsjUYEiwxygdiW5uYDlNGdjSoE3EnqVxvThZNbivsEpeBdStGWgGIDC
         dgIY+OLBicMIe8YeuQVDyHo4zEL1qT9C37Wsg/yn2LKvGAy2GoKEpottxoZTgRWZOSC+
         tVuA==
X-Gm-Message-State: APuU4Z/GdbRbJLCFV/bMqxoAKjYHZjXFoCzocWd44zAAE5jXH2DfOQCu
	skz04N9P8eQQctKSmSoU8k0XRYiHPcR8oroFilMWYEbKZguSYqsGGhZFfG4meJOVcVjYzjmHrQP
	RkaiOn/l/oMsC5ePQJZ2pLgWpzrrhdJe1I5eFBoAN+/rkzdaaNIztllny7ETukQfmAg==
X-Gm-Gg: AZFdTZfHKCYzIo5I8SojFqtKIfdEYhi5m9oq04/eGAGBoADCemrKKt43shVHNQSYZOy
	xJBK7OIHq0sdejhVP331BlF5Q5Y8UlFKYK8ANYpi8nd/5QbRZk2BbAfADgKyLMvTYISVVSal4VS
	lkOxDf08FyM0AGCiTFDICkThecdwmH+y2HnWqfFeDc3AIkDmw4omXePTKgD7hMaTrSUyjAjYRlL
	obNOlC5VpyXTVU89YDqRpEsMynU9BIMMR+7zQAkZVwKeInPhSk968pu3yNUGLtBlKO/nn9R52Ok
	CcfLnWnEMuYhKybfe+r0WtaHdrzZhc0IKJGEIYctIJM4oKooGZ7b4XRWPvuSH2O+RvWebSWs88K
	KINP/rkiZLrhmUXBI1BEndMIxmPOvYUN6oyDM0SPUSqkf3P5vq6/opHN4Oaamk6JDEItxYKcHNQ
	J+zdaDkrDmNFExeQ2MG6cA7ijDKPcIpBpYBluJsI4S1nqVCJVZjJB3F4FlZXCplQ==
X-Received: by 2002:ae9:e517:0:b0:94b:4841:66b5 with SMTP id af79cd13be357-94b48417ad4mr126192185a.3.1797126850899;
        Sat, 12 Dec 2026 17:54:10 -0800 (PST)
X-Received: by 2002:ae9:e517:0:b0:94b:4841:66b5 with SMTP id af79cd13be357-94b48417ad4mr126189785a.3.1797126850403;
        Sat, 12 Dec 2026 17:54:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:53:54 +0200
Subject: [PATCH v3 01/15] media: iris: apply the capture buffer minimum in
 queue_setup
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
Message-Id: <20261213-iris-vp8-v3-1-5ad9bb1e08a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3776;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0TVVRqJHWA7Qocxo4Qmp04oB5voukhvipuZExoQhdsU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq0Fy3i57L1b17jh7lJXgnrgW2i+j6/yiw+O
 uAy4D9tiGCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36tAAKCRCLPIo+Aiko
 1dNYB/4tuzzDYv2a6sDKWpe9/bD6nO3NFxb2NpFtX5O/ZuXQDpIdncBk8hJ9h+K1Vd38pSJqCMe
 x5Cwl6HzF4i/pgeyBrTXcKMnlQenpWKo9OVDjFwN4RHCP5ttNSy3/DsAhkDduvy8r68PyfTjPmq
 rofOQzycErh/aOyjDjdRLjyPmHEKZSylBnMbKkZV27h/43Z5tH1rKmUN7wu0vtzyRGDmhgjtI4B
 jSWOzo01yUaL2k85auFJH4zg9tbzPcPTH5UygwysypCTJuZibvbIrYZNOB/oSWQoGdDG28iCbHf
 dxTBMZT7B7DQ4cLpVROV0eSino11KVlEIH8XpwrUG+ZRvq/N
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX1ZC48HcIDmDp
 4TuKdcp1vNHHkwfFSBhc3M3SAcuzoLGTPNi65nKxQWkaUsZ8Vl916XWuQhX61r6TDr7IU9LRr10
 gBrwF2quvF9lpysqZUvhlSmIE5F4/z+Tnd73OgxNpCP3P1IWPlaFtXQSPDexUiTuRqGnPrHMSjR
 xNGIEIvedS+GhkIyLc/YLGNtgTt277TEXdpKmEfB4/50Aux4rRWWfcwB8OUknMI3wtsv4FL1J3Q
 /xqlulfmMzQaUF2hVnbRvPIkTjMMsSDiMzqKJVrYsIaxmVKTBf87h04/X+btikzh1Qhr5NnvGqg
 CCu+A1JL8alnU8JlYsa+2mQE3ngk3blVBpGQNl/UMd8DqevHZnk4lWDdgs1cp+o4lxs0p++L8NB
 nKgnzUW2k3/FLjzhzuTEaQeoOidDPafYEObgqmMVf6LzpW1p4q36yRqq7VgQkux73tnF2mFh5bk
 h9XtIojqK4q+CKShd+A==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dfac3 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=-9yjMmHvulDaJydWnA4A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: Qum-leqG2jzAwHamuG0Np6-Sg_j3RH3B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX3WlFA4KIfW/s
 0m50SlimuYGgT0HfxRAtiuR9GwSFkJNhAAV8aut+uTpdg0Jmm6LU32ELIJA29Y8IcOcHtfIJY2q
 WtA/nuw63GsaBeO/KGfpIDFSPLQacoo=
X-Proofpoint-ORIG-GUID: Qum-leqG2jzAwHamuG0Np6-Sg_j3RH3B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Decoding a small VP8 stream with FFmpeg fails with -ENOMEM from the
first VIDIOC_REQBUFS on the capture queue. The sequence change handler
sets min_reqbufs_allocation on the capture queue from the firmware's
buffer count, but it runs from the HFI response path without the queue
lock. When the event arrives while REQBUFS is in progress, vb2 sizes the
request with the old minimum and then checks the allocation against the
new, larger one, and fails.

Leave min_reqbufs_allocation alone and raise the requested count to the
firmware minimum in queue_setup instead, which runs with the instance
lock held, the same lock the sequence change handler holds while it
updates that minimum.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 3 ---
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 3 ---
 drivers/media/platform/qcom/iris/iris_vb2.c               | 4 ++++
 3 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..a1167ce524ff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -32,7 +32,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	struct hfi_bit_depth *pixel_depth;
 	struct hfi_pic_struct *pic_struct;
 	struct hfi_framesize *frame_sz;
-	struct vb2_queue *dst_q;
 	struct v4l2_ctrl *ctrl;
 	u32 full_range, ptype;
 
@@ -162,8 +161,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
-	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
-	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 
 	if (event.bit_depth || !event.pic_struct) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1e6e..69d5f0639fae 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -532,7 +532,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	u32 video_signal_type_present_flag;
 	struct iris_core *core = inst->core;
 	u32 full_range, width, height;
-	struct vb2_queue *dst_q;
 	struct v4l2_ctrl *ctrl;
 
 	subsc_params = inst_hfi_gen2->src_subcr_params;
@@ -660,8 +659,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
-	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
-	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 }
 
 static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..2d5052782975 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -145,6 +145,10 @@ int iris_vb2_queue_setup(struct vb2_queue *q,
 			goto unlock;
 	}
 
+	if (inst->domain == DECODER && !V4L2_TYPE_IS_OUTPUT(q->type))
+		*num_buffers = clamp(*num_buffers, inst->buffers[BUF_OUTPUT].min_count,
+				     q->max_num_buffers);
+
 	*num_planes = 1;
 	sizes[0] = f->fmt.pix_mp.plane_fmt[0].sizeimage;
 

-- 
2.47.3

