Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594955;
	b=m92tPIMh3hzWGtiCUpTs+YGR7OhbMW/B0jiCleg3PoHH8TersPq1/wVgC0bdG8br31X7
	 OSU+3XNvUhpq1dbiQNdVlG8YAbbOIK8ZVw/JyiltmsxkEWdDTXy/rk0ksDcLjxUBkwc3K
	 cTua+LSefB9tIyyGemB/v8C6ogW4jo7wX4pjAfG4+MEsW+4Bc+dxqoNgRY3a9ZroLMGes
	 0St87+2WD4vnI/LV3eLvTeEIh3kfPaUxNg9dZLG9nPzXUQS292+D4MfK712aMAeYoMQV2
	 8AaavTxpUUj26Hy8h+GFBnxZ9mI8nCtOp+awO4PGTNnzbjDQ6gFS942VxZI/C4neUHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
	b=42g8Ljp/+hEB0D+iC1VcSk2xtBag6zsCU2tVW4u6WMIPFhJk+KkJNPlLk8ag27gNEANq
	 zDA5QWbh2scALwwtLaUG6JgML1oNg+UpWKQ4OFPJIi80G2Mqnt+4xNRF9Yb37EfJcnj78
	 IYd52mpPM1opVOWYPkeQUufH17Osv1zupRBbMXeZJQiTAn46OfCsXCSBkUMqKvXbSQrBQ
	 igG1Gc/oNxvW0+0OCqDqbP6C9axDXGB9FkmOSJrCaxD8uGxdjzN7G7/PckZbiUXvlX60m
	 3e8j7ZlkkqawVZM1KyCEEP3Eqs3w4ZvLwhauwGgyEzytPk+vZnC4bBv2pRERuA0Y0AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkEvYjk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9jWQdpw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E804606A6B9
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E804606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkEvYjk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9jWQdpw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsjp2075060
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:55:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=; b=bkEvYjk4pPwjvx55
	3OzL4RvpDf1AJK1vOefGpmFEnOnuclBlsJ83OkbDPnXrLTlVgJeKRLZjP1N9ju5g
	ZSmZm0p7R8Bw3MiIl1OLhqsX0JM7GLubacHQVHkQGSg+Inesd/5YuhPJvVkkPIhq
	VPTvvkSO3nTeqJ7T8dOdWfvX5Bj2LB4zBnPvI8lUMw9r5WHy8ksjGUanGSidA3lG
	gm6qdSck6qgXOwS6AGFsyopKZdbYzuiPhCbX9AORnE5Gx8F0Ase2rG0hyNLMCkVQ
	HLHA3eqkcf3tH70a+Ka6EJfo5jc+83L87ZDKnnSF5oIIJRjZIjJslFAz10bEFgHs
	Vt/YFQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a67r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:55:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so433798285a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594952; x=1798199752; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
        b=i9jWQdpwEU3jliy1j3qUEUttga/kq0k8urDntX9kOsDU+VBntRzdnxsgW69YRiTMlI
         iwhTDXzh//VXtjJ/FGTPuh5kzkB6xs/yAYjzI/H1Mh/lWlQm8iPDOKhVyjgx8N1T/WSW
         XwpS7gK4tDalpz9tBazaoD85qBN3rWKdzW2YsWLlT2Uta1fpjdXZuRXr95eSGsyIe/6Q
         4K9UjcYX/DnsAOEpdeZIDd5bCTVbceJf8aDTxuN2IW/1Gufn2hx7fBDCw9/Goptui7hW
         QrMFjyNq6JQ6tHxsJkrlV/p5RgU1PX6sBTi8J9UplapkO6YcCho0Zji2j2UT7dArQCKw
         moBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594952; x=1798199752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
        b=kTQXxuMhVAm4daa6Hio0883DKHDbrmhlykzCRAEnqKDZHvUUm84MverwB2MFvSBg4z
         ep7YxKN+pQN4jEZDF7xmB1JdWUEYEnc9Ou6i5gxGfqWBvr11nWa5xqVvZL2xsFgNugz4
         HsBKRjp2NIXE8GOnnWtIHnx8K6dn6pcc9dR4XxisICtJirmYqs/O/SrCMbtKGhKkWUbj
         e0bfuy5D1hqhEI4kPH4g9/dc7362e475TtvsMBtRC8p5Agf4D0AX0cb1BTbjhvs/qDxp
         gwkvyXtm1Ofjl4iR40FN7utkEfiNebf0uwTkHghlMAkspKZXiIAhbF1xjvDTcOXh4XZN
         OnDA==
X-Gm-Message-State: AB4q+uGMQcsb6axzEwVlrmVlpsiTH84z00lhVAebnJSx+/WWRuicpVTO
	3WDJ7HALRej6SiVd8YzsWcS1b65Zd8WnQnYcwIUy7EbDa5TijU598MwjYCWBfaKBZPSZMY37cDb
	sMVw1c0kgjGQb3dxuxXzeUwNivHGUKqz3QopzZqxVcraZeLcGLCaac7fHG/FdPRySgg==
X-Gm-Gg: AZFdTZdud0ouQcZHWXdPJlTjW03W2Qm4HMiWoQvluhjHP0ocHBB8v6F8ika2tPb3Zpn
	IJlcetbhrVuxqwfOWhW6JI0cc/fu+NU0TwEBfHQdnWepP74DtrCU6RHe8T7nbiTas1h2pQC+lNX
	RNnKOPEig3fPGIDEkN/6nm4NpguYqF6j0eWIPt13v9BR+i1/sd+klEgAHc3tnY/hbcQf+0+fl3M
	rv1NRor0613Dl0Ud+/8rOgouSQlXysg1jeFTG00fC7KqidG14D/wB4Z6vH9jD0ihGjuLFFi+ic3
	lVct/gRMNsxnRokaSx1wedo6qNWWfQBldXvanFJ7byBz5HHCGMJR8lcN/z5JnR+LoJB+gL8vML2
	h5YLWomDtGuURjikatk0qfGUqeIZQOzpC3qcba/hhrq2MA/xowIPxeEp8FEdAdxnIE17E3hzDKZ
	fdRPql1lp8gyFD+EgpoN88hyIrPkwyP8jm+9S+/adT3VRJrQEXOGSPKT65OhWpeGE+OGtGWd8K
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id af79cd13be357-94f126c86a9mr718024785a.65.1797594952510;
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id af79cd13be357-94f126c86a9mr718022485a.65.1797594952027;
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:27 +0200
Subject: [PATCH v2 04/26] media: iris: don't free the m2m context while the
 session is still live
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
Message-Id: <20261218-iris-gen1-fixes-v2-4-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=k9XCgzuTBCcX1BhdiXPZfUNVtOAfwfxbq/y5/os1N34=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslHzKhxks83RmXOFbxekkOZ0gVZLBgkhIMY4eta64BakixF
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJR8yAAoJEIs8ij4CKSjVyFQH/jWv
 Q4sv1z0obRo2IbAYfEmdg1X/iC1wnujDbHBoPZd2BXYERVUs7/YPGFVMppy8X2NTtQBDD9JxWIS
 OjqJFl81n8z597fZxUSwseiyVfosLuupcAVBxQH5T+GRUmj4f80g3ssg3Vzuojdmi+qfUXf2cvg
 koAIogD7gPDuG8VUDCnTiJrOLOCpEFINnNRl7WpaerxoFMZa1AMUwtQ4OBc2DdEMFu/VkhDVM7a
 mV8w73ZIzpQD7R7cbScRL2cSpQ7CbmywNBqUuZ/mf+pDzWAA/TcvM98lHNWIp8vEr6Yissv/v/d
 i8IGRMalajrAKO6CuTGD+wVx6BSdA5Z6vYzOyGc=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7ucfvluf53K9
 f2zSacguMddjHYXsBaylq9gZMO/qigw0E3tiUukLAKqMfqxFlUWkJ2l3Vrxft755f+yWvw0DEPp
 sMiUWKktdxZW/wO7HPDACiZGSPSrJpH7EQoFzyqPapvk6IfshfLialeU9NIXfV7s8EtHp2XFg85
 0a7m+y/Ot15XBy6d4RieCDBQB+/9Gj1PBMFX0FuiDMPlW7paCsAX2rT8XYAi9ehOINZHNCjG7Da
 +IE9zV9a3k3VI4/DW7TvwtNzWZYx8s9X0H8MIuZLDGXWk8tIYQBbP8mxcw6j/JvjLonfFVcP1pS
 XgxUqjiuJnXCka5HAOXu1F40Jf4HZ3pGVXUw5rWRynO1zfpRxinBv3JrB9TujvQMPu4cxs/quGr
 GUbWONVyai01UzzuEDJJXEt7SBVtlB4NIwJJhK0jTrrL8V4oVQRd4SB7BdUgzjq8nhikjM3lSOv
 WkmqwO3BnRjWDGV6EdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzAsXrxTg/90g
 mXa72TOWTBZSCB5077+xdQZUTP6fcTnmin6PR5wFeWslrX7naBwMZEN5xW7Kaimn6Q+ITO69bwj
 f3ZXUrDSAx4JJSfzOJZ1r+gtQRpqJG0=
X-Proofpoint-ORIG-GUID: eulk0F3uTB50irC3Gg8MAq2t4KDa2Da1
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f49 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GGMkajElDPkVJ2xR9HUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: eulk0F3uTB50irC3Gg8MAq2t4KDa2Da1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

A firmware session error that arrives while the instance is being
closed can oops in vb2_queue_error() on freed memory. iris_close()
releases the m2m context, and with it both vb2 queues, before it takes
the instance lock and long before the session leaves the core's
instance list. The response handler still finds the instance, waits for
the lock and then calls iris_vb2_queue_error() on queues that are gone.
On RB3 Gen2 this happens when FFmpeg closes the device while a crashed
session is still reporting errors.

Stop streaming on both queues first, so the firmware still gets its
flush and stop while everything is in place. Then close and unlist the
session under the lock, and only free the controls and the m2m context
after that. Response handlers that got the instance before it was
unlisted now find it off the list once they get the lock, and leave it
alone.

The controls now outlive the file handle, so drop its pointer to them only
after v4l2_fh_exit(), which needs it to unlink control event subscriptions
before freeing them.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c |  7 ++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c |  4 ++++
 drivers/media/platform/qcom/iris/iris_vidc.c              | 12 ++++++++----
 3 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 66992c1a212b..63fddf658f3f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -710,7 +710,8 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 		inst = iris_get_instance(core, pkt->shdr.session_id);
 		if (inst) {
 			mutex_lock(&inst->lock);
-			iris_hfi_gen1_session_event_notify(inst, hdr);
+			if (!list_empty(&inst->list))
+				iris_hfi_gen1_session_event_notify(inst, hdr);
 			mutex_unlock(&inst->lock);
 			iris_inst_put(inst);
 		} else {
@@ -729,6 +730,9 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 		}
 
 		mutex_lock(&inst->lock);
+		if (list_empty(&inst->list))
+			goto unlock;
+
 		if (hdr->pkt_type == HFI_MSG_SESSION_EMPTY_BUFFER) {
 			iris_hfi_gen1_session_etb_done(inst, hdr);
 		} else if (hdr->pkt_type == HFI_MSG_SESSION_FILL_BUFFER) {
@@ -749,6 +753,7 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 				complete(&inst->completion);
 			}
 		}
+unlock:
 		mutex_unlock(&inst->lock);
 		iris_inst_put(inst);
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index ce353dc11d72..f928c27cfe08 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -981,6 +981,9 @@ static int iris_hfi_gen2_handle_session_response(struct iris_core *core,
 		return -EINVAL;
 
 	mutex_lock(&inst->lock);
+	if (list_empty(&inst->list))
+		goto unlock;
+
 	inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
 	memset(&inst_hfi_gen2->hfi_frame_info, 0, sizeof(struct iris_hfi_frame_info));
 
@@ -1016,6 +1019,7 @@ static int iris_hfi_gen2_handle_session_response(struct iris_core *core,
 	if (dequeue)
 		iris_hfi_gen2_handle_dequeue_buffers(inst);
 
+unlock:
 	mutex_unlock(&inst->lock);
 	iris_inst_put(inst);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0ba96a86cba4..17b7a6b85c2c 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -36,8 +36,8 @@ static void iris_v4l2_fh_init(struct iris_inst *inst, struct file *filp)
 static void iris_v4l2_fh_deinit(struct iris_inst *inst, struct file *filp)
 {
 	v4l2_fh_del(&inst->fh, filp);
-	inst->fh.ctrl_handler = NULL;
 	v4l2_fh_exit(&inst->fh);
+	inst->fh.ctrl_handler = NULL;
 }
 
 static void iris_inst_release(struct kref *kref)
@@ -304,10 +304,11 @@ static void iris_check_num_queued_internal_buffers(struct iris_inst *inst, u32 p
 int iris_close(struct file *filp)
 {
 	struct iris_inst *inst = iris_get_inst(filp);
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 
-	v4l2_ctrl_handler_free(&inst->ctrl_handler);
-	v4l2_m2m_ctx_release(inst->m2m_ctx);
-	v4l2_m2m_release(inst->m2m_dev);
+	vb2_streamoff(dst_q, dst_q->type);
+	vb2_streamoff(src_q, src_q->type);
 	mutex_lock(&inst->lock);
 	iris_session_close(inst);
 	iris_inst_change_state(inst, IRIS_INST_DEINIT);
@@ -318,6 +319,9 @@ int iris_close(struct file *filp)
 	iris_check_num_queued_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 	iris_remove_session(inst);
 	mutex_unlock(&inst->lock);
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
+	v4l2_m2m_ctx_release(inst->m2m_ctx);
+	v4l2_m2m_release(inst->m2m_dev);
 	iris_inst_put(inst);
 
 	return 0;

-- 
2.47.3

