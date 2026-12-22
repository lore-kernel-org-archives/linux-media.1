Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942987;
	b=lzCdGEGJqBMIi+lyfjmfo/YotQ6MQLB9aSnMvT42y3/Y1xlWlgTEeYEnUpttVXJDZwHq
	 WmpYMVot+dFSkP/mbz/4HBt9DKoo2wJQkvYcNDes7H5yblntXHc9jcAf7T2CEt6puKuXu
	 pLCS3rtOcxLL3ALE9XUe3jNKW1S5O+L0qgPMrle58j4hXn0aU98j12iN83QG5qmfziIy/
	 VtF/5Yt7A40Ff3XJqnErIr4QCFh4SS5PHxQHsWN1L0Z/XLkAZ+OAnXFeUeJPw5aAVLbMx
	 pBuigzV3lSD4enWc/ms0BFradXmz3YM0kWE9Ga+OZEsKwraqRKwtD3zrr4seSlYEqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xRMs+C22pnAshh54i1x+LK3GgK5Zgc+QhVOfxEBfJSQ=;
	b=Zk+beCr0z6YWmRVRUzx+/m1IABanq3uesTuy83YccfiLyGXcqWoF5IOcwzqlVxaRE05f
	 6PkKt0I9m/6cDwRTukURfJzRTQO5wGLsSPpm0KOtNgEx3Xzw8QnzDx11WDpOO0/Qd6aiz
	 Y0y3S8JcHRY9Z6+0ZIG/giywKhRcnAP0YmKMBGU7TJHffhjqktHac6wRro2N3Gz0YNDXP
	 Xb3kok8iKkldGbwggL0yM8BVOOUn7hgux1Eah2/NyHHFq+OZT0hOga67oxQue/Iu+q2Cl
	 fio4a60P881WK76NM8eXKr6ulA1nQP4NsRXAEHGHV6i2wfOHXroAPVjG7IqtdVIE2bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yp7iwQoZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESvAJIZX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71913606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71913606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yp7iwQoZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESvAJIZX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9npSI3412389
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xRMs+C22pnAshh54i1x+LK
	3GgK5Zgc+QhVOfxEBfJSQ=; b=Yp7iwQoZn2+Fs3yGC3mpPl9OCKQY8GKC3oIniE
	VEF1gMfVB11TaeCNiNmU96lW66DEIPadj3iNtGCf2cgXBjV4d6Gylve+Tx/YOf/c
	5EB8ndecnmd2m07RvE01OP6mPrB43lk6Ydo2KTwWyaLFIXCle+ea38jF0YiJE9f/
	iBVsRAC/W8SC+bBFe4wtIZLDROp9VE3DCnoinoHi3FMDIwAHxUYG9WEhjx9bUxrv
	BDyrcXGXjD1Wl8cC0zGv92381EaPBqHW/auQjhUSHTJSpUPn35hnoL0IlpvgzCem
	GwuPgkLmfFp5/AtbomxoCAwQI3uAgq83DmDgMVttsdtYShRQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww0gwb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:36:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f0b3854so176726785a.1
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 04:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942984; x=1798547784; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xRMs+C22pnAshh54i1x+LK3GgK5Zgc+QhVOfxEBfJSQ=;
        b=ESvAJIZXWpdJloe0oq5F79k+z3LDjz7V+e3WcKGTNQSIz3eUtXhs/svT4sJk8/4ca5
         R0+iwElq2gr40pM3/8CwwbTPsFVFLrBOjqgR6CRzDtoNdjTKfi+BwylSz4M0I7Sc2ehw
         2wS48hIio2lu0s++dKcpy+Vn4LCdRyeCKKuu0+8R90y3oO+pJQiEpGf8ycDiL9NzAfo7
         e+Lx52k4eOns+6x6AHpM9iDbFnukzndnty0Ef8tUHCrLdxpcB0/jCZ2yOeHsMVM0Yf0d
         JPzlKO6fajTnsJklFhYo9Nmgnu2QcA5mZCsd+biLVOc0BwTtQZEh1J5RAkvjtMGc/V1N
         th6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942984; x=1798547784;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xRMs+C22pnAshh54i1x+LK3GgK5Zgc+QhVOfxEBfJSQ=;
        b=aIZckXBZ0MicnZ2iz2fCdmX4my3Dm/wi4q+a09HclMDoXvZfeYnUeU0igyq+U2hsS7
         oIrH7UIm1x+4T+2HsSdT4g6oDyvjlufngvsUF2kRcyhF5C/Dwqek+CJlMAaLZxDI+taC
         HyZp7uGWXmJeW6cSmHen933siLIm6AFuZbRh8EDu5ozUOGFaQg57XDReH9UxizI2QTdG
         +v6e/35ewyDHCO795b4xHHcUF/RC5cK6GCf6O7DyyF0qmpBOfXtYoE2l9dIss6RXdoQu
         w//8k3sELUCpJSnvtZxAc++h0eQi7L1o6+uNGjbKNblKnNhscFBMWFtrWnlorocFMKZx
         nHwg==
X-Forwarded-Encrypted: i=1; AL+hErGLSNWCMHm2wTgCcYZCjvic5+9a6EsgZT7u9VcSJRUSa8oUMSlg9i6gfvqANzYJ+fExqCsL/m6nPlnvYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8IFj9ewr93HtYg5yvFvGWNnm8Ovj36YqmiuypiSSJMWkxdDby
	HlfpTCUdqjZgf2X/G46MP2Je9ecHHEjbPU2CQa9FdKz0lwXVRaE12JkaQAyK2bNOSH3r76pwQTX
	yWIaCWJeFFAEJeEFSA2XrA3tOqJRYOOXf56bh7hwas2ylxw7SesGz4JKjjwHsZ1OBxQ==
X-Gm-Gg: AZFdTZdYhDcUBR3loxuDQFuxnHIVMOeA2VcVztAi37BdvxFY2dflEC9AyhjAsNxqNh7
	MHy+JufxdQFnPlkUUmq+2BAwuulMB5i1tEeHbYgrbvK8sn1mt5vS8KAsHcrAbHx73Ej00HnbpZt
	55+OTeqthle/xwlmhD2NJI1RDYSc6rm2uKAytmhh/IogZ5/K7sAOYUay7r5/mcsLOB093T/cpAt
	79xJ/oAez8CPfDbXKl60Y2e0Iz4gjiGLPTojO+nOE6VUIUvFr8tL0L6Qg5I4JA7144PtHadi4DM
	3bqVBcTU42BzeEgLrJEvHPGkTB27L0wX/Z2sgj/veyE3oPq/P1qxeoCbkDhScZ+FqjyTFV8bI6F
	3MRqG0GjpjIW0jxOkbUy48dcztrejew1VUScrR1Ykr3eS+kTX1ERZJnzvmGt10I5XmXqTcsNzh5
	sM60Q0eIJLUDmaUSXnt9iyEO7t8MOTXTtiWo1/c9HjBebNahAmz+VGhK0tk3IRMK1OtDuqtAvP
X-Received: by 2002:a05:620a:2985:b0:94c:8f72:5c3c with SMTP id af79cd13be357-9562a7bde26mr331161285a.23.1797942984522;
        Tue, 22 Dec 2026 04:36:24 -0800 (PST)
X-Received: by 2002:a05:620a:2985:b0:94c:8f72:5c3c with SMTP id af79cd13be357-9562a7bde26mr331156585a.23.1797942984003;
        Tue, 22 Dec 2026 04:36:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c58b62a600sm1410100e87.13.2026.12.22.04.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:36:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/3] media: venus: fix video encoding on HFI 1xx and 3xx
Date: Tue, 22 Dec 2026 14:36:15 +0200
Message-Id: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAL9uKmsC/02OQQrCMBBFr1JmbSAZkybpVcRFMp1oBKs2bRHEu
 5taF24GHvz5/72g8Ji5QNe8YOQll3wbKqhdA3QOw4lF7isDSmwVohILD3NZL4nWJuI9JW2shfp
 wHznl57fscNy4zPHCNK0Nv8TIj7muTFsMYigs6Ha95qmukpXORBsVqZBs0F4FSw6tSRIDRWf2r
 KU28G/XNaubdAp/bs77ViiOHrVvgzZ9tyAc3+8P4fLCgewAAAA=
X-Change-ID: 20261221-venus-venc-67fce3cf4577
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Mansur Alisha Shaik <mansur@codeaurora.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2268;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=T+O5jXZf9nCwwpEYTA/79Z3Wx2UmyCsXIpTe8pdGx2Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKm7BRrxtzh6FA0c6f70oiOqL7u0InmtgTT3sM
 TxnKyNzHvGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaypuwQAKCRCLPIo+Aiko
 1X/QB/9nrgb1gjjOuaIXpU/Aro9kk39OfRIZJ8oktdrAzYGx3+C4F82CogC2RwJ4ByJ8t4oz10g
 NM1zfa3pnGjAPi7g3CyqNLpc2B6gT4q/KBgrhYoR6YTLQ5LxrC3sbR9EEse6wL0Ie+iv8yw5QYq
 Q7/5xMgsTjhdrAnWrImWLU4es18qyX/gmxCamYOnNnu66J1ygZvm5kDJFj8gWgQarXSaMNvdFT5
 Rx6bwiBpti8A0fM0eeZ/Haa68GpbyP/ANreiXUeOdcIDBHusvkSmSBlskJu97YcmZv0bA5+8xOd
 ka5rjc0qF0997U9Vl1fyW+0r/ercsLhjOT6jkC8bW+t4fQGN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a6ec9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Nu2s-lsgxeXg0J9_lKcA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: nEYP34mf7_UFk33LJ6VVwDzXJUcA-0HS
X-Proofpoint-ORIG-GUID: nEYP34mf7_UFk33LJ6VVwDzXJUcA-0HS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX2pwSWxf1ml4F
 37s9QeGvsEG6pjVQM08AAoAPZvAOQ9YhP5o+xaGt/nRhgFRlrYHk+pj6Hs58pVNvEeox41pKoDo
 7C2txBqdbT5mbhO1B33hjLK681f4w/8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX1v7mS2ACFS5U
 WYSbXQp+c7Lxx6Aop42zy3sHTM+gHdFUIxUKtIwXPCrjPZpm1S9VXtN+kmTdFVyDVB2Oy1Ntt/1
 GuwD+wR/RWlxQZj0sCuSjZlqNpeBROKncwpjSYlZ5zwqhMe5Z2SVOCRM5LTFLNxiyWivzYe8vbV
 tzfN9jP7cpxOqQ1qnQ3kdoe8je/dXMt2HmfeGvpVfAG+6mMgyhWqaeBTjBVicvJb2NI103Qi1R4
 DEgSus3fBaihY25AROIJ/DpFVHiH3XlI1M69g3w9GhKR1KAR+syHGWSqnVx1U2U/XvsSHt4NpU3
 dMSjfie06VQqkIC9oqJw7oweQNbyqq03dc1RuwGYp+tuousnwHoOgETlnmvH+NeQFdM5TiOlnb1
 4jvNPfVpn4pCVCzURFL5Be/x0e7F0tatXrHBi5O0iTEAuaf5WteO2f3FtBqMzzzc+K/SEuwsZ81
 2MFEbog4LVKqr/S0dGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220034

Video encoding does not work on the platforms using HFI 1xx and 3xx
(MSM8916, MSM8996 and SDM660). An H.264 encoder session cannot even be
started, and once that is fixed, encoding with GStreamer crashes the
firmware a few frames into the stream; on MSM8996 the following SMMU
faults can take the whole board down. Plain v4l2-ctl happens to avoid
the crash, which is why this went unnoticed.

Fix both problems, and close the runtime PM race in the encoder buffer
queueing path, the counterpart of the decoder fix in the MSM8996
decoding series.

Tested on DB410c (MSM8916), DB820c (MSM8996) and IFC6560 (SDA660, with
Venus enabled in DT): H.264, HEVC (MSM8996) and VP8 encoding with
GStreamer up to 1280x720, CREATE_BUFS while streaming and encoding after
a runtime suspend; the H.264 decoder conformance results are unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (3):
      media: venus: fix H.264 encoding on HFI 1xx and 3xx
      media: venus: refuse to add capture buffers while streaming in static mode
      media: venus: venc: hold a runtime PM reference while queueing buffers

 drivers/media/platform/qcom/venus/helpers.c  | 15 ++++++++++++
 drivers/media/platform/qcom/venus/helpers.h  |  2 ++
 drivers/media/platform/qcom/venus/hfi_cmds.c |  8 +++++++
 drivers/media/platform/qcom/venus/vdec.c     |  2 +-
 drivers/media/platform/qcom/venus/venc.c     | 34 +++++++---------------------
 5 files changed, 34 insertions(+), 27 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-venus-venc-67fce3cf4577
prerequisite-change-id: 20260812-venus-8996-1eb92496a45d:v2
prerequisite-patch-id: 09b7484ca9a91e527f68c53502d436a18eea9980
prerequisite-patch-id: 9931dcb1f643fb7e6430e038782fe9c5a42761ff
prerequisite-patch-id: cccc6333b48f2192a0e9f662893d831ec2b8692f
prerequisite-patch-id: d7085e8e68e72f593a493a4bb506046d8da31df5
prerequisite-patch-id: 95651c0a562474aa5e1e7fdc32451fea1fe9e7d9
prerequisite-patch-id: 79f7f3bd2e14ef020dcf80db7c621445e24957b4
prerequisite-patch-id: 3340f63b2a41a1d75f4ae09a7ed64c8d44fdd50e
prerequisite-patch-id: 24c414f2918b3c46002fc5aad2860c9485ee0a74

Best regards,
--  
With best wishes
Dmitry

