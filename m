Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594963;
	b=KDSJwfpHuDQDXx858B+A0tMbL9tL2uzcKLhSwMpvUvLO/G8Ulp5sBJ+cGyY8AWS3S2vj
	 8bOvvnVL3Cukxs+OvD/4QcBLqjA0M18khshxiSahQr8z+qtuIVYo2O6e8xdsZgcJ0oE7H
	 lhf7s7awzRVK0un+S0qVXyJ8IDCYlFP3RSPnoMj49jWUDpVPyl392TdsYP5JFJaGMIIwa
	 JoD+7ZMAMj47ynizAufTmQpT1obvtjM25tSC8vb8GUU3n1RhI+jjvqWYyfMOV4GpAkvHx
	 PNWaa9SuzaVTJgyyH6ixMrRm2huqbgzqSIKT3vq0gE/pYDgNls6M6qk2M3oYNWlu4MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
	b=danzKu/xirxOcahpwjDNgWsNCoP4T4PIDMWnXRbRWHjLX3COS8mGkwEF9NUIiLK6Jc/3
	 p7umxQqPvStPiEXiPg9DdTnNkRWzkyLNOYKJe/OfXPWdpehPObedty0mBCZU8D10XRKgs
	 FyhTHrZS6tmXz+VtpuDdgWvATBAetw/UCfi40Pukc80AmgJj/EDskQcRwzUKmizQ65pWo
	 LkqfZi+J8cLmocp38skeApHFo8Zxqebqz30gQRuRsFeRZHyHmJyqlJbkJaZyiy1WMMjVS
	 Zw2LlMlFwNMGij//6E6Ojbpuk/F/gqf7c6MzGiUidplZm6URON2Mj85zxkzDJ/U5lxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpOEoFq4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNFvokFK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854F060A2603
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 854F060A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpOEoFq4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNFvokFK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmFL3727560
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=; b=FpOEoFq40c42SXiI
	TGFDV/Q+IlhTbR8RFTe/phR4GrPN3ytoj0hLPwna48QWjLhFa3iO9yU+CRpyGXRP
	lbnaHygAmI2tV0tD3sSeiwes5trZq2RXvoLPRfeKWmLUzAo9/hHuLIjO8AwZXqfL
	YVs2e5TmBps18tZD0qPT4c4LTuvUdX2YPNTzi02CN7NCdPvWNk2tTm1laJCzHUn1
	GoN9Jexnspw+vIAsDLWwU4vdJSOWDa6D67QTUgskxBxb11v/1WpJU3S7lrvcatwm
	E5Mif6ESMx3S9dJQ3VRbPYB8/YuWV2WBiS+plXQXxWAz0q3OVC4LnYUY0WF05D3i
	/vyJAw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so433833585a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594962; x=1798199762; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
        b=GNFvokFKD4nXqUJyxwUjio0bITARfKFVisf8Je8OHYh/ukirXugf6mWKMnqxlLOe68
         finfJnPAJ0JYY+Na1o6nQLd9ckSTM+ebXJAKnS02um1owexn2AC0A2qvIhI+7kTtuiJR
         B5Gz4E5jOVX+DUJ0dVedCE/TZEPqTyceLwH1gTngG2UhaUgrsmWw4/WS5/N49P8L1p1F
         rRa0ddjC+Cd2pKwwCBYNboIeljfnuQwQ6CpDOUbwkQV2nhNYbqOCC5xqJzBeJAm07vHZ
         Xfm6Ds/KFwhE3JPKkGaxrNb1yP8ls3H90cInS2omJv0DjesNNa8+iuTwqY7XCt2FsD5k
         n1yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594962; x=1798199762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ1mmrLwtHyndH240l3/rRhKwTuPrX09xHEZrrbCNMs=;
        b=MRqHBBOYRscUEYcHpdUcl0/IKkZIU2ZlgTKRXwMZo8TWkBa2kC7+RWImb4a2g6Fjju
         v0E0neEn0AjANWAyM09vd6akBHmGFOqIrwHBiSoCnRSydP0evL+y5d3id/4qPjDUQjUr
         AHV68LG9M02LhnqzviLwkBDiJwiE1mIKbIuXp3i9tSePyGv1ZUjr727YQG88f9FN6/TA
         qRq5IdcTZmoSZJsWKMoiKu52aMX6tTcRO1SVmKgRU3N20Vh0vMiHy0OfPcwGB0zarSTX
         nDZ/iux6322x434j2F2WlyaUNpzIJ4+Psgq8WGBVPSdvZE19EG0kAFQcupGIwrqwfV+s
         rADQ==
X-Gm-Message-State: AB4q+uG8A5+ORnymmB9BOtfqIvZaUhiQZkDr4FbVcHGuUK/UkgrGuGaz
	sg3btjyZiz2Dypaeot8IKaMcx2ilpTUnZrcouoRhh+UhzGZ5Z7+xsVA8VXM3OtdCpbn3an0SFym
	k/4n7dkqhdk04t3IWgdUc+QNPeLtXSRww1K5SIKhjmWiIaqvLPQ5J4XE8Ax4ZB5DH9A==
X-Gm-Gg: AZFdTZfMdkB55qgAJuBdIhhRyZGILxpd5wRFgKVSv56na+HFQWNLz2K6P7mcoovb2yn
	f5NrKQjSSpXTACJZUKRSmXJgzARB/8gDBM79iWL/HsjJQ8xgkf6sNyYj3jJT5RPvlnd9xf46Sl7
	K/aCmuT/koaZuE/RzMVvFsRaqTKFx0me+V8fRrwpLH/0KmYcCWoTcjnzSqFzWaRiH5hCU7PNcH8
	pXt0/2b7ffC43ANJ1eGoomQNfkxwxYzfM0yUng+oIgXnYwOYnm+SoNtkdYQ08roG9lj4S+ouQku
	cPwfjdM/jj4IF0KzZ1djQcpI9M7cJgsaMMDJIOQm8S0Db2CVY6u3IhRe9zPLy4E0Of8pK/cKq5U
	IKWxyd0gu9eekqFuXX6mmljGff9br7hq3PqZouMoP580bjBdARyAHGCtgmA2biYKUgR+12pHGwG
	rG4ssRUASXfsEA0H/XYaVsXomNeS3klcT9EYfcldTTMzHsZ7FqnN3z98GCJc2B4ZwUeEzgkaLQ
X-Received: by 2002:a05:620a:17a0:b0:94c:b0f5:7aa5 with SMTP id af79cd13be357-94f116212e3mr1033819685a.32.1797594961626;
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
X-Received: by 2002:a05:620a:17a0:b0:94c:b0f5:7aa5 with SMTP id af79cd13be357-94f116212e3mr1033816785a.32.1797594961136;
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:31 +0200
Subject: [PATCH v2 08/26] media: iris: restart firmware that stops
 answering session commands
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
Message-Id: <20261218-iris-gen1-fixes-v2-8-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2554;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=a2v/+GHyE+6q0yzx1ITj3739Bl+OG/rkN18yLL2oweo=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslHzWj4+Uwr0bsR6VAGXSJRgjUjfE6OEOjmDTzhREXSO7G7
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJR81AAoJEIs8ij4CKSjVN2AIAIsI
 dd/mPvJsd5qhAgKaOwHxugdIhaXgSaLaq52xFPyMBModEGX69kvJCj5GpuwgmBZq+o8OBmbrzQ3
 hjwPr5mBfS2kpD68PHNdz0ExRX+1l0mnT4A/GRKh2UDn0/1B1MBxI9QxfWlwCxW0NNNnEoWkuki
 CJS4v61tKxHx9Hq2SUl/1G3Dh7P86gMmLvQdtxTzpfIX14uqRgwa8wnv+AE66tvpKDWvg/WS6SN
 orsrCDT1Q9saPSV9dfDkud1WyqEIgGIiuvwwqGMyr08vZh5LCGoLr62P9nYODSaq1d4bWsMm+q5
 HYB+1mQqhBqjAG2ycxG5NuqTuSsmhBdJDz/hjrI=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX49hrjcdNG8YX
 HU/KfroRJb19imoqzk2ntnLIRT+XAmKZX/XJzahVvT9b02CmIiAC7+g9O902WIYgbMF0CMXjvjM
 flmsYUfxoHTM6FeU2YvJxC4X0Y6xTc3oq5TWlXETuUyTSjERr72Kc0FxnjpFOaAaGgF0c7RirG3
 9ptox4d6PiL3PtWVE/i7DaWOA+zo9KtrMWuFmwD+89rsE4hxT4MKGijo2UMErmPKaNyBvdJFpIL
 TxCHbQp0XtvnwQ5R6iXQkLH7COO4IOSgFk5pYct7m1BDUaNhzjJQzn5hMFa2JkoSUqmmsGtI+OO
 OKnrRZrK+HyEPm89pkWYWS2vH2tqz3JLlm4ShyGIegevjfr3xx/lieJXfc9ozEEtKBRV8WrI4wV
 MCOrI84sojQFx9W+FEBUqTI4Wcf38IcD3n/aupVrocgFnDWGEcgC9FR68x8a/PKsux8EKSVwNAj
 ebG6Z3sC24zeUvwLnTQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f52 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Ah3NbxCbvrdYrf88O8cA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 5gNEYOhWDlr_UvITYw_qMKekECAVrX87
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8LVyngqSP9ge
 IoYQtqBOZd8YOuvBlW4vUY8rPZqq7M97Q+sTzcyJSAD5loGb+L16Ir+Ua6LciLuUSia8dWPsUWo
 KiToAPD9jho7DHgJKhIc7fVuw45GXlw=
X-Proofpoint-GUID: 5gNEYOhWDlr_UvITYw_qMKekECAVrX87
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

Some streams deadlock the firmware without it reporting anything. On
QCM2290, HEVC conformance vector TILES_A_Cisco_2 hangs the VPP block on
every frame; the firmware resets the block each time, and after the last
frame it sits idle and never answers another command. With the core
idle, the watchdog does not fire and no system error arrives. The driver
only fails the waiting session with -ETIMEDOUT, so every later session
open fails until the next reboot.

Treat a session command timeout like a system error and restart the
firmware through the existing recovery work. As in the system error handlers,
this puts every session of that firmware boot in the error state. Leave the
firmware alone if it has already reported an error for the session: it is
alive then, and other sessions may still be decoding.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_utils.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index 1096cc4b01c3..e775e3ebf59e 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -67,6 +67,22 @@ void iris_helper_buffers_done(struct iris_inst *inst, unsigned int type,
 	}
 }
 
+static void iris_restart_firmware(struct iris_inst *inst)
+{
+	struct iris_core *core = inst->core;
+	struct iris_inst *instance;
+
+	mutex_lock(&core->lock);
+	if (core->state == IRIS_CORE_INIT && inst->fw_boot == core->fw_boot) {
+		dev_err(core->dev, "firmware not responding, restarting it\n");
+		core->state = IRIS_CORE_ERROR;
+		list_for_each_entry(instance, &core->instances, list)
+			iris_inst_change_state(instance, IRIS_INST_ERROR);
+		schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	}
+	mutex_unlock(&core->lock);
+}
+
 int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 {
 	struct completion *done;
@@ -78,6 +94,8 @@ int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 	ret = wait_for_completion_timeout(done, msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
 	mutex_lock(&inst->lock);
 	if (!ret) {
+		if (inst->state != IRIS_INST_ERROR)
+			iris_restart_firmware(inst);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
 		return -ETIMEDOUT;
 	}

-- 
2.47.3

