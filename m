Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954511;
	b=F+MSsEl8YBTk4jHzKlbSueCtj38x1TTrtWtGBCDbGoU088Qwp3wiKfEUMQ9TuH64zIFy
	 /whjedUmDTsTJ6NDAJS4ovbe9ckejNrrjCSVEIKiGl8e7yILMn/StIx/hp3Jak7KEoX26
	 H51dKKyMywg+ULYMqMBeMqSPO0eeQ0YR30chBpPNFNSWUM6gSEBABnC3AH5Q+06fBiFIm
	 CXYCEbLirZYT80uJPUQ3kL0KV/uC4Hh3swyXEuO8kNygWHdOgNpl44+90ADjUKXmXiMs+
	 DQU89QJ103dsJjxPSqVh+X+rFufYvsx8+TpSer3/bU+4X3GsVX4v9bWqqsW1vOVfGtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
	b=GdE2tODBseyFG3YVzhiaK9O1MXbUj8dxYR/DXvtcbAamY+OzAxZ30NevW7x0pVEWoNT9
	 2x8I0oj3OXPIEztAZkMqK2sNu8+hW0cprUP/hfogpx2U0AbZXLffx/1rIiMrQSjk2SqDr
	 6rD9abAqouiqvhexNjfxqL7YsEVsVVKGx/jEqRlYemT1Nm0tcDhdbX7ws/Q48F+KQDq0J
	 YaYFRaaf9rLeh488c7LqlOCm3eQwC9llvwrdSOx+2k+NaaQrONNgaQg0ZqNnFqE3IvFA0
	 v72dV1MBhNJ96VpXSYbCui4iLnClVpHjF0yYR5VCHSw1LaHDOk/Zl1ESukadsBYsD8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bOn2qKDt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IA+7t84o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA77606A6A1
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA77606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bOn2qKDt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IA+7t84o
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF76xg2820551
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=; b=bOn2qKDtvvImqL+i
	2gjPNHO6PsVN0RrqUBspUt4FaQn6MttLMf86uATfJNwQUIDWcObq0Ig8A0/8sg/H
	nJECf/eSv/loqIQj8gaTwTEF0OeJe01vLmpsN1AV3XqmfdkvGpaX5suo/78Nc6p6
	dLmoZLnoc/5LqgiNEzpdHWV+hrQrYilh8HzCHq5yZ0N0Zbtanq1PyAZZg/SqlsHT
	MQ+iB7zzVTO350merVXg2/5FsRpEEmPh+vcOt/7/a834TJhZ4RTr93WKMFrMncVi
	SGOW75644ImutCfybVt3pOWltiFX1xHQRH2Smzx368W9D/rKEQf2UpPSM71Vxdo9
	9EQQzw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj053h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531089004bso159692085a.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 07:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954509; x=1798559309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
        b=IA+7t84odIcpTl3SojyxuXnYE7W7yuaxt4WzWsLprqVcivJWgLYESBR+/W5/ti6P8m
         qcqaOdOnBkoYcOPoEkzph0/aZb0d/9GVsrKYbwek1dAKd7ENCYQ0QbzvXM7JImqN18u8
         goI9GH/ULIbdxjoJoAwfms5njCW87w/7jBM/pQGvmicopFQTLQ7uLcMWycJJPiVVFGW5
         arzMZQ1Q5R2QbzIM4DuDG44R74+FrW2ZzBa2yFXv4+MNwGeakqIFSQzvshTHhlaFLAe9
         X2MKEXhok07RquqdAEfuSu/EzEv6o1uYK9xSfG2QX3vdX/9iFhU5EC9r6SO4Tc9o42rk
         STxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954509; x=1798559309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3Pzwv7bPjPKn76rGnLxB1XJ3ehyrQwaJout4WTBemw=;
        b=iShegKSYE7V91KQFvoO6Zw+ZB05Xx2ovyMoxH9Yzx6Z3fI6yhG5z4+qyHvx0cA2m5p
         UXKQgez5BhEXebUN+RsyyKPmCRuSv0Z04c9RTkWjnDk9qgdzhMCT3gxzt9T2rAnKV8Ad
         LaTpja030cKYCTaivF+qxf04qEcbqiHSOBkILAZOmx4gxZ0Vt2AaADB5rV6KcL+PtjlK
         zai1/Wdyo7xI0QBFghq8qvNlMsQOxjOV0boxZMmpycK5lEC0JaEgRXrQVxqGUoDMWrOi
         vhko/I/o3jwEhCH88i1xQb27EQpexDtJWYJO6Xmbfy5+Li0C6JYeGN125Wg9WUThMqz4
         n+Bg==
X-Gm-Message-State: AB4q+uE1HglGNakrmpPRr+GxR1ce1mn5SIxCRT1qQVZQnLZ3GvVGTFMC
	2XyYub9VvsW9x20LgP5rInzVK1hPUNRixwAbz/Fogu6Np6dEjNRpS+FFhTVcPveFAEZtJLJjcpx
	KkLE6Gw76x9/lbgguWdzuh0dP0sw2iyFnibB+fhuSehgl+qFoeW8At6DaIcBnzRrW8A==
X-Gm-Gg: AZFdTZe6TKhsqboDShNv0d67yR7+S2iC/fvoQFogh9TA/37U/AAasTNQqKUBBOCdQrY
	qqoLI5XBXnH7W9rPxi7QxHz5V++Qq0ea4mDmF3xsychfvaLCmkR7qQzAgIEKYeKXEAFT6yn2de7
	IwR9LPE0lqrPb9aiS6MZcmMYmEcOylWJvGRSqQ7HQzZf/KD2H8oeziokhMhTLEIQ/TqfRqmJqXU
	jHNfu6E8RgoRWqk1N9wfN8ucMlE3XMSJTZVAxjz2+h4D+TPG/UJ31z4dEg1L330c+1kFhbaStpm
	WLIQGFy8RfT7hTmb7vXyYIzsoO94aj4Nn5OxykB9pifv2JaFwjvJ1fTQst2AbjL+FjzbBGeEtdh
	x/ocbtjWPgB4yZTr2JvJFF0VvhADfDKGSR5g1ysdO4RnZZEg20YADK/Vm5O51zLDHcYOIW8f1Iy
	gQlYxoN2nTys8nmodmdstJfAnicEPlKmVp+VovBKTd1uRU/07Bmrzpiw0fk34dkvuR6pAzt3kUc
	u96V9z6WCUrxQ==
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr682215985a.17.1797954508476;
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr682209485a.17.1797954508009;
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:22 +0100
Subject: [PATCH v15 2/8] dt-bindings: media: qcom,qcm2290-camss-ope:
 Document shikra compatible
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
Message-Id: <20261222-camss-isp-ope-v15-2-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2a9bcd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=yPTVd8cUMD2GasGf7IAA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: K3m6s9qkRx5oHBUAGDBPlmQW-Lev1hIs
X-Proofpoint-ORIG-GUID: K3m6s9qkRx5oHBUAGDBPlmQW-Lev1hIs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX5w9icBJbJnKe
 Q8Hdbi7k0QUA7vXVEvzCbuX/M8OgI6SIqnPFxuw8gItDdGFj6d+bBpd0SkTSEQorM7VC/onVtjs
 i2duNVVS4/bjCMD/h/tfptFY8xRsdbU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX0+S4ZQofwCP1
 8yranb0fmLr2J5nTFEtAypLwEaSs27Sj6JVPOQXLlj4qqDprIGFwsq66cmb4hgnLdHbTLjsPnJz
 THdL+gjTv5G/DHJdCE8GHGIZACidV3T/L3KGzVdD4eIlXzzZ4ASZGkaeAEH6rbeDPO5scBwIh2s
 BvlnjH3dgt4xt0G9nfhcE85BkE9x0+OsNpAONnQwmqELZ7k8fWTwRKbO9t9EAaAha17PtJi9YLp
 Py9lwcZziB8ess+0zY7Kba6b78en3faWzvgLGG0EOmnQ7Ac/bxuQpYPKXfM+1Sc79KR299xNdTR
 fqPTO0OEuZwnqzOamaVb/bSZlI2fYz2tQyT2EgKramdn/Ce9wu74JJNB8MYq97w+1gmy7DtKBPw
 ETxtHZn+W1QtwFqhRS3ATQOzFcrVMprivsP4olNhyi03MYdIkkgzV2vCfdWNst48AHC0i/gk/1D
 ZQEd7GcC1SrtWxJ6dsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Shikra uses the same Offline Processing Engine hardware as QCM2290,
add qcom,shikra-camss-ope compatible string with qcom,qcm2290-camss-ope
as the fallback.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
index 97d37c06b0a5..16ab801c859f 100644
--- a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
@@ -19,7 +19,11 @@ description:
 
 properties:
   compatible:
-    const: qcom,qcm2290-camss-ope
+    oneOf:
+      - items:
+          - const: qcom,shikra-camss-ope
+          - const: qcom,qcm2290-camss-ope
+      - const: qcom,qcm2290-camss-ope
 
   reg:
     maxItems: 6

-- 
2.53.0

