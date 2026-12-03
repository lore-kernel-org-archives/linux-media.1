Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313402;
	b=zhzkqPWlS8mEnVRIrK14cHWTvMOwUHw7iXUAMn5PmwKG3KERNbztLFRplsqs898/5YXZ
	 Zvfi/0Spl3D0RjctYXVg7sDPIGUqP+EcbfivOwOs7HDmU55kEdFsC/knKkdRd8wTQM0vK
	 5kbSQJdm/S3HpjPjnn/AQqX73Gsk5rvvKGvvYIOF8vPwOtjARPMXCCEtkQSKV0Jj7+KyX
	 d+8DlBmHLf+oOwL3o41x+Va9D0aYdisXPwNs7lj4VCZW+Ju42FHEIIj2FiHyVit0dPJUq
	 p8i6FYTvAdyfCL7USyih3f6CYj60/Ykhqs/9bxPYgTj+Ljd0iZAs3ziq5kVRMCemq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HU4q2vGeoObYcHQ2p03zO45Xsq+siQL65W1dZz2yVxM=;
	b=Kh/TXuYUsn1E5x2XZ3Xbk4tE5YCpDDnnzcWd6il1PgcVN+s8wT9aEcfI77JFLpVg+aKz
	 Z34IWKgXsFWCY8i65/x7tlYkRw+AuhEbi6MUKs0UUHEGxZF8T6Ul/rba8rUDMjLowIBeL
	 rJ1LIM52UZQHhcnun+8jwBLrEFd85cjiT4OyG3zIiTKwKAB34rk29JdxyzhDnQO9ajBru
	 FNc7x1HuzOenu8dFKJrECF2LZinJ81hwtkq57xWgJ+yROr8f12kvXmyWqI9X5QyOh/fPU
	 +4giDIsdWSrCbOeVaN9t06ziWLQFB8QqqmG/gMdauBRm2fjoCGTctsH4KOPoJa5kv1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA7dDgx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=frOI85Gk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E80606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 15:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA7dDgx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=frOI85Gk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmRNP4074268
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 15:56:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HU4q2vGeoObYcHQ2p03zO4
	5Xsq+siQL65W1dZz2yVxM=; b=evA7dDgxYYro/GEerrVz8l0B531vzbVMNSoMne
	RYX/cIJNy0NBSTgvKA7LlAPBTsKhHGCx7G8bwaQHGOSUljgeWZts/GgVNCLM6O50
	I5ypruoAkOGPxTPLdS4WBPGjJRpIQbFXjtK6wNDAOW+pCgoYmZfp1lDwIJQ6ZTGh
	TnRKaXFS1qvYJxRSdYfe6Dgp6yNw5f0Er0xTtqqgVu2BHG+zcDfk1K/1S46cmasF
	By/xwh902zl1msvSZGSqyjKnKkOpqJYQTwqrTkaR0wYenawCsxEjVuc4NnWz1eB7
	PQS5xjIk0lga3VE+2YAZxvDG6XKFESNVgYSLxUZNmEjk8y/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7aprn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 15:56:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so1955849785a.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 07:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313400; x=1796918200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HU4q2vGeoObYcHQ2p03zO45Xsq+siQL65W1dZz2yVxM=;
        b=frOI85GkhfJ96QLT6pGWVL5yEJPcQzejhWuKX2LbZNJ1l4251Rt2L9dnjK7ELKbrxl
         tZ3QnP+ydNmPdt8dQLHAGDDk07sCuXROu3Zv80T+VOGGG5t5UjFxoNTN5FP5uLOledsq
         begV3jUv9Rez0o39qRmik3KeosxKvMmlmQqwXJjjtCRWdBB3FH2LPK2tSrmMZVYGSd/1
         GR5H6dR+rbyQso2xgaHNmo9j1tpcqchhGVfVrCWc7FKL2IJ+k8BMcP/w8uC921z+ETO/
         oEmmfK05OfHkTpBRPFVScs2rovlcfTS6fzf9uvnnq3RcsEx6pAFEwixZjW7LmB99+MWe
         SmMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313400; x=1796918200;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HU4q2vGeoObYcHQ2p03zO45Xsq+siQL65W1dZz2yVxM=;
        b=JMoG+zXhlOnxh5pqsps60xa31o936cR9gBKuV6se17EXEUhhlWoOQ4IfE4sUgcbMVo
         G/uThuCftKEOc98FwnuDoJoq44Z6VIN3NYC82OJl6lUdMZ+S9XoMu1xGoWiYsjxR3A7i
         KlGa2eFp6Os2XVDdQU4l2zU/KZ+ztu4Qysb4kcYiEP8Q4U/SIuzuI2+eJID3+xZ6q8qw
         FoaslKjA/98oD03Hj972yGKnWZMzKeY++tk2h8Ddp4/6ZBc+AOvAvTgtgNNIgdtdehf7
         TXmeRrkmXJeX7kPByhWscssV06F0nk3/z1i8z8C94mEdPSof9nl6NpnDuaPULS0PApTk
         us7w==
X-Forwarded-Encrypted: i=1; AL+hErF+8gBeozzYBeRSGs2gva+RnrULf9+6BZ5tT7ByCdBg/qgIlKBLPtJFlhjKTOvPciFheOK1jdBP3BXuAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+LOlH68Zk/TSPJkwDxnrXdUBqWKGUIxPdFNA6c6jhzbKK8Nghv
	xHYBc//HiD21i9XIISqsux/Kp9qLJw0+CEaC9Voq5cPHPkClapBmJXa9VSCiZQ6z6hrrb63M9Ah
	YVJ8kU5fm7hOJx/OeS51AvZIl9OwAipjqz90nYn/4X2KANmQhm57Hno7o6iEC/29llA==
X-Gm-Gg: AZFdTZc2ZUHqU3bXeLifO33T8+McBJPYMNZd02JSh8TUIEK6YdvJ7QmWjJeenzX9OUr
	sVhrSfht0OnNQ3r6a7zaFM0xTc8MPSjOzPLdlCaHiImWD+Rxi4YHRKcXM8L8n02qcUp4Gmy0CY8
	TV2BT9xANHU/yB/oy/Ldd0AAPFOaokjstM6C8M+TwzPOzpMhG0fW5mQ8y+Jspx3VxVWdMv+n5pY
	DbzC85A3D4fzue+dNcftVKDAa9tEwTSKD8Lgk5xqd5H1Cna8NibCXkFbRvdF5EWDNkNKhdOlLyO
	Hp6aOqaKLCB9LDtHUWz/i/VwbzwvWrg1HX80lczdT73UsDv2zXFH1N/wOuu1gTXleLSNWqko45I
	WK0RqtNHEHTJ4gRsdg0mwBP5UoEdQCMG5yuyPRfgM/dx+c5zTH1XsGOjJrAwehliax1wv1XVFqY
	qJn034g6Sy/JQrjap/WAJPFt+n6P6fGYsI5vit0meAMymb/DdojST2d4+yh4Zo3on5ELz2sZlgp
	vncIYmX4MIGosjPVTDEGUFhK5Bzwf+OCjrbSKKUTSI=
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a0b4dba25mr4246340785a.11.1796313399712;
        Thu, 03 Dec 2026 07:56:39 -0800 (PST)
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a0b4dba25mr4246337085a.11.1796313399169;
        Thu, 03 Dec 2026 07:56:39 -0800 (PST)
Received: from ?IPV6:2001:1c00:c07:4900:cedc:3657:d7f1:7571? (2001-1c00-0c07-4900-cedc-3657-d7f1-7571.cable.dynamic.v6.ziggo.nl. [2001:1c00:c07:4900:cedc:3657:d7f1:7571])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae688f8sm1512473566b.25.2026.12.03.07.56.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:56:38 -0800 (PST)
Message-ID: <f0a07003-9ced-4385-8184-1d8d3d5dcb6e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:56:37 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: [GIT PULL for 7.5] uvcvideo changes
To: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Ricardo Ribalda <ribalda@chromium.org>,
        Linux Media Mailing List <linux-media@vger.kernel.org>
Content-Language: en-US, nl
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX6yWclcNaXzyx
 W4D7Vf3Cl30Red2swdSKm8zuS/RUtqsj9lEuyIqxb7uDQ3wuclSEBY750AiHTNScrE/lTeqAIIv
 PPDANagZpwRzahuzHsYfbgsp6SHUYGGIyefj7ZyCbRGfZtcPeKYdBN8FOpWXOu60/0fBOR6PZ7p
 GGtm9PMyhuQjH2PYkIh9XsPUsDXd1TRNo9ABNkvX37U85XTB/Tc2GeBE9zW3DNCjMHcf/kj6Khx
 fFso//e+4VSoX+siyJxvKeUZHeCv2Jsu1TDY4zjGiLpcmny0x8HdCnQfnYl9twuQoJS3M8ZEBLG
 r+ntIjavyzPlDzBT+wCXkyiWnlPGcSHtS1lbNYOQkwV8mO1nUZcyjl5mfwCV3UAnZGdyWNUafTg
 uPouzjv/ZjxtU2EoIwyMweT2k7W/ys2vFyzyyEwTu5bvai4rXgY8KFdscrDwrjf30vxZHM0YsCX
 2Wgl/YUv++VYy/r0pFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX1M7eu8jZKJM2
 uc8i87M8QJH3xtgpFo300tatvvM3Z3ocEqLK/QROf1qhWNWVlZxe1HPW6BviL+WnqNzfdJUBKxQ
 QMqq4klOsQBXuzBneYeGio2iIC9r5GQ=
X-Proofpoint-ORIG-GUID: qXTpSyra3EesiRhLOHBh16d7PoSz3COH
X-Proofpoint-GUID: qXTpSyra3EesiRhLOHBh16d7PoSz3COH
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b119138 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=Cb2_Q8YfTQsDjjc_npEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030062

Hi Hans, Mauro,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/linux-media/users/uvc.git tags/next-media-uvc-20261203

for you to fetch changes up to 4c4cdd1cb610eb81feb4dd95a5e67690cce78cf2:

  media: uvcvideo: Enclose UVC_INFO_* macros in parentheses (2026-12-01 17:15:43 +0100)

----------------------------------------------------------------
Improvements to the uvcvideo driver:

- Support for NV21 pixel format
- Various robustness fixes
- Cleanup and sort the uvc_ids quirks

----------------------------------------------------------------
Hongbing Hu (1):
      media: uvcvideo: defer cancelled buffer completion until copies finish

Johannes Schrimpf (1):
      media: uvcvideo: Release streaming interfaces at disconnect, not last close

Manuel Herrmann (1):
      media: uvcvideo: Add support for NV21 pixel format

Ricardo Ribalda (5):
      media: uvcvideo: Introduce scattered field for uvc_control_mapping
      media: uvcvideo: Do not read beyond the uvc_status_control memory
      media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO macro
      media: uvcvideo: Sort all the uvc_ids quirks
      media: uvcvideo: Enclose UVC_INFO_* macros in parentheses

 drivers/media/common/uvc.c         |   4 +
 drivers/media/usb/uvc/uvc_ctrl.c   |  18 +-
 drivers/media/usb/uvc/uvc_driver.c | 841 ++++++++-----------------------------
 drivers/media/usb/uvc/uvc_queue.c  |  24 +-
 drivers/media/usb/uvc/uvc_status.c |  18 +-
 drivers/media/usb/uvc/uvc_v4l2.c   |   1 +
 drivers/media/usb/uvc/uvcvideo.h   |  16 +-
 include/linux/usb/uvc.h            |   3 +
 8 files changed, 247 insertions(+), 678 deletions(-)

Regards,

Hans
