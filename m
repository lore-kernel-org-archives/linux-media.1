Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462923;
	b=FmFS3wF5xagvi73rtRZDKubohT5t0G9bnhc0SkW+sWkIPQ0W5ecG8ogBAxLRvX7MexJz
	 dQxSzPCtmRbEgh/2w7Nl2Uiy9Ct2ItyhaxFYnSQLh8RFt3vgm53TUC7QjLFSHh//cLc4k
	 4vXtnvnkyM8VQNejNk3memiO6TVBrr5jAx5krYZgpmv3CBg3fdNniTzmh4ZeajtbZh4CE
	 WScjDat/rxEmZ5lmAPOrUNChVck/zK2ddERnJ5nQVoHUH/wxdj45fa5y8fH10GC2CQfjl
	 JaOaeo9sx8INl3ka7CaNupCXmsZYswk+NRVgVdXuyZe+bx9/6WqNxqyWz04gTf8583w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
	b=AHTPoGpyzcwe4nKUVpGoroLjuPsRPt3Qv7XdPgq6ZYS0GM3H9iaYG+60L07xhQ153hb/
	 8USAlg6dKENiWiUGDZAe7C9uMRmG2KAt0rcamoGBGMlp3CPnzrY2ZMdUqF0W+M/PsrKqL
	 3nw8vhjB8ZxX2Lrbllq4P1O6gAWX3FSM6pnBxrO1SF6BHQIHlgFfRHvqi+bQR4yNoJQ8r
	 qUsZjvVosfOPUHYKTdTR6OaybrDo3tpcWA7jrMFG4q3sKtKPr5rlpilfU+c/dBXGn174M
	 Ea7EG8EgKo6pGF0efmcDncThQ/mP9tvF06KhyiV1VIXDxKNCW7nhJVAfqMPV9hIPoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jfo5Wcsj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nbu0TtwA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5A9606A6BF
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E5A9606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jfo5Wcsj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nbu0TtwA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6dP81242345
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=; b=Jfo5WcsjZn2QRFBV
	L+L1YDmuuH5y6o8P8NHtzmWycOTxhZ8qv4E0WlcFrht85dABRPpAd33dPXkOBRF4
	Bpgn+YShIWXPalAhCkSmfmtky5yrbzy/riTbDPiPSIwFIcYDTi1pPcUsUfOpiD0N
	uJIcIi2+FiqaYPrpNO+2BO12aPptU4iqsg50HtzPs1wXRDWMyqiBZkKv0JibRVef
	0efOMwekIx1MLKMkpvVxTbNsTES4vROod5eGSAXKHLNdS2hxI6+5HahLIntRCFFd
	pyhMGlgAGEm+vs5x+JfO8tCjYSJ5NW3Tlh0MtddZ1OxAr0o5P53izzJ0/3bi3+QU
	dLE4vg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstxym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:15:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so22650285a.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462921; x=1798067721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
        b=Nbu0TtwAy8BdB3WoR6FaUiq5vd01vwbwlLK9JhdXqmI7XJhDu5kbUkdYpxpS+vUXzW
         12aiwfU6zrgEkSsOthE319fJ5b/ceskrpbvizZMUvohkJZTNf4t1KulpHiYASCeXVNxf
         mNzj1SR13EkFrUXyPJOP4SkebgY4bxCFb9S5MLaad4qHa/4RY0y3jLpF1Ux0g/Ajl3kS
         /0H9956b3VAGzibrz7ma0Cfvldslcn5bgwaZyR2fWnKamHgSe9WmB8u46U7Hus6/60Uy
         OB3gjoHbgdC89UkLlsiGrORjoeY0FCCjmNuriPfJfZOULcENicP9FKjbgP+RgEigrect
         sFoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462921; x=1798067721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
        b=EjjjBc9pgNLgL+5ENwXjiEL05ln24B+Fj9ocjySaEbgZSCEPZCdYsgwV9I8NQyAaIV
         p9I4zuqz5hM8zy/eipzjr9hk3hQWCVqKyzPGpS3qtgUjp25nLSWSbwy50j1lQeH9RBdr
         498EUfvxp+vai6M8dKl8hFUbLflPsQ47nP76t9vnRmCvkMNUElHu6K8mAK+pZSXt8Pmk
         Wx91TNEVOjRictmsy4f/CTdHrXgbhMIqy85vwuNysAeuQabs7LXOMoG4qinPZZ84Th8j
         HUQFwo/OHqu5jeWFO+2J0ge7jpvNYePAsunnuFMxgulPCfk1+pk4XnXnztDplJeKRm05
         //+w==
X-Gm-Message-State: AB4q+uEVUWAiJkdMx2CU1Tnmcnf7mR5Wk9yRU1eMNy9Ow/Iiqeh69C50
	WLbvPEW/k1N8bfDMbSLj/yx5Fhr86Cw9k4oE92LXTbEbP+9kQUhk9CNDluWok/DQwIwnK6MMFXf
	6eGAkfyXjdBAXoH6YmhaL516lWS6XafBRUOfJRiSW6I0Elv7f1B5AWz/3Us2hTL1E4a8uoEWp5g
	==
X-Gm-Gg: AZFdTZf9D19wWi7GstlFfLXSCgafHvEMwRkCHhm44xhjbzDUWwmO2vfWv+30s5JxU5q
	kxGLRFFWlNevFUBSgrITcPpsn6L6jCcGkzSMVUJcaGRdlbbJidq/1XmiJuDQd22FZtxFtkPsvhd
	w8lojZYgI37NoVWPM00MfdFw7PI1qnmzzy3GHSBF2Ww8xQV5BOref6d40QMM5ZSI9Jn1SE8oRMu
	7bB7rVt2eoPDHus0RJNjD/1IRmxy4R4QOxQEb/5hR2C+DbNvEPu271YmAAoHnohZqfSGndZhgSK
	ZyWatgdnBGRC8gu7bVqgMoUgaCOL74+WdKwQmjS/+EzLKayV3zMIgfz8PQIOVAGZ2T6okX/aOZO
	SWeKoiQwgSBMT4OEIlivzDzIdEX7p6UjrQbd+3ef1FBp7nYaJEGbGxz6MWtrmzBSMagAK9ocP0X
	VDLt2veJ3G7UHPOfAxEwQU70O+W6m7bKNloQTj9FZJWHwW2Ylyvu2nODeHbAiATdL/7FkfFvOk
X-Received: by 2002:a05:620a:1a07:b0:94c:a370:37db with SMTP id af79cd13be357-94d80814deemr670427385a.58.1797462920780;
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
X-Received: by 2002:a05:620a:1a07:b0:94c:a370:37db with SMTP id af79cd13be357-94d80814deemr670420885a.58.1797462920200;
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:39 +0200
Subject: [PATCH 08/27] media: iris: restart firmware that stops answering
 session commands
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
Message-Id: <20261217-iris-gen1-fixes-v1-8-8ee658176c5f@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1716;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jlQ76FVCRJxMDNMggelVNr02tyjJywLdl20vZtZUm2Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtluLAjZDuaQK+PDGDHexqM4PGimCCc1r6A2
 V8DUP/P8DyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZQAKCRCLPIo+Aiko
 1We9B/44Kf6GgP9Ps/RHeHy4L5GLo86vh76AqDIKx7cD5aL7zaBzSvxqZNqqGJ0K/FzAI/Qlqyd
 uJ+/SwVkIWY+6X68UyuONYvHTAnPthabrVso9l0D6iGq31EI/sJhMi4Q4Ee8Lzepc0HppIkgI1W
 +RwuQqjJmDZt9GK8/c1VkQW60odan27SDvfgQbqPrBdpWWhf8zt+LkB+U4Jo035zR7or3XWYioL
 K7tmMiZtplxjYN1uC5we4RScId4ZwmLuvPgIvRbmlPOWTtU/F1C9oTS9JCK8qp5iXiLIypR29Ge
 trDt/fgw078X9mSq1HLO0imP8gZKuUwtqMt4OAkLsHzqgz5v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231b89 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=3fZqE2x3T4Pa8zdMdPwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: vPt2kpJkwcm2SQOsT3vF0jlQFDghUAdU
X-Proofpoint-ORIG-GUID: vPt2kpJkwcm2SQOsT3vF0jlQFDghUAdU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXx/xDWPYJx8Ks
 /UwPJEZpqL55VTGdbnTH2CC/uQI7YifedpBfbgEznxLs37EIVgXqStIkenhHjQzdv70nAS2FdlJ
 1UwXRB3Ngi9qBIuyC3VcV4ssT2MtcZUjlWYjeOUUVftlqJemOQPVf6d9k0IwEvGw67f51S5H0Ky
 463+067UAOHdemClT3D+xR71v/+cNdDGUOGPV+QL9ldTZnQnR3Z7zGbzIq05Hs0yvRI2jYFKCqV
 BT+ajQPnqNFKpEba1Yj9XyNp9oNtoJXNvvwhSdW7huGEw2tx06Fimfz6SLqP6VHW5gp5cqYUpOM
 rjegc4b7ZUnUMUQOHD/zBOiZAvtoTjLirrRcPTaqYF6ZQQBIA5I44yA83wLEL27vMAkH5RGx/jm
 Ei3hbJmx1xqrljY+0SRiRCK6BBanxAyyZoJwC5P6v7UQV0e2Sl3Y4AgkMyLubnJz9NodtQ8X6mH
 8cMNsnO9bofD1Icm6yw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzynmY5HfWMI4
 Ujfn838zpbgiR1aT9/vg3l5OT8QnEx5UQDqeAJg9wc49TS1+taGjaKjtOFVxoQ4jCFqcP24XXyC
 3RBP8hHRNzDcSgKBNgal472socczQi8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Some streams deadlock the firmware without it reporting anything. On
QCM2290, HEVC conformance vector TILES_A_Cisco_2 hangs the VPP block on
every frame; the firmware resets the block each time, and after the last
frame it sits idle and never answers another command. With the core
idle, the watchdog does not fire and no system error arrives. The driver
only fails the waiting session with -ETIMEDOUT, so every later session
open fails until the next reboot.

Treat a session command timeout like a system error and restart the
firmware through the existing recovery work.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_utils.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index 1096cc4b01c3..595e934a2078 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -78,7 +78,14 @@ int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 	ret = wait_for_completion_timeout(done, msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
 	mutex_lock(&inst->lock);
 	if (!ret) {
+		struct iris_core *core = inst->core;
+
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		if (core->state == IRIS_CORE_INIT) {
+			dev_err(core->dev, "firmware not responding, restarting it\n");
+			core->state = IRIS_CORE_ERROR;
+			schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+		}
 		return -ETIMEDOUT;
 	}
 

-- 
2.47.3

