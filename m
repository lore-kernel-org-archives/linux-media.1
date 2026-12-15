Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343292;
	b=3bKB3eUqjwEcElsNW/B9eWRDuDo2JG7oobD036zjZ9njrvsH6UHrsqAE0N3bzCCkCmyM
	 XtpmYXupnPKT+muEbYtl+fPjG1z7s2zXCUGR/KXcS4IFt2LwSjrbkY1wj3kmKFbJJra/N
	 Qt9Ip61dENL3rsknTomrQqRVWP5/cMuOUj6vFNFMVRGqUvIabude+6ivNzujo72o3EK6E
	 D01ntLcSc/upoRIrCtm6spuWLknVoobUvffj2kjdlVSDrAleDVIuG2YlDQDBEEpmr+PPH
	 O1XN9f8xMSt8E4QEb6/6gifsbwZeX5TT0Di88634v5lnirqiZA81f9mj2OfPzIwtc4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V3yzATWwd6Mq242RIhk27/uE9tSt5PPAUipdWNBKbXo=;
	b=c+6B8DScbrABoHduWLcbwfQb+KtYlZBstI+q+Lf43G9EdLAMYBDGbrph5zo+g0VNPdaL
	 lKJAaU9k1Mk048JOxee9EG2sN6BUXkOYMlAUSyKJpThQVOGc2gPxsAmrIQotrJ/wHwZgh
	 Zn+cS0y1ZrLGoSC5x+esFj0bNGiGvYVbL8/P0hiMNjsSpybT2I7Cvaiyg/dafkzuIVTBW
	 ++CHvi6HNCqXZRbozAD+Zib1ebwcKPpaw6LsPnFNEK6tq/nhbLSGU192kgC54nZtDo5/Z
	 +af6AUuZ/qJsURFxhpZ8O2KZ71zWxdw22kMjfal1bnaDgar9xCzVPyCFAja4LFpQZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPg22V9a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5goVMvX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE69606A327
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE69606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPg22V9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5goVMvX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1dnc4090919
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:01:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V3yzATWwd6Mq242RIhk27/uE9tSt5PPAUipdWNBKbXo=; b=SPg22V9a4lbhsqc5
	Jw5xLPTuuX3tAU3VOPvASaSsvlWBjJwjDNibTRU4yZMimybttAzxnnlX8T6LGktw
	G/jM89tJ76hgTI8+pqTgxmKe28Rgc0TvL0QK8nCoVgguobi/6T4gAdH7MyUIl5Hi
	zvmbdrkKX7FbzrMxpxe9caeHOxJC/pBUGYMF/Dmx1Z3oPtNcuu9gn6G0XVREbIKz
	BbwttYY3vjlz2X/XP6mANASuO567lG0L56osH6spTiPrsSMB7D1wAoqdcChuCNLy
	ur8cDiTDQqVovp32WXZ7N/tquZpCMaFUy8nZ+hYvlkdk39Hie5QDl9HTuxu08AQJ
	Vmm/hw==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbps6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:01:30 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a7de733fa9so723493b6e.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 06:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343290; x=1797948090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3yzATWwd6Mq242RIhk27/uE9tSt5PPAUipdWNBKbXo=;
        b=J5goVMvXUIVZ9TQpIh/bJu5nzFXFf41rAWcZR5OgWT8nqTGmuinp6EuOLI39x9e7ib
         o0ESU4wvkE4xfDXcUxtylcThttVOYkIebCrFT3tZixPYAe4D39CCNW9/7CLgzNjK4I96
         pFiK69rZmhgd+lzfx5O2dGfx89bdcT2OTax+88d4fr0zco1iMOMuFarx5LsvAYXWeQbA
         3rko3ssoPBzvcQFqqrCQVY/VgDjmlaUfCxarwUrzdnDx1jix4jQxlM5fjy1+SuAHxHkb
         tzBK+Tt2hm4ww8Sc8PiviBHg34husyjfa78GRKXNaR+8rjYGyggyZmNUlUmAAzvEtTae
         KbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343290; x=1797948090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3yzATWwd6Mq242RIhk27/uE9tSt5PPAUipdWNBKbXo=;
        b=F5qzP5gUa1B+kNYfXQHkv7voqANvKl8g0hCgJXInLHjtHyn2Oz8TYofbeWVCR+ZkMg
         lnxoM0l28pF2uyfcBYtxH2VzzC5tf7fTqF1H/zQmokojBtIKxTE7VSH1r21IjnxJeoli
         feabHGuqE71dUK78HYZPk1wX+08EzEzwfNVjYiPH3IQQKHl95NzwnDc0KZa1mKWO6sTq
         M+19q9eIMog3I7kWUAuqajd7aXccu1u6kLzQh5eY4ZdXVQBzuhT/hU4NMHJdEAjWdP8c
         1yK+fv5OXaYT/jOkhXsRlVXPbhK5fyX+sXClPTAkwETeGH8JWOSnNfvnMJQmTXBikhas
         sXpg==
X-Forwarded-Encrypted: i=1; AL+hErFk3cTqQpeqd+qkOWKcRqwHRGjJ6fVVyM560QhlkIrRy/ZCQx7Tw5s7zCBo6Vn5x1pYD3RICX8JGhWRZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZxRLUoe5oHlALgCk5ZYkWhestlulG15UylNvj+3l/pIcuSd89
	CGZHv4NFAcVGj5DCU5MvbGJoQ1uzLsMgwNGTte0vm5cZHkPZpzGgF4o6keR941rR4YY7cu3LliB
	+KKw9ONdYC8k8iemWsy987O6i5rHInpeOTMoxtN7zDmGer/3eVfSWSz05Yt15aZtEog==
X-Gm-Gg: AZFdTZdkwX6DX+rlBmLycDbW5ynCYXyinXbvfVZ1nVOBa+BRhaXsyw5kCKQnoP1kOm8
	7Su8OEOorYv7lmrb2+qLxkkNuGMdvti1+9iQbtLB2MtkSg5TgJFPherJi4gX0G1QpAMDtd1yl0E
	AiYySn4c0/Lf9hphGHQb6WQVqA2Wi76H8cowEUKkCAjx68GzIwgslV6ZCAxH0fgqkOFi6A0j18B
	mHKK2cLiIujbja2QbEIbaMh0CpMeZwim+GIUeFYLcxKY9AEen14vCAPum2HhF8FVEbLghMjDclD
	kD0UjAmjtZ0NyADM/bj+6qgQoOhncPXNa4aVft0uLcdePZKJbcXiUewHbTG7xrYqIlafVIkQZSA
	lgJVCQpU8eeQ+4Ip+RL1kz5WStuy6oWd3qt/gKV3pCPzp8NY2RPE2qAXw2vLuuqaRZaV7pvHth9
	56Y9GnlUEyS18KTDldUivDrMlG1ZNhs9eSVLVbiMBGqn0Z3vPFn1CSH2inHRCReNMdKbDAOUg+
X-Received: by 2002:a05:6808:67c1:b0:571:ceaa:3e16 with SMTP id 5614622812f47-57fed54b31amr9919570b6e.0.1797343289753;
        Tue, 15 Dec 2026 06:01:29 -0800 (PST)
X-Received: by 2002:a05:6808:67c1:b0:571:ceaa:3e16 with SMTP id 5614622812f47-57fed54b31amr9919529b6e.0.1797343289277;
        Tue, 15 Dec 2026 06:01:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:01:17 +0200
Subject: [PATCH 1/3] media: i2c: ov7251: fix the 240 MHz link frequency
 with a 24 MHz clock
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
Message-Id: <20261215-ov7251-fixes-v1-1-b7811cf701f2@oss.qualcomm.com>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1426;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IJUoQxoSxhckHSSQFOFyFyOAGDZ9zlQH58pXBBgoS6w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIUg0CMSAfGVaA5g/m33+8djYH2xm490gy2QG7
 P3NkFk4T4OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFINAAKCRCLPIo+Aiko
 1ddsB/94vaEBPW/ibsKsa+qBxPfp5BLdd5JvlfR5dyVvAKtKX85wJYciz8yVdW5I0CcbfPftusn
 U83QKuZ0/kSZFdo1bw1rg8tjIKZJ14cZWtrJyOaSA9jLL0P02hBzcBTShS6Eziq4ODHIuc9mt20
 0r/AfHt0BEezjr6e7o8XDewAeueI3u+jwwCp86KO9MhYyn8Y7iMiJDxvIAJ/5zQz3h5cLqOQ9VE
 CQGnMh8ZjrTdI8raG0tSHSVMO79rYBFDfDP+osk7QvsCUqp3G+Mp//GvwIopJwKJh5uNzM1vGCd
 mVew0gl05ZcsKPTR2PRBzGuyceHCg/k+AZXNyU5QnIv57zQj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3vOnvibo6P+W
 vYrK2LPhEdaJj+9CuFWvuJc6GSIFLaJ3tuo6dSftzvk3YCibJgHBlrwZu7C7IEAC2yz+XdT/42o
 RmuatSfOPpi4MOuIMpjEaI+isPCO1RQ=
X-Proofpoint-GUID: OaTEVSCfOXDnT8GqgOd5IbzyUy2lA25B
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21483a cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=aloEZWbALaZJbQ23LNoA:9 a=QEXdDO2ut3YA:10 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-ORIG-GUID: OaTEVSCfOXDnT8GqgOd5IbzyUy2lA25B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX8Q21RIvcYufc
 38zN9Opq/3xEDRjV0F3D6HJwVvGoP6WILPUiwmZ7qUr6iQU6HgI5FHuvWaUlHlKcrwz4IVxpM6h
 TDC1JtBFunEVK3W7rngllGKNyplZ90QA+qZFfcXSjTCnjx/ZF7r+q48lqHq2yfswBsj/vaFtGdj
 IgHImOa3D0jF4X+zUYr4Oo1c434t/8U0iVq9AdIN8T1hBiYVFqHdMS1DtXJSdOC9o2FXP0qTWWW
 TQKAjrqbvstKI0CUISvWJeMrXAGQeNEgC6VgNY7fZhjvxXi9sgXqun2kW2FyUH04KgLqYYg3RlX
 y4fETbmE3uI2MtMocMtCkAfEX9k7uF+vqe0TblvFOWFLyk8PSMp8kStv0YGHKUMOk91h3Qjgb6n
 6h9R+9bJtjbppVuPvseAJ0QHoruoDfGnwy+G2jGD25tWZ2IizSye0qCvehVPAaRdgjvVW6FwG/W
 iyqm7zP4MdQFOtakqdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On Qualcomm RB3 the OV7251 with its 24 MHz clock and the 240 MHz link
frequency sends no frames that the CSI-2 receiver can get, as the data
lane runs faster than advertised. Sampling the CSIPHY data lane status
showed that the high speed bursts of a 640x480 line took 12% of the line
time, about 800 Mbps rather than 480 Mbps.

The PLL1 multiplier of the 24 MHz settings doesn't match the 19.2 MHz
ones for the same link frequency: with the same pre-divider and divider,
75 at 19.2 MHz corresponds to 60 at 24 MHz, not to 100.

Use a multiplier of 60. The bursts then take 20% of the line time, which
matches 480 Mbps, and frames arrive. PLL2 drives the pixel clock, so the
frame rate is unchanged.

Fixes: d30bb512da3d ("media: Add a driver for the ov7251 camera sensor")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/i2c/ov7251.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index 9b9bc1226e88..f3264140c747 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -183,7 +183,7 @@ static const struct ov7251_pll1_cfg ov7251_pll1_cfg_19_2_mhz_319_2_mhz = {
 
 static const struct ov7251_pll1_cfg ov7251_pll1_cfg_24_mhz_240_mhz = {
 	.pre_div = 0x03,
-	.mult = 0x64,
+	.mult = 0x3c,
 	.div = 0x01,
 	.pix_div = 0x0a,
 	.mipi_div = 0x05,

-- 
2.47.3

