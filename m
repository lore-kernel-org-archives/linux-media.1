Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678869;
	b=G2tseQdlttXCKR/KRAoK9Pr+W1VrSSPf5V3JrJCiZ1YnGzY1fc4vG4G+a6ztBSSB7Nqc
	 AiSp6A0eBV32J7Ld/NfSw1zxwYaVqxS835/hL+DTrme7Uo8rtnZFyBUGst6MUMB34FZ19
	 Ma1uu0jZ7gXUEg7dphORKYDtzsuRlA6y3M9DdVDZ6Hg6+CS0gcf2CgfCvGCg38fqTiQtI
	 E1FabcgS9Mcr/rP7T7ZU4ylej+2jHQUk2OBJVlrehJEmVzpPDFV8D6YfKdIW6c+khjbHN
	 kNJ/75wPFurF9SLp9QlAC0INQI1BYT95XRSeI2Fv1CUhqHDHDeazAMrpDhFXskJIkMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678869;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b4PXLzf3Zu0RDVTK/SYJZx8dmsCRQdBVLepLKzQpNN0=;
	b=zixk2DrKixdT5aWR/Bn7M9zQcKLJmBayEMUpT4/eET6qVLRIXq19XYzaUME5z32BjTTy
	 DSjiWzRF8efg1QME4cSXQFuZGAF7zOva9D6RMjcR+59VZgdcR5ZNIt4UimXYR0/TN2vhE
	 lxfAEyPiIHx4+AxeKKoB0GyDgLRS6armPTPETFKkZ9rR71SmGDAh8X7tz9koBkmOjXQ0H
	 hI1bcaVTVQodaT7QxLEGhBdiDMF2IZ8zmbVDro4GECILws0PmypxPS0WQLV+nT0hVf2h+
	 sOYEg840kjdyX+ScjBiWNbcGAzCfEeCQeed0OSe6h182+U0FUHRiOWZJTWYdJv8u5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f4yOcDs1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMZ+2wBB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E94D606A333
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E94D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f4yOcDs1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMZ+2wBB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u7O91805400
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b4PXLzf3Zu0RDVTK/SYJZx8dmsCRQdBVLepLKzQpNN0=; b=f4yOcDs1whl65o5M
	ioieOHlrHQQBCihdqU2IHasM/C6nxtNV9KOp+sXKGXWGDMJK5Zvogyh/8YELZ7sX
	CaKM+oOzsmQsxcfwKatRRmKxSEPScf7wKKGQaTmz3DCGFu/5VQmwi9L80PjE90/O
	wfD/yuGNwsSZaKuH+oZLnz0T4M2ZtViYBshPJRB1T5C7/V0Xq7UFQS59pVMm0HRA
	fu/Ohv3+uQ4YxjwykgABGLNDpohNoUFGbkBp05NkgOz1YYb5sz07CP+l2AIGCTA5
	WLLTsD5P3oHxYJYaFnNes+CnkwaWIqgf2EsXDAHMF3WxTjht/85aX6H61lNZaYCG
	WoI2ig==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugsr2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cf0da7f56so684260985a.0
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678868; x=1798283668; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4PXLzf3Zu0RDVTK/SYJZx8dmsCRQdBVLepLKzQpNN0=;
        b=JMZ+2wBBJ8WonItFqx+x9/yn00rzzYFo3Bbb3dzv/XFCu+6CwSSl3CoDNRsR1XcObe
         jBmkfAhxHRWEKR+oJ0TS1HJgIOoNK4CPv8GCgEDO+g/3yBjORxBkPcfk+zRu0dyE72pa
         k2bjYibpdAx0gA7W5SyiklrOSv/ashW1nLN9WJt8pzDHYFtEF702E3R3RfJ+z6StEmqN
         dPTas4jCPhCsqKdGiV68J6X14UTpATdOL1VI4pJ5LBsZDiXgm6jXE/0/KMfWuZclrRvD
         A9J79ctyV1AMNtp7ETE8AKlUOXN8Mlcry8JqYvB5t/drpbtOLn6bALce+FjPr3HGeuFG
         9qAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678868; x=1798283668;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4PXLzf3Zu0RDVTK/SYJZx8dmsCRQdBVLepLKzQpNN0=;
        b=wL7h0C6PLOwnDYM9FleMfKZW20K/ou+JWdDoGrT3nlTxu6bZ4QTM2pZcNazcfPxv4P
         iaKjosLiuG4kaVJ9/8oa2rQ8uOfHmMuXuoA1EOy1OxSWiOslGXe1YYrsgJycXrsKY9C3
         l+h9ykwjyOMtRD5T6SAUJfKfoLY2+8zEQnG1RU1L3UbTdoI+5kYvJgofcKTQ+Au1ZDpG
         vED4LKI7sS45GN4daGnTlINFBNR8fzMcnrgfD+Ovn77g9TjrhdX/m39mz4VTTilW/tUp
         nIfqvorma9JXbXa7bAUyttCAY8Z0MniMeqxIbrAP2ptYisuUZSus4fXbdVRDqY26aFSD
         4ITw==
X-Forwarded-Encrypted: i=1; AL+hErFvjPYZWoEtM01O84UjO18byU1+CgUP5qb3fSqK1oXKfLHIwcstMUTTBk3MBMq4/7EVL20wd5qN/Jh2Iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGK11KfR5bGZgcxLEdlm1Fy1KIkEyuH4nAwAj10+m0goWcZdF+O
	ZpJUJHavL6oYRMNxReKFJ3eVe3ag4yzpLditk9qEYzguobJS1m4tJqFhb0fsLMX00ZjCJaoooiW
	5gKPKRSrmT4Bz1m3CYcF3rghJ3kdAHbipGjUaJ5Gw/duX9d6nVbOvuJuVh5uIU2eJGA==
X-Gm-Gg: AZFdTZctkGpaV5EeEqHumbTNZJ8l5hZ73xuIgqDWYd6tB2e9roB5rKLZUaAhxuFEh7c
	x1Kk8qp3o2Tfn4Qszzb1qHhprjDTDPe95P2tOCOsfjc30iswROd5tvoqYhHbZ1/cdoooFWzrOhF
	PzGfqh6rUHOOiP/io7sVOddCwq/VPYisIPw0zDLcP5lpSY0wK3vAp1AXUWjXypuYipsVvaWFyCL
	daU/V//4imHDimGElKQm996EyUsMJAcDqMCOQzEzvEipx6h8l4Ggs4TgjbLBoN0ZPlNmiuZKzpn
	oUkVttUkcJuTKD2V8sFP89wbDYyN4yfcALzq+BfKwsTyxh7fEpZI6/ZgsoFqmtkzp6oySQHU28F
	nIzuxPFlFn7d1fKRhwIeyh0uhFFajb3HchWQN6zn09ogABVbX7gpPZJZUtHGl3Zb32JA0TWBjlC
	m1zvwW72EjnYOeDc21Y1W5bi86pqDmi1mYY251Ot8MUQn8QJjWlWIA6TjlpIhtEZ5TR0q2u8FY
X-Received: by 2002:a05:620a:40ce:b0:945:f28f:ce92 with SMTP id af79cd13be357-951dde9871fmr214301585a.40.1797678867881;
        Sat, 19 Dec 2026 03:14:27 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:945:f28f:ce92 with SMTP id af79cd13be357-951dde9871fmr214297585a.40.1797678867422;
        Sat, 19 Dec 2026 03:14:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:03 +0200
Subject: [PATCH v2 8/9] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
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
Message-Id: <20261219-fix-8996-venus-v2-8-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5GkprVhKTBznSD+S5GFH84paiZuyZ/c3Cm61c1ltGmg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb50roQihec0+pi/9KgIU1ncyqoUUJOmcm2V
 CQcx0XcPYSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm+QAKCRCLPIo+Aiko
 1cCnB/9Eh0ivwuf/vM6O6XbhQwB9boOrCLGtcezoErz+78t6Nl4kgKtqVXNYKfzM59x1saFPFxq
 iP9qRVC3i7jpi8sQYV12DjKY9h8IANXwvoGPLa72DEJJXtEmY5wT+S+Y3QNEifthmikBEFmCBKu
 M644acp98X9QH6DyU4A2ZY7HDRty/7T6t+hUhuuv9ULwv1/8jQ0pJgdOUuUd2vY7LNR3ISerFyX
 GDnhw1BwbSoY0TeWGIzCPvTGqvRsg8EAAqkedKshS1MpEczoovUJvGcIHrOc3tN1zs8eWAjWfZ3
 sJkQujWWq4mJQmyad0yGh0rCglSso5xUyJK/3npYKqqy4meG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX29x+cRXdsvHG
 v1xUxJgcaHAQvxhr1A1Z/qmYuu9sLPkdtk7JVjtMeP5SaScd7c/loX1z7bkStH5JLX8QluzIDnZ
 qy45FwJlyVkGHoATYMo5ZJFk10f1PJ2BKoKUOIpxA+ACsr7GG/0wnQu/VvyyHf2Vy1d1KOydpf3
 CqKD1QAylQlpzos72O0Q3M/tbzMaRegtHOcsjncOtwppEkQgByOtrtTQzWpe/N12vdmhH3htS89
 GGaIZUKwnGnyDk9CouUWgGyHPKBUBB4liEhK0lfQvZ/pcaHKWvOWwI8FmhJlLKFnk+yMvBJjJjL
 psuFqSTc84C/Inxjg1njO3KUdoReeB34Ao2mHFjj9FScbH9Bt+oem76MfXq3apJuQwoFuMFgAR/
 tM0qmWXQzhfewYL+8GN/wLhXFGyYZiHMlq3sMLo+GZWbrnEGi5Qw2QbPNHL0DY8hGKulzBciLx4
 SCQoJVBTduMhZiCZpAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX8cseaX7L/I1u
 6GDR1jytJ4x9As8liJgcfiiAqrUwGUX/15RDngnL6tI6YuhGsYGoVCF4WDV2RjOY4gli7xFkJTM
 ZQABW7PoQiR8JKEcmr7bvSg1PYtt3zU=
X-Proofpoint-ORIG-GUID: h0E5T5s5dTDNQj1ECIqFXEIxL9JKJsS2
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b266714 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=7KlaJU8cUhLX92bxisUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: h0E5T5s5dTDNQj1ECIqFXEIxL9JKJsS2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The video core clock tops out at 490 MHz instead of 520 MHz while
decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
used on early (v2) MSM8996 silicon which was never used in the
commercial products. Both the video clock frequency table of the MMCC
driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
MMPLL3 divided by 2 and 3, so both come out lower than the rates the
voltage corners are voted for.

Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
subcore clocks.

Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

---
The assigned-clock-rates of the mmcc node can be dropped once
"clk: qcom: mmcc-msm8996: configure the PLLs at probe" from this series
lands: the MMCC driver then programs the PLLs itself, apart from MMPLL0
and MMPLL1, which the bootloader sets up.
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index 2f5d6980c316..46c60f6151e6 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -961,7 +961,7 @@ mmcc: clock-controller@8c0000 {
 					  <&mmcc MMPLL5_PLL>;
 			assigned-clock-rates = <624000000>,
 					       <810000000>,
-					       <980000000>,
+					       <1040000000>,
 					       <960000000>,
 					       <825000000>;
 		};

-- 
2.47.3

