Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922505;
	b=gyNnbQG42lJ/ulmBqlLBdG6yEgKY0Lgzt7hQGy5qaEHHvpKD6/pcugGROnIep6Ag6dH/
	 Gh0CEf1kR4R7kwHSZXxnI8LuYP3NWYXyu8zkjU8HX1XgIJKkfbw3VLexVlHs82KSMyQLA
	 9O5KiHI/P+r96B1P2h83Xvbvw0Mx9MLmtcgNiFkFPP2/TJFUpDOMx68NRl0cP5HsSNnNl
	 p/NVinpKfOvwUrHT1z9KtSSPO/onMHxewuxFsZT4Q/KlxAK/32vbKOtdlsg5cfG/0pDJX
	 bpMlEMGQ6l5jVayL6APWV78ULsrOujZx7P0+vRB4qm90o2FSu/Bzed4NuOEUTRJ9oKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BfRCxE0izSXo8R44hq5mLIhCY7uboD/A/1/P5vj3PiI=;
	b=qmKyIyK3QWJ+2ea6/f2hY7e1pNwYGx7r8nL6NLcUVaOR05f9JT0ebXX+9k1V58VSJWkq
	 r1qBFWpvGfO+WPgEa7JZGwRaBsXvItVp6afPR88+dump2KWtiGhtPfCCPCEGUrMygQKBy
	 rFQnve5b5qXLjlBQcqV4/kgEcOb45oPs/V1Oj3YnQ6r4T3DR9kpUXps6I3NQebB9Dfqrr
	 Hp3rsF7dPxehPMKLM8vjoGqfVsc+Ry4EuGBqmxHWP9dj/Oo+kTKB6smQd3nJrfpi/FZbi
	 FMQeePk/8q1lk+8gE8kcp0sPjxgkMsLrQwCQpczeMg0dXIye9uIXXNDgaXPxkOmfyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aAdsI0RJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5HB6eys;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A01606A336
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A01606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aAdsI0RJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5HB6eys
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V32r2818266
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BfRCxE0izSXo8R44hq5mLIhCY7uboD/A/1/P5vj3PiI=; b=aAdsI0RJKzzEewOd
	WnTLilpBwwtVPegTqbv1OSvrGurTpCP2OreBGEY98AitxNnEQjtP3YUrqgrkzfc/
	0HvoDJRG5ao4SmW0BT/lE5/X0An6Y6PECjAyCj3A7h0XRBOxVg/nNyBMwc43+A08
	Pv038BCDSwIisGTkOfSumKWehBmxaqoEAZ0GYzFSh1wWkvufh8z29YjZU+WB8g1y
	oTw3hdLTGEBqw/+fYG+mexFhtwgZEXBRxITOA49giFWjqzeQ3yooYrLobTl66ddo
	6ptbKjZwLhMnflFZc3oF0WDh0lX16WCpR4CqlLMB9Z5eZDxBeLm9+MnwjPLLGbtb
	PNqItQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gebpg1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:55:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f76729f505so6097605ad.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 22:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922503; x=1798527303; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfRCxE0izSXo8R44hq5mLIhCY7uboD/A/1/P5vj3PiI=;
        b=h5HB6eysVnRl7StHPMfjYUYcZ+NE9mXjQ0mRR10n4MYls3HUhf8eTy6Ga6nA90N3jO
         ldaKWaRGB+g224CU0U/z5jCeHgBeSzAO5LHmUZDrAnYl3wpqQpKLZg70pluEmGYIw7L6
         iU8bOv88tq5+ZtlNMj++sGE5GGMnwCN2OrXa9DBHMG4NVjW7j8yZV1jbGieqEqs8h2Fx
         I7wmP+if2p5WpGgGNUVCAZbS6C35QjwAMhmuqYs/R8FazOylByjyHLKHQSGKbKHmzo0H
         reaxw3PlwQDPdkT1JNZIO803g+dxg9asY/AcaNjQoiBHCYTS/J6kjDkP6eWoxKxRou4m
         EFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922503; x=1798527303;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BfRCxE0izSXo8R44hq5mLIhCY7uboD/A/1/P5vj3PiI=;
        b=aShM34K6L3Qi/rNT5SYOhDkthNwC7kijGTBA3EvH7vN8bTo7zDNjViJ6sFkt1nzLAA
         aADQXGpFdMwW+mhgH80T6u4L4FhcIjF4vZOUv/Q/qfhNsBQygoR6J68OPPL+1BKJdya0
         408F3XIl+hMOjruRGAliBgy0ElETAjoWrVfEXiMw0bdkme6z3rZ1z8h8XO5hy7x2zyHo
         GqbQgA/5TDadBpl98QLm6wyriUotsgn08NYyCQ1Yx5aXukmNqt04MjINhobUk7MsK+DY
         2nweVa91GJuFKNfaEXvcjp+2xZ17xQIu85NGrQTRnWulUftyk/y8+ScmTrFj1fUxGIJT
         ACnw==
X-Gm-Message-State: AB4q+uFNaYoSY3NUnmF1KkYJQfkVhqY/pDtbbfWes5wEJ7Ku+W2upqC/
	wWicGlDg2QG0CwB0iq150Fi+QiUIkyF3y5ZDMRc3iHqGuy6F/n24hq6xdH9zmYgxh0ZmXzDGtJ4
	ZUbrnqLATxvVB+WOOVrR62Z+fjuGDE6TDaQ+pTeqj1biesUDe9x2b97cpkkUGWqYNGQ==
X-Gm-Gg: AZFdTZfegxNJxNy3m5VbQYJIFS9h4jdT4bS203yaYPG4FbWY6k+VjIN94N4Vq7Z5Db7
	PRn8izuyBiB04+vluMIl+Y5B0L1FiNMvQHnB0nrQCaAcGUepC7gCp/RNaIOyHkxcge3HUWThYn8
	S4NusZXI4Z8mERSQq01hhIvSdlVt7oHVgLp9IV9aetl2t/gJgic6N6ngDJdyGn0OhjoPd3pAwry
	OioQAr+Da+FQUjyZuOj7NMKDUy4iTuQTy4phOVUcEnM8IZkHKA+cCF5Z2svbDYsq4oymLTb09pc
	22gZzA70QZEFoRbB5vBTwRyu097lnQY2RdWcLtptme/l8flOYWTk0BKaa+l46NxJNmdIQIFFCRF
	/OcwDnunObv8p/GkQm65uXnUbm/g9BcpYaddB/3/giPZgZU5vAEsmoBwvy+WjyfkicQCZQQJBp3
	m3yOs9pWToA7lRnvc=
X-Received: by 2002:a17:903:9ce:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f77210bc24mr10124005ad.3.1797922502821;
        Mon, 21 Dec 2026 22:55:02 -0800 (PST)
X-Received: by 2002:a17:903:9ce:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f77210bc24mr10123685ad.3.1797922502272;
        Mon, 21 Dec 2026 22:55:02 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:55:01 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:23 +0530
Subject: [PATCH v2 5/5] media: iris: Drop duplicate defines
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-5-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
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
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=2689;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=n5cKEFDvluliY5+aDTB0AfCpR4wmmvNUBC1Zil+EvN8=;
 b=Lk9XBfimPd7Zve+dmIZoy1T0xvCZ32D6Q82KZAxj2tQ7bWFWtMZk9RHaK4AsCzIqMWoSN/fME
 VospX76GcdFBjU6kl4sP9avgel0DsOXQVba9ca94VptZe79AGMISIqf
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: pIeeyW7Xj3FpWvkgrgSIleIIkeTYzCxK
X-Proofpoint-GUID: pIeeyW7Xj3FpWvkgrgSIleIIkeTYzCxK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX8045BETZYFCq
 AA/TvVztc34GEhshZ+LnsZaCWtGnSxsYs39iVFSwoaWsoeLQh8P9M4tCuFSTIk15uce+Hk1QqeG
 0TbOVfwDura/LYvZUwqyD5Evx7LYKiajnYylCa6u6TauKwHuL+YbUb6MZAeHqusQgqcorUVjkdb
 Po+07RhPAyxM2Dw7EweO8IYaFww0Q1MIywsTT/oNbQ9rjQ3EpkIULgUBC9Y9NH5shJOynx/WfBM
 u93hZsKqGl8fjCS2Qhr5kFqEc8WHadiQHuQH9Z3vKvWKsy4Nr/4lOZMeTKLmv+uAbw4jzT92MP2
 07IC7v5fH312nP7oSI9FMYSSBBjv+WRTtM3LnImsXFsrR67MTT0xvDQDYc/O/dtusZ/zQekWy3U
 F1FtQgrhNUkpy8kqA8DQchpTum0UQeYzvjbu6Kti26h+xjgIwiEsKfofRCHaNjfZzYz6kuG0xE0
 CefihYoRcVr2+m1vTcQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a1ec7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=nepAaaA2jC4sTnA6g80A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX59J5nrEmvhTz
 UAs5on71RaLclF9VvprFgpD8B/a4gvr3dxzjBEY3XiGgZCYXpiawV9RxVPrRfLWp5Z9LJzto1DI
 uTRLmgSsrFMVVTW0xYwM8ylZJIJrm9Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Several defines are defined twice with the same value, either within
iris_vpu_buffer.h or again in iris_buffer.c, which already includes that
header.

Remove the second definitions. No functional change.

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     | 3 ---
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h | 6 ------
 2 files changed, 9 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177f..5801679bb07eb 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -12,8 +12,6 @@
 #include "iris_vpu_buffer.h"
 
 #define PIXELS_4K 4096
-#define MAX_WIDTH 4096
-#define MAX_HEIGHT 2304
 #define Y_STRIDE_ALIGN 128
 #define Y_STRIDE_ALIGN_P010 256
 #define UV_STRIDE_ALIGN 128
@@ -24,7 +22,6 @@
 #define UV_SCANLINE_ALIGN_QC08C 32
 #define META_STRIDE_ALIGNED 64
 #define META_SCANLINE_ALIGNED 16
-#define NUM_MBS_4K (DIV_ROUND_UP(MAX_WIDTH, 16) * DIV_ROUND_UP(MAX_HEIGHT, 16))
 
 /*
  * NV12:
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
index 2085e316a6bd8..404e1b1c89263 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
@@ -106,7 +106,6 @@ struct iris_inst;
 #define MAX_PE_NBR_DATA_LCU16_LINE_BUFFER_SIZE 96
 #define MAX_PE_NBR_DATA_LCU32_LINE_BUFFER_SIZE 192
 
-#define MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE	64
 #define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE	16
 #define MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE	384
 #define MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE_AR50LT	176
@@ -117,8 +116,6 @@ struct iris_inst;
 #define AV1D_LCU_MAX_SIZE_PELS 128
 #define AV1D_LCU_MIN_SIZE_PELS 64
 #define AV1D_MAX_TILE_COLS     64
-#define MAX_PE_NBR_DATA_LCU32_LINE_BUFFER_SIZE 192
-#define MAX_PE_NBR_DATA_LCU16_LINE_BUFFER_SIZE 96
 #define AV1D_NUM_HW_PIC_BUF    16
 #define AV1D_NUM_FRAME_HEADERS 16
 #define SIZE_AV1D_SEQUENCE_HEADER 768
@@ -155,9 +152,6 @@ struct iris_inst;
 #define BITS_PER_PIX                   16
 #define NUM_LINES_LUMA                 10
 #define NUM_LINES_CHROMA               6
-#define AV1D_LCU_MAX_SIZE_PELS         128
-#define AV1D_LCU_MIN_SIZE_PELS         64
-#define AV1D_MAX_TILE_COLS             64
 #define BITS_PER_CTRL_PACK             128
 #define NUM_CTRL_PACK_LCU              10
 

-- 
2.34.1

