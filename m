Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408703;
	b=czTG1yxTC2qmJb4drRg/BjUjNgf59Si3aR06Ro/1LcsdqDC9rfpPPKIZampilyzHaX7Z
	 3v9Tf6G3ZXLqcNsAmQ1dsJpykQNzYloxIHCh/sSR8MYQmulCXEApXIEXSTO77qEgT/VtP
	 +kuGIvpq4OjFCFbp4CQIuRbyyziWd/eMq7F/W22fDYB3lHwu7YQt9Zsqevx/tjQZaqusS
	 X0brN80OmPtFWTVGS0RUj/HlTyZlW2vOuF+Ao+8LThHMseUCROi2TI9/HlabyKnVykK6M
	 wkI3UE4uLjDCQM9cA8aJaRxRizt3iv6xPDSnTprHYCn6xDRTVIbl7GaUnoJ79unNIsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/cWw36Zb4j3v7i/pEgLov1tVZdQqFI+/wXoeRqDjfmM=;
	b=CC1EONxelYz7ZnyNAi29PytvMHcf9Bu5zj/VsTIQSFm6tDE7bXL09sr7P2ZeY/UTDkJK
	 4VLA6aD8e47RK3DDznmPVJOY+x29SLdMIhJ2f0MSCxboEoVJGdJ9zHA+MF2izTUz4/y17
	 htU+b6jwW2zffo7UEHFTAmmAer2zzfKPmBdn1mcUw/7tf51UBgJ6tTp2G7AxhCg504BXC
	 yi9UMPT4pDmgql6GoZ4ORkmo7pI9pVBY1VZPf7Ku3bv8+50kSyiVW9w4goELqc6xSGcsV
	 GwMe6gtKWVAti5lDICYSfZAjI1L/Gl0LAmCr7NFBqUOhGBHJii++8XZOMKBkmB/28lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQhOehdu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFi10XSm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B276606A681
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 18:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B276606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQhOehdu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFi10XSm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6d8A3199729
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 18:25:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/cWw36Zb4j3v7i/pEgLov1tVZdQqFI+/wXoeRqDjfmM=; b=UQhOehduXRcRfsR4
	vapxYxamV2IAJnFM7aZgVBVg3gJrVhLFM1I2lkPuPTtOJp92JNfkpCOlQBpDgiG/
	PwF9iHHtix70wELkQhvpAHdsnxaHe+dQMNZYMdS/zeWfXQdlR0egnDkzsGe061r/
	zXYcN27wNJIG7CHgcC5fPFjlNK3AI3BXmnDFNe82jENeY3aAATTcYq155ygV/tO4
	o+HnDgz4+opNBIrmoqvik6n0+JKPAQHayCMhffbbuooxY/2xpKVFack3BDzXgYYm
	x6D0MC+HPRQKWGXS/ZsxqcZAs8MU4tsQHV1tOpsC8/IQ3bu/JX6x7brpCjZdIljZ
	flDrZw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8njett-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:25:01 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d9a3a6edso27414876d6.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 10:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408701; x=1797013501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/cWw36Zb4j3v7i/pEgLov1tVZdQqFI+/wXoeRqDjfmM=;
        b=eFi10XSmzaRSWfxkjLRei8+I9yog3jijomvZGPnf5vqVA1Gxw8yVe1mGMNq1OuH/G/
         oU4JWM9GfNCGtwqeMr167yXBQ4ZhsgUfhY+FTsatyyhwXE2nQcC0MkB1mXK02W20Vt0w
         JV+MFp0xTt3Z126YKYN/mIRXsK2H7asgq6oUID63aVBbfEWlWRz3BWJAKSjuzBNvRakL
         OTiaFC1PAqF8pXrbO0UCbgoq4xhwrvDrmUPLYkPaKOPKrX2r1+gVCOEFICOw4D7aWR3T
         bo+YlRf+uo3l4bvulclYHEkEIZWkSEoFprDTEmPBvIa30MgV9B5ioj6PBS15VCaHx8Ic
         InOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408701; x=1797013501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cWw36Zb4j3v7i/pEgLov1tVZdQqFI+/wXoeRqDjfmM=;
        b=cH67Y0iagsg5I+2+lwhOyLPDKdo5OZbtPE8Ciku1esMUE6c6uxvG9KTAa2G6JAOJIu
         KBPjudKkAvrH46NNbvRhHlCODE9/WtVxmjgYmJcPq+lb6iXWfAi7SZUyOMoLVZtJb4rF
         tMyDMq/jcBRKulVN7+/7zwIKHyEvEkpgIxhgacFSkEWr8JSlitygBDCHkks5QvUrutSg
         XTG2iHTPxz9O05/coMsSCJkDx9AVHoJyyshxliLo4CrSLmfwylnERKbEaBGsBb1Sll2D
         60etPtHLqIcicIHzNOpm9pweLF19Cet3O7ULt19a18qghPcruSYyMEZUDotJlgvCeY3L
         +n1g==
X-Gm-Message-State: APuU4Z8j0LWRTshgouDbvQg71brGtB25HHQ28Uwp6wDGa5PF6IyWKKYS
	HGxapU0rlyDYplAy4uO3BuJnoEL6i8bhpaBYEyvx2OI2HTOP/zSdFMz4hemM81ydsQwbe9tCVCO
	1awRLF3TdyCfPzojrj5FMUCu6b//jL4En+vauOvNXms9OFiR4g0sn/t6hLiLeS97lZg==
X-Gm-Gg: AZFdTZf4DHAAmwT8IhaIBX9X4lvt8fBEzG0IZOCNXkvhpO2IRpgIXClh1O9MNR8nlAx
	bSlII+3tX1LGH21FrdzP8+E+sV7ExyX1/DkbcStoCrF6DJL/wT/iqkufhROrdPteKwhziA3hAOJ
	W6kV9dr90yFPOoonVwrKcnRkJAFaWE1/6KzT/cMDeXS6nsD7Y6pjDiY4dNTyX3pJy+j5t6AbdL9
	WFzCbmmCnjwxu+wWWkx78N1ITGvaaxC3tlyjNPuT9LWkIS3R1IC+AjhTZ4mae8Yc0ReH+dJJxt8
	eQN0sE5kNmnsER5rGPfl13J0e+4gGln6//b0CUyNb48fH+ttBlEacXyUn+paFSgr884F+shvGo1
	5ILnmCIrj8MCy1V2AL+VhS1w0UG5zt1ragUN9kMFdKvYFbkld1JL6rmSCM5IhOyYtXBazxO9eVe
	em4W9wo7VnkkbVGVAAv7iI7v1OoAstJZjnEQFT4JwsjpELNeGGDBMUkvFMG9+oXQ==
X-Received: by 2002:a05:620a:6f06:b0:949:8bd3:544d with SMTP id af79cd13be357-94a82ddac9cmr400501185a.58.1796408700921;
        Fri, 04 Dec 2026 10:25:00 -0800 (PST)
X-Received: by 2002:a05:620a:6f06:b0:949:8bd3:544d with SMTP id af79cd13be357-94a82ddac9cmr400495485a.58.1796408700337;
        Fri, 04 Dec 2026 10:25:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:24:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:42 +0200
Subject: [PATCH v2 01/13] media: iris: apply the capture buffer minimum in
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
Message-Id: <20261204-iris-vp8-v2-1-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3717;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9VrUCj5i2tt85d2DsR+SljZxlZX9pm5QqJ9s6rFNdeU=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Ywa1H6vIZzB46VCEqLdN/itzhWm9nl5LB+l7FTaUetE
 9PbE8adjMYsDIxcDLJiiiw+BS1TYzYlh33YMbUeZhArE8gUBi5OAZiIXTf7/9TIuArHjeyhXelp
 dkmWhxnyH8Z4NPN67HUtf68bcFF82pfstl05krc7P5RKm3DxWolHiCQwivO82qPktXej00KJdpF
 DTqJuDz022r9st2n578Ro8S1UKOzXPGVpq2aJ20vV9OZUFx4M9dzD7cXzxeHYrV1MZq9DJb5+kN
 +WvvfDdD3OMA3J21/8L0+sUVx0KHrTgbKTOtMDQ7cftrL6q1zhdOOJrJxe9rfF1xUyGSOEMkROn
 w9rPOvTekRVsWCLCtd7npgJR/R+V75MWj01tGZNkv3bN+/2KTAl5nhVnLsn/zzuhNQyh931hxbl
 KzakL70RzHdtzruXl1bH/5ztdyXoe1mxW0leT+sDO1sA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: sZ_krGpqMLcDN7z6RcDOqn3tYbOgdWvh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX6ca7hPHrZYPR
 TRYmrdaAyE1VvLUkawNOrj5RNPPZyyMHJt9bl2lnbH+TogcIUg36ro2uLoz8QrT0OiRviHlRO2W
 kYgHQMKPNRN4/lbNk2AuNhh+ircrBPo=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b13057d cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=-9yjMmHvulDaJydWnA4A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX/9FxfidIviLJ
 rWUq31QYFnjdqlJaHvzBSR3rDrYcjtCjll4apT+KEXsGzS51PiTiOOY5qXQJz7lW/hMgMFxsWXH
 F4liCaexsgksRl6PREQiu8S0rRNwx55vfOemth0Dq/9uiDq6v7mAG2MtVhTh2aAgKQVjHNa14Pk
 Ye3RER15CnklDGCanBgIFlwII4j6mWeB/qMa7RjMbJpnc5dLjZtpALfu+chPAOLZXGugDE1zRXw
 rxh3tzKpfBjf/RTA+BuBXtGMFmoyeylwcqu24zA8sqKdD0eNL4VOGiuc5NXQL9Gsyx4B7gdoGhY
 Q8bvL1W9gkZzmlYtIzTSkPY++7/Xy4kZlLF0wBTf5EvgVUCCAxfR6WJ05v8UykfhPM5kqR2xtdF
 J12v9evXtlW1RcEy3gm9iUi4V3vAed7Rpo5V17CDpmDEvazxY69dsSmwGby4R9qEvr+GB2E14J2
 oy6bg9VKraUBt+lpvlg==
X-Proofpoint-GUID: sZ_krGpqMLcDN7z6RcDOqn3tYbOgdWvh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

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

