Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370824;
	b=mYXlscJicEqvcfU5UIHtSloSLqiHIkUkJEodm2IM6Yg1a4OkmC67ng5nla4LH4XNwnCa
	 XEsuzWdUHqg9vA3I3e0TBq70gU7tly/NqrG5WWsNFgSW9PfefMsn5VOeuhndszDI7bSxu
	 fMtd1igmygZYzn7e0NMmga2axxovQUicZN2eIU8p5ol9tE1HAmbQ0qVSZ+0dmVneFuPth
	 P/X8dw3EzqMZ13J/a2KGcTSZAQVFNgYFUJqF7ZZSVdd9/hCg79+RAuv8C7Ihg2XY8SuJx
	 VJTZ094K0Zl3lX0WM/Trza0UKPJUB0zPbek21srCkmSC7hFN/kNDMTSJdNbVlzdsB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
	b=oh1JyyKLB/PG4alWMJSb+syWxpDMTd4macCTi/+12E/el6lHcjIeashM8LF0zM8P8uW1
	 wBwKiEY/8iWLh+v/AMqzMFtqpnalNdyme89YSGJXprAtsonYYqST57NNVazYGsLW88ALr
	 Z5GloJqIyLk3Oh9W7+FtdHxM6dqSSa8+x6+GWHXLw3J9dY9I9uvOdmeh3hjqP2qhK07oe
	 Nni1HYfCBkiRnGR2KT+Fpz/ZEQyUAdOHNPY0Wxz0MDCbwbq6Bw/PwH9oCyoBfGzJQTrLP
	 bg9DTJL9lOdwqIMqsyfYwznkE4Msl22zdkr0t3dC3Z5cqjfIHLEJy4MoOGfNkOTJdLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPGdYeh+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOsrIfS2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E619C606A335
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 07:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E619C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPGdYeh+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOsrIfS2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GYiQ2348252
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 07:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMv
	EECy9nBk=; b=TPGdYeh+dtwIUp+ctG+ywe/VPLwQgug9asqKkDpO6KG2LEkuoCI
	+S/lvU+OxvvGIR/womS8z8inYzwhUC3qi38PXXIonzinF76zh3ODJk11/3po0ire
	r4bePCTzFyG2Veun/qmg3VQksin+4BFY9NuV0ucAMjvIqa4CUn2j0A5KtnKO2OjB
	9TSyLBV7DX8QqRjmnWuiz1paQTOS6ky6N/K5v0gA1j7YfXaSfepSprQ8EqOzuAZw
	4N0iiJzq5mrKlNs3LuTuoPQdG08/A0PLVqZWk3GIoEIRvOu38+QxKCtd2xG+0Jxd
	Lhza/r6K4Avn2eHX6o3mRvoPGed8D7iIS5g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uge2p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 07:53:43 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso142159137.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370822; x=1796975622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
        b=YOsrIfS25dw+E2YdXRZmio45JIgqTZrlK4zjMtTx7yXnSxIA8mkW3cDYsH3KZ9LW5J
         /jea1z3rJQ0DK1XMeRROF29fvzxFQDTJLLQdWU/AYRCTxvY7irskPYLjoi/UirOdUHHF
         tOIEi+HQxWAmTW4NKf6DKUV/RjCoIhjd5bSYLKYc9GUVV7de3exvNa3ABotwCRbC+yC8
         lERqOiqiSxhmC1Ivj7mS9tlIR/JyEutXT7cm3lS2/AW7b9LyNOsEVlhHlJPJb/p68sbZ
         mIL3QXt+UkOG0EhMnopXG/Uo/YlGpIeduqYxmxIuLDDMjW2akvZebxLg6YSKHz0M3eCv
         1dKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370822; x=1796975622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
        b=d53WbXxv9aCE4Yi/0nxxtJjtiNNqvY9fseb5Eido70/o5PVLiRHnnTsKlejXFPwXy3
         tGcbW7KaMymgHWOQfOB1XrrWK+PnthPEVzCR0qRgeiIXRdIRJZvSJ+qGJHRfe8sG2tY7
         fmXMV6drU2gRJqQhfj8y55wEPjP82C8Yi5fmQb0Z5aAghK8LTq9jINyfvkQf6+4tk0i1
         khREivFhQ7cdGsxBtL+qLLrjOOwPa2GvDD7l/jbdfIOGQXo90khexfr8mIdK0HKFNAhF
         zb2esPVfZzfzf701mE2kqe89zk0L9HRKdEuF9SU0hY5kkGe6XvrsI9JNjAXVpGKQ7fgS
         VAsA==
X-Forwarded-Encrypted: i=1; AL+hErG/ZJMyzpCGwcLbFSfhnO/Im1hHY3FIV42kS0bXteAJRgQPB9ycce4eLh8Kc7d9k97j8YsTcvPJ4JOFpg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XoQWLnqwrJiyznyTvznnKA8mpSY9liNLCMy6adrVOea+KPLka
	7eJWuJbc5O7qxIP51bBXMOqiJ7py2a9WMe7gVFeH91JlO5sUuB65d6dUM84JUJC11VvV5KYehzb
	X3EA5FvjGkd4JvHFVFOG8ivpMVFRdE5WCDxB16SNU4nRaMPbaK6FvuqVQbF+khTCyjQ==
X-Gm-Gg: AZFdTZdRakALp7JV4mgo8CkuvQa25aTkgJ3h5J9u2UtRMw1r70wXyDgdIbM1BSfLJH/
	lcBFI3ngTLmTQpWc7X5/ltlFhXCYZCD1yrfk6241cMIt7elV1xF20J0A2UcAZTccuKl+BHzMd9m
	HCVoWWB4zl+T6Ql+s1BjtEU2VkCih4Hf5qivrZQKU3il+d0WvmuXqJ6dWP8hP/PnXuUsqsSQzQC
	NNEo2T1S7JApy7TWA5K/EatkAbcHix1OgV9FHwt0hXP49m7ZZVkelkFoqtgw9G9X/mv99aF427B
	92Nc1P4pPv1fz5QAkAS+YnDbWdv/FFmzld6XpIswN0XTgb3CuT5PvuJjBjSm3e4vNceUMgiuv9V
	8RMNhnY+bzR5DNw1QTIAnAMHWkcdRMwPNFudLqmPp860nCsbBJAqrkQFnYRnMq/Jicw2Cgy8T
X-Received: by 2002:a05:6102:390c:b0:7d6:820a:42e9 with SMTP id ada2fe7eead31-7daec8bf21bmr778481137.31.1796370822024;
        Thu, 03 Dec 2026 23:53:42 -0800 (PST)
X-Received: by 2002:a05:6102:390c:b0:7d6:820a:42e9 with SMTP id ada2fe7eead31-7daec8bf21bmr778468137.31.1796370821468;
        Thu, 03 Dec 2026 23:53:41 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:40 -0800 (PST)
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
Subject: [PATCH v2 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Fri,  4 Dec 2026 09:53:29 +0200
Message-Id: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ylBgUANHmAjVgzLw-5jt7NaCLj8H_8DK
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b127187 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=L0aWzXBrikdnKLS3nboA:9
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXxKFlHZ4EImqA
 /77uh4BaVA8oRn/f2lu3x9IVuSG/KG7QzpBeUaQbEg037TQ65XgTBdwogWWZbqUPtTXaAIfU4Gs
 Ba+RoSQY6Xvzy5/+qsT+sXBAW16bkIf8AMeyUpZkXysrrhPVsNt6/jh4y5w1LTrvg7fK0aluVOr
 xuzhTpMXxGia2D3hsRHLnzeFqiKKsk4qgXDKuTcMhcop8C8OPCNbg+gIC9MeK0FLl6ZtMBzr5j9
 Xv5MgShuCp150WemoINGBMqEQq3NUuDlLLq2b711uLXQvW+jMrAL0M2pykLHSIoEIsBNEpJlCCg
 JvVLamytlSRO9tZHyT56bt7AwmpYHQgnWxQvOVoM8j9Wo/nG2aQUKFq4ZDcyt6FbgOUHPp24dka
 1YtDIl5iIk0k7/3eLSWPYQvt+qBDkdy6RK5fCxEvY3VvA/PUQbI821r+OhSZxra7KJn3Iqgz6Ar
 f+BQcHp5+CVJH5oC57w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX67XxWnr8ePLQ
 dmfXcJuK7X48oBNYePEquzi5MSaxiXvrnpRXcjMzPe2bs+yYEds+2Acky0OXOvshy+UaKeoox0F
 y8rdG3kHdX9JGUxyK8v+IkpuiqooQDk=
X-Proofpoint-GUID: ylBgUANHmAjVgzLw-5jt7NaCLj8H_8DK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the rate nodes, with a margin and
a minimum rate. The AHB rate is one fixed rate. The provider uses OPPs
to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors. A client can use qcom_cam_icc_link() to
resume the provider before it resumes.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series.

Please do not review v1. The Lemans device tree changed in linux-next
(the new lemans-embedded.dtsi file), so the SA8775P DTS patch in v1
does not apply any more. Please review this version only.

Validation:
- Ran hardware tests on RB5 and RB3 Gen2 with v7.4-rc4, this series
  and the separate CAMSS and JPEG client patches. The tests were
  concurrent capture on all RDI paths, JPEG encode, and both
  together, with repeated runs. The AXI rate followed the largest
  request of the active clients and went down to the lowest rate when
  no client was active. The kernel log had no warnings and no IOMMU
  faults. Unload and reload of the provider worked.
- RB8 was not tested with this version.

Changes since v1:
- Rebased on next-20261202.
- sa8775p: add the camera NoC node to lemans-embedded.dtsi, because
  the clocks and interconnect properties of the camera blocks moved
  there.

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

 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 148 ++++
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 156 ++++
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  61 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  47 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  50 ++
 drivers/media/platform/qcom/Kconfig           |   1 +
 drivers/media/platform/qcom/Makefile          |   1 +
 drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
 drivers/media/platform/qcom/cam-icc/Makefile  |   5 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 673 ++++++++++++++++++
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 131 ++++
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 107 +++
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 134 ++++
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 127 ++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 +
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +
 include/media/qcom-cam-icc.h                  |  26 +
 19 files changed, 1889 insertions(+)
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


base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.34.1

