Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678866;
	b=j8KXZKzXOV7B5JGi/s6fkcyBTkrZGqw3QOAtpi85BKcExsTIiiWea/x4v3JNRWtSh9Ge
	 l0GnaIEcJ/kPIWTg7w+uARFttZWLXEXBjFVYasfW3h9MxCvLArBeX/HpzAPtnOGXBGHaG
	 8O9ABlQoVc+47Kh9ULWwWCgTbcAqfJh3VyA1Bw1frv14fxyZxkWmn10WzdOKBuBdQPbmo
	 3AG5vfa6unYeLeK0IjDO/fFotY+bN3idmluDHpJtDpCMnA569iJqYY8q3uCUsH5sgTkAh
	 8sgNwbgqbppzOw46B2YBACBa+blXrNWHc06qWn2lrE3+ADoRM4/mdukIj0OhF8UCCGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
	b=qD1oxHsJ0+Bl/36Txc0FAkPb30tH8v0rbrFPXtcHwNvnPOAkJCEJZmsVGUIajLTsX42f
	 w6HExSECRbZsrCn+s0Bl4LMu3El+m1n52QdMf6ryYoNzKAWNbV/2EaMDI0DkDT3o0f68y
	 rWHe/+B31BGLsQjd2j2rqR3RONsmw+1z5w2Zqmd8rLCis/Lhushbc+V0tncW8flWp1MSK
	 nc4aJm6USck+XQjwQe5Pl+seTLpKv3fTTzYcIBh3l6+Ws+6WV2RRJnD3SM5H8BlOnP43y
	 e7OdC4jGeEQbGeE7It9khW6j/aKCyG/lY/JxPRrwm2evDFd2ITq8Ux2mAkRAWZo5Kag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnY9ua+L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CZC/upeu";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EBE606A681
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EBE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnY9ua+L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CZC/upeu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6vL7W1583521
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=; b=QnY9ua+LwQ3hh2oX
	I6d75YpaTdArZIJCf+I7Ur7Bu+IapMEj79/BcsA6DrUDlLUMIcYY+L3WE/cCjfd1
	m+qYlL3oOE0zEk7OK3JMSxdREFyZX7Q9uNoApebBhFbglZTm3GgToi5lIo9xdoZQ
	JRv/plrnOTeyY5r5kqIbLWegEzPzb7uiL4XmCCBu2odhZpYItLRg4goHF1sPruFj
	x2G42kX2ZGZjnIoX7JtaQOOEEJcZ/YZ4C7Md0DHhLl3B03sfzQzxCAyu6W4kqxVa
	UuNCWG7z4ixNPo4iem0CXmqjcvvoPT9j1hZ0ly05y49UQN1A+MGvWK6+SZb8Wjtt
	5HCTuw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyguxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:24 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b03c45677so566633985a.0
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678864; x=1798283664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
        b=CZC/upeuq6MEqzw6OortF3Pdl5QeCRj3+dnYu27QCACfsRQ8bhld12Wf330h+xPUCh
         bCYVBxLFmj2Lmy0J+/mKSfgqWukGv92vRWwit+DagtAjh/47idi1aiYvggqOWio2RBhA
         pFyHQwZKn6pVlf8LHc4bKcUm9xfMCAEs1gOnBeYwogAC/i0YHBLneefWMREZrPOeYxqc
         eExjuogamp8Cj6CxiU2TOvn4q7OIbRjgkEQTzYjhWpUFBQub61Dfel0tOnYwLoUeDWLg
         Caz/cG0CXnKwKT95+PzkrwoC9qkGLQ8j4ooTCaMInvkqHgv3739aomRrkZqWvU2MWkbe
         G6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678864; x=1798283664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
        b=CxyyghKItmF4MKT2B9lhMJk1hFdtECB9tup2U0O0XaDpkhprFrP+Sqn3PYvl2lJ0dZ
         VSy5ewshrqHXEdw9hUjyGC9rsVFfP90st2Hkof3gRMKTUJRqwcyekbARQxq7kbY6Izjf
         mg++gwFjULWM/FgBntBuuBpj/jyeSrIZ9qfwq7KwSTv/H3kQ6Q5te1gKsILanyRJk9jp
         Qstfj12tXkNK/X6ovnV9y7s1HXShnOw1HMXPNRvsN5VdzVI9XsEhv1olrZ7GXwF9voEp
         Oo4oNskUk6jvAVYezt5p/ZlFwIPvRdBAMXM4wC9tUILmpCBPIKkDDMyz2QCKvaXqH9Ba
         gLeA==
X-Forwarded-Encrypted: i=1; AL+hErEi8n4cBNXF1ZJ+DLSrkY5s5EsbNeiyextZO79g9ZX/rxGylUYOZKFmhmfR/s+/Q3XiMccVtVJthDqiUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOgPmNdoONWm5rppKJaIfzRw726veyN6LTq2F7REDFKLfegOt/
	zoLMt+NZrsgxb0l3+HSO0H0+8JImwVebmIeWs+CmzZ59cXRNCVa2+nK4YQxgE3M+FDCNtNblDOm
	D6dvLXVFyjhBUBy2NVVwhRQbY5gHTMkJkvOwhtxIyDpDtPqktCBIE51uGsKDkAvkTEA==
X-Gm-Gg: AZFdTZeR6kuyzlt4x+e/7oOJe5Lx07dP+49hCbu8C87CYe3el3tlcTPoPygbV006nOV
	bsRvGhkumjFKymRw5nhCTHGkDv8KCQvZPlaH4LXtCYsjAeM/4RcyzbNTgB5tJ4NZUmxmcnnKjCs
	R4ib+JAn3I8sjGzZIZA25mMwqWibUMoOXHVrYSfGj5hN72Ht7VGLUTUkbcx9GvIgkDlxxtqNte3
	KBBTx5WWezFnfYsqmNkI61ZKV+ULmXhhRmq99xLDERbsVKnqXu7ulXka7TFtYFuIVmQoarv2ZIs
	lm6CZ6ded3sRtFcaKNEuM9lMNyn18jU8q2GlMRI1wGqfcOudljOI4rzjTgdwVlz10y3podcLw4e
	I4xYI8aYlkh8u3hcid2FyboiSlMUYWA/TXO/6N206o8jQDxzvSVt0UqlzVmSVtDNmDJf8078UPc
	VHIs8dLFWCTXWhSpRIJCcullsABZdRznKNSjKVmphJwiMKPcmms6tQ8zMhvk6ZavWrIrbKriwN
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr236718785a.3.1797678863718;
        Sat, 19 Dec 2026 03:14:23 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr236715985a.3.1797678863341;
        Sat, 19 Dec 2026 03:14:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:02 +0200
Subject: [PATCH v2 7/9] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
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
Message-Id: <20261219-fix-8996-venus-v2-7-ad8a4f82ac14@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2147;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Egajv843gVT4L7wfnArqjdte7U7Ad2cLW8GoH2whTBw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb4KkvaFkGfPmbdJNO9VU2F8hj/DoI6gzmz0
 M5HWYIg1K6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm+AAKCRCLPIo+Aiko
 1V1aB/9lFwSSrz0sPRpoi+9KT2y4g7lIPbZsaRoG+uAF594Sg649KR2W+OPCjqJW3n6znt19W29
 Vf523qEnPH3rEzaGgAI8EuNb8/x36o6xRUIeebGVK8MdGgxRKCBVb0gNaAYIWNJnBm+X7OWv0XQ
 006Lpcm1gPssVh/moqdXxdbQ8dZSZ40YDvi4Xah8NwSVcRBbnaxvSC3Eb7BMVbcFQZxpnmWfI0Y
 L0x5IYNwA9KSShZdQAljYmHEZVi/LrmSdTlHZ2gnVqBmYDjavRvlX0xGvhRzbXhLxcOB+mD7k21
 4/fsyfj7g60PJhC4PhNh7/d5CFQEJBgF+TWWo+5EsqCO/wWk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX8UQk8uNRj5gY
 66ekkr7hInQBWMkfJyU57LOT8YWiMLb7jRjnNU81mamKuWl2w03Ak8vDVLTTrLJ40n4fpdxj/w2
 vYIk0wwnjS+ctswFBs6b28Ih+sMvHBk=
X-Proofpoint-GUID: fXFH-hCVEhWYx875EXuVUTlIC697I5hE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2b3ebxauVbAt
 tDb4M/urgUjv2T2uwX5wx6kOkTAiqZJcix8hmRJ0JT3QUBTZ/lWH+Qi2XYRykd2bEf1nq5jYv5g
 7PDJF+UJil5LGRkaepJ8beER1uM6xES3P2lg088MlXcm0AI9NgPJDM3tF5YjwERsssM7y9ohnv8
 wrmONDeXTE4c4WFJojb89Yj8zKuXkl200642VOvNWaiCnKWFEesx7lC6Wmy4CE3YigdHFLOi7aj
 904oD83FCaNGvdgS2wimpEqmhJYIBJ7/+68mguBElhRrTaYTrBZ50TMkJrMyb2S/+HUGpVC91AO
 CxTaqf9aR9BeEVrH+WfLwq+CXupRq/kKgXQFLwShI/+JN0xpRW+6sH1P5h7jMNCgd3E1kG0huVD
 6Zw7cUnKzi3dU931lIWOEQm0Vy27KFSz6CmjrGQJyqVgdr2Iq4Po5mit0IHrJ06NUT4l3r6OIKV
 +bkP2wt3q6ORgeWF/eQ==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b266710 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=0d5zz_g62M3In1ZW4PEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: fXFH-hCVEhWYx875EXuVUTlIC697I5hE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The MMSS clock controller drives clocks whose rate requires a matching
voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
core clock reaches 520 MHz for 4K decoding while CX is left wherever it
happens to be.

Make the MMSS clock controller a consumer of the CX rail, which also
makes its top-level GDSCs subdomains of CX so that performance states
requested by the multimedia devices reach the rail, and give the video
codec an operating-points-v2 table mapping its core clock rates to RPM
corners.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index a75347a2d4f8..2f5d6980c316 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -935,6 +935,9 @@ mmcc: clock-controller@8c0000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0x008c0000 0x40000>;
+
+			power-domains = <&rpmpd MSM8996_VDDCX>;
+
 			clocks = <&xo_board>,
 				 <&gcc GPLL0>,
 				 <&gcc GCC_MMSS_NOC_CFG_AHB_CLK>,
@@ -2425,8 +2428,33 @@ venus: video-codec@c00000 {
 				 <&venus_smmu 0x2d>,
 				 <&venus_smmu 0x31>;
 			memory-region = <&venus_mem>;
+			operating-points-v2 = <&venus_opp_table>;
 			status = "disabled";
 
+			venus_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-75000000 {
+					opp-hz = /bits/ 64 <75000000>;
+					required-opps = <&rpmpd_opp3>;
+				};
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmpd_opp3>;
+				};
+
+				opp-346666667 {
+					opp-hz = /bits/ 64 <346666667>;
+					required-opps = <&rpmpd_opp4>;
+				};
+
+				opp-520000000 {
+					opp-hz = /bits/ 64 <520000000>;
+					required-opps = <&rpmpd_opp6>;
+				};
+			};
+
 			video-decoder {
 				compatible = "venus-decoder";
 				clocks = <&mmcc VIDEO_SUBCORE0_CLK>;

-- 
2.47.3

