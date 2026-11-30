Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035800;
	b=WLkUXuskelTflMykQIObasxIUHoKiz31rZH/9cyIFEROrIWo4ksCrFTFkRMeBxpRWpnl
	 aOPe4wftfp98MqZ4WGSBQrvxxcb6qXJbvgmdW3m7sBXXuMr+Oi88+SNMoYU/1AGG/hlN3
	 hIxzxAUV+dyryT9TyyGC74r5cXRc0wo96m6Qvr2XWPAhdPy1Z4wfMEmrgGSHMAQLFH5/v
	 Yx9V9gGT5XGe2g/c98R2twAP4OngTPBIodJL+hkoh3HQUwS9604PRdUVJON41NN5wL4pi
	 O0eLUK0YzEDv52v94seftXvihQObCDlOcFa8QRbqUJq0KhAQvlQeXf3ks5TrT0FzVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
	b=yoiXojaDqNn9E4IH0wcutHcD2pj2QfrCZbgrETtdmCQBWHFYNalgr05hYu3pNWR1+6yc
	 aOcn0pYfPdnjgcFG4/mN38rb07u0WhrQi6yC5ryX9rObyWORu5A0OIpoDiWDtg8izlh0B
	 dNLvN3K4ct4TqbDi4fjgcxQHQPFktcsE0jm8OfPXGDcwLuF1fsXk7IsZUmX+ngK6LpYUM
	 6b6s2kNhoKReY8r+AiBvMQ4WQNRScErAKemPmDRCf9Mb3/LEqqpKTcXeqf3ejHr0G1HIE
	 7Vk/Ae032oRTct9Eh5wN1z5Ugp8S1FMbcV8gD4D1fJUKD6/1Zc0RHpEQv6yoWceXjLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eW/CCSgU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f37ggM+1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A59606A327
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A59606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eW/CCSgU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f37ggM+1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHwsj1970046
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:49:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMA
	mNjt03NA=; b=eW/CCSgU9620wJoWMVMCB6HDdtKkKfb9o9PNoE4KIrE6ETBaKba
	yrw9s+Nh+kM2cg0YP+kl4udymZ2d+SuFUG/SAgKfa4XdtSQkl7V9myWCSHL1YOy7
	rSmsKhxqrpapfMsdHWJSkr2X0u9nDwsiO5Pj1JIi0Y4nA/C1WUAOEIiQUzwfOjW0
	hhxVN4kKEpCwYs+Ui1AIt4zrfDSEK3Dt4YZb5EP4R/nGi1aMRuKjT40YGixzsN2i
	ChoIX++QVyVjXSl6cQDj8kHycNRfaA4KtZ+RXE4TndYRXAjSbbWc8+AfcH03dPG+
	k4VeUNX1HtP1vOzB33wG4TzmCUZYV5yMLkQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g3ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:49:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961ed97d6so1702575585a.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035798; x=1796640598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
        b=f37ggM+1+wTIk72C28wAqc3sDeewaGfeQbAb3rnKxI2/JLl9/vZjmCoPF6EwrQoSsn
         6Wnj21WCPpPIKQbs1uE48YKQj50+ia3YhKldjU+Z+og5ZOZj8NH2N1E0WB6x191LZZtM
         h/ZLvCwja6DBLDaFVcGQOUefSglzhBOIZbN7X3Q7BO4mGQnn7ZMuD3beQaYp8R/N1Wsq
         D9FZ5AcgABWAvW4nXeXj8mgQf0rFyhRkkS7Y+/s3U9d0XYfYYDbM4LJRAeanbIb8eGx4
         ex5/oOiN7lEMYCUwaYm99qz0JAnHxB+i3+oZu3wzFdraBd8kcx/V8aHaPqMPSyr2sOe6
         S/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035798; x=1796640598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
        b=iVJK493q1dBbqtOAQC83osJXFEKR5kyJ+gaaQXQjKr7xtx8yWqfoJsOC2lOsIIdk5U
         M4oCV3TNK9vb8jHFhIume5DnE10eOfVif1AQgWqrUyW+obNddhQsOReRkN/uarSvul2I
         CSPggQx7DTxbU9OQNJoiP93afJPayjZ46xHy/msMe/YOr92c55YPwSkNS67H5Ci9j8TB
         sjv6zXOdxrOg/rKJq8joeiOow4GZEL6D/BTlqESHf2w3oMXFSSvCDcEcfM16hFRkrRJ3
         kKC7Oa+QlS57vS2xNSKnLWw2i/d0WiImWBNmHlClzn/Jtq+V2UbUR3/tt/XKEgMFK9UT
         aFag==
X-Forwarded-Encrypted: i=1; AL+hErHkDP0xFH2ljJ77W2YosG3stQbBJ7Qre683mv9EpbA+Xon7WzfnVIHtjwUlzGXED3kH4v64ynNpLE14Zw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/FzyV9XHv5fTejgP+3Rs1xT+FY8LJnsgwneDcFC1GCEEwCM9LG
	ylyvDTJ79o8Zp6u9SJEFfGJ1l6BKJJGk9eWcJguhDX1yMrcuHJe1VwVersDu2N3XM5sS4iCCl/O
	+BC0mLjH20w2fQVwU2Mbgjzf2taCWpAuuiu4kz47d1PVtNGlfMQDPluhJthCKqugbQw==
X-Gm-Gg: AZFdTZc6a1cbhA8KXtj3JIAfJVfduez5cwvmAufkdeVsEfa30ovfc5P8cXk2+gJwczD
	nFTUERj/WBJ/NoDt3uHPFKHCSFt7hDA3UHpm3AJJQPg5gioSmK4I7IoIdXovzxE9ljafVGe+60F
	tlP4EvzvGqkBGI5qR8B4sSCx/Jh0jj3hkiR6MlozP3UeekdGF51ih2e3XgOpYgNJmOyhwNIuEgf
	u3DSqpqteZvZR61fiqiE829PJvF0GHxIS3z1QN8FUFwH5lCqh0Me+n+LRmk5756BcG3luvTNXjZ
	6WfBrnT1grfIPRBhW02pUwgYl0DdtTXwFh/5QKRfL5Xr/o1UAdmtRTXglJXN+kJeH4Sg2ijzNvy
	8LBYCGRi3RH70dsT4LdjYhORb+zlhMer+4pylAhbrEvCdCtCHE8JIWCfur7af/9n9K2MdcfjOTw
	==
X-Received: by 2002:a05:620a:408b:b0:949:3cfa:8592 with SMTP id af79cd13be357-949b35acb46mr5790682885a.17.1796035797833;
        Mon, 30 Nov 2026 02:49:57 -0800 (PST)
X-Received: by 2002:a05:620a:408b:b0:949:3cfa:8592 with SMTP id af79cd13be357-949b35acb46mr5790681685a.17.1796035797412;
        Mon, 30 Nov 2026 02:49:57 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:56 -0800 (PST)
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
Subject: [PATCH 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Mon, 30 Nov 2026 12:49:45 +0200
Message-Id: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX62A+EhxQ2cIP
 NdxkvSFfhGepRBDMujEEih9BOHXBmx1a1StK6QYDqORZMD4I3FIBgQLYmg/yrGWQ0rlUl6ODyRI
 Jwc1LkhUOOm7AzND9DussMHp9R7R1cs=
X-Proofpoint-ORIG-GUID: va8lpul9ysN-C3rV5EClbXLm3_4XsKna
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXyyuSpAKgx5aB
 wjxkl8ojXUTbya6GqlpM52IOzv43AntK4+IE/KHXv0LvzZ71mWbsFQGKPA+TZTgmEHLXY5He+gG
 0se3rVT9jeHmvBXZjLnes15FndtbTYrkSc58zuJa6zLac+fNSH1gq2tvUnZLFOkF/n3S0TqDaUr
 Xl+PdfQgTzbiMKlLEX4wUltFPI3N49upsqdFpmKmPQ3Jgrn3SPwvkjHyscRWNMO50TesXveXF9p
 aqTP/kPmNtzNlx0oSn6mRmIIMYSChAJJoTFRZK9XuEuzIwyoNsnFBmc1CSFt1+KbWR7OJV7cUVp
 1lVtkZndChQB1sEFlultki0FlZU3d0vVRjfkg1gre0ddKbNK5OZZ4U0QIzgy1K8iXcyc0S6JFxS
 XRtuz+y2FD6ixxhiI8UBhUZcA1lXVy1sh+ztoznKhLVVpjQ5THTA4wJPLnsXOP7P4m06PK0eRSc
 9doehko84f+QS1RPSGw==
X-Proofpoint-GUID: va8lpul9ysN-C3rV5EClbXLm3_4XsKna
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d54d6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=-eNaMT1IT4K17V96HlYA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the rate nodes, with a margin and
a minimum rate. The AHB rate uses fixed levels. The provider uses OPPs
to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors. A client can use qcom_cam_icc_link() to
resume the provider before it resumes.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series.

Validation:
- Built this series with W=1 for RB5, RB3 Gen2 and RB8.
- Checked all three bindings and the RB5, RB3 Gen2, Lemans EVK and
  SA8255P Ride DTBs against the camera NoC schemas.
- Ran sparse on arm64 and x86 and checkpatch with codespell on all
  patches. There were no camera NoC diagnostics apart from the
  checkpatch notice about MAINTAINERS.
- Earlier hardware tests used separate CAMSS client patches. CAMSS
  capture ran on RB5, RB3 Gen2 and RB8. On RB5, a forced IOMMU fault
  produced a camera NoC slave error and the next capture worked.
  Hardware testing of this series is pending.

Atanas Filipov (10):
  dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
  media: qcom: cam-icc: add the Titan camera NoC driver
  media: qcom: cam-icc: add the SM8250 data
  media: qcom: cam-icc: add the SC7280 data
  media: qcom: cam-icc: add the SA8775P data
  arm64: dts: qcom: sm8250: add the Titan camera NoC node
  arm64: dts: qcom: sc7280: add the Titan camera NoC node
  arm64: dts: qcom: sa8775p: add the Titan camera NoC node

 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 163 +++++
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 +++++
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  62 ++
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi   |   6 +
 arch/arm64/boot/dts/qcom/lemans.dtsi          |  58 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  49 ++
 drivers/media/platform/qcom/Kconfig           |   1 +
 drivers/media/platform/qcom/Makefile          |   1 +
 drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
 drivers/media/platform/qcom/cam-icc/Makefile  |   5 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 638 ++++++++++++++++++
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 146 ++++
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 116 ++++
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 143 ++++
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 136 ++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 +
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +
 include/media/qcom-cam-icc.h                  |  26 +
 20 files changed, 1932 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
 create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
 create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
 create mode 100644 include/media/qcom-cam-icc.h


base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77
-- 
2.25.1

