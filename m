Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514560;
	b=TX7az+ZkRztJHIHvCwgmo289aHjb84MR2wq/PNQyq/DJGPP0LCgOql0Ha1gmWnMSqvex
	 Cz12F1YnS2nYGvacGcgPhnkTFLe7pn0KqS+5euP8ylQOC4aD9z9MH+K9lGauPIWn9R/0u
	 4YjBz2/2lOU6960HU4MAyh8c9yyG5V6X/dUnki86Xo8mVDm9smyQm2l/VMEXHq4mgdh3X
	 SVfmHUo/JEwFb/dimQVdv1U0TBwC2Axc+ITW5cV1fAyqgr97NsYSEXctmuk0Nyqzeg3TH
	 L2V/hPpRaGD+akv+GFPd9gR0xeIZa8IOQicqje4ezQM3sjGPuBvhsvEhpgzQZQFM0JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
	b=Lb1EVWoBpwNPIaKNlObnnyNaumeyPXnGXU82OsJxVXFci1pDtZVw60r/VEO8FC8e7NTi
	 JwU4/lpWnICJNiT0B1oIaKv6O7tPhqihJwF4rusA+hU6+vyJWisnDZcy7SicgHIXbRcx1
	 +lBdibDSjVxEsdzrIIUXLGM2bpmavuoPt2gGg79JbPY/W2C9P7mePrjquAZ9lhTK9F0GM
	 2pDaA8CIhCnG9vAYD4jh/py0zNJ05rGuZRHjXZgoM3V4SkOJzGCnLTrTw1B+/eXbtkIZX
	 3DQiR8BwuFuhJjZfWtBKtepPLvpqMnmfuuRlgJECklIOSuX3kruQ72vMcKy7nDXEIIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVz6z5Wt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl6pPxQg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5910606A32F
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5910606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVz6z5Wt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl6pPxQg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQaPf4090554
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=; b=EVz6z5Wt29rvLnMC
	d5JQsJAK9RhmyaDiOx8kDe98HUsI3FC3z4DgtUPeDcWCtl+/gJVbOuislz4cxsIf
	s6H+nbDB4j2k+/nU5w42omie4bIfGFOyhvRjMYhdmnVz9piAfRJpYNE7/U0eBbx7
	Ipewt47jKCQaWZYpUCN6lZ0Y+ctFB+s3L1rAF6P354ONSh8lnNy2CeRNBk/Pdw7c
	w+IR9s8B8anvMl9rpTZmuqr1RPCCPGhkLBzxObIqCxOeMDyaQvObOZ7FZxmIA7rh
	P2XRDqJ3IVI6ajc8P8YlCOVOa8M/uxwxkiLbjmJFVC6TXmCH5mv/cd0JbZGELzjy
	bmHdWw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8u76-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso181375585a.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514558; x=1798119358; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
        b=Fl6pPxQg9h0y2sF3nkGzn/IHtpnic+/vSxhkIYbOH0Z5l9rAz1ebpANqy/E1+9gRbp
         KtcSRife/uFReorM1a4zFHLbyOvV1GhVD575oQKykMI+1WDsdon2CDrQTSRVnDTEbX/q
         KuVQSi8HudBiTEKQoMiVOwv5LNqZAp6EU95B1/QLYFWZVaazoBFg1081Vw/N9xGJ4vw8
         GKeiY6JkuYyck7mcxFqogYo1i+BdMLHgTVBD7mSxS724kWa/TuvC/wTbgRft2cAaoK5q
         3XDomQANXVoP0CyZG2v7H6tz96lNqp4WyUE65dR7vvQV+IyOt87JYC2s47sZnhFK+Om4
         tNWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514558; x=1798119358;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zV4OP69mD9+v/+4XD7WLqz4QznBKON9uU3bT7RQXG4c=;
        b=s/B4Diuo0YQu+W95+THtKt9UKqgYhtqWddVFkyha7lA7X9JuJdu5oQJ2EGv9D0qMFW
         rerUiWsWwJw+ddKn+3IVWEZ+EY2gtTNrtIGsthRr1y/5bKfYwgtLbdUwuQa9bCYIWRJ2
         UvsHWvdeONO8l0LgAATNl6eQDka8PQxOdhTOEMCfXErPMWBANs59gcCbwb9aZs7GZV60
         fPp2xV5l0+60cOzvOqIYtX/NviCfGxObd0Ue/LEvB4AqOT+TwS6pNq+YofZVVBgViPld
         db492svn9WT87WLMgDfhb1yE1xUvohCrPu/Jnzpz0YtbXKe6RrLYgqBtymej0y/1I8ex
         ZQiQ==
X-Forwarded-Encrypted: i=1; AL+hErHomOZIOszsz/K5r6d+RT7YfrTUNCrskZjEzVQPXjfDHIJ8tDw4NEIVjYq+X227+oPVkF+as9kmpvhxbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZWH4BW1PsBifELoTZfo6gEPsdWjxFhjq1JdC7YWuFzCxN404o
	IJCRU1f6gyKwEuIsdJE3j837HyM2pbjjvbYTuYq4RhBhPwmYxlKOV0+fVkCar3bMrISs1O4NHs7
	6bRDsTmCS79qcK233xtgaeV+L4daWxueUgEZZgAPromLDoYYxtlxk3+CjaE0tUDBoQw==
X-Gm-Gg: AZFdTZc9RVm7ZVJK+OFQHu4yG9cAIcitXZWDr6u43P1qyfH1I94hxaBKZYAwclC5GNc
	BbC+8J0CbICrgS//ABzB0EdbmzIoUnC2rFglmzhk0vC1KXNG6InTSoVUEJPBBo8N4hZNA5p/28Z
	/OhuZQ6e8cjKaX9XtF90WUiqU8xL8fL9pMnKOtfHizEE360XA53uMfvYISHkvbmEbSgX51r+vSy
	j0o3/UYmAcVB1Zs/la60CI7nUJxDrKIv4vUkpHiOOlsKoR7QWUO2wnWwnvViMQCnS5AxJ9HMA0B
	QwjiYVCePoa0gD1/HMsGwam80f3WVdEi1xl+klqXKPIA0Rupp3a/dD/TMZUjtumH25j3npiloOL
	ZEJL5ucRSDiMXqQXb9Yu/kDk8TMliJgjz8t7ARheCZzsqCbGGb8cu4BrxqN7DK4mvntfweankt0
	Y3Jn2KrApgg3fb0HhkJD8ZiHS4cEtmHdfk7GOcWfBcKHRFhOrLVhR0NanE+hcJ5P1W5i5rIlgQ
X-Received: by 2002:a05:620a:ab18:b0:94b:a2e:7d6e with SMTP id af79cd13be357-94f11d0f744mr251842285a.27.1797514557997;
        Thu, 17 Dec 2026 05:35:57 -0800 (PST)
X-Received: by 2002:a05:620a:ab18:b0:94b:a2e:7d6e with SMTP id af79cd13be357-94f11d0f744mr251836685a.27.1797514557391;
        Thu, 17 Dec 2026 05:35:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:26 +0200
Subject: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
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
Message-Id: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1011;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1Xl0Q1h97SYjFiedyz58MJTC0Efux6Q0Us3AZcSxH3w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UvW7U8Xom83WjWoEHD4jULRI8zQLGY5kh82
 gKSOFalJryJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLwAKCRCLPIo+Aiko
 1f/PB/9ICOJsfhDG3bJ+OmlMwaxfxzXvBOKyM/jnU/uIA9ijOQsVpAiiClepobpRU296oYVZnqo
 TFaeq+TyA6ldGrdYixLLNklmTYSY2dNisuENI+5nz/jnnumDQJl6fs4JQ5u/WY/YwJbVKQ/krUf
 /qW3gV/Zqeyp1PVzd7nXolK3VAVDobCeqlsChOkZ75L0wLhcL0Wp0bMqDg0g+9Gon0hOyyTzeRi
 krGHiyKLISTTvC31lQSjp4ywvaL9Ys/QdqzJIp8G3YKe7aps+zY994gjDFXaAf17Z9zX/Gn5hAE
 riMH3ChBj1G3WPjesS21EaJ77Ou7R2qLuU9hUGgTMMt4x+jX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23e53e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=pIabIXUxIEVk_nG1BQEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: l4od9xfz1dHhrPi0wX8CATMv5N5O7HTg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX/kvrNyGzLMvx
 cNTeDINWGbtggOgMCGqnNaCx1TXpOBjAqoKdhUTfsUSU4IXAw20Hodl2Z7wEhnzfVVyVVUeImbt
 cSwLHcTWfkkYyrAA19oqb2azdezJSKk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX6Vf7XpCE7R93
 fVlcMzfS3yMqh2awBGnpWCrdWgQ1aBizhvqi2GtYBCD4PVYw+NNwMRw83iDus2nRZ6fHEWG+zCy
 +LEvizN8v1SO8nMGnV12LCuREgSgq/46iVzJ56Dl1SWcDIxQqtX9b3uXIhjLFfKgKJ46H7EFBIf
 566jch8JsYZWLzB/ysVmMLY+NygRjqfJo8EO/9bGGSPXQYvwgQ1uBZVrWhWgCBXZvsznkEmrrl5
 faUXMpNqLt7QE+9PGRm9VAV4uo9QiI6/aGxXHvJ8g91PuHhEtv2pVSapS+gmLS1KJugBpMSuS0A
 T6+LbtrF6gPNA89qszDp3+P9qvcDkKcSzwb1gvbIDr1OPCOtaVOk2Qz4l8ZqkGHDeTJIMA8OhWk
 1tyhnX7o80fdeM+iEyqRvkVhkmvkTeNltvPhHbqOj0mgOs/hKowpFyuHPst2a6+P8L02a9SNTtd
 PDEC14nMLcH6vAZTk1Q==
X-Proofpoint-GUID: l4od9xfz1dHhrPi0wX8CATMv5N5O7HTg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

A performance state the video codec asks for travels up from VENUS_GDSC
through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
controller, but the controller does not use runtime PM, so it never
holds that domain itself and the vote does not reach the CX rail.

Enable runtime PM for it, like the newer Qualcomm clock controllers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8996.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/mmcc-msm8996.c b/drivers/clk/qcom/mmcc-msm8996.c
index b8dd374df2e4..518327123515 100644
--- a/drivers/clk/qcom/mmcc-msm8996.c
+++ b/drivers/clk/qcom/mmcc-msm8996.c
@@ -3602,6 +3602,7 @@ static const struct qcom_cc_desc mmcc_msm8996_desc = {
 	.num_gdscs = ARRAY_SIZE(mmcc_msm8996_gdscs),
 	.clk_hws = mmcc_msm8996_hws,
 	.num_clk_hws = ARRAY_SIZE(mmcc_msm8996_hws),
+	.use_rpm = true,
 };
 
 static const struct of_device_id mmcc_msm8996_match_table[] = {

-- 
2.47.3

