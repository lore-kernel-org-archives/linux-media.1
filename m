Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293354;
	b=TXFXpkBPeK6b7Y7G62p2PSZCUUwDsNXLD6KDfTX/wS5T1pG2KVSFHRaH0iUzzCZIMqWl
	 0aSXPnKFNkAaSS2I7vzCNkU59OcSjG1bf2YJDfEZGzD6kjfsjgEM5YJAwBAJq5nhSKNMV
	 RvqVZiUPW6vYPLLNxNYLiRGeW/5DxDji4/g81eFa4EZ4DtJbOTuFBvSGgDdemVZsKf2nT
	 J/fCZMUvRfV0iOu1/TtMlv0ojKc/g9yy7DAMkPILID/3ELO1tE/KXT8+5sjscr1Mfz/er
	 aUs7j1XmE1hN1wJujZL8qcBlEtKOtp3t56f5KjDdQ3wbXsdrYPYSkooKPrVA9IuR3vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y1/OSCPbYrkT/DPqGbLug4S56yr9lmSmWzrPZ5/0RW0=;
	b=PkV5l0JOP83BtVAbIv84qWp05e30z7GC/1m21TfqtL4zDLMZj5XF1iu4kXDHRwVgCn7z
	 jt3mm0/92wkJcuj0CQOKkeBmRGh/R2eOjYGWaT1/rsjqvWcjJCfDJetwiLNY8ppCBoe/a
	 Spflo4NENQTOfFNV/l+r5uthSMwtWBXiqHnpkmvZyPf+fesFBzWqWUmybLMVIfiYW0reF
	 69E5rBbFs90kcKbPkTYOK1MomrPlL2a810gCLZ90DUO5zgvCgHQP6Qtr2xzem2MgaVSVa
	 IKE4wjaejbRvDNQRl27OSwH8Q5yQyq+hnRbrVDTo/t/5PQ0HC6o6JgsbrUw0sRKm0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPdXaFOU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEFDZEkQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79A8606A333
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 10:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPdXaFOU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEFDZEkQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVun192067
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 10:22:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y1/OSCPbYrkT/DPqGbLug4S56yr9lmSmWzrPZ5/0RW0=; b=RPdXaFOUT+234MBl
	AxpdScRaEHaQb7KTTQzypgvTd2+oWyrt/BcGQzDlEvW1ZRlWl5Wgl5yUHbzujCTq
	3SOH0qcOne6QPaOHI2jk9OjKvTUn4KuCKydvp1j/fcFpbZBxPMoOfw3WqKc41iCi
	+yAXg0k80Th6DW3FryfBj9OaOUGJS6l0Bx1AJWL8CWHzg5tYLJnvx7t4Rpt6j6OD
	Uf54+Mgxl8PC4XVjXqbyWHSMlQS0ocKzZyBm9c7bX39fTvzE1X3o5Hj8VvNGto/t
	YL+UmEY/ihL8ZVXUYA5t7rktf2infyTehx9m0giGd+A/oqGQMpQqr1rVOKQ3Baw8
	DwU3tg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnr29h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 10:22:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so104355395ad.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293352; x=1796898152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1/OSCPbYrkT/DPqGbLug4S56yr9lmSmWzrPZ5/0RW0=;
        b=TEFDZEkQSUK7gYJsYsFD6wuuJkLGjvnFKVHdhJu/xuRQjmruPqRgZHL/uo+hLG6Z3r
         W6QQxmyTBN41s5hgMTayjM3B1PXCsotjJFb4JdG3Z/oZ99LkznUajdiAGVA/sovcclsC
         u4lf1Um7Lhu02tAnXDUxLGK02upojm4DT7+8drH8ZaoT5RPccIi1R7ZPEKuCNmKE699n
         PH+HLDk5PoMZbUThWvLbhaPYaOmaOXUWc8Yb/BvWuFzpxuaCp8FmrdvJYwyBYLk6IbUA
         e+fsTwr3MhrzQUoDPEoDjZHgc7wN3/an0DKzc32dPmLAkYs75FtS/n04I3TjlsTTZblE
         7HlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293352; x=1796898152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1/OSCPbYrkT/DPqGbLug4S56yr9lmSmWzrPZ5/0RW0=;
        b=GQKh+UpwMZOptIrv+o1Wi7oFPXF6YapMwDBlUa6PQO3yTeSuur9t5230ysT8tal7su
         GNpuu+069aMnqwdr0wVQMGTUvCN0GDJWGvVPG/tGc8foHHv7wZcYUIVm/YzwknJKBXzN
         oShWHYP7Kp1mDcouuOZy3a6FcG4ucTrxTFtS6urWEqsG5GOUj4lk7Q51EmnT4pSwOUh1
         RYlbaukU1O5Ef4OCS7zwDLbfkFLGQgVzi0RgyVxCoyMQHw8Ae9tGSD8Zq5fucRCV++o3
         /LrrxGLy3z2+GLONVSAOF8oLEFKXbYW1kWjiQVZexjoX5Cfu7rexx2imX8WiGaiifgYI
         6qow==
X-Gm-Message-State: APuU4Z9CuTxJEDF7EJ+yvgW7SlYwgexopNB+HBsFHBssYnV053RAainV
	amPLpfT4jRa1RJIYwFLHl03AFK+iyEXaY6Z8jqZTbRP8JUXuZudtocehcHCPb2Mu1JwbjfD6pRT
	ysFATbAS4lKycOuupk9TTX87SFbJtRKHhEsAEs+sGolY8SbD1eQqSqkwG/mw+cMtGqQ==
X-Gm-Gg: AZFdTZcdTJwXWE8Kkomr8Xuw86pQmVLc01Y2ewM97rpYxqtsbp/Q6+7C/2hmvQAfQ1t
	+FhOwMcP1MNB7QsZfrUxTTcNgrYV9Fm6BHMKlOhOPZhdXhfz3cXguwXxL6EZ6BE5neIVJc6KOv3
	Xrafy68rQXUi0PZanI7bGGDcNl149qC0X9bLxiScIJkGpA4o/xDWyQ4r6NOi49piJtVK8wPVwe1
	L0RBeTTkiyuGBGVlZXqMW37EYCd9X3OELC8OM12eOJ7DPjWHx2LN52d/F2JwLVFA/PWriglwQyj
	3+ujA9ZLhvxCy0pZFqdhWixJHS1s582Mox5dLU5gNZTOlVobFvDq5PgAwzT9hbDHFmxLq4oHUUd
	8w3ZPt4wBesT1GdlhJEqI0eHAL8qMmiIw8zWzxCLvLqJdVExlubrX5hHlSZSuMhzHo6esYS19jY
	qvnVE4
X-Received: by 2002:a17:902:d48a:b0:2f0:7e65:bf0b with SMTP id d9443c01a7336-2f07e65c19fmr414632735ad.24.1796293351762;
        Thu, 03 Dec 2026 02:22:31 -0800 (PST)
X-Received: by 2002:a17:902:d48a:b0:2f0:7e65:bf0b with SMTP id d9443c01a7336-2f07e65c19fmr414632425ad.24.1796293351311;
        Thu, 03 Dec 2026 02:22:31 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:31 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:05 +0530
Subject: [PATCH 1/4] media: iris: Tear the core down when the firmware does
 not become ready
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=1402;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=vfFHKrx5q2F3K3BQHpmOLKXRVmK2o+T5Tqde7d2+h5s=;
 b=Y75BPLJU/d2gfv+HwmutxEDyrxeYMUmUfiB1H52e0CXQ7F3T7fxHKcGntTNAcyzJNQXYviWRB
 +R1bbV1lTS4A4KSzcdb2ZUuHb7gVRZ488Epc/LcZgceNJKjl4gg694a
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: pApAqk3ku_u4tlJyl4doprYvhHOB9CzJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX0f1C/lCqdLGg
 huloFEQnfzatOTa56bLVcXCqcP6PSBQkZQQ4NiX+cF9kMY0vMdrT2/cvA2cEJsB9uMOiuDPLNPa
 yeiIi+XHEibhvIpaJ7D7hvrPJaG3bIU=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b1142e8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=XJtRj4mt7WzImJDa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hDhgF2QBNJwIqAGDDbcA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXy6QZHaooBv0z
 z3k4Dwubu4JHoxuSLYrVRUDOmLzbCKvTMWNwPvBDI3DBGksOl2qijNIQamKlTXrtAO8kJSyQ6Ha
 r3EsV8Cew+9hfpE9xOz/1PbYiE5YUqeSR5717VQxLFrbEqGBGQEv1wsTNunmBsvdE7NIsxyMfQU
 ilfp48eU/CtKUtSK7b7OaLjytjtJjsLkwr/p6MsC1lRAyq+ldEoU7zwFD55HAb7K2+2VA+ZOlCw
 Kg9iI59D8cbyMw3RmE0mP205PlUpUNigiSdeaRJIxgjBdn7IfHOy80ix8xU9sfQ9licEsgajq0g
 cHruFVHCZuHwTgfHPN3f//gnGit5g/RTlsKIitk9ZPTpw3k7gbjPerwLCbQsTaNwMFHlnpIHg9k
 xzdwGaSRQanIApDF9USK96bSCWZZtuhYcs/Gy5EzLyXX1GIdH367/apuqW0lIp5aa6+S9ZxcWu9
 jH5zgpEMKh05+M1tZow==
X-Proofpoint-GUID: pApAqk3ku_u4tlJyl4doprYvhHOB9CzJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030041

If the firmware does not report ready in time, core init returns an
error but leaves the core powered, with the firmware loaded and the
queues allocated, and the state set to error. The next open only resets
the state, and the one after that repeats the whole initialisation on
top of the old one. The queue DMA buffers are leaked, clocks and power
domains are enabled twice, and the firmware is loaded again while it is
still running.

Deinitialise the core when the wait fails, so that the next open starts
from a clean state.

Cc: stable@vger.kernel.org
Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff0..e9b2c11f255ff 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
 
 	mutex_unlock(&core->lock);
 
-	return iris_wait_for_system_response(core);
+	ret = iris_wait_for_system_response(core);
+	if (ret)
+		iris_core_deinit(core);
+
+	return ret;
 
 error_unload_fw:
 	iris_fw_unload(core);

-- 
2.34.1

