Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504800;
	b=WoOYYp/VqD18tNMl+YJJ90Ha+cdncktJ+9pbUL1AG78+5RvLXs94DYp3myjvcIvjXejO
	 YwdzXQ1SeqguDKz43TbgR5XLR5tn7DTVzErKYVE4U2anKmKv8dQ0bwBoVwK9375d/JhjG
	 5CGngsI5pqUIMmnKH0gxMhWPgfm04pYHg99NPVNH+jqtLK4eWuc4D4UzvA9TgIooRASX1
	 0s7GUUazD1Z5P95kCWswntmB6iwwvLGlzB+nZMyRMdz7D0QhR9Vr6IVimT0vkqlriu1UZ
	 jWs6zNnWU6Uqded3bK8kFmRxx4FFd3fzel9pyPVBNCRmn7+CA6ckvCAS9GyZKzw+UaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=s1v9w/6Q8VYEm3qR/2yVbly90VdcqzOmh8lVxs9VNsA=;
	b=McJZE9NPG7LLyOuka1v5mg/FPY98q66KQttPwcTWYU+K9pJoHpiwJoXD1lNO2u4HRjV9
	 ww3nq2jlFm0QHRpcezEwWYDItAyL38uJPiyIw07LSjlCKP48nC+YkgrBpkfrQOgAAjSXm
	 rTa+9KxjFLqCIKNlt6cz30SpdfqZf6jEJh06uyav4sv2y9qv7i9cdHkEecbU42e3G230m
	 a89/hVxmN1/6ilJfxC0ffHlGqm47pt7Eskk3AtU4fYP00bI+rNclVpZsCe7ncCqcFScej
	 RoYPJxMI++0qEnrZtNN/i92ARFFAENshSMoU80qSmKpxRGlp/fhevpheT8/kn3uO6Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KwNNtHru;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iDSRoxlF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B40F606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B40F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KwNNtHru;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iDSRoxlF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoI9u310259
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=s1v9w/6Q8VYEm3qR/2yVbl
	y90VdcqzOmh8lVxs9VNsA=; b=KwNNtHruSkZEimIVQV9M94MeMRBwwnR4BDhYt/
	D0D9/LXZwj63o3yl2kPs5cY+pG2wfs62+WaIMb/0DRrqkDMhhTwDZYW7zSVYSxS/
	4rsv4uxv24mJ6nbGd9yWCeBERq1PsC65HoTgRLPK4wf1gE0IGftEUA/okMtGs0tS
	CQLAuF+yPxkFbwzdG1x1Rsj6snIDhyDAYaQOwXu7k6taJI1yT7uFK6GGuIl3d98j
	v8CSf1kY/4PiTRo6A4Ce9/niO7zyKEQ0ZxRGZ4Je2rvtBk4c1YH7XYnBEo3TOAAG
	X2FZGReVt4mGbUazHefsF6uecSZb11JDS5cIVmyD7WRraCOg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr3wm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:53:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so133962085a.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 02:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504799; x=1798109599; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s1v9w/6Q8VYEm3qR/2yVbly90VdcqzOmh8lVxs9VNsA=;
        b=iDSRoxlFbMRpQAlrtVDcLF3S7YS3nEgiAFBJfK7qjYT+wnqfvYmo7CSuQKcBQwfmsP
         nllsXDTLHmLhAW41uYG5Q2cxJ2ckhUfYWuE0ugAC5YLYN5OKPQnj5ridOyR/q+lc+/1s
         6Ucc+S83sB8o9VG1k21nn1oU1Kkh0iAyileEF6JUj7pOTz1f8G5Pak1bfp1jIk4FSsQv
         /Etj/T9EHlYaut7/w4nil6GtAXNwkQhm5WqatFW//l8QaZFdYfjxRnOV0l42C6harPE8
         57gshd7E5b0nHBYCA4ompiDsnWMRxuzyhVtC8Tru4EPe763aPivKtdVu2xF49y1nRtA7
         1Weg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504799; x=1798109599;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s1v9w/6Q8VYEm3qR/2yVbly90VdcqzOmh8lVxs9VNsA=;
        b=RYYCqKN8aliyvSvkQQJnUqXC9oOtNje4sV24AjUr8dJ5WYiHdyMWNSWOOtqBSWLRu/
         QhBC2UISVEtNwkci9u/LB+n1mJLTfgAUCE5X9Gpa7/6FUSnbh5ZN7peJ8Es1J5Hg9jlX
         3qfl8UBep25DaiUr3hdDzQesa7L2q9h+VZuJbdJwHAIOKzr4BkHcRQiLEF+fZQ1OwK4K
         dQ/6ZFS8/2mMOLDP7/kswu0v8C7nLLvZF1Ec9nyGvUTN6mLsuQHaJEibI8gyz9hNXo04
         V5sDPMXwZawZlABrBhjgp37tbZ6tV9Z53bmMU7hMnQ4iJv3w0go9DeJvgn5X82p5EN/5
         H1vQ==
X-Gm-Message-State: AB4q+uE7v0qUZfXh/hcg1T0ja20KS7Z1ENhFei22/7FGlk4cZkWi4IHI
	eOaMAOnn2ewQBiatlDbndjDkw8H4JJ+jX8/J5PMZ3bAA01Ga2hmRiAxMWRK6v523os5RJq1BTqK
	x1ec/aiHc1cZEmABN1PF+nK9sdxBwa0R3Uln16rzjlut2KK3aWzaaHbOLRdez9rDp0w==
X-Gm-Gg: AZFdTZcHc2ievJ9dDJBBlUWKsp/Ycuo6jRjxVseHijc1EAScslcuds0VJl9QemqmsFi
	02jgLJUJQweXF4yAlTFlNmgX9kkgYRZlf5EhwdkJmus+X4qvR7q4/XsW6YRklaZegT3nskU1Lkp
	FlPSXjSVfJEnIWzbq8BlLG18qpggAayjfqalp6yqbk+T2fUTbDqnPyvlthHepjTaHzUmbfOJbMT
	0F/aHO5s6dUUGoe//0XtdLuZee1Dl6rFGuPp85UJMJ2aGE/RITXJ9nBnpEffU0hOtSjEtmqFW96
	DjMcECpL9HwHqQUv4ynRnsrEKPewP/J/7zGXQbO8ALX+bk8LYC6ZMZGoSduDjLy+N27djTcI1qi
	QHEg4ThTmKtbt6YN5tR33O/pGwEN/tZPkl33gXsOVv2BjoJz9vgpo5xANlaBHoxyHNqTlHnxI/0
	LDQl8S6Le95wULD7ESb4rpvtEWbSCdm9fJb9n1GrX///tYycL5muCvcWsaHDUx374MogNuE/MD5
	6Uv/e4w4HfUfQ==
X-Received: by 2002:a05:620a:c44:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94f1384a074mr200943285a.67.1797504798485;
        Thu, 17 Dec 2026 02:53:18 -0800 (PST)
X-Received: by 2002:a05:620a:c44:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94f1384a074mr200939485a.67.1797504797825;
        Thu, 17 Dec 2026 02:53:17 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11236636f8f.43.2026.12.17.02.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:17 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] media: Add an entity function for test pattern
 generators
Date: Thu, 17 Dec 2026 11:53:15 +0100
Message-Id: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3ZKCdN3k/NyCnMzEvORU3TQLE0vzFAOzRAODNCWgpoKi1LTMCrC
 B0UpBbs5KsRDB4tKkrNTkEpBRSrW1APhfQTR3AAAA
X-Change-ID: 20261217-tpg-compliance-f8497d06a00f
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXyaLm8/TAUQKc
 Mqu+UY28GJSGih4x+asgOna29gJIAOH0lZRPiV8DWxExo+92pzy8kVowQqWYgQj5dRMpP9JW75m
 Q7av8qD4W5DNIYqtAquI2eQr1RWfcRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXzHN/hF4qF1pT
 y6VoKM4s0eTLf8U28tGQGzguKXOr5Jm0H0dkqJxfH5eX6QtzzbBtIH5uc8f9F/M01CVyHzmm+BJ
 k0d2LI/BufSprkVDu4vbBST3rF437CHIa9q51yWr0PpJugqUmpruxivJW7L/w0RNvGbzOfD2wqS
 7ehIMRv173zITtxAeUWKnt5DUhY3VXiY5kKmkPbRovVoBRzZXsKhe+fG1c0V7p8VzDIUez9KqBc
 uF2zYqeymFUpq3tiB41X91hU1DUloTsvwKxdLgGOZC+Ka/yjl5zo+7/wHoavrcCbeqOa1VcwDTY
 ZBlx/Diiu4j1zgli0MZf/oubmp2HE888BR4SgQ2YL2oIWUD8rWuI5daYbl/5hog7cb8kLsQgMGh
 ZX08sNBYe1QF7dI1ELaWrFlH64kGUjRLZYs5XeVnz1QlJiucVUZqN6BScVsyrZDkramfVQMFwP0
 CU8vEW4GhB1L9HR+50A==
X-Proofpoint-GUID: Je8Y8rRlfVhJcvO8xtebJhY2a_pG_06n
X-Proofpoint-ORIG-GUID: Je8Y8rRlfVhJcvO8xtebJhY2a_pG_06n
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23bf1f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=qVVlEI7wmp7FscOLy0wA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

The Qualcomm CAMSS TPG does not set an entity function, so it is
reported as MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN and v4l2-compliance fails
the MC information test.

None of the existing functions fits a TPG. MEDIA_ENT_F_CAM_SENSOR was
tried first, but it confused userside as a the TPG hasn't the usual
sensor controls (exposure, analogue gain, blanking, pixel rate).

More generally, a TPG may not support or emulate sensor controls, and
userspace may want to tell it apart from a regular sensor to decide
whether it should be exposed to the user as a camera.

This series adds MEDIA_ENT_F_TEST_PATTERN_GEN and uses it for the CAMSS
TPG.

A follow-up patch to v4l-utils is needed to support this new function.
Until then, v4l2-compliance reports it as an unknown function and fails
the MC information test.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Loic Poulain (2):
      media: uapi: Add an entity function for test pattern generators
      media: qcom: camss: tpg: Set entity function

 Documentation/userspace-api/media/mediactl/media-types.rst | 7 +++++++
 drivers/media/platform/qcom/camss/camss-tpg.c              | 1 +
 include/uapi/linux/media.h                                 | 5 +++++
 3 files changed, 13 insertions(+)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261217-tpg-compliance-f8497d06a00f

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

