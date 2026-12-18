Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594995;
	b=zQhIWZZuETovGqWHx9YgZxPsOgy/WJFdD7Q9DcU++mvSJD8Unk5gOJo5kwon+xXaXv6q
	 r8hgWTULK/5n0cJZXpguXrPGoZVb+IyLf1Tm81HFuSVFeIZD16EBvIblj3H4SQNAGGkLd
	 gAoNEX2KQd3gzi0VxP28L59O1N/GdOPk3X367MOF+XcbG2MmwjKXohhHREShfFqhiooKd
	 3w4hw7aP/is1h/VwERNdEnIDjG/g/HJY73Xx7H0dUsbeACYO0sGn9TMueZUHOYGyIgAwy
	 3pdBXa9rkIIDqxZwSs4A3i83LDGa7DP/T/tKaT9GKEGdexBjJv0uakm2TZvZysaeUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
	b=MAbaZ3mZ8eQdTWsxvhfTAORuQBx2Yr30uq8cQ3McUF2jf7T+1VgdPT7+9Xb14YYQPKB1
	 QLoKEQcwkjzWXfPWS0NKb1h0djEj+aLDAXiRLtUvczq4Q/iBCskJQdRWEq/PQOqqWBurp
	 cegiER+4aVMLNVoVHGbMUVsGTq4dcxGSqhoY61AVYUQdLuH4F7gMwmP0y9XeyP6fAWx1o
	 WlcqKS3AjfuYG+mQaZkvfQXhopVG7CY8/weYiqxeA0cgFofYhNrVT9Ees46aJ/B8EhdvL
	 HJmrn363K1LHrhNjCPH+e8upUrLDrlNeuStGGpw90PrgUY0wOxPFuDCPjqiTXJeck3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjnbYbrU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDXbH88g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2611A606A6AC
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2611A606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjnbYbrU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDXbH88g
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdS7471301
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=; b=pjnbYbrUBa/JMfNc
	XSMq0QNtZON7s71/f4AEy1dMMTrSj7AHT1r1rl3MCIp6nu+wamEAQL/0iAEI5UuP
	iSZ/LXkQ668H8KznBlLRQnCG5CjQOEwocvDt7E8M/n/uap15fyGCf6VIC79jgikg
	wqxGxnV+STGS5BWp4t9N3A/KvmCbNwa9IK+FNWXNnmuqhbcAZhKIksEa/t3lE4de
	3zn+IkYBHCJdDU3BXbWjdXyG/vo+XqzCL3Q/W/NgXdgtF3GApFMYEz+KeqANdb2I
	+4hJP8nkmIMv4NI0CJOHH6TK1MQc0+SUOuv8iCjGNy0Ep58XgyKYI93fUXqi6LWE
	aMDcMg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9tfj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso176736585a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594994; x=1798199794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
        b=YDXbH88gjWb/hoyGs7HQ/0LvR8OINGU8uONhPgtq8LTUpB7u0MeG5N8oOKEUuhLg6J
         n1WbMVMK6XbMDNWDHV8ZdGqRoARMcBWb3RKRkG8Ux28PMrsYjV7MBZC5Z+WVxX2ANeSt
         Qo8zEjJy/Hv1rQiy1u+sgS9Y/bylB88Txatrrq7Xzo2VcIoGb1XAXvQeNQ0bu/w8dqPp
         Rc6ma6et8E2fDtuk2Q8kuc4euTmbe3nDOVbPjSY6OOUd4G/fy7YUYCGCFjr/3HzGZP2K
         vhiKwVkrIVu9XWppbERKNVuwK7IvBVDDq5iPKJJB8KCbCa2LeF74CtU4hdAZEZ/ot5Xx
         AAYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594994; x=1798199794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kCx/Vm8nrxQB+EIDU7cpF4/xFnjWvMCDiwdZDf9f0x0=;
        b=dabwTvQocy/A8pT2Yww2igM5ya+iwvv76sNQWmaI9EU6VRqopJ7I3vRgMzvh1gfABl
         RXZf6fQI5FQoHrdNWBBwomnSE10Dbc1f//P4JDlNMcAk0HAf37hSF7oaW9ZbLiFO1nRY
         awLRTVQ1G16fZBOXRyRSZkziZzHDEs+yHcMpXngogjjK2JAqh8IEIBXkInwFiBw9MRXH
         2ucm1CcmNti94++2F3QtYo6IArCziWg9l6wc7zei6SSF8O59JBpTQCidlqe/++P3JJRX
         w2MlE70SANWRReY7DdqR21UmIPTZ7d8ba8PcT+g4ytwJwnohmTe2poFK+KtOw+KwbHCZ
         KCvA==
X-Gm-Message-State: AB4q+uF7WRgsJ+2G2vwiT79QxktqaJBuLN8aqGVQT1lB1kIxtZS+QIeS
	tBctOjDLifkDjKnhzz5+YhFjt8WTuQ7bX5PYdTaParSQojdyxeGOgIOj9/PeU3vGN6nRJprzEeL
	TczzsA827F8+5dY53o/RW/ZFaGx8bCRREt6CQQhiQxi6vjUBi7iCKcsm5CUpMeUsUlw==
X-Gm-Gg: AZFdTZf9h9bUeI4O5k+QAM7ukoV+sKbcP+df3XM9WoY/YVqdN42CrgkCQsxQHYEH3D7
	hs+NRqJp4dYsbqb9CjOwZO6Uy1LVnlY66+XryXGyJABgnXIvDb5IyXfWC/dtq9tgme0chVGaaCT
	5vUUy3n1/oFPniRJHxmW38HLinUQ5//r5m2NetZHhyPF5x4hW3utlKsH/peWHYlcVnYop0oFyJw
	YoSXvnYt3yOt1UkalCdxwQIDi13EzyhLw5Jjc+G+FWXUvO9wzaCpNyW9CAIYMluPdvCWQ/MEdhS
	tAYkql8wZFjwlntMYjukmfnF9o0E83++5vGupVUz+LicuNMDx2KM9Ep4dPROrM+nrj0TpcDEHIk
	p7Yo0m188S53TMCoZGcotPl4GCjifeSQ7S/EIDk8kTwdfHN5qdlVTgZDatj4VUAS52/NlbApLEJ
	J2MBsAzcM6r0Cic+qelIz5cTzpaLL+D0gVXkNrF2s468r6rzsYNMB/JEjt5CdNSd3cPzy1Juvm
X-Received: by 2002:a05:620a:7084:b0:94a:7620:2b91 with SMTP id af79cd13be357-94e6e00589bmr1193895385a.34.1797594993587;
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
X-Received: by 2002:a05:620a:7084:b0:94a:7620:2b91 with SMTP id af79cd13be357-94e6e00589bmr1193892685a.34.1797594993090;
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:46 +0200
Subject: [PATCH v2 23/26] media: iris: release internal buffers before
 ending a Gen1 session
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
Message-Id: <20261218-iris-gen1-fixes-v2-23-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5719;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=iFGgjEbMvNFeNDtwk2qmZRw/Mb+HAzVXwwtpDi0AhVg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR89Y4Uppe16+cBEkHbJ1n+yjib0izL7mpUXd
 xRk1h9QQLSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPQAKCRCLPIo+Aiko
 1WE9B/4qXyvVESgvV53bMp1yNCVc5aWnH8bErxbn5u9EwIVpS7L+NBBTAMmWKglFf0wxvkDSLZp
 ed4HpRTObeG4yHEEIv8G/GkMMuk6RfLfSynE4l4NsXUyQoSCsfWWNdIu1S9/tR0K/liHyhPjr6S
 YKQCJAV62eaiJQSS5tppkq5WEs1d/3LZ3c9dnQYoIwCQ5ChPIJYaPDdSAb4lJ6lsSya15JxBED6
 cPnRe+pdNHrZmgXMDEBXkkZgiiRY40u6LEUsIIY23HtUW3HknN1gbLHe4hyv/jK+5J0/EkrYYkf
 j428enppNuKLzs56ioqh7uIprHHNn4RIeIZrj99q7czOzoev
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX4iTHufoJioh9
 +8ikZJyT6mMILxN1AoqV6ExFlj9UvdwE6Oz+fq/837oj/AfK0KyNbKmn3OPacLkgwh9agPrtUes
 wsjW6PXYGE03YKGfc7cNxkWx8U3+P1U=
X-Proofpoint-GUID: W50wIH4kV_0BtetwFfKASrq23EJfhSbe
X-Proofpoint-ORIG-GUID: W50wIH4kV_0BtetwFfKASrq23EJfhSbe
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251f72 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=vxPBB8VmUKHOYRW0FwwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzIJVCv9eosqV
 nn0RGzW1Oc+o8K69lTl+aGoPixIFneS1ApnZkhEA1xUwgKMF8XDsJ/4apgnFv3qcJmJ5+UFQU6a
 ofiKJCw+jHzwu32qq/78otJ0osmTITkVDgpI89PidixvlJZZ5XhetGLaS6oAOkMFXgTzERaAHud
 7PKf073YAefsUQy1MODg+izB76ztFJlxP2pFhrp4PC38e4UlsxLzkMdM9zl+sqesDbd6mcFwLOk
 jO2kpTJjLUhp787R3tcoTS9UQNa7FXQtUtDJnIHNrkA0IIM8/8LiJgtrGu7umrsGx/JGbicoZcs
 ImLQIxzgx6BDmuVmwJTcjW4/LVVRmOgc5sjqiNiZ9smb8x8i3JhdSb25r7HlDundaU3vFaEtTZy
 TZFp7oWSDfPvZes4u2Y7NoCIzPFxM8xJdnxjGbZVE4EJx2zKnu6WXE5qksqO8lMigrC1IhQuBSy
 FHtw5aj0JZSMrrvNs5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

When a Gen1 session is closed, the driver sends SYS_SESSION_END and then
frees the scratch and persist buffers it registered with SET_BUFFERS,
without ever releasing them to the firmware. The firmware is left with
references to memory the driver has already unmapped and reuses for the
next sessions.

Release every internal buffer the firmware still holds before ending
the session, as the venus driver does on the same firmware. A failed
release must not keep the other buffers from being released.

The release waits for the firmware with the instance lock dropped, so
another thread can free the next buffer in the list meanwhile. Look the
next one up again after each release. Also re-arm the completion for each
command, so that a late response to an earlier one isn't taken for the
answer, and keep a buffer the firmware refused to release until the
session has ended.

Fixes: 73702f45db81 ("media: iris: allocate, initialize and queue internal buffers")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     | 38 ++++++++++++++++++----
 drivers/media/platform/qcom/iris/iris_buffer.h     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  8 ++++-
 3 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 6137666ed7d7..fb406bf4ea11 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -743,19 +743,27 @@ int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane)
 	return iris_destroy_internal_buffers(inst, plane, false);
 }
 
+static struct iris_buffer *iris_next_queued_buffer(struct iris_buffers *buffers)
+{
+	struct iris_buffer *buffer;
+
+	list_for_each_entry(buffer, &buffers->list, list)
+		if (buffer->attr & BUF_ATTR_QUEUED && !(buffer->attr & BUF_ATTR_PENDING_RELEASE))
+			return buffer;
+
+	return NULL;
+}
+
 static int iris_release_internal_buffers(struct iris_inst *inst,
 					 enum iris_buffer_type buffer_type)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
 	struct iris_buffers *buffers = &inst->buffers[buffer_type];
-	struct iris_buffer *buffer, *next;
+	struct iris_buffer *buffer;
 	int ret;
 
-	list_for_each_entry_safe(buffer, next, &buffers->list, list) {
-		if (buffer->attr & BUF_ATTR_PENDING_RELEASE)
-			continue;
-		if (!(buffer->attr & BUF_ATTR_QUEUED))
-			continue;
+	/* the release may drop inst->lock, so start over for every buffer */
+	while ((buffer = iris_next_queued_buffer(buffers))) {
 		buffer->attr |= BUF_ATTR_PENDING_RELEASE;
 		ret = hfi_ops->session_release_buf(inst, buffer);
 		if (ret) {
@@ -767,6 +775,24 @@ static int iris_release_internal_buffers(struct iris_inst *inst,
 	return 0;
 }
 
+void iris_release_queued_internal_buffers(struct iris_inst *inst)
+{
+	const u32 planes[] = { V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
+			       V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE };
+	const u32 *internal_buf_type;
+	u32 i, j, internal_buffer_count;
+
+	for (i = 0; i < ARRAY_SIZE(planes); i++) {
+		iris_get_int_buf_tbl(inst, planes[i], &internal_buf_type,
+				     &internal_buffer_count);
+
+		for (j = 0; j < internal_buffer_count; j++)
+			iris_release_internal_buffers(inst, internal_buf_type[j]);
+	}
+
+	iris_release_internal_buffers(inst, inst->domain == DECODER ? BUF_PERSIST : BUF_ARP);
+}
+
 static int iris_release_input_internal_buffers(struct iris_inst *inst)
 {
 	const u32 *internal_buf_type;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index cf6e27f79f7d..3fb8f4e78a8f 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -118,6 +118,7 @@ int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffe
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
 void iris_retire_dpb(struct iris_inst *inst, struct iris_buffer *buffer);
 void iris_free_retired_dpbs(struct iris_inst *inst);
+void iris_release_queued_internal_buffers(struct iris_inst *inst);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_alloc_and_queue_persist_bufs(struct iris_inst *inst, enum iris_buffer_type buf_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index c540323d00f0..df497e60dcb5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -143,6 +143,10 @@ static int iris_hfi_gen1_session_close(struct iris_inst *inst)
 {
 	struct hfi_session_pkt packet;
 
+	iris_release_queued_internal_buffers(inst);
+
+	reinit_completion(&inst->completion);
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SYS_SESSION_END);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
@@ -451,12 +455,14 @@ static int iris_hfi_gen1_session_unset_buffers(struct iris_inst *inst, struct ir
 	pkt->response_req = true;
 	pkt->buffer_type = buffer_type;
 
+	reinit_completion(&inst->completion);
+
 	ret = iris_hfi_queue_cmd_write(inst, pkt, pkt->shdr.hdr.size);
 	if (ret)
 		goto exit;
 
 	ret = iris_wait_for_session_response(inst, false);
-	if (!ret)
+	if (!ret && inst->state != IRIS_INST_ERROR)
 		iris_destroy_internal_buffer(inst, buf);
 
 exit:

-- 
2.47.3

