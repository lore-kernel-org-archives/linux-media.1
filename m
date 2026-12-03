Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285881;
	b=eQTnP2aYbDPOffOdJ0lIqpalXNt481mxnD6k2ukoGVpQvHkUGGv4zfDWeC64MBJfdAz2
	 BvMCk9YVR3JTyqAgoGkkLEPGKKSazGNKi2m3YDE5qZioIneDdWCtg/1aVcN7SExnD6Q/b
	 B1VSzW6dhGXQXu2oEGlgxO4m8TcH272RwlTcNC6E/owSNqTQPreeep3Ow4BfWfNwzv0nO
	 kRMG3tr40BqDtreE0cgUg3FyCniWlM/GrmDPtGx/Be/fKMkY1m0ZLdahYb1iIhLUfWYCv
	 PycidfsZUpt3bRDlEmQ//3rI+0AEQk1n67hYkr6mS3EzaLCglNZ4Xs+B3kTT8HZMKUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GxQ4+nHUfbfmQkmHfgdq+N7aMwTNWdFUK0FP9OPYjHw=;
	b=LV7oxyzmX/u/Fwm18eBf8RZVTI2nKOFffVPC92BBVZkt7ALRsx9XDRWNfAtDVXqgVOti
	 dbjAUyaKq6PQ/Tces3hTZe/M0jiVNQdM5rHshEirjlWk6Q8VOlhOnmoctqiEiU4bZgWPf
	 twetWL15UJXZysMffnPZOOv/mj3BVPlzZ9zmCNpd2m8QnMYzi3aXUTXpMU11+3vXxnn1p
	 ECmrvZwy0P4elNCDgqIGx85ONCXbQYBgwlHSutSxtFMeGIgJ4hsrpdNlV1AXWlrqneATa
	 mot4U8CMsstrKMiuYyib05YDp2e89BOB8k+Q40K+tODUPD5As8NR1hvnOPtGJThY2QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7g2hawW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZc5UpUL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98A1606A338
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C98A1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7g2hawW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZc5UpUL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36mqDX2591941
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 08:17:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GxQ4+nHUfbfmQkmHfgdq+N7aMwTNWdFUK0FP9OPYjHw=; b=f7g2hawWWznM2ZXq
	8X+/HaaSNF0yll9DPtViaPhbkO4y4R680qq7QZYK5vuLmuDZdM8MDXZB7E8jPgLb
	H86yMhsVH0I+jk7n0/AXa1Ro6wIWNZynelN8iK32R40DOaJvqcocA5+FJxbkMaPW
	4JnjxmWNXz0jMOhIMTHzKtzF3Xd1bbVUlsXLPP/gQaS6cppxqLgVMl1AqZaa+AfV
	V28OoOnpWlYKmJe+yLHcAAiuZpQ8K30DGs7gPkrWXrAJv8uVNGudZYsSQhUK5E+M
	dY9Hw8uyxMmU+HYKys+DtM2O71OMP9nmM5xE/gZaUHWCHeL9Yp4cVMiU51/xNnxC
	ezY2LA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g40bmj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:17:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so5922650a91.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796285873; x=1796890673; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxQ4+nHUfbfmQkmHfgdq+N7aMwTNWdFUK0FP9OPYjHw=;
        b=TZc5UpULEEyiGYua6/vXu70AGGM0i5AEzn/BNKM+PKkaHI1/tZ1tS83xRW0SkUjnPp
         aXZ4+mfMM3xYSqAF+wSQ9B5wbIzloF3COigB7wy5EMALqcyMFfW5dnN9qHJQMYqCtAdX
         D0MMC5Z4nX0Ln41F3CXK11IL8odeanw3Y5nVI7tz+MTRfvWZBEVAYq2M2bM/gnSEa5+e
         do3z71Z5nWnmxTuK5ylIw7x8DHeD2MfpuMOv8zn4ce9tBUw/bmgRiOsxJ7cwT2SQcZ2y
         sF4QcG+7Ott1HLjNS5HTQnseMLO6PIgnMlwH983wIr3Cg94owanzhD2pDEqbzStwg3as
         VoTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285873; x=1796890673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GxQ4+nHUfbfmQkmHfgdq+N7aMwTNWdFUK0FP9OPYjHw=;
        b=QZu7g3T7o+bIBltKWTCwgN6iuINFKibJ1N8F+GTwBfH/EfAOY50j2pm9WWLw8tdAzN
         ZcFGxu3iergZrZV6CTtbMya5lypLmhu14OVaBGqj6RNVuRGijDp1ON0U4LKevbzO6HYO
         VlotMcimTOSJGHBjwAA3dr6uTjP9AVmsokXQcqaXDUMRqP3rNvW91cdI6tkMrX4HK7hs
         McD0Dh9OLL++jfL005Mf1srux7Y4s/EkmYparDLLLCgI9GCx4dhXjJokSz5z1Xvuo2V8
         tJS4/mobBCAFCjvVV+RJ0PvMexhznJ48lrBkUlLVKObdZxBaEjNZbWylcfJT3MruVzi9
         CDMA==
X-Forwarded-Encrypted: i=1; AL+hErExGmXzzzwqwLAvign08krfqeQviiozWTJfV2Nsp5iD+VXTGBh2Z/sHRh7V4i/XP5ZJe9d2aO3UT88a6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/W/GAvn4xft1X89Z1UkApsbQVELRjszakJRIlGuRwkO+WZeWAV
	vZXJc21tCnLE6oeRFE0FhS4P6RjW2G3nXKNJgXO9oKwyWDLwYk/cgDatZ9c/5SsuWz269Fd/YfH
	wPOC9EIlDu724Vwt8S0d2DLtT3WJTIaEfjFC1YD/3//xfmdNOUkpINs0NiJvuz3bXWA==
X-Gm-Gg: AZFdTZdFkme5rFUgSZCpgLTl42Ut7IozUltjp3cxLTuSW6JbABbkO+h+GdNv2DxU2i/
	oQLg2czCZlYtyTivfhZ/70r6Qy1zROKZUuPEw/rxQ6dcJ9iid5avG2SMHdbOMb43r3aGdwx9EIp
	6q3itHlwFqpVSSbhICVgS9hRQ8lef+Qob6uyofblsYqVBIG3S0wIJP2Co/Rj/Dy9NGdz3PSZqCV
	w0I1KrCC9lU/ycLam7Rutz3Fy2euqBqOWRuV/aOYeXWGUEM8+2VMapokozUFWhpNx9bphvks7kc
	SH4QMOObRon2QWS2qENg5P53vt+0fVIlpETcIeIHrsKrOJt86Zevwyh3ZEBM0zYOzbxZebBD7/K
	QhWI5fxlujAsGI5LzQTqE5OHwdyP52yRgkS6rJbTK1BQDxKaPPPXCSfNg2P0NUGI8tGhJdRwykT
	yLva5e
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b41c8d9280mr38796101a91.20.1796285873243;
        Thu, 03 Dec 2026 00:17:53 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b41c8d9280mr38796075a91.20.1796285872701;
        Thu, 03 Dec 2026 00:17:52 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm3245530a91.0.2026.12.03.00.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:17:52 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:47:41 +0530
Subject: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and
 Maili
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
Message-Id: <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
In-Reply-To: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796285862; l=11685;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=ypGxe/kNnNpFmHyRjcAi9e6T9iBAopUpxIo+NyUyU8w=;
 b=QeWwUQE2RlFb86o+arip+8C2FwMjDjZJrlqiSI5MZwEQTzt8EMasUht25zTC+9kSCn0Onm0yd
 ZPO14q03jzMDDNtin7epZR8aa4IX8LfJah1CW2Pn0rhQ+P9G7SG6DMF
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b1125b2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=CXfGsmi0X-KHezRtte0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfX7Ya6CcxTFSXj
 9B3njdIXHoD2eAK3acTNuc05xXOVWjPeMbkZRR4pA4sCQX96qCJJKSayFVMGMal25/oiTPJjEFr
 Qrt+d6Oyv38RoN1HuprgRyZkj6ieqtyLe0wg2oXBRgPTuAPLm2DoCbLrr1DgoCSjTpTfb3b/tMU
 MAlIKoJ6KgOBrfD9d2v698nEOmgY50jiQS4UskARs1gTM+c5NRzIiTu2cZm1uw5omku2rXKizGq
 YNuLhbEzlfLrn1KIXMCXYBLLv6OJFAjDmpvqa7bHfw4XAruEoLN9xArC86ad/0Em+tTuxRy3e4l
 ElkzwkCqnptyyU+SKkiUDhNHoTXpjqDOUUzME6bfHgYLF5uStzFsuFouutKEFPN0/OsB/0s+kNL
 XnuiL6pwzks3Yk0eqBfJhcFTtAnsJ4UPdOsU4LK1vOqQMouEvtx6kCy7t8Qrk2ZLdXXsasfnKVv
 cQc9b4jk+u3bovjfHGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfX3V6+nsTrRTuI
 TAa1vj+h4w/UZDphO3QmjiGf067nDV3aLY1622bmP2k4NJmmL1mlUwwzxh+4Z6bPiPtP0W1VKST
 ULcHfp/Opzo3NGUoMt7jFN8uXL95zJw=
X-Proofpoint-GUID: D_wD3e8w652m-WjaxJBUGhVEXIHUQJva
X-Proofpoint-ORIG-GUID: D_wD3e8w652m-WjaxJBUGhVEXIHUQJva
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030032

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add bindings for Camera Subsystem (CAMSS) on the Qualcomm Hawi platform.

The Hawi platform provides:
- 6 x CSIPHY (CSI Physical Layer)
- 3 x TPG (Test Pattern Generator)
- 3 x CSID (CSI Decoder)
- 2 x CSID Lite
- 3 x VFE (Video Front End), 5 RDI per VFE
- 2 x VFE Lite, 4 RDI per VFE Lite

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/media/qcom,hawi-camss.yaml | 317 +++++++++++++++++++++
 1 file changed, 317 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,hawi-camss.yaml b/Documentation/devicetree/bindings/media/qcom,hawi-camss.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..22629064ed7132cd19b7b0521ebd7c33d79a1417
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,hawi-camss.yaml
@@ -0,0 +1,317 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,hawi-camss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Hawi and Maili Camera Subsystem (CAMSS)
+
+maintainers:
+  - Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
+  - Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
+
+description:
+  The CAMSS IP is a CSI decoder and ISP present on Qualcomm platforms.
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,hawi-camss
+      - items:
+          - const: qcom,maili-camss
+          - const: qcom,hawi-camss
+
+  reg:
+    maxItems: 14
+
+  reg-names:
+    items:
+      - const: top
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: csid_lite0
+      - const: csid_lite1
+      - const: tpg0
+      - const: tpg1
+      - const: tpg2
+      - const: vfe0
+      - const: vfe1
+      - const: vfe2
+      - const: vfe_lite0
+      - const: vfe_lite1
+
+  clocks:
+    maxItems: 26
+
+  clock-names:
+    items:
+      - const: camnoc_nrt_axi
+      - const: camnoc_rt_axi
+      - const: camnoc_dcd_xo
+      - const: cpas_ahb
+      - const: cpas_fast_ahb
+      - const: cpas_mnoc_hf
+      - const: cpas_mnoc_sf
+      - const: cpas_vfe0
+      - const: cpas_vfe1
+      - const: cpas_vfe2
+      - const: cpas_vfe_lite
+      - const: csid
+      - const: csiphy_rx
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: vfe0
+      - const: vfe0_fast_ahb
+      - const: vfe1
+      - const: vfe1_fast_ahb
+      - const: vfe2
+      - const: vfe2_fast_ahb
+      - const: vfe_lite
+      - const: vfe_lite_ahb
+      - const: vfe_lite_cphy_rx
+      - const: vfe_lite_csid
+      - const: qdss_debug_xo
+
+  interrupts:
+    maxItems: 10
+
+  interrupt-names:
+    items:
+      - const: csid0
+      - const: csid1
+      - const: csid2
+      - const: csid_lite0
+      - const: csid_lite1
+      - const: vfe0
+      - const: vfe1
+      - const: vfe2
+      - const: vfe_lite0
+      - const: vfe_lite1
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: ahb
+      - const: hf_mnoc
+
+  iommus:
+    items:
+      - description: S1 HLOS IFE and IFE_LITE non-protected stream
+
+  power-domains:
+    items:
+      - description: IFE0 GDSC - Global Distributed Switch Controller for IFE0.
+      - description: IFE1 GDSC - Global Distributed Switch Controller for IFE1.
+      - description: IFE2 GDSC - Global Distributed Switch Controller for IFE2.
+      - description: Titan GDSC - Global Distributed Switch Controller for the entire camss.
+
+  power-domain-names:
+    items:
+      - const: ife0
+      - const: ife1
+      - const: ife2
+      - const: top
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    description:
+      CSI input ports.
+
+    patternProperties:
+      "^port@[0-5]$":
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Input ports for receiving CSI data on CSIPHY 0-5.
+
+        properties:
+          endpoint:
+            $ref: video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                minItems: 1
+                maxItems: 4
+
+              bus-type:
+                enum:
+                  - 1 # MEDIA_BUS_TYPE_CSI2_CPHY
+                  - 4 # MEDIA_BUS_TYPE_CSI2_DPHY
+
+            required:
+              - data-lanes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - interconnects
+  - interconnect-names
+  - iommus
+  - power-domains
+  - power-domain-names
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,hawi-gcc.h>
+    #include <dt-bindings/clock/qcom,hawi-camcc.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,hawi-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        isp@900b000 {
+            compatible = "qcom,hawi-camss";
+
+            reg = <0x0 0x0900b000 0x0 0x1000>,
+                  <0x0 0x09253000 0x0 0x5e80>,
+                  <0x0 0x09263000 0x0 0x5e80>,
+                  <0x0 0x09273000 0x0 0x5e80>,
+                  <0x0 0x092d3000 0x0 0x3880>,
+                  <0x0 0x092e7000 0x0 0x3880>,
+                  <0x0 0x093fd000 0x0 0x400>,
+                  <0x0 0x093fe000 0x0 0x400>,
+                  <0x0 0x093ff000 0x0 0x400>,
+                  <0x0 0x09151000 0x0 0x20000>,
+                  <0x0 0x09171000 0x0 0x20000>,
+                  <0x0 0x09191000 0x0 0x20000>,
+                  <0x0 0x092dc000 0x0 0x6800>,
+                  <0x0 0x092f0000 0x0 0x6800>;
+            reg-names = "top",
+                        "csid0",
+                        "csid1",
+                        "csid2",
+                        "csid_lite0",
+                        "csid_lite1",
+                        "tpg0",
+                        "tpg1",
+                        "tpg2",
+                        "vfe0",
+                        "vfe1",
+                        "vfe2",
+                        "vfe_lite0",
+                        "vfe_lite1";
+
+            clocks = <&camcc CAM_CC_CAMNOC_NRT_AXI_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_AXI_CLK>,
+                     <&camcc CAM_CC_CAMNOC_DCD_XO_CLK>,
+                     <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+                     <&camcc CAM_CC_CAM_TOP_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_TITAN_MNOC_HF_CLK>,
+                     <&camcc CAM_CC_TITAN_MNOC_SF_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_0_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_1_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_TFE_2_MAIN_CLK>,
+                     <&camcc CAM_CC_CAMNOC_RT_IFE_LITE_CLK>,
+                     <&camcc CAM_CC_CSID_CLK>,
+                     <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+                     <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                     <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                     <&camcc CAM_CC_TFE_0_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_0_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_TFE_1_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_1_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_TFE_2_MAIN_CLK>,
+                     <&camcc CAM_CC_TFE_2_MAIN_FAST_AHB_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
+                     <&camcc CAM_CC_IFE_LITE_CSID_CLK>,
+                     <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>;
+            clock-names = "camnoc_nrt_axi",
+                          "camnoc_rt_axi",
+                          "camnoc_dcd_xo",
+                          "cpas_ahb",
+                          "cpas_fast_ahb",
+                          "cpas_mnoc_hf",
+                          "cpas_mnoc_sf",
+                          "cpas_vfe0",
+                          "cpas_vfe1",
+                          "cpas_vfe2",
+                          "cpas_vfe_lite",
+                          "csid",
+                          "csiphy_rx",
+                          "gcc_axi_hf",
+                          "gcc_axi_sf",
+                          "vfe0",
+                          "vfe0_fast_ahb",
+                          "vfe1",
+                          "vfe1_fast_ahb",
+                          "vfe2",
+                          "vfe2_fast_ahb",
+                          "vfe_lite",
+                          "vfe_lite_ahb",
+                          "vfe_lite_cphy_rx",
+                          "vfe_lite_csid",
+                          "qdss_debug_xo";
+
+            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;
+            interrupt-names = "csid0",
+                              "csid1",
+                              "csid2",
+                              "csid_lite0",
+                              "csid_lite1",
+                              "vfe0",
+                              "vfe1",
+                              "vfe2",
+                              "vfe_lite0",
+                              "vfe_lite1";
+
+            interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+                             &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+                            <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                             &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+            interconnect-names = "ahb",
+                                 "hf_mnoc";
+
+            iommus = <&apps_smmu 0x1800 0x00>;
+
+            power-domains = <&camcc CAM_CC_TFE_0_GDSC>,
+                            <&camcc CAM_CC_TFE_1_GDSC>,
+                            <&camcc CAM_CC_TFE_2_GDSC>,
+                            <&camcc CAM_CC_TITAN_TOP_GDSC>;
+            power-domain-names = "ife0",
+                                 "ife1",
+                                 "ife2",
+                                 "top";
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    camss_csiphy0_ep: endpoint {
+                        data-lanes = <1 2 3 4>;
+                        remote-endpoint = <&csiphy0_out>;
+                    };
+                };
+            };
+        };
+    };

-- 
2.34.1

