Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205610;
	b=MJZ20mbjRChqo4HMBuDCiy9idJcNYH/AUimZi9la+U8C88Esi4Fz9+pb8vmydMa2B/5Q
	 PeagNIFNKfY/jkgYnNe/B53vKTgFNT6dDbzP9vfqGeH+f5qKeRe7RD6FnSGJ92cKe6Mnd
	 G/7qFbXjMgaLthcwHeRO8u5ovC1tSRcyuCLyk1Z2TaJsKijReXDdV5IigbnpD5iOp3qJZ
	 FeFBQ77Zt4gq3ufMe0akkDW1q7sRDIGLggn2y8kDRj5yaySpzDTNHgnHzikFpzTAdnCe+
	 og/CcslGqvx/cc2H6ZfkVz+KTStDw/ftvbAc74Fxflhq2nWCZeyXku8s20g4Wau4abQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
	b=WG/yWj0+wL9Y9N/px5V9+HbCPKCxZg7q2d7P+65lfw/oEGCNX/W/hqskJbDW3Tk4JWyD
	 OwkeEzDVvN345eEJ0ZtPxLUJZ4Irh/w5b0TvRNIoe56nferbjligNzfFOxMivxit4yT2r
	 OQ/tDXxjK83zlQ405dr2sc2uTJSuvxTswFeNmERJB5A0ql3lqRKEpiKb7SX+OaGCwV1cd
	 iv2g8pMWKhzbqh1Cxhik0VIbA7GVCSDGpvHTHKsiM/4vVeH3SDZyl3HDusCVXUu+Zt4Fq
	 nx/TT+1Gs30hGi8WoKzU1OF+sAJ9P/QS33EcdSF6wLAag2t8Y5Ei4kfOVMlfa5LfQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AE8606A33D
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AE8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26q3tV4112031
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=; b=i5BQUtC3bqlHPcMR
	nj9HwO1Y55AyXhZcotXdAgGDwyOpYkvkSksxZIn/eS0M+cXQE+k74n3iq0feAiOM
	hFa50VVBh4LQPzetqzLi2KVVvxk5ZR7bRdsxGpMSlEGVQMjXej1UnQsqtTnsMTEq
	odYHY6T/AvvOtSgR23NfclwufIzGrbaAmI2vSGr5CbxcnoHixQC/s8xPSgaRcF3S
	NyiyPG/Ke6HS+zgVm2ydmwdwJQISSsXL1XUzDL4VNt5wnpbfFYzAXhZ7gy5Og+uh
	RoxMztT/LkJYU0fiRV5l5RHGzq6W69oGBDqgkFF46VJGLYlLexYpxC7AMQ74tPHt
	+b7Uvg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkpx7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:00:09 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92126ecb4b8so51272626d6.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=MtzcTMNNrTgvZcAQ73rG4C331CGKKJ6Vic+gDAoGPY+d+HCZw9Az3bHGAfgoBWqOF0
         05q/Toz0YIlCgc6EYuca7ff9/WUh/f9mGI9lUfuZfWPc++wkAIufuXNmMcXEhe6C8JvN
         hyLdJFUf4aWLLSAV2rdcT9/eZbhRUuPEPC7IiK4X8YDeDWGZluhXahhtD4n+2aeULpll
         DIceEvm2vyEXCye9e7RbILG9xh5u///S+ky2f5vUwd9lhin8w0mvBH2LNEOGN+DqGpjG
         mHxX9JLqWVvrai29LCVlvetLVHntwvHF/J9A/eAK1YRkfPmfyno6kNtyZgexlFTnUI8Z
         1njQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=uB3CfVDY8XhPWo2iKFfTrBRSLyRsxFeEetKe3GgPeaGNVx2UU/eB58Gv3WB8M0rERK
         ldn5AmIHlEqM0oSP8bvYQkRA+XtnIugALRTesB0NFj9u2IWTHiJkEKVBaCj6QQTW+vbE
         4LeRCaxjM0QC2rEehleFmusomeRTYnZiK75wn2oQXDzDMe7xvnrTLFkSIX36X41a/qGx
         nSmlaRlrQPlPehFberortNegXFx+8ARqgKrtgILhnbtoAAECB4lcf8Y3Ha5nPbIBIHH4
         ZitWBpjXTuO74KIXBIf0zPfnTuN4Ua6VjLaorqpYcOj8ARFc2dCWk2XFzAftZiNg0uOC
         O9AQ==
X-Forwarded-Encrypted: i=1; AL+hErGfHQQKV+zvRnxi1XDZMguvE0an3q8sYv4gxfqo2r+znCKrce59ns4QXxj4NsxnTRxhnz3fTkGLcMsjEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8DtQMacQde+xbAbCvv0cG7aWZgwdestmvWOc+sXylTAQdRJX7C
	tdjD5mehHQQCMdY7+81Y1JRoxfcH6DeonNzAYm9syPYgAaFJQH76nk2I41uWr5XxANyDUbG/0PI
	QDEHUj5Cw4G7bFSod6bCskBM7WzKZq+iH2Gpv8YQmFzCl3Zu6Q5Nf9RG5TspG45lsXg==
X-Gm-Gg: AZFdTZcrod0iMRd7DcicB6du19FDfAsFkX22DO86018ttQKUktoZFhAh4stgIODqA7V
	KFXl2ixkmfGtmZOMKu5uRJucj57R4v/CcTOKVv89pbqczgQpBjForE+t+oNAuI4/YrZ9UL/68+b
	wttLnzTY/8zTtYfMyKc0Oor2QeT1vjIJX+oTIQeX4D7s9PYTCN+vnmaxmAvmhuCBP7rjIA4Bpl3
	IfAFyZ7C7RBSoEHr8p9Oznne5+rhfdxkrHzMXmeXHHIaZptAjnxXsXtPyayuhOfGMyY5iGgQvzZ
	wDP5QKXikqITC4vnq5adQBAd+0ZmwXcvTlOLvrUnkXI8mS2OPBus/+abfWbSI2MBwUYUMfIWqWh
	otdwBIBZ0Vx2LPldWzN1wF0ZC0BiKyPTvyh1UodrzSWyp7cLDo2jWp+59WpFX7wDcUGuwTTPfg+
	L4zbbbBL1aIVMcsunwL4NPSlyK57m+jQDQ6l3hrzvUlA==
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558786d6.44.1796205608623;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558036d6.44.1796205608090;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:33 +0800
Subject: [PATCH v8 01/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 SM8750 CSI2 PHY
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-1-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1148;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UtqWZfvD4Lv17tWYfe1DiiYXNAEKktUYhuyrhZqO0Xc=;
 b=YHDC3i1F37vNk12xu8UatDGhOuxECl5VVoHEZGWTtF5AIDwPhvigb8g9mU79ZxGKSVUl57fJG
 Semfbbv1YDyA33Bze4h5FxlRQDpCNBjcVmL2ZzoPB4jvbVC/w/DWDTh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXw65QWn7It2gM
 k0ODIGD9VYvxuhFAayn6mOpng+IuM67asAfclj/2RMGVszx+1i4HbanTR3BDcAyiGJ1aB4iP7om
 rD41uSLgkX0MfZfY5JCZkgFiVpjmCR6YzhDigPi5ZPjpbp66TYQ2ynGfMyVSp5EPJkQVVT0LGJF
 3l7SF29RWFNyTeXAUGCIfZbsDsTCtstcP78fF5NkcuxrdSxlgXDLv7ymW+ZqP5fSQdz+zw2kYWq
 KwWd2f2A0BXbAdZOsym7ho1DhLkEyYAn+o3rNTugNBkYseYyIRUtMM/s8XFj42gD6JnfsfZcSUr
 XQRy2aRgYkWJBvhHzT9+fnaOsf1/UveeTeF/1a1C8NFOIU+/aWANhvFVfdIFigp90rZRuDj6Wja
 Sp4VsSQSs1ozgAjhf5CknmeOANq052e/ravR36nrGGhCNqkJGocLuUikaV18oO82YOrE9lbngeE
 7KG70KU1Xj654yogHxw==
X-Proofpoint-ORIG-GUID: hwZUve0aOEJZzbEBep9T_cWErZI4kt8A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6rE8zgqbxxkF
 a38539yJWQ7UwURVepZctoBK0QzuBWrV87bn4IxnjUWnuO+NKA03/XoUnjiLnDqH8wtURJ5OwHP
 EBWkg/8vXxlhz5X+j/FvCFu+cDtm4vM=
X-Proofpoint-GUID: hwZUve0aOEJZzbEBep9T_cWErZI4kt8A
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fec29 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=oK1T7mypn_F_1zYgOEoA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 integrates the same CSI2 PHY IP as Kaanapali. Add
qcom,sm8750-csi2-phy falling back to qcom,kaanapali-csi2-phy.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 0dc8b7859447f378282732813aa6886bdb1ea4b5..d410b8fb9a13ca26ddb99ffd22ffe08e0288140b 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -20,6 +20,10 @@ properties:
       - enum:
           - qcom,kaanapali-csi2-phy
           - qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,sm8750-csi2-phy
+          - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
               - qcom,glymur-csi2-phy

-- 
2.34.1

