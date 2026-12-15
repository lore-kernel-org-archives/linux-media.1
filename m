Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343292;
	b=04VZ8MDjADyroxgiKJb5fdRzmY61RVcQo9y0KuOSPM7gl76jjBw5aC8p25iWfT6TQBdT
	 m+fKRPcUixrHDIuA0ZyA1B1wOfglLV5u5yTw+HHg5pdvi+VYlFw24BsEhnVOUiLICrpYk
	 QcAzMWRTqwgmQFBbIVm75x6RnYpaieYM1ZQTJLTU764ZCdITSrO7QhrrDH6xY4ZKeaJ6r
	 7bAMFvaLCKsPtNmE53dT1zvVBMZnNTQU5p8yHEabhbBqZXAuBQfPFLSN8hAdseukK/tWO
	 UEY02+HF4/UiUTHLg0ZIDVL2V0dS5kZyvdD9FYrsFTmd2bTF47HHm54pqLYIBDhvC2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
	b=fnq8Ne1P3iG0oCy7FKHWlFOk/sIIVnOsn11rwu5WITidLybruAgyBG42b31+JV5mkKvR
	 Okyd1S/yJCXWUIPOgfOm7sfG94ah5Naswli8QK1yZcyt+ReuzL4wSbu73k9oNJYh6dB9W
	 xzBPh7MnSNIgcq4IkXO1J12erZ/vL114QTgtFusGCg8ux6Oai7dahxVdwB9nOs5JQcvAv
	 gsAsdYYZ2KOOY8Bplb9jNzhQ2pkmMcUWazYsLLCN5s79kqYTFIVF2PHvpLenFV2IHJQ0d
	 DBZv2+JyGxUKGAoAC4ZofTxPQ673K0MdDcHk7VWAy1gbL2vB9IZaGMrzkKLLd9a01Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeIgNrUP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aojQQ1Om;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C28606A329
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C28606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeIgNrUP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aojQQ1Om
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1W01866883
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:01:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rEI2nFli2RQ4RsjMpzLJy8
	0ln4O83KalMckTvivDSQM=; b=QeIgNrUP0zmAxcIDUfNi1NUWKioCWnS4FwSSvJ
	s6MByU75pDgNRRVxj5TiFMpg9EFPKzU4hVtwuUkSO7eqdfFlsiUBaY5o7VwAai6j
	gnaz6aXbCpn4aMcWVUHBjqAGoOHPno2vX0Tk9ED+2XYszrUTqiNMiGFrt3o/LBgp
	VD7jt+wlaBGX1ncWVYEDYzmgX3kKasBn7huFaI15D/2gk8z0iLOCgOxrs+qwn/Ej
	QrL5jAyYEbO2LmepT1n+kMSxhScxPNyRzdBTBLJxab5TJvxsaf/PLftKbRk+w6Jl
	QtnajlWAYBwf8qr/uQT+QsJN1d0lp0D4DLksopJP6TsnUz2Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a6dv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:01:30 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc4149b885so462394137.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 06:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343290; x=1797948090; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
        b=aojQQ1OmeoFGfLnwK0ArgsoDrO3Dq2SzqZPl/gjLPFih1kn4EKSqks8yiEHW0jCkhW
         w7w35gfxTDAY1cB/DvUiOOvMZCnMEc+zwUZ+/3dY+VWhJzXANjUZbJlbEj4A4ABN1Oan
         pFN8HrmJ/4r9lAwhDKe8LqemEjecVsiPC15fmUpzXoRwzHaOP523uiPn5TO/3DOK2VHm
         n1cmd5VbOPTZrmFAOSf8N2+HAbJs0lDhMeNZnzPi1hCyOH8hv5A0aNgUzEaOvfqBrV8u
         jZEX4CMKyosXF2PkA4Sj8i+X3LaV7BZuuB/ie6VNFzUL6DQr9Vcfq4Bp8ggAkCPy+VKh
         hyeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343290; x=1797948090;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
        b=0vzuBhxhgMdflYhUrCT7c0AYlCQ+Zo80DZ1k60egYhMRDoXz92z77vNQUvqotnIHCC
         SIQuaLw+3mK2+dMBxoxc1pJpoqHD4dqiTq9NUko4MiBWWOwOrDdfYMVIQGWnxtl/OQhQ
         jJZ4Vb4H+8Bf/yTR6rrRz85wAJDE3472SfRPA+dBzVyDjVwp7lQwU7Ia8nUtKsjNEgwg
         JFcRjvEmz+yMhiQdr55nwLrIiygbNIIrkxNJvppMxsXRdLPtBzM7zyX2KNqmVR2tV7zJ
         S6YtrRrG1VdpxW4rEsoFJPA5DAgFRWhfCi5J2pfpBx4AQkYRRJcKaPktKOrZffMPr4ol
         OO6Q==
X-Forwarded-Encrypted: i=1; AL+hErHyYQBZbXJdKEtUk/Rz2beEma2EPayExxBDLqo/KCilGNgbQZmvYvm8yYHkEA6clvp94w8RhzCzDzUMJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhd8sloWjBL9746mLJiG+056lEbwlvfcDfGNM+1feALFJ9rI4A
	BlQzNli5d6NqAgy2phZ+qB/fr1O/Pur9vm0R93L8GrDEtoGqde9uZ2YviMBrWCTtaznOl6A3R+n
	h+h0rIMkGzSCy/gnMx01zGaU7HFGjpCNm9q1NTxI4NIVMfiFrljcYvcsBRNJNccT05g==
X-Gm-Gg: AZFdTZeCp7ZVnd/ZnYdbsrUkMC74bzzd38YnRUdUgD4NIcxSzEZBZWhpAIHRbXYIFQM
	G+1N4CSRCl0ZpJe7UfJdoA916pP60Z2HeW4SoNPKF5BRqc6uuqL3ou2MOrukxTIvNbxveFctXED
	fSY5Z0G2KRrWaaodimLV1BOLArs5kog3kMNgKDzaz4wuMCK9+EgYQ3mDSgS2P3LqMwfjcDrrS91
	uCFSuH2yPQs4u9zGQuLCNRODs+EyYQWcH//inBZsPg/TQYYfCD/+50JLiHcdgh2paGq4h5fuocc
	deIRYiiIFUF+IES2r+8Xiix/2ej1yRKyDsP5KbzIsJAyrOHzzQMvGObPeA8hmymodZUNx7diWrd
	I1S+x97Q5QzsV5wk7mdxvjasoGva0F0l8wF8YDs4jVuEhmajAPXBDQMY0LvV03rCkunySryUfiy
	7Mhc8lb1soJh0X4vaaX8UNsWTh5Te59nurakke4oF6JkA+bz4UYEGA7/Onxk3sqEO4nFsGXC2T
X-Received: by 2002:a67:e7cc:0:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7db8e19650dmr4958940137.27.1797343288276;
        Tue, 15 Dec 2026 06:01:28 -0800 (PST)
X-Received: by 2002:a67:e7cc:0:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7db8e19650dmr4958869137.27.1797343287733;
        Tue, 15 Dec 2026 06:01:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/3] media: i2c: ov7251: fixes for Qualcomm RB3
Date: Tue, 15 Dec 2026 16:01:16 +0200
Message-Id: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACxIIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3fwycyNTQ920zIrUYt3UJEuLFIsUE4vUJEMloJaColSwBFBHdCy
 EX1yalJWaXAIyQ6m2FgD82MoZcAAAAA==
X-Change-ID: 20261215-ov7251-fixes-eb98d8d48eb1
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1732;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5bQiJs4A60SpFSgv1/8D1/NYBwrxPoGpyLkwnL0CmfY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIUgy5jRqhoaBIS6Cdwpm/tLJtAgwkjbBSfjh9
 Ju7tjzEM9SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFIMgAKCRCLPIo+Aiko
 1SFHB/48KgVbCF9VjFGXtO1IRzQjmS7GNuAfi9LtocSzy9zft1adJ6RTWiNpPkOfmvXjKFwXHCf
 1tP+EcZcxudR5uAop08yhwjspFU9m4xxeyayiGuTBo8XGPxWKziGFNrKi/fpshapDE3MC9y23pn
 7Gboku7s7UC6/pgzkuPc56nvEItspITgrwope39b4vITj0vBltAz89xPmaShycngwn+Mm4RFHD1
 u65wGv9EukRElEG/Ow5e6gjF3JGWwubAunUZP8544bhUBJQk+Z1gDt5SFvTAvxNx75uRZ8zP5VJ
 aUverazCgDKTJs/lEMWlHA1OOMiH2bfpeLlB26rFWCVfBj17
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1BZV5ObiYAVN
 ncLmJWh3SydiuX4X9K0DQ3EKsWYKK54i5WdR6aRUr+5sBkMnX5pxKCZ0MvlkL90k3nAtYrNF18w
 kVYZbtw+RSeRqS5LjNXJrtJUO4Cmqlf/MLhMdQxHN1NbxB5cpj4ib7vDc4qY4G2S+JUvbCCSTNs
 Mbf00VIC03R6JhHclQt5UWvckZahQt1PisAU0sDehACdP3Y1Lbdkh2Yp6t0JLV05C7pPAm5955Q
 t9y48YU/3SIwhHfWbwwcana4qtb4Jg+pTrB9CC7d0jzGGbWbwcd0YagQXLOEu70QDfdwo52E/JK
 neQanO3zONYNfRwBjjJjLPP6CGaK6f8ys+vvHYpYusIceIbdsnLkqH3DVwX+mUGodhWJSoLZEJX
 HdWXvezqRW3RTpyrlYMnni7RmcfWrMKAv/wu/3gHp5ELuqhTAm+ZDG75QIUV/1x7j6+30+kTBcv
 WzHsK4LTxSZrzcgdPiA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21483b cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=1KfNZqqYsQUW0r3p3VcA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXwoJsrx4WKL1d
 QlQPfLYzI647SMyZJvSAu/4Jkmo3m+F+KtpddFV63EFwmvhFp8nyPWQtehArJ4XYhaPvE9nVlR6
 rnfN7/jBF/yFaZaq59NaDJLMEGg2FM8=
X-Proofpoint-ORIG-GUID: JZGidDsbH4V58DISTs3JtcwRn4y2d3XO
X-Proofpoint-GUID: JZGidDsbH4V58DISTs3JtcwRn4y2d3XO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

The OV7251 tracking camera on the navigation mezzanine of Qualcomm RB3
doesn't work with the mainline driver. With the 24 MHz clock of the
board the data lane runs faster than the advertised 240 MHz link
frequency, so the CSI-2 receiver gets no frames. Once frames arrive,
libcamera still refuses the sensor, as the driver exposes its analogue
gain as V4L2_CID_GAIN. The last patch describes the camera again.

I could test the PLL change only on RB3. There, clocking the sensor at
19.2 MHz with the existing 19.2 MHz settings also gives frames, which
agrees with the new multiplier for 24 MHz. It would still be good to
hear from anybody with another board that clocks the OV7251 at 24 MHz.
The second patch renames a control, so applications that set
V4L2_CID_GAIN on this sensor have to switch to V4L2_CID_ANALOGUE_GAIN.

On SDM845 only the CSID-lite receives data from CSIPHY3, so the camera
streams through msm_csid2. libcamera links it to msm_csid0 and still
gets no frames; that is a CAMSS or libcamera issue outside of this
series.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (3):
      media: i2c: ov7251: fix the 240 MHz link frequency with a 24 MHz clock
      media: i2c: ov7251: expose the gain as analogue gain
      arm64: dts: qcom: sdm845-db845c-navigation-mezzanine: add the OV7251 camera

 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 40 ++++++++++++++++++++++
 drivers/media/i2c/ov7251.c                         |  6 ++--
 2 files changed, 43 insertions(+), 3 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-ov7251-fixes-eb98d8d48eb1

Best regards,
--  
With best wishes
Dmitry

