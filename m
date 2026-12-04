Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370847;
	b=Kd5s5scHYuMm5TvHOHv9DlK5x0TfJDjoFIgwN0wRjlEP6ib5Ze1ZvbnqpbzyeXahuCGD
	 84k5KVQ+sg+QBSnK9YW9kQ7GbxPzO74f/PMJrQEBLKGZAJj3YRCz1P88F6KD3aneZW9uZ
	 dadWoJEkDCSezh+vb4tBrkmbvB9wT8m559U0WKs57zosVwgNHW9axcX1az3Il5iGX5CnA
	 mi5vrUzi7OD3nVs7Jk99OlVeZu0RKTzlcrBEMv0Kt2pwdUzqPwO1CHIFxMwsr6jRcZ25L
	 dB1lRldHOi91jJdrn/mPkp2fpzDyhsLfcFWEIHliWlQs7kaXxDWtftJyasaalRqoBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
	b=5iRcsXNkZGeYb1Niu1lQh6h278AVibayqOLSixTB6gcPNlIHs3ttSfOe+skurRittnmz
	 bns1SWDaxR6V6kz3V/1yJ8BNJc2rx2ztRh854l14DeRIBmVjZnHaCDxgIh0QDtoe+CxyF
	 epmU01NdTKyxl+FY2/sli3s5P0At2kpPLHnRCbj4OWF/0TK9Q9vpo1YJ6I/r7fMrsQN09
	 w2Wgnnpi2451buIPtanBKKRcLfFFsq61WGr2Q04feuzfhqiFOJUMetLy40HITQfwpx/YZ
	 Y47o4G7luPV9jKkoHo9MMBHzuJEPjexTIB4jlja4PT+Jo0pxLotzGSr65wi+wBRYT0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35505606A337
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 07:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35505606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJLO2911634
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 07:54:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jvOmRzBc2E2
	DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=; b=Hemn1VuhGWT/CKjO2FbUHJxPSxn
	gLnSMKmwwfTf7H3IX7F25h8A7v8dyLQhMjqwg+u/bkp9xD6oCW2ObUVlwsglm8Rr
	KIvroy9PtHGKTJ08T8wyZTEANBuHVneMmb3Zg7Cptj5xaejI1CG7gRBl1Y4bbV7w
	xaIojRiMKoX5Q818WF/M4thSjD8940LHj+62PG8Bs+ty+aH9h5Zqm8l3MseJ0sEB
	mKUL/5D5ZtoX2tF9Pc8bjufJ/KvLmC2Ril9QaZu2HyvjE3Tv96ARtAEZ6HIHDeFw
	/5revHjrl17ByEDUMkFyUsMwXjT+Eyxfyic5k9Z9r6eDt0CSRkeCJwsTcgA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qrer0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 07:54:06 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99064f8c7efso357936241.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370846; x=1796975646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=KK38p8q1yQpK4nWDYTY4KjTST3CLM30Qrm8ZkmLH2CZFF4fye82yha1VnhVcXniHyN
         Xk1T7wFivaA2KqUxmSByLOo3Dfei5oBrffhVqY7NkOw7/N5KfLUh1tPo5aKV//gfXkMG
         IZ/pqOlaRxbjowy7UHg3o/8QuAhRFdv4YRlDJgpnkcTEUobiwGCKt5H5f45nDJZhB5q0
         qAesbAEM+89AmTdLl2YBSi/jXI2Npgxc8z2dHONekPUHdJnKB76fwWiLnQQf9at1Mtx/
         w+w9i9xT96/WYxhbnRZGbPCTWUYfewR6JEdWPHGwGy16BPIX9MF8Lq6A5Ri13rqRqiv7
         HtFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370846; x=1796975646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=E6yJY7hVlFIpB/6ZvItUGDrXQOWjirSMF/uAp8lJlcEgt3DGWd6C0WMUysBnDetA4p
         xgoEPabhDnwSURNL/pMuk+UlaAPGKW2etIh9EUJwaTAcMisLwsh33KWejwhd6voKmhjP
         XGmwN+q2/bH0TGVjNM3+Ttz78fHGZZeEYkZx0pq8MYBeoHYgAxBIt2bmDuuAJZr1R33I
         yaKEROd8bW27D4pkUUSbaSdaLFpMKr9qcokZ5PSpORTJl0dcPMEmBE2KpzjdC4wF335U
         8iuwh53ADVUKplkr8DTvKDuLHgXgeYW5AtNwjtaJgloPr4mFLTMoNDFZpMa9rEDpa/8q
         ryUg==
X-Forwarded-Encrypted: i=1; AL+hErEAvR6ShbfW9LiQQjgZiNYyrGliUKmecYnZlGUqv2hdc+VGb7lV8IfCJK0al2yuFGva1Tnzl+8N7j2uoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/HstptF2t3qauvq5ME+R085rLpbSB/u3ThsOudEMZrwQMnA6td
	ZVZO2yabOE7R8jgS4DIhB9XDHYUfbhvtwg1dOM01qr3XPevNKRCGYOhZE5gChNcpZmn0p0HzDcg
	9AB+/VYF68Rc8r4IKBi9cAbUg/32c3Gf5LVzf7zUq1r1qvJgvR7H5uc53l4EISRuZSA==
X-Gm-Gg: AZFdTZeQIH7li6fBf69klzmoXKKG9+/NW7QoJtgWOB/ULmVx/aC5S4RuGMWQPNCBY1t
	x/LMvFd1VvK3/VOrE4a4GwVBSUGW57V6fhpF1Ra6SSG94EIXJkPOaUEfX4RXLyOyRj95JBs/MO2
	rfGN4xfmFMkYOQqIwpFKB+C7XCtgCu+Vu0C0+ID4hbLinHsTDb9byq4BILxucKtjWqJRZ/D4SLh
	zgU/38jxnBwjeBr8Im5WA0Z1K8Nia029IKb1VJ2wEZsPZcTWENLjmmNoCtj+cRPDv+Q1OFFjLBG
	UsCDAsFKBmKx7Av7/I6fVDrmBEzdpLHh1FB8DN42Art0RaIejCXNQWY2QE1PDwqWNx8hWn6z/0u
	2H1fHT4bErz+SeIn1wieYsOOuEEflEjX8ih5sts9f53BrxUK3G7tkDzxUgUmd4zHTJrn5ScvU
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801244137.25.1796370845689;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801232137.25.1796370845236;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:04 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v2 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:39 +0200
Message-Id: <20261204075339.4077387-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12719e cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=nNIQ5QJUbnKX6EULQ9oA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX+a+ujhITfaTx
 2arSUeN2fKVzklGvHipSMDOTeBZvTnufIUdc9KND8T08Gqova54vn2c0pkLyPfDFGXr3w2X/fEA
 Q3tnGS/1/YqKfC4IYevw7w/XRhG9qAYZhXRHaQZ+Aw6glu80avAiD/OPe4iMLgwAfqeSV1jPzfT
 QKL+jiE4uKCgPZVzVxUlup1xAxfZo26LndnJuH1S22Rb5Qf/Ybl1DZGZY6yZYw/zm2oic3bAH9W
 K2b3zl/T7TESD8GW0utnn6E921CgUIh8KnHxKRp5pIA02hehO2efcRqawSw8lbEoS2xQwfDiHGA
 oldA7GzgKEVZFsSdzGpW64gKI3dJ4Zwbfu4MVAron/FP1vh3iNz7aquiA/XRhu3ntodvQZYLwWZ
 mYC1A+o1/eouyq4C7dhHOm2vcZGB1SwWYyK74le3u3Sw7VbCviiP/0fplDLsqeOP3EIMM1BJyK7
 9c0Vq8DMOeA1g2wYWJQ==
X-Proofpoint-ORIG-GUID: Ha25_vaf5FjYoRY7GH1N4L4PtktHK4Q_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX9TnpfO0va6ob
 8Tezc9tz7Jfh7rp4c2kyFsN6/TlKIXtMhmdWZ+Z0Fs1XUCfnG2/GVM2xWU+ePjWdWnFm7A1zAu+
 CZlNHcenkRAb5SE4dWGC1JzCb9dWWqs=
X-Proofpoint-GUID: Ha25_vaf5FjYoRY7GH1N4L4PtktHK4Q_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..308c05cd6d1a 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,53 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-cam-icc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+			 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+			 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+			 <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CORE_AHB_CLK>,
+			 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "iface",
+			      "gcc_axi_hf",
+			      "gcc_axi_sf",
+			      "cpas_ahb",
+			      "core_ahb",
+			      "cpas_fast_ahb",
+			      "camnoc_axi";
+
+		power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+				<&rpmhpd SA8775P_MMCX>,
+				<&rpmhpd SA8775P_MXC>;
+		power-domain-names = "top", "mmcx", "mxc";
+
+		operating-points-v2 = <&cam_icc_opp_table>;
+
+		interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+				 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+				<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+		interconnect-names = "cfg", "hf";
+
+		#interconnect-cells = <2>;
+
+		cam_icc_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-400000000 {
+				opp-hz = /bits/ 64 <400000000>;
+				required-opps = <&rpmhpd_opp_svs_l1>,
+						<&rpmhpd_opp_svs_l1>;
+			};
+		};
+	};
+
 	camcc: clock-controller@ade0000 {
 		compatible = "qcom,sa8775p-camcc";
 		reg = <0x0 0x0ade0000 0x0 0x20000>;
-- 
2.34.1

