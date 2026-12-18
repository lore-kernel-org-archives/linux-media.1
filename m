Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593717;
	b=WA3F3GILkuO2wlexvJCu7ItvRc1n6JlA3TCs/+NtER23zJXbvuH2G91RLNM4rUIfWhgU
	 B17/lCT63uZ1IiCLA4c8T7cPL3YYVMG31kF6ZhfbMLc95LWikTlltoWwFoYMeTTvRUbsW
	 dXepWttn0o0kpPKOd78GP2nMJGuWKZiJ4PsEwLHlJoiFNXmDMEFNgWZhcP3PM6btVGdXd
	 eLSKQLR53Hw93iGFFjzhAX8vSiBF5FD3j9gCe5tw9Ul19ZjVG1CqR2ljzu2Ju3tih3/fs
	 Oshc93ZKaLzGARAPGDV91GN4oVOgV305sDRh7MIVuOEeWeudBxOkPeFNE0PJc1PiFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
	b=UWB4d5lcsJORWbqWA8f8xlvJTTz0DAL+QbuJs9FcNp6re8Rr2d3X41X7m/KKrd7tdmvL
	 DhoN3bDs4qyFpDTYq/JfQfZha7ixqci2vE2hTCcRm/JczTcVWQi1VHhCpxsRGexN6ktYJ
	 tZOSQXyDcsCUjAVhhCi26t8vnCyNzQWU7ycmnspnAVjMba4lfF1clw7U/TLnpCMszxahg
	 14ljIhJcVb5CsP1eZW4rMnuEDlkUaiqFS+TscLqXpZbH7C64Mk1LxQ0Rumgs0GQU3FZ2b
	 Ocy6suyAUODKTDCzQn5bDq7dc4Vf+DCwBbqSISKGWREvGgaor0N1OSqjjDHRD+fu+FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NXQwdydX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvrilbOr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C7F606A334
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C7F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NXQwdydX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvrilbOr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDJk2015948
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=; b=NXQwdydX9zWAPu2M
	XhTXmmAWda81WJ8ypDtQDT+RgCW9nCEMnG3mFKK2Y0wtw1E0F/yG+lsGRrFCRVro
	87yWUC+1865dc2nJvd1CXxlBahuVa6yQMFHDiAvaD0tJ8/xjzcav3C0N2nu8ZO9G
	Zv/veZfNJcCDmdCHQx8LEEtC8aXCe6Z4wXjIchfyOJxm69xg+bSHNvxNKB7kU2l4
	viguEXtjJREfQHTyYoz4pLeBaiIypBG0IQdR2VCPglT0LfFvrDpBcQfyBT2l6sit
	k28r4OsrbNxen041kvOPYKpjiGlBq+IieKeMfw2r6EQAYrUNUfsPwOoKUaSx0jsm
	at1wMA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abem0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:35:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56060db8da9so754941cf.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593715; x=1798198515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
        b=VvrilbOrpMtiFWVONluNljH9sKSWDlsl7Phx/VA+tJBC46zHUZ76zi1n+3HAZPlrhL
         55BAfmEaqAjG+b8/EdrTQZQlpoBc9cbyFvOB7nja2dP7WC4zEteDqNE1FuI0Vs8orQ3D
         /L+4EC4VLU6gHV1ybzMl4BuWdmKGMl4XEWmQR/jaGYa8w1mSP9778ZqvrC/zVBjPKuHo
         EW1+EHIDGa6rjpO51g3vuJSB8d0hZBUby0yoeIzH4Ds99ltRQ7lgpyDTl5BMg9dEr64w
         jWEW8B8zRmIcFpruoHtC51FHBWcbLzE+tQa2x3d1UO20ROlmzlx6sYAx1Q9yYFllNJ7/
         dDwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593715; x=1798198515;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
        b=x43URGQoKkFYb0fSFRIWSvECNJbIxPMInAytsio2otqSoAhBpHVlhyjA9KGChLsqSe
         vJdGDbcg0khgocWM4gvfQ1Qtdz64BmmXQfvNUOue4Zi66reRdHJ3lWg0Cw8s2Y9zZUhV
         gMFdidnKNcSSOV9rqWQ6ug5/tXi41KRJyuv1bqC5gwvjaUzvfc993C7uv2OzVynucJBk
         h0KFogj2CsMouyVoLyHh6OHnbVRILL6eUfD+icwG1cCCN03BTLNO23WWvcDFdP/XeAvx
         HZSwMBRxpD8rfjHkBXiqeUxIE6TzPMW6sKrUjgxeJs1gWLfzwLQ4RyABfPu/coGsoWju
         lzSA==
X-Gm-Message-State: AB4q+uFYNdZKp9E0A9dmF66Ki+w+vbWvqaAiaW7C5Far0fcPZ3/LrcY9
	RyAo0VV+NzGXletJ37iLAfsW5caG8MQWae4NleBm0Ey50ijByDaggFyMb5xtOc9nidFod+JYYrd
	fejGyBEaYVjV1fAcXAyYqC2CvfxAR5mLDOFY3GgvlQB6HMBrWLnRGkkwpZhU9gyEQbw==
X-Gm-Gg: AZFdTZf4IxC59/X9Mkd99we3IFeQREWItVxLWuuNfoZKj1CwZk3YzCvl/ZwZ/VsPTOp
	awyk5N0gJLEPw1ls3YqjuB+VkvlS/B6pNFNmsR0fMH2jiFLs5X63QeEW9aZd8tH13FswoPGbKny
	j7/ZbIvViS29fRMBSi+OqvWukYIRGxZIypNLhRMLN0KM29QINhVN3tscb2UyO2NVZKBxbhlAb57
	SAzlDudGOO8aaPR39JPWaDhagFRNtYxIj9h44pIdQ5XsHE7x1n+xPqTEHg3LmotbDBsYXMqAvq2
	bxatqz0BHvQrbqIOmMQYQwuotvyeYgIltD+DC4WA1qxkrHHWzyfMxuFpM2UTkiksMl4EG8DOI9l
	0Xv+xCKwo5d/sSE0Iku23RDY/JqTy+fsQKUL8KiaC1FS7HQOL4UMrVbIViLDvNQUUB4AATlzEGZ
	aTPTnvLA==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr88895601cf.2.1797593714817;
        Fri, 18 Dec 2026 03:35:14 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr88895101cf.2.1797593714218;
        Fri, 18 Dec 2026 03:35:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56be0a56b4sm53042266b.31.2026.12.18.03.35.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:35:13 -0800 (PST)
Message-ID: <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:35:11 +0100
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
Subject: Re: [PATCH 08/11] media: iris: boot the firmware without TrustZone
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251a73 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=mi6WePe_bRBxN2NP6ysA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXwg4zKmgQX06J
 otXdmaSGe7qKllp+quzlxliky0jcXyOAHYo28ffiq6W9JL9Zd8VVu7ZMEo3FWPYiZwoubpGouiK
 q5FxB5k7RzCps7t3rhdgcPWXBO3EycM=
X-Proofpoint-GUID: XlJZLeozazcaxChyLAwVOcRLTewP619V
X-Proofpoint-ORIG-GUID: XlJZLeozazcaxChyLAwVOcRLTewP619V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX/c0CcqW0Xk+L
 gfoWHyDVNnLDDkF9aiwk5FIwYPwJMfuZc8+DT9bn0oCaZ89FNp1TZGXMVxmmUeu9lbI0dOaLJdW
 7y7zArHe3uxTuD7ZRDRedXaH9XoIYcLC03zU/5FHahZBB5O18sOlF8fCXdRPi/boNvcKBN+D6P/
 u3I0DR2dpEdHvvDbRCPZWarA6t787n4p2J4bds319UJBjVZqCH0+cYosuUYVhoMp7q0QPNWNrAM
 1HrvJ39Hwj1xAMy/UJqLEZeXkBeQKjIBMpgLInVXZF14qOsLUCjPNYCQyVmmvWK1Cb7PdnUG50f
 JRWDY6HxzYt9Zef3zuzV6QHZofe1Ep6GAB/p4RJ8yKqiK8JfW+e2F+YRV3JaHRWzTHse4QygqqV
 ivzDDWCCq0QYdly9t6RyVAlU+UhXKSpIeCNd+Hs5sI8mAXJ8zifNkHjfrW7cJbr8S4kVIaoQpYG
 rDWxEwEil2kU5m/wlBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> On Chromebooks (the SC7180 trogdor boards among them) TrustZone does not
> authenticate and start the video firmware: there is no PAS service for
> it, and the DT describes the firmware's own IOMMU stream in a
> "video-firmware" child node instead. Iris always loads the firmware
> through PAS, so on these boards the firmware never starts. The Venus
> driver handles them by loading the image itself, mapping it into an
> IOMMU domain of its own and releasing the firmware CPU from reset.

subject: without trustzone involvement, perhaps.. or without PAS
more generically speaking

Also, this one should be placed before p7 which changes the default
driver

Konrad
