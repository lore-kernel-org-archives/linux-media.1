Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316829;
	b=ZL3xHfN7SriKM82qKLSsLrFItLz6/iIi+7BMagxLBc94Afoh5XV3PcgH3kMXmJdKG8At
	 5GeQ2rsjT7nuUHJ5bi378zumecK7Izw72NdcxPuJtVLUVssd15ywUziK2F2cG4oGK8C9+
	 3yQAAO8ywHaRRp1vUwm16bcSyAZCSMhWzhkevN0pmT0GkCcOgWLdCgaKUBkmA9FDIy2X3
	 smPFPVq79rYF4HHzpmL5hcixzkU/Tiw4HXzsDlgV9cpHwTcTAx5XfOBYzu8Gr1+LKbb3N
	 BWZL4DbT7r/O8YoMnD/sRI6UpBuoeLQoxAZNbrza4/T5Nl/DoL7FHxqQagIGmFQ+1EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
	b=GRIZSvCsLSBSePjM/VMnM/p6MB62sZwoXJpsa08JhgZUmuKhr+DlZPGakfNET100qH9l
	 e1vyyh8OlgkcLbGj/oMUcmtcGO9PZ5AEUm/V/oDvLJ9A4fjvzmH96qlHxF6W+9tmepEab
	 9yMsQUPDAzp0tA29laxSEG3e7c290+whfAnFnXYLnpkHLslM2P+DbIC8Kg73VLBcgzLQ1
	 E9BQm0oZf+xFDkDXr4wEKv9TejnwuOvoihryfIEd+u8KSVvSdx6pLkMNh53zktfDeBATG
	 lWCX+guDKVnF6jM43kMMDGl+/htZq1Qeq2pFLX0Uj0TeeYU4zEXOgXNQTM2Rv/bjS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRqrk461;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7kjkPru;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC29B606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC29B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRqrk461;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7kjkPru
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmILc165193
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=; b=TRqrk461HcKR3Kd1
	31HhAjd0sCICJ+WZ+t74wWrHXu90e62HRRabTrSe+SkCk+fPaXvW1jFOmS1yPwoi
	s0YFTIQV8J6KyIIy5gbkcFLlvBWlXoElhI8PFFDdPXZIfg58ThJfipMLH2oFdKbI
	5cHtsJPlXIGsQebD8Tp+W5lSnsVyYJ/+uVk2XcSoxMn4VyaALfJVx8nc+DWEQ7ms
	of9LbOUQ/HRuT+hQ36sMItnSgr4VmOOKwQkB9XiiRDn4Rx93D0wFcrB9N11RepUL
	ATKrKxH79aYQLdmV7ZGQsLYvvBIKPD7bztbYjKpVbZ5ncEQRB7QWy2pW6x6gKDSn
	9OrNRA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9actu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:48 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc37ee6562so19567137.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316827; x=1796921627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
        b=O7kjkPruxkUVDEUgTDHFsySgJApb79sPcemtaFxMFC1T0267GgJtNL9wirrcsJ101U
         fZfM3QLkfYjoqkcRoUNM7T2+/kDnRInvYp6ERgRVy1uqlnp5peMtOkGzhl27uzaL4eki
         QOuV3hHy6ydMBWIV5/e8kdW1OF833UduMH2Ovr+dzAolj/OfVFCByD6wl9vmtsY2xdgn
         BFkrNp+yPrk/z7+lFj46d8J3tA7KYSPWOaUs5lrbsAHl/LHulC9pJSZ4Pe1mrd1pP543
         3J97VX+UQpYc160qfUoNeq6QZtDUkPNghOjHjRCW/k5JHHYFqR+rpb89yUHSTd24ehLP
         ukuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316827; x=1796921627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
        b=O0am0Yq1F6rmfs7xH/4pbTB5/XIrPVpT6RE2mnaTrlQM8ypmYtNqXuMqwqgbSZktQ8
         mU7bBJ9aisvtjREte/BUa4eUoSaOwokU/L7WsQoZTmno023AhtMQYQOR+AIsRENzZAGS
         N+ak/EWZcg4TFDprkAY0ljkzlLlLjTy27NDnglMrEXWBMWmlrjQLE0foFNnxMRoJv5Lz
         EIfSaMgWUQ4q8Uqld63hEQty7mqKYdPJ1FCaOcgbFdcjxPkVqsZz68Nl/gCQNhGeDnY1
         7MH7g9wkllVoLOcJsos5NVYPK9xN48/bNFvRCSn+78zWQ8rdk0SH+UPu8sOsXNGcIgVX
         ZRQA==
X-Gm-Message-State: APuU4Z8IeLaT5brl7OAO+vjCCDtzTVvAYcyfqm/dacSpWdFGVVP+Fumd
	b9Ji4fQuZLfZXzWkzqn/qTeqS6uNWoICQCWn3bZEbZRATGxAJ/XQuL7sUOR79eMa6ge+Jg1u/eJ
	biqiuzddWUiDQWUXWYCEg+lNiKhHdcXYkeLEITs19iIaJzmrhdpaTuaSSUM5vgDYL9w==
X-Gm-Gg: AZFdTZezifLLemNMcw9OehWR9KPOyRaJfg35+a2ndAmJxb0ReHelj5qJ8+/0b8xhgO+
	wxkgvulDWv2NUuBhTmDntLYLsCNj10NoNm984T5lfgIpEXn0KwLc6ybiHhhs50YOgUi4/OvGK/t
	fYf+VSUCluXiyWhONlHREvUQKaxSYvKdVej6Pi/ed0Boglgs/9oxN4ne2RoUxPO+JmRzfOkx1i1
	uTuxIc3DqFpc6tvv2dzVaCswGwIieBX550NJmA00jRCQFu/hWH+y1GqJrOHFdBFpQkVp0KMA6e3
	pffGyKI+r94FPOEjxpOMxsD1HszqVZ/i7TYhFm6DhGJnLFf25UII1GThqimXB2a9lXHA5I1IEqg
	49k0UVYEZdkAMO3OzQj6HmOv3ydcdH4GNCajOAatH7ykYS6kUJKfdQd7LohOLMQjxv1yq0N5oNp
	L8+rSzf5ubBND7CLvd1YlJ+AZT+C04gYxjq+keroU/KPIcTf3WubXzGZIcy9Uz3atunayE8uEfP
	ZACSTPCfgsiUdNjdRY41FrSSZA2
X-Received: by 2002:a05:6102:5cc8:b0:7c5:4da3:aefb with SMTP id ada2fe7eead31-7d7396b4513mr26883000137.34.1796316827069;
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
X-Received: by 2002:a05:6102:5cc8:b0:7c5:4da3:aefb with SMTP id ada2fe7eead31-7d7396b4513mr26882975137.34.1796316826444;
        Thu, 03 Dec 2026 08:53:46 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:40 +0100
Subject: [PATCH v4 05/14] media: camss: csid-gen2: Report the hardware SOF
 timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-5-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b119e9c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: O1Dk3d4h7FLAaRNJPlGBGl4RELVAmlmx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX5XmT5WDbBFKl
 hakMjNuD8Mdizvg9Gd48UGaShHwGqacRQQ+qJG6QTJ0ZsFFB16/p9rnMZvEz0kTbO8xMu6MMwht
 MPzZl5T25hvK+n+iVvCaHDti/nm+sk0F3ofLvcCUdGfXrlHmBH0xAoxHpzGZ3WqmQPAdOzdSaZJ
 Kzau4t2eJdrp1TeqUHhUR/aF3X2egupKS00s64QFwuwJDNNwCoB9CxHBQlYw20tu3mkWAvppeKP
 XXNq4xJLztu/mL2rhJQAguj1e4h0BxkxdrOEwm76eg4Sq0BBQjDFNBmbdgmqXRv0PNOt6ICIzHT
 mOuX1CnB33F20eMdTvBhSWo1A7YBXMm1lNfRhvLWH6RRxp3mrU/bpj2IWC2e1MfgjyCymG3wAim
 VBni2U/osdpcldegOcAI0bHDvlmTc/3Gx5ivunKFHDIpa5UkW5y+WprcNq7KSEEJPZcTr9LTL6h
 73dLQzjlBTFcXGK95HQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXw4BWOyIKQMW1
 CYEy0CPp2YRxmhV1haSB70JN4YU2okFY+oRwKhTkg/GYlzbK3hxcS3urTPwvu/t+LtddBbTeUNV
 NrnOcIVZ3l9VIAxmajRDnFlYrdAxero=
X-Proofpoint-GUID: O1Dk3d4h7FLAaRNJPlGBGl4RELVAmlmx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

The CSID latches a free-running timer value for every RDI at
start-of-frame, a timer that keeps running across system suspend. The
driver already enables that latching, it just never reads the result,
leaving the frame sync event to be timestamped when the interrupt
handler gets around to queueing it.

Implement the sof_ts operation to read the CURRENT_SOF pair
instead, and let the CSID core put it on the CLOCK_MONOTONIC timebase
the event carries. CURRENT_EOF and the PREVIOUS_* pairs are left alone,
following the reference Qualcomm Camx code which only interacts with
CURRENT_SOF.

Upstream CAMSS uses a fixed mapping of RDI to virtual channel, hence
VC0 => RDI0 and VC1 => RDI1, so the event id indexes the register block
directly.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 85e9eaf78df75f95d5f44f83b45dc7a3633401d0..47b0881e9c9942eeeaef53d8aa6b466ca21a366a 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -376,6 +376,20 @@ static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
 	return 0;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 /*
  * csid_isr - CSID module interrupt service routine
  * @irq: Interrupt line
@@ -459,6 +473,7 @@ const struct csid_hw_ops csid_ops_gen2 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

