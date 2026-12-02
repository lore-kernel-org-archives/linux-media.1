Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205603;
	b=miZkvECi0leY/wQR6q/5stbdUBGLuQnNVqDeUI1/wHd0ICtrWscbHVHxjzMwoACoxGgh
	 xe/ISMx3snMkjStmFwydhV0xIO7uqsh+cVip2dWWNt8f4gz+AiWbjH405Mvls9Y0KXQ0D
	 O90Luj6Dxf3oODGnANngxvY9iB/87lIEyGq4R8ozoNJ7qI3pkrVepoQsVhgrExUwFBg/5
	 V8BaQNICL2mcv3LbAxofiWUkErZ6Xoyh8YYfUVhKlAUZPy+dwi8Pu4jxT8LxlT8dCLy0C
	 fgQIGr8l3nzEWOxKv8vWTyH3DvXtS/SPyVzS78QviMWVr7168UsdWKGJuUTgBR5U3fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
	b=rdxlO46UZ+wOrz9c11oZrWDAPqFg+l/Bc5P2wByo1TJ97eDaVkb9rCAeXUByONdDbcHa
	 Z/xwn3EiK6yNUXZelFgG455eFMPK5lVaDooj41MkkFfrvvfUw1/pv8/78ldpJDPjFY7eL
	 Z1sW5+neQaphtWyRdgxG8wMx13ThiGcS5eYF1V6zM70z+UPx3vcqs1JwLDGkabdHkoOZX
	 3I8RAfmdDZ4JyNmZvrM3duqAzmbN28Doq6lDdDl7tssFV1mXNwVQTjlyloaeZOerKvxSB
	 ZUdEn7kwtI4dP5DW6g/DaIs2emmpZDGY5hBHvkFZqbgz6eDM39o0NvffJ3ZgHjyIoWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCVbQ8cY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMk5PsME;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EFE606A329
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EFE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCVbQ8cY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMk5PsME
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p90c018913
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:00:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xqbltZpLe7JYrvYEpOzlSq
	ThlLKXwtzYake1awCJSD8=; b=kCVbQ8cYxSGY4e/FRBPRsiss8pp3Bchp5l1cvV
	PH8c0v2e953qJN4RNS97oAYoVc+6BmApORfAcX/s9I5qazYLBZDVf0LXo9xOKnKy
	krAMtB3zcz75ARcUnVvulTuXNF6rYfUyfRW/MMtXhF72gvY5TRAh7pbKGgF6lxuI
	IzEXX7xrfrn/hU3kWUHrObhN8M+EgxdykhZyHLwOlx5tfqC+hb8TG8KCgzlwug6G
	t86feQxvVHZ4ylQWS4PEd1/TQqCwn+sNUQyPhFjDjEPFEEDq8hQ5qxUmsDG7MFhB
	ogHH8k9D+HaipJOuONh/Sk20lGBX4xaOHXbzDYSF/s8k2ggQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0awtj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:00:01 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210a12765eso230365416d6.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205601; x=1796810401; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
        b=dMk5PsME4+ASDOy6YgWQD4iCU57DxrXp/51Z0rpu/DC+7huJUtO4bGnFE3phJF5wr7
         rNqfMkmgOspsgLlWmPbkSkr6Eckl1nIBM56NEFXvgY9sYlElfVjv0yyqsAfOwLzvlwR7
         4YSwpLVwoYP/BDzt8u+Rc9kUj7w8qLTJvLw1BiClWMO6dv9s6nGrsQYDYso9wdiVUQCJ
         t/fkHX5Pu3zWXftJM79jXu7WvZuc6dMeMmm4uBFnF0udPgVsWLO/rdmxMxnUgURqqFoq
         0IfQQ2cG59LeBTrmW7+hCqHRknHTZhpigw4akkI7/CXYbmt2GLGc8keTLKbkvviats8F
         RI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205601; x=1796810401;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
        b=swCTyVuUoNfHFkJVgr1jjDBiMqgPMBc7kQhfWpdM9lFccUZCjkw7siyjFMSNy71raB
         1PpLBG7SWyQg1ENesAZ/N8VHbyBehlr2RO6VxsmC5EH/ekc2e+4mCc0fi7XONQLlXIA7
         ykS14A30mfmd0ZqNaHaih+3XvRKLO6qftLNNNr8c5lSq050BarWBvlZrmUg0pq2/EFlS
         LwFplEN7QHXhxxaCE/vBnVVG1mQ1hocRypRqGFWSOxkDujv92Qkhwtu9pdb2ITXW5oYV
         7iBAEOk+XSLUqBo8BkOSAnnMh8/WCId81nK4PNDIEDkca68t3MzXGiR1acxUEZF1k5ub
         my7w==
X-Forwarded-Encrypted: i=1; AL+hErEZm8e5oJ6UJrtQMfX/GVlRC07wfe4XPT+VMa42Rm8O1PZIqbcm0Yh59LE/06sVeXkcn0FVYuy/cvxyzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2axyUumM4YKywvlFHkZGrYfDXR4glJf4irPrlGi1ftaBKNktx
	V0vEycETsAsQcj8ZkHmBWulCI9A1WoREPu5mTnBDLWyjI6KjczhcHryo8Q8GNhe2T0x8lRLx2Kw
	PEmdzgiUzHCHdPCPWU1UycJS3XIDLuyRLkdzEZaaraKGHcPq9gfI8QAn1OaZgHzQTgQ==
X-Gm-Gg: AZFdTZek7eTxjZmIR1CTbn/rFxFEL9imq82XzODZUPIP+8aLLzdorhvmhCcfZmRODyB
	4pX3UPeQEyWnOMIDrnT4LnXVsFrGvld+bufGwgZy3Nqyo0BbHx3wdO1NqRQesrn/rjMyryND72e
	O0kc3gKosGwR6fDV6T9lztf5grFPKNjvBjapGPaWV4jvJ4nFRnfY7cgDDE2n0tod7ta9bxXDp61
	5GAUoAJNAbCCZDHp3EOxa/gfzEpYrZ7jqAhmRt+fQoQzTYQuoN321WlVCz62KnXu0W0gZCrN03O
	+326DESqHhGHL/xRZ6gwl6Wda+TrhJMFCctTvt/OUGg5RHzoArkfznG9ye6fWgpXv4hTW/1DD4G
	h1y0GsvMHx34SSWDJLKXOim8aHkDbyPvCh68fFiqWDH/vTHBD56MscSbTtXXPoR18vwcqkY6BIU
	ke16LZ5Gca1mdt5IGGQdAJHoWvO436tyMhGtjOsENw/Q==
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771625416d6.5.1796205600700;
        Wed, 02 Dec 2026 02:00:00 -0800 (PST)
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771624936d6.5.1796205600133;
        Wed, 02 Dec 2026 02:00:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.01.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:59 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v8 00/23] Add CAMSS support for SM8750 and Eliza
Date: Wed, 02 Dec 2026 17:59:32 +0800
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAATsD2sC/4WOyw6DIBREf8Ww7jWAgqSr/kfjgvCoJFWUq6aN8
 d+LdtFlN5OcWcyZjaBLwSG5FhtJbg0Y4pBBXQpiOj08HASbmXDKBWNcgrYWcBnHmGbwMYHRPSL
 EAbBXjaAgqDS1dZW0SpG8Mibnw+s03NsvJzctWTT/yi7gHNP7fLE2R3sIJWOs/itcG6CgvOeaM
 VUJL28RsZwW/TSx78scpN33/QNSQbJY6gAAAA==
X-Change-ID: 20251126-add-support-for-camss-on-sm8750-506c4de36d88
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
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Atiya Kailany <atiya.kailany@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=5886;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=fIDj6ehHO/7E9TH0kfk6BodpsKLKIS8vgk/qmD2ahe4=;
 b=EOEtxqXOlNtgh+8XOc85gUI5EsWJglwZ58DcQt5gGXC5LAWPOCwJAiUD13lVz6G/VJUjDfcan
 TmhDB1LJBGGBFmypM4clU7uC4GQtxWfktvQhGJ2lHFpTfoleD2xvwPX
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9g+tdcgiM9Hm
 UxMZClpCOoYsKPFBknYPc5BkBsWkqXZ8EIZ/QqgOh3pHHoeC+6BEQWwoR2MGfexZtigdqGxmeOv
 N7vj+Dt9JJazveOoyNisos5VQmuc79dP2Kuv4v6n4MmNzXz0acL3uGAm2sl84ew6reR93+rUBuo
 r844yJVa+4ZIVJPViOlp8IM1+K4wjnXMbVb7xN61KMPq+yK+7bsctT8T6949D9G0WoYyshB18N6
 tLwc9Z2O4dR7Yz5th9EPOemiEtPwfqicD1RSba8z0z2c6Hr1Xw2x3S3g2ePunDaC21CBOAXFYSz
 BnIA6w3W8qfqIpChFiFWXMpyLlCCDyLj095Uv9f9SG4Mp8yYNG0GtFJ8iHyyS+FrPcYgcEFC5yw
 2T5KEDTDlkStSVJwwlYJVhGXuhnNf+K3HtwdxcpF87/HBfGu7D6+jDRt54a3zbS5KWtkGTtr6vI
 pJDilKWA69XfyBdlAXQ==
X-Proofpoint-GUID: 9taTYhbkcnEKMQIE5VSZImqm9sW-9wKX
X-Proofpoint-ORIG-GUID: 9taTYhbkcnEKMQIE5VSZImqm9sW-9wKX
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fec21 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9sjLsKIueb3xIhnBvT8A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1iRUetnbVV6q
 6wVjoCrZKwCOPUdcdFVgTBDyXgq5VZLZkzlF0CzyebLDx7i2rjyVsNx9Oa9R7luUYA0Iirkp+vx
 s9/qkzxH8Fb4GAmeznozC1OH8I3a0Fk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

This series adds CAMSS support for the Qualcomm SM8750 and Eliza SoCs.

SM8750 has CSID 980 and VFE 980. Eliza has CSID 970 and VFE 970, which
are register compatible with 980 apart from the VFE RDI write master
client IDs, so Eliza reuses the SM8750 CSID and VFE support. Both SoCs
have TPG v2.3.0. The CSIPHYs are described as standalone
phy-qcom-mipi-csi2 devices, linked to CAMSS through the OF graph.

SM8750 has 6 CSIPHYs, 3 CSID + 2 CSID Lite, 3 VFE + 2 VFE Lite and 3 TPGs.
Eliza has 4 CSIPHYs, 3 CSID + 1 CSID Lite, 3 VFE + 1 VFE Lite and 2 TPGs.

Changes in v8:
- Rebase on next-20261201.
- dt-bindings: phy: Make qcom,sm8750-csi2-phy fall back to
  qcom,kaanapali-csi2-phy (same CSI2 PHY IP) and drop the
  "phy: qcom-mipi-csi2: Add SM8750 support" patch.
- dt-bindings: media: Use data-lanes = <1 2 3 4> in the examples and
  align the descriptions with qcom,kaanapali-camss.
- csid: 980: Issue a single reg update after the AUP address updates. -Bryan
- csid: 980: Drop the unused lane_cnt in RDI configuration.
- tpg: Drop the TPG gen1 version gate change, v2.3.0 is already covered
  by the existing 2.2.0 check; retitle to "Add TPG support for SM8750".
- Eliza: Add Eliza specific CSID/VFE clock rates following the Eliza
  camcc frequency plan.
- Eliza: Select the RDI write master base by VFE version (970/980).
- dts: sm8750: Use the kaanapali CSIPHY fallback compatible.
- dts: Drop clock-lanes from the CSIPHY endpoints.
- dts: eliza: Add MCLK4 pinctrl.
- dts: New patch: sm8750-mtp: Enable S5KJN1 camera sensor.
- Reword several commit messages.
- Link to v7: https://lore.kernel.org/r/20261114-add-support-for-camss-on-sm8750-v7-0-8ff2a11835f6@oss.qualcomm.com

Changes in v7:
- Rework the bindings: describe the SM8750 CSI2 PHY with its own
  "qcom,sm8750-csi2-phy" compatible (plus the matching phy-qcom-mipi-csi2
  entry) and move the CSIPHYs out of CAMSS as sibling PHY devices linked
  through the OF graph. Drop the Reviewed-by tags of the CAMSS binding
  - Krzysztof
- Add the "top" register region to the CAMSS binding, a PM clock list for
  SM8750, and include the CSID clock scaling patch - Loic
- Clean up the CAMSS binding (reg-names, clock names, unused clocks and
  interconnects, iommus description) and reuse the SA8775P TPG resources
  - Vladimir, bod
- Rework CSID 980 and move VFE 980 into its own camss-vfe-980.c with
  dedicated SM8750 resources, dropping its Reviewed-by - bod
- Drop the two-phase CSIPHY patch, the CSIPHYs are now handled by the
  standalone PHY driver
- Add the SM8750 DTS and Eliza support (bindings, driver and DTS)
- Link to v6: https://lore.kernel.org/r/20260721-add-support-for-camss-on-sm8750-v6-0-a5f841061d18@oss.qualcomm.com

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
Hangxiang Ma (10):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add SM8750 CSI2 PHY
      dt-bindings: media: qcom,sm8750-camss: Add SM8750 CAMSS
      media: qcom: camss: Add SM8750 compatible
      media: qcom: camss: Add PM clock definitions for SM8750
      media: qcom: camss: csid: Add support for CSID 980
      media: qcom: camss: vfe: Add support for VFE 980
      media: qcom: camss: Add TPG support for SM8750
      arm64: dts: qcom: sm8750: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: sm8750: Add CCI definitions
      arm64: dts: qcom: sm8750: Add camera MCLK pinctrl

Loic Poulain (1):
      media: qcom: camss: csid: Scale the clocks with the CSI-2 link rate

Wenmeng Liu (12):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Eliza CSI2 PHY
      dt-bindings: media: qcom,eliza-camss: Add Eliza CAMSS
      dt-bindings: i2c: qcom-cci: Document Eliza compatible
      media: qcom: camss: Add Eliza compatible
      arm64: dts: qcom: sm8750-qrd: Enable S5KJN1 camera sensor
      arm64: dts: qcom: sm8750-mtp: Enable S5KJN1 camera sensor
      arm64: dts: qcom: eliza: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: eliza: Add CCI definitions
      arm64: dts: qcom: eliza: Add camera MCLK pinctrl
      arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
      arm64: dts: qcom: eliza-mtp: Enable rear camera
      arm64: dts: qcom: eliza-evk-imx577-camera: Add DT overlay

 .../devicetree/bindings/i2c/qcom,i2c-cci.yaml      |   2 +
 .../bindings/media/qcom,eliza-camss.yaml           | 283 ++++++++
 .../bindings/media/qcom,sm8750-camss.yaml          | 298 ++++++++
 .../bindings/phy/qcom,x1e80100-csi2-phy.yaml       |   9 +-
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     |  84 +++
 arch/arm64/boot/dts/qcom/eliza-mtp.dts             | 187 +++++
 arch/arm64/boot/dts/qcom/eliza.dtsi                | 533 +++++++++++++++
 arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi         |  81 +++
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |  71 ++
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts            |  71 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               | 755 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 drivers/media/platform/qcom/camss/camss-csid-980.c | 473 +++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.c     | 212 ++++--
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-980.c  | 219 ++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   2 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 385 +++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   2 +
 21 files changed, 3631 insertions(+), 44 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20251126-add-support-for-camss-on-sm8750-506c4de36d88

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

