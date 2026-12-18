Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594967;
	b=Nlffazw1JsA3lTnVOeQDTlDNjQ2yBmlizh1zB8+ZrRSC5E5/aOj6iV/Vn8EgJdJuBFYq
	 QvvZ/hw+wrxae6fxfhNDKJ557FOlYVvk7hwRXcq4fwU781xaN9K/ATuW434NYxztcHjai
	 /up+hibyz0Hdt8KZXZWym3szapwPK0iM/7lqj/+pYF2WqVi16uSnGpxUz6pQiwHhOonE5
	 Xr2n6x8EVfZ6TBZtv2us0/vcDNPh0TvfqWEm9VlSfabTmUNmPhEPxAMly/iUPiu1sDg36
	 /hdQ8uA7uQBbCPwLTXrj3EhC/jXNQSrworjKymRVKoYgw1RmNplGwCk6WKTXqO2VDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
	b=FS9de33Fo4RDid/OCSjamlIkkeLD50lisTWeJBgCEvSjpUTZYC6V4vJ4n4xpeD+KHqtq
	 8gVDaG287rdKboPb4nwxuDnptWmICnNwryyHyHVHqaw0c4YQ0zDBfZR5XgYenoE43sojt
	 Lc3pxHqYZ+k/fb6+ZTOQvfC7WINMB4V1YqnQGr5DLUcgZaPE5dUG4i+1gBAk7RVj6De8u
	 s2QmV8s/bz1I70scGiC4FXZs2+GqNxd3+68gmVi1wcd+piPyCTMQgYKE1/vN8S8nRSDPC
	 kktgukex42HhOn5JDULxmt1JDasFqyx+prvZZrACVnM5trAv18O3vWrKeDMapg8pPFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFfCRsAJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VLlQodA/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D803D606A6A7
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D803D606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFfCRsAJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLlQodA/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftTY2436784
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=; b=HFfCRsAJWb63YwVs
	5+CVgKSFfqh6lEnWwG9wsWg1/F0BA4fmISCXw+ZQ8o2xAeQxmImAetaMs1+jcPIh
	si6V1jtehIIJ+fU//37xXlNe8mDlZrU3QmbF03mvw21Rq5eMjOES7dT94hRO0f7O
	KUcwhaJV++i7H3ZdK1OZU43yazz8dGIQ55ZNGQdrW4SwNU1PE+6PG8E1CHQL8MAn
	C3FmPKr8DwBK1hM5PNnSNvpFZMi35aLeFJ+vr6s2sxPdN4J83Mz1LR4d/gCn4xvN
	ug8u8YT3u19NXuJ5/foaOv39QCWZspVWB0lbp9RnXGY6ZLUFxw8fNg/VZlI5PzDS
	oYS4wg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2f8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so392554185a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594965; x=1798199765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=VLlQodA/f9pYFf0POb9S+PR2gnvRvQHB14weJslNdqUyLsOz+E48L6OqFHn75Bx9Ks
         oPLifXnBVAEk9CsMtws8/7PE/PKt9MkFgT1R6IETWwgC2Bbo+taCjT2Oki7FqcC2QCjC
         sJSATw7iZaBgKrwdOO+wCxtJWUAgZMKyTnhjuVZ2sMx5RT0maQgkW/JRFPkSVjFzr0Sm
         BIl5t1DqxbN/F2Bf9ShYVKpz0gjjD9WxrH1fRDGUXxFpYyZs0H0Q/ToWRwRpOSL/doRV
         ak7KJgqTDFA2n40cGnJhd7if/b64mzUqlj0/PUerRU2vu+eZkrBauI5qIN7iuO1SCeEa
         hgog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594965; x=1798199765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=ja2iHt1wCEv2VhOp8/wcp6IZmpix2HROBeoRW14x2uF/8X54Uu7YPYKjm3sz2USHGg
         rJ8f69WEQOP49Ewpc6JlQApXn9PF10cNVszFwP5k9aajjVwaqxEf/4hI6BakjcMe3VVA
         6IMNbXMXzTv34UMZSvYRdHYHcJ+ru6tM7jxhpzaf0/vVTSatmKH/4YnkLu27i8Hdc+8p
         gGBXlhm8XKDA/2fiwKJRNtw0IRimd+wwYRO7wcRY8au9i7o4EmrhpQDtEK026hH3AqFO
         389KUYLhvbsL8TPsmK7Wklzs1MscvSswbSp6LCZ4v4Ju5Sr8gDtlp+feHJjTrQGBE4dW
         fpGg==
X-Gm-Message-State: AB4q+uF7/mtYwStLiHtzliSqk48pMWIfLnMsHSIVS4thSwxmkcRY/aix
	AZtfcZeWyDLvts5RmP64VmVBpth4Gu1Qm67jCBv6T8TJxrqvkIc/RFUgyF3jnTEiUZ5G/8OSaW1
	uffG7XAD+39hHScHxflrKHmH+ykD7ahEP7m387vwDdPLwHYreOvdAJ90vXP+kaKN57Q==
X-Gm-Gg: AZFdTZf9SkNpJINClolpdJzKvuGnPrqXexR0bWmswHwaFKuy2v9uJYv4ah007+qdvrY
	p+coTWUv3/zIYuWSA9EFAsY8Z2vdcky+y36T6vabRNQnwINkm6SllEkl5vwvfEPe2s9VP+n7vdv
	/K14GAGgBHcaBSORFt/Om8TKKlrzUmBsGRfBPak5pQCgUWNFSKqagwT25N9adntY6yjIGAVEjmd
	/Nxz4gmtMlMRwpNM2beNBSpP4TTouAaRxAQCSneSzdGZtnmyA1IruV+7MzUWBzhOyCdTT0TSOYQ
	aGxD3FzdrJCJHDFAGDd2XjNVKFX1U/4tGZmkxNDVKadINPtE1KmwvvGIe9VI4x+knDOU1ElEs7e
	jSSNQesi9v7hvGQs5U7h4V8GLf7HEIKwQ2R6nGjIzBvh6mlaCR5AaZ31oJN67PvoQeYEF84PPeY
	nfjW9C6GIgv6HTevIvI8aeazctF4OAzfKbZLNM+DlFBQGDWVWS5diHhhPOnCD4i7zkZ8ydusFH
X-Received: by 2002:a05:620a:4116:b0:93f:309a:ba5 with SMTP id af79cd13be357-94f126cba96mr1042129885a.47.1797594965332;
        Fri, 18 Dec 2026 03:56:05 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:93f:309a:ba5 with SMTP id af79cd13be357-94f126cba96mr1042126785a.47.1797594964866;
        Fri, 18 Dec 2026 03:56:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:33 +0200
Subject: [PATCH v2 10/26] media: iris: send a single CONTINUE when resuming
 a Gen1 decoder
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
Message-Id: <20261218-iris-gen1-fixes-v2-10-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=07BnadAV6Y+IlYM5WeoCCwLQeyY0OLYIixOq9nTf5lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR82msEA5PgeyoIFG+FdGUJ20IL2F1f1TzTMM
 GMKWhabavWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNgAKCRCLPIo+Aiko
 1TUTB/9bdvLxizjpwAlJ9vOMGrFvmcnup92vK+aXLouZYG9AnVGPIyeX19dybMkfRsH2d+Bw2bd
 LJkwi9bdvRHWvZRJwY23C7Nr70jCALGbVo0RTFfgDHuItnUwlQUaQutgjUHuQvodbFdFU2797yO
 kO+1FAma1gj68WnXTYCtMhPOKvW/rd+X6BqoG250wSLZFHwxW1GdVqBE5RnWFeKRp9Kqxvl8Jg/
 4nwF1zyln591g5o8f9u/zbQDCEhQYsIgvzQJSoHWaFBjtk2p0JparnyCnrMeKmRRm/fR8fqS4gM
 yW3aiDVwmugIHPZ7bfqKi65QSsaxaYYG+j1NkqRLWDwrA0OZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251f56 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zJuAT-UckmbXj4dmLa8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX2e9tFA7m5QEA
 15StbOWwhvDOW3CnkQ28xtIFtuhBWGD/AYitL7ZN+GJ2BX4+1a9Meh2mkAAN7ZSX4s59I8WoqQE
 xM4feCZk+IxH8dS59JMnPdzdi89BwVJzW2iTEs4CuGvEFQDmVblSxS0svPs7VXuc1I90I3zYOHS
 lFL67w4t7piWmHfdb/EGxqZJicZmtRvIlewKlxYP3jIQ6CX82e/XXUlrrPgFJ4hhxm3SVHtzWuG
 MqW7+xtEUKq4Fm5ZqrQCXENLtMHaeozgZHHhpZFVje4RtjNbNUYEboXKQFf7EuAvw7p+zHRudoX
 2sLLB/Lr6EJbxARWxrYqxzed0uRoo8oolNJipms+tOXOudr9Py8udM/PcnB5Q8xCTWtIedk7NrV
 Sq+j9keVFb7fb4mjtAEHX8nR9VM+de0JGi/w1JBXemf9Xfp8jcTjh66Q0nzbbIa2DoBMWfxn3Dt
 IdLxImdgk/yN6T6orHg==
X-Proofpoint-ORIG-GUID: Z-jhRs9YRVsZQPD7dOVkCHxfLoUNDf6V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX2zo8XwX8sKxP
 FsL39H8O1/greYi+4+Csb2L2jzcpBwSPpQVmsSiblMINaBUvL0ME/Q3c3EV7ImOa9MObkFwNg3i
 CX2CE8GHegbXJZnDMW8qPp5Ak1+lftk=
X-Proofpoint-GUID: Z-jhRs9YRVsZQPD7dOVkCHxfLoUNDf6V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

When a client acknowledges a resolution change with V4L2_DEC_CMD_START
instead of restarting the capture queue, as FFmpeg does when the new
format matches the old one, iris_vdec_start_cmd() resumes both the input
and the output side. Gen1 has no per-port resume, so each call sends
another SESSION_CONTINUE for the same pause, and the second one reaches
a session that is already decoding. The SC7280 firmware rejects it with
HFI_ERR_SESSION_INSUFFICIENT_RESOURCES.

A Gen1 session is paused and resumed as a whole, so send CONTINUE only
for the input side and make the capture-side resume a no-op.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 3b006c7d51c4..f26a68973eff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -277,6 +277,9 @@ static int iris_hfi_gen1_session_continue(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_pkt packet;
 
+	if (plane != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return 0;
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_CONTINUE);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3

