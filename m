Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594990;
	b=4Kln7TRflhyrzDRXLLh2H6H1YhlDWLnHl7VRTTSpXNm77qBozu8JsQWh8ja8zQ0WCqiX
	 rsb0s9psXzUA4oKfGyYlZsylryZR6Fh9WM9pI5b9qKWs6IKa5HpZo42dfCULGfh9Lhg3+
	 YrJJ54mMbBZIziiC5+8q+kFW9fTHSVAL5QD9ja4uMyvo6cXjaccuMduhd2AOAyUT76p44
	 mVCop30G/gF19mYIuxLiM2GgbMcM6qPmTpOtFSvFXwr4zgZuyWgah0cey/gcOY+FEVKPU
	 tzqv4qz3nVNrlC3ewv4jy6fKNPG0+EDPI0e2H2NgXMThqE8mpeVWAFMsnkA4h38q34Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E4oQWSIwU7jk9CQaz79VES2A2UzDy5WWLZB1zufsgIA=;
	b=WwWSZHKSAWIBga352tSof6gBtqpK18gWoC43JTXMLzDf/l6lT0tATqDYr/VkNeFrH37S
	 DLIU9McHlbtXtAznkaL3E10aolEvB8RyLLPBh145wA0gcfv24IY+O73YFrSZxmvmDHDtR
	 Xe/Gddq2SdCtw3bUi0MCXCoHDMDrx6yjAGanL7imrJaOmiVwu9uXv+5ZJ005FAC4wzXGa
	 wQ5vpvTqHve8cPvgQLhk4rkBKO7ndzCP5fvxZf+wg1RfpxC4cJGDhTIKyJmEMqpOfYEh9
	 cIaMrAyNtbOAWpSEcIlrcgcjdTyQ+UfDX6/BvS4vkanQZjBYJgU2ZhfrEc9FM9KZ1RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iJ17PNZw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IwBNmKUM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0737760A381C
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0737760A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iJ17PNZw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IwBNmKUM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6aj173565
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E4oQWSIwU7jk9CQaz79VES2A2UzDy5WWLZB1zufsgIA=; b=iJ17PNZwWOBx/d/6
	CuIiNg1CpktDPNmvKHofj1oxkAFL2Ef9O5fM9m861hMSf/kwy8c75SQwWbQWEdC3
	VXjrt1V5bEsMwK7c3ZRLV5juAXsKc47C+loZ7uRLJ3DAXRjcV1sbCyyEY6kk2Bb5
	eVOvPOcUhxPagcCXGG1jC1293rmJd5UNURwGTHalHbic8pBdJQKzfd61KDNKmU7E
	ZNPl2vQz7VGM5uSCR1cXSO9LTyBrbtFK0MRU1v5l5BUlHWOUalJgptbQfRjaeNgZ
	nFZ9C14HApnVQVvuFcFcnwckIhp9qqTqbaoO0FLreQ3MEqY6LP8JoM9fUXCI15D9
	n2AbRQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmjd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so415905785a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594988; x=1798199788; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E4oQWSIwU7jk9CQaz79VES2A2UzDy5WWLZB1zufsgIA=;
        b=IwBNmKUM7+jjta6dNPUflD2l+s8KHhkXK1u0ZxLAIsEQjgX88iIKeGDX7x3ZoayZOK
         F8wf81fl/Yjg9wniO5Dgr5r0kSgsvklKVWqlrnVPJ/uSJUZ/YO4hm7YtTYzhMdVeYgjl
         /I5fpe8kNxVYcToxXrR3KcJUIJ92r+8G8TKMKPAI+/GwggFSNZM8y4Y0cH1H+bvLbNjp
         UUpL7RR8Blcb6k/uQFiIH0wcjbV81nv8eqU8g+WCbS10LubFJ6tEQ/Xopee2v23+6q6X
         E7g/mxvb1K0UIjCHUYEYO6SdAPVica0xoJuyQ7pOPkpiX5e8+jUK2JPcAr0MgnRSbrlC
         e19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594988; x=1798199788;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4oQWSIwU7jk9CQaz79VES2A2UzDy5WWLZB1zufsgIA=;
        b=gtIoGIviDzIN/inTgk0sMY5zY2V+SXi1x5v3Jq9KS6eJLqNWBDQ9l1fDRiRiYEBep3
         ChDm/dleJZzeUDmiYGf+DMAA721k9HmcWYKaeP/QbSobKZ5Wlrlbe6EUGFy2HebP67zU
         nKsge7ODald4awns+PjyvznVTrPiEDABDAtrx1L8eWGYqGwngE9ex1JXg6wh+x3dd/vS
         Uk6Z69pfBoBF9y0p0TBEYtibg3h6pw3kDs1I1PCUoYUee3+3p/nlB8BZCjoDlY+ZKD+2
         DVSVs/nlzsRFVZLV4/GIJf3RZNnhMOb8qE4uRfxkigCU7sZGSOHl1kRRQlVzDGrUeRz6
         +OIA==
X-Gm-Message-State: AB4q+uFjzhCGv15gqxA2lcUehAFO9xF865c455V1kZ1tH0eCuLx4X305
	m2awvg0D1g0SdXeLLzfpoxwDEuNFyFjzife4Y/FLgwl0leI9gVa1swZzmtim3r8EhU52+m6fnra
	Hhi7AxGBEA5wkRaWelHIGTLyrTnLf5HPdh2hGAG5yEDfLYiqNgqJHzHt3Keo5kVFBew==
X-Gm-Gg: AZFdTZdzvjxLfUwxD1z2Uubir2HVIjOfQ7q6o0YdYdm63F9EdnxNpgBkX4qvwHrKN78
	GTSQU7gDut4VpMZZ0f/zCuHh2CMhOY/g1bSpZ7ryStRBfBWZL4qfKgedDR7wn06LZo2cijY21q0
	+7PPM8nVqzjl7jKakz137hmy7K2RLSiNh/itR9CvbhPdpoDnVUVRlPEPtwejyyfJyQOCn63F0Ci
	AH/mJltMBDiszgzN/P2rxtuiPMW6kwvJSpTxwmgIOfqps5fXErtESXItflsYmgpt2iU03FLpSUV
	txK4Pji6ueSBn1mxMmu84/6zU66XeYz8uSGWYHCsknDz95+Wokq54r5/LJ6r1pASozBrP7zdxKh
	Jv0m50OZY0Fq98/+RSOENoKlXbv1brR/7PqKtIzBsg9tEsEiaeS/lkI/TeI+k19FTkYsGmKLlHs
	LS/fT2y9j9T3Jx1aBWapZXIC1MgUTgGDbljMeoHr6fENSKEBD3Z5dwcgP0s+hVt2L4kisxe5d+
X-Received: by 2002:a05:620a:4446:b0:94c:a27a:6000 with SMTP id af79cd13be357-94f134610f8mr957344985a.76.1797594988254;
        Fri, 18 Dec 2026 03:56:28 -0800 (PST)
X-Received: by 2002:a05:620a:4446:b0:94c:a27a:6000 with SMTP id af79cd13be357-94f134610f8mr957341185a.76.1797594987702;
        Fri, 18 Dec 2026 03:56:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:43 +0200
Subject: [PATCH v2 20/26] media: iris: return empty Gen2 capture buffers to
 the firmware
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
Message-Id: <20261218-iris-gen1-fixes-v2-20-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3937;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vr/e0fBBuvXzJDy2ARhu11F7kls+A8dLgJujm27c/1s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR870fqM8cS2K33/ORlpF3+S2R1fSIvT1tHu8
 8TYVzu/NZ6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOwAKCRCLPIo+Aiko
 1c13CACJ2V+NvADetq+Vw4cJ4qT4SKRjTnsenZCrawYlTyjseqft9DbhsiOuqq5/LKkZgF5wwGz
 2UeIMxhpr9AyC8YtwQBm/zUuZBEKp6/Sbgw69Kfyvz3Z5RjHjt8nOx3DE+JYbegX38UKFA86BXd
 DGVXRY0pVlAvuCvmCerPs4sWlr0Iu1SwM6IegR9pWt9MF0wHsEYtfB5BS3EbWO9RQqHGcHRHp1g
 FYFii2hMhbnTSN4KyW67u2tLyD2jt/U3QrkAAKH+mRxC9YXcuXaNWHtWFAYiAzz11wpHnusTuYk
 lIrZwhbE35aETPcdeYQWneOHKR70Q5o4pM2tMfNlMTE0poul
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: oNIqxB1P3m1fQFNLODl0xTOVeG0KUrwR
X-Proofpoint-GUID: oNIqxB1P3m1fQFNLODl0xTOVeG0KUrwR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXxtK7yLTMX5DQ
 9CFW44TqqStcz1YmUcfPNWi8F/idCpG4B8CSJ7FiCap00F8L7089gYLQkfx2v0hDH9EhrA+kN0J
 VumftYb6s+KCp6JpCfGdPAuBm7y+UWYia4JJrpzjbovPL8HUEfHfHvblyDdpwX+TUOnFEHwwfGY
 024mjJnYVHqbdYhndMg0wrWVzC52FS1kK//0UHk5cS7GiEmiRY21E2iOlb5LnrQ1xkGwZDvx1SA
 YHafUJu5r6GTYQyjHP5wGbKC8eL7imNKwXS1y95klbMK0gYZAdzwQ/0FbAZGkLKAH88F/mbRCp7
 wUBgOHUWMMqtDMKqkDkCS0H6edHAS3sBrATw812QVifPYgLl8cQ1eBpNboodHe2KIRpWNXUSp85
 P0AyMZsFAjscTu7HezRNwFj5w//5WMW546/2hPPnhNUMuqLX5VBO3Mry0K5W4p9eHWaEj+wq10q
 3PpWieRwyRDK//LjD6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5AVL5S32qWGp
 zQyZV81WdGaTx0jOzCmNIca0/tEo2yy0VH8YzT1yHJIiNYJBeWCqw0W8koqhi2U06/aZsTEE75W
 GngZLAPl+TGG4bfxqpKWhUqRMQescEI=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f6d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ma74aL6h8Socul6nPIQA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

Gen2 firmware hands back an empty capture buffer for each picture that
is decoded but not to be output: pictures with pic_output_flag unset,
pictures dropped by no_output_of_prior_pics_flag, skipped RASL pictures,
hidden VP9 frames. The driver returns them to the client with
V4L2_BUF_FLAG_ERROR set, expecting the client to drop them. That flag
only says the buffer data might be corrupted, so a client may still
show it, and FFmpeg does: it outputs each of these buffers as a frame.
Every frame it decodes is right, but the extra ones fail HEVC BUMPING_A,
NoOutPrior_A/B, NUT_A, RAP_A and OPFLAG_B/C, and 16 VP9 vectors
including the superframe and show-existing-frame tests.

The stateful decoder interface has no capture buffer that carries no
frame other than the empty LAST one, and these buffers hold nothing for
the client, so queue them straight back to the firmware. Buffers
returned while a port is being stopped are still handed to the client,
as are the LAST and PSC_LAST ones.

Fixes: 7adc11e6abf6 ("media: iris: Send V4L2_BUF_FLAG_ERROR for capture buffers with 0 filled length")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h          | 2 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c  | 2 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 5 +++++
 3 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 43e27f8d0fa5..b1fe09b41645 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @stopping: a port stop is in progress, the firmware is returning its buffers
  * @src_change_pending: a resolution change waits for the firmware to end the old sequence
  */
 struct iris_inst_hfi_gen2 {
@@ -33,6 +34,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	bool				stopping;
 	bool				src_change_pending;
 };
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index b621815afac7..37139ea2da9b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1156,7 +1156,9 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
+	inst_hfi_gen2->stopping = true;
 	ret = iris_wait_for_session_response(inst, false);
+	inst_hfi_gen2->stopping = false;
 
 	if (!ret && inst->state != IRIS_INST_ERROR) {
 		if (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index ebc25a9af60c..b58bfb490e22 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -389,6 +389,11 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	if (!(buf->attr & BUF_ATTR_QUEUED))
 		return -EINVAL;
 
+	if (!hfi_buffer->data_size && inst->state == IRIS_INST_STREAMING &&
+	    !to_iris_inst_hfi_gen2(inst)->stopping &&
+	    !(hfi_buffer->flags & (HFI_BUF_FW_FLAG_LAST | HFI_BUF_FW_FLAG_PSC_LAST)))
+		return iris_queue_buffer(inst, buf);
+
 	buf->data_offset = hfi_buffer->data_offset;
 	buf->data_size = hfi_buffer->data_size;
 	buf->timestamp = hfi_buffer->timestamp;

-- 
2.47.3

