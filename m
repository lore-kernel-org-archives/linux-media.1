Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587878;
	b=wndKIJdavYaczBN7jYmad+JTiKr6hOAymweL/nX9vEqgtLpMw8eEaqT8k2XRrmJAxQ0g
	 WOm6NruuIhM2vzQyKoMxG7+Gq48Y/ZLPM8Eu9XK/e8kkYhovt9244vNFQoNUd9iQvujji
	 duYWNeRt3tcG95GzoGm9eP++uCSlBPTgqXYomtcYegjfK/ZXrqy9aUHnvOIv5g85cjzHA
	 INQEycJ+95y4mjdGAV+vUOTbcxVnmDLawb4d1R6rjas6oSeyxpKNCVGkvpOsqQyRDItAD
	 Irl7gRibbSbEiqQamL3OmbGIcQcA3OeGDQ5th78uQvN1xKO9wXOc+K1hmdxoKp01ypw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
	b=O67hj4b23eGhw2NjP2peTzQ7+tYwdOvny7mvgmwe8u06VQn8gJkEZLZ/bAhRjiDV8ik/
	 EBmg4XhFUtV6ygnNv5CYrUUNqTND5j5JsGLPUtj076EEXfsMfMuwmQLLNmeKbwaDGm5v4
	 OuD/OKb47lDw2phbX+/G3N0VRfN5Sx0j6zqJIDEDqp3UiXWuYf04gi3nqsTSRZNBB3YGQ
	 zsgKdLiyVk5sYSvMJIDn6FAbKTP4J2loiL7+J9qmydq3yC6c52V6s9iVERBMyeaj7QoBU
	 4pYbp0EI76MB7xVM49PXAnO9HsdH0Pjr+a9agCLW4qIu3U7D496iQKWHxGvA0fRw9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P27M9uQL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enGz6mRd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EDB606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68EDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P27M9uQL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enGz6mRd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7mb3189171
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Iv4yceXhpjLh11Pdyk72mz
	wXX8GAv8ECYAyoZjjlneU=; b=P27M9uQL10UJ4r17ASCG/482ai+UiGyC4Yb3ch
	vmrcbE+4YzoN336B8FxNTzqX55SwdQj/p/3+68yzTJ3fX9XFGXmBvQuKHLnkn/+m
	vhJF0j2oRXHVRSbrq5E4xnQLpJXmc8W0/F5j49T5HbqIL+jR6e3pBpHPPE6PVvtu
	ggl9vFH95uOjHT+xirxQHVjmiTbLt0wkxdBAWJwZovkxHF5RFLLEHivAQQY+/Cj8
	zSCMrB8aHSl4q+UTazF5TizG7KiOM8nl1niPuAOIunt5uvqNw3W5NOXIBn0rA2sb
	nf7c6X+eopxxhiqjwxZBG8YNv/r/gXCDv5y95ShxErb+a2mw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mmg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:57:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2445712a91.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587876; x=1798192676; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
        b=enGz6mRd2wYT6tGUlU/A8Q8DJQD2/Ctg3BCv0GAyg/gqSs+CPDJpTUb5mWxqa27+3+
         pl8TRBIsBqjeeg/ATn563JTncwTmmUccUm5v5ra9zHfgviyURXyhgh0xMsgHNNqBooRD
         XNp34Gtg98OaWTr3VT3vLeIfYM3Hbw+1l2RED5KCA4gGdG+YNSUbkfSf060c6Qw9wj7+
         sdshZEVAWYLm136+N1uxv5Jzy5eEC0jDxpHKyQmJf3FUBiPaoPcPcy7KV6tqpTkluDDi
         TUVm1856PVaNjsq5WMcdHMwMt0SZx3Z06myny5lfq3hi573UGUyopt0xqkpODsFYw6ZA
         eHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587876; x=1798192676;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
        b=MO9pePUwIBzUpATXedp8arbBbbpJ56gg5Ybl2i/Q7RG+dJrBx8FXHN3eANUoIBlsPW
         BQEBnsBxC+AYW2bTxTY6+urOJpquNRsQF+315mowiwQ4iPa92p0chYVe12RsPz7X8qJV
         ClDejMQ/rjE89bAs+ky8ls8K2YAvHyiBJ03G3aUwiII0arIVo1hyBPth8hfXssezfIsj
         nSdLF9aoPDWcYQGmG8ZXXyW9ZQWzCeLMPmKwSCeZmh5Rob7fY3CSyof9d5taJn8efaTr
         mU913IYiKxkzw98Qp3CE4AWKYEPwHncS7JFCZ2sBzNPgfRwy8o0bRc7wUWK0V1QxvFv4
         p8ew==
X-Gm-Message-State: AB4q+uGM6iZqHPAf0nKyPQjXXbLVKj60Penfki3g8d2ZIiu/ukbfYUIi
	bS9VCa8CxVq4bKAFtuP3rYlSf4Xz9yLbE+JNbaqzYfYQ7DdW0ZWLvZ/SMdAHV5to2uSAmtNGZsF
	A9lRLQIrjG7usrBatKyR6bo0WDyPE6vYStW8HILoXfoX+d5F6mBNFeChtkGA0amwXRg==
X-Gm-Gg: AZFdTZfkgXb5NIXpyV4VBvJJdbVrAvVla8zr5FdKBLAMKulJt+6AvjE8+TYElgEVLpw
	Tyarj/rMCVxGdp4f5Ns8KmBmjzdkoGM6kajke0v4AoWNvvmkvHepnmZ8ic83XjNrdFFPH3bLnCz
	s5lDzX1kkpIowpZyimFuvwvZCb9yn91DzViYqeUVjlkMDeG1eyS00Nnauos3lyrLEiblDjeHLLu
	hG4kQBNGRN3uqNY1C//iM2PK0w0UVxw1Fa8qV8/o0LTymWjYNvy+k0p7p0KxVJ/T+r2XKBwbyCX
	gNAIaSlNQYXfDlm7JMz2pfCRm5BMqL9AM31L3zJnQ7TjNI18E0lc3wrS+IcQjivYcyLSUL9xAYh
	rsEJkW6Upcjup9CmAojafEBYR/vJsaPyKKeWrrF03PGQYHcZ4F3K5Lc0v5tf8YgaBo3ilxyEa1Q
	Vtv/c70BvbYAzdU0niLg==
X-Received: by 2002:a17:90b:4984:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b98f6c7182mr1833506a91.56.1797587876500;
        Fri, 18 Dec 2026 01:57:56 -0800 (PST)
X-Received: by 2002:a17:90b:4984:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b98f6c7182mr1833477a91.56.1797587876025;
        Fri, 18 Dec 2026 01:57:56 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:55 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 0/3] media: iris: Fix issues exposed during decoder seek
Date: Fri, 18 Dec 2026 15:27:29 +0530
Message-Id: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIkDJWsC/3XNwQ6CMAwG4FcxOzuydTDBk+9hDIGu06mAMiAaw
 rs79KAxemnyp3+/jsxT68iz9WJkLQ3Ou6YOIV4uGB6Kek/cmZAZCNBSKMmtu+WGMPdEJw62yCD
 RqoyzhIWTS0th/+S2u1f2fXkk7GZjbhyc75r2/vw3yLn3hx4kFxwtGSsQ9Ipo03gfXfvijE1VR
 WGw+cMAb0NK8WVAMEAKk2JsUcnyj6E+DEi+DBUMrTFL08yQheKHMU3TA0nSYhdJAQAA
X-Change-ID: 20261031-fix_dec_seek-2fa92563b495
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=1879;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=mub8A3uXCuYEXYcYHH90Iv1Z35c75XleHFts4jpi7Fs=;
 b=Avli4qBH354TuXsUx7/BUo/dn2NAByolM426LRJHPo2JIZ62pvbyr5Q2yeYNXVfpOuzr5xhtP
 z1fsJ6uoYr0DbVSx1kUwG6jILNi5O/WO5GPEB8Fi4m2aDL1EforZKXb
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX11bVQILFMG0G
 GjYn4zIsEv8xeOpY0nsQe7iPJmFp2DBtcQO3N5hGNrmDJM0B40C6eN6hHiRjAzv9AXupGN6+nER
 Y8OdQNt2+A1/6Jo+tjqMij9br1JK5Kw=
X-Proofpoint-GUID: AvVgIwVQuSMKlA8n8yAv4Lh7RCjhr93z
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2503a5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=YTwwowrdTAGqPhEV0NoA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8EpPT7rEZ+HR
 HvETRfoEfQczO5nVepbsuy4sNQaQsZ5IXo7MsB1+2vZQ11R9uvSQHJzxM6gKaI1/cl7JOR/hGzg
 FCtu8mqP1EZ+KA1eHqLKcX0L957k2VKmoK6ZjaROO0gmAQHQYSKMWAE40UMJZjb7pj8oOVPMh4r
 L6j0z5VFh3Zm6tOyXBsYUYDMfU5/b+kQqwy70va8tMWo65ExapV/NQWqWaw59Lamo6IKb4Xdjef
 W8HcxSa6rEftMbAMaZlLVJm3D374+zJtgvLrDOd5qFfj0cFHljSBYQPagQozML+SYeA448VFYDb
 Nn5Llx9rbA0kALy73OLPJxwkhK6IOBWFh5WIeDI1Jg4bVFl3HLy8UXNbCGgIT6LgNJVRpxCKspo
 mpK7u9x8T3nZH48T9vjaxvoGEhjuORvIfdqf9Yu3aC3M3g0WB/4SM5aKheFBZ2kddon9zA7lQgl
 q4+lYjD46dEXnifDyWA==
X-Proofpoint-ORIG-GUID: AvVgIwVQuSMKlA8n8yAv4Lh7RCjhr93z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Several issues were identified while investigating decoder seek
failures.

A seek could trigger redundant port settings change events, incorrect
buffer requirements for VP9 streams, and codec configuration being
overwritten. Together these issues resulted in spurious resolution
change notifications, firmware buffer count errors, and seek failures.

This series fixes the issues observed during decoder seek operations.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v4:
- Updated patch #2 commit description (Bryan)
- Updated patch #3 commit description (Deepa)
- Collected Reviewed-by and Tested-by tags
- Link to v3: https://patch.msgid.link/20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com

Changes in v3:
- Updated commit descriptions (Bryan)
- Dropped HFI_PROP_TIER from the AV1 input config params
- Link to v2: https://patch.msgid.link/20261110-fix_dec_seek-v2-0-210d8c4fc31b@oss.qualcomm.com

Changes in v2:
- Dropped the TIER_AV1 cap instead of removing the set callbacks. 
- Link to v1: https://patch.msgid.link/20261031-fix_dec_seek-v1-0-cfedf0c267ee@oss.qualcomm.com

---
Vishnu Reddy (3):
      media: iris: Skip redundant decoder input config params
      media: iris: Skip redundant HFI_PROP_TIER updates
      media: iris: Use firmware reported count for output buffers

 drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  8 ++++++--
 drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c       | 10 ++--------
 4 files changed, 8 insertions(+), 22 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261031-fix_dec_seek-2fa92563b495

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

