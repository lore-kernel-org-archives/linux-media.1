Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533443;
	b=QPG1DVVGiF3e/EQnunt1zLMfIXJ+z5pmkrGDiJnwCi2++oSOybhqrs+NDD5Q1wgTvjzu
	 ANW1G8uyXEd9DrF26i/duazgir7a3GPwZUem72W6ofINLtY538h20Pdiof9LvmT+e7O6t
	 Zuw/KeTyFuK3woWxE4QsTwKyMQvWXguycXielEB72hRfduGZb/T4KWFlksMfIVNHzBydk
	 z1cbc1fOyirAR2GB/qVCJ1s9bDNyW7hBGUEa0DoK5QhI5jplLJIre0RwkkvbI6GCT8C/g
	 YCt1VEex4DT6FjdW58wKpHwsFu5Sa0OhrZNX8r17UI42wtI7KNMYDDrfxeCiOiAMrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
	b=haQGPMl96fnC88g5fPONoGtAsj+/IawhxitBH+9fKAwepH/3DQvKwqH1/hfGZiR8sSxi
	 8lCs1K06zrX3RUm7m2/47Jp4u+F9D8PU2LeMbWeYKSS2vU09foHOGXDfkmVdv/p8S1NA0
	 WQHjx6FLewVDHcc7Pv5gjkmFgyOs86w0x9IVblAEpMzlE/i9P0VweYjlBmDTvUKIXpnNj
	 Q1JXDqyywHU/zNBUwi8HS4GBUeuXS8ReNT5LX5GGVpFH0Yr0MYNLFMfuRDRRhJn+6kEVh
	 FAlJpTkKhlsUpOMJDkCRmB31/2X6guMSCNTpEtDzhr8VZscaL8Xp8g6NQ1hquvTYpXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kOEByb7f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0tbDycF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FF5606B94E
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FF5606B94E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kOEByb7f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0tbDycF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8hYv4074221
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4C1Yxe2+1rm
	ESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=; b=kOEByb7ftef5r5wwfoxm6exY9ml
	vUmxrJKeQvGji9RwZz6xcEE+sDUZEvAOxucl/+cSGzUoB+NIy64ePoVfHNwaQ+Co
	1tOmH3HwYO+S7G84rRLmipEIk9SvHGfwDI/0r4ZAjMGagET11RE1bzxjJOZK+zih
	gXrB5AMxC+GgVgiwwy2VeXJsH5UulANBLiyKIpy+04NaBQVmGKySCKfXmEKSQ9eE
	Bwc9oRxe7GWoI13QquAZMoBMyPLQYP1TKbldYCyEPjwpirwF1VC7FhvSeV373y1L
	SXGfUCodgGz6MaGXYjYI/+HJp+IWDrQMV+Mifoc/tMu569lhpFIY4fA1nvA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq693sm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f51aeea895so14355035ad.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533440; x=1798138240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
        b=E0tbDycFTeqLrG50R2LW6Q9ZPrY8/HbhzVwqKaALjF6E44gtqzcDPu68rImM1bW0Tj
         Sel9BBZLAYzlOJn4z1krrgDnPtGW2OATInbAeX/t3INZgmZNs9W0FJ46tSDCljMONdDz
         VSrg2d6/BwDNWZKlpfhHS+syBX6vOch9iuLxRDppMqgefaS95hD1+lM5QdEUYw934+34
         Aqs1hSXzlfnQKpn64x1KXBEOG1a16r4ZTiae0VVaj/jr8bFhvFweMTpfPZFYZJ3RWcCs
         hsScbM9jjmj7yl5TtyHeQHvg6MTpmPBDDpRIv0cyKFoyyXn2wWiK6bktlQhf2lpvDVZy
         xD8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533440; x=1798138240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4C1Yxe2+1rmESwn6GtBhTQZGrIHlofCCQ20sh9FtjP0=;
        b=BheoYP2+RRrfTDCewAm2F1qga1XQADJiZyijEIaii8FBSH6I+oSP14nsUhNq/V9h7O
         pJaWvEE//Jp+mDLZgjp48VkkpPsRdBP/QlJOyJwbYK7G4otEruUe56zsRVkuntCyTgmk
         QN8DDZXaVP8LNIboQUgDx7miDpsop/UVgMArNpJ6ztgr5Wz43WkbcKOaxlNbs8LA3wQJ
         Sq9jaM834jUTb6Xms7Ar4ivQneWbuQESW1mNdqXLMrO3WydmKDXbNP1o+Jp3u3LHaZ37
         hth+nHOl4RzSJLZGGc4S6zKGcR2QltMt5QCLbB3NTMub9eUnuweTxyMx7vrUzK1vKBPu
         ki2g==
X-Forwarded-Encrypted: i=1; AL+hErFKGhO5qYHXJiydRBGWbfR7UYUE5xqz6wJVHVzcKRoAGGmbuMwY1fJVUMLfcb1W0L7F+kAzf4noFw1QkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6VB7thNXQsXTlr/wBbICWGa+Y45PTjoxqP2RKUNvR5DxBm6jd
	M5ENQPJOQjRoHlpS2GlLElj3O4yVk3CIuqWy/zXJaaoa7aKBq6KoDxVq3F2fMg2OWHXX8Ka0pg9
	aZ21wsVHG90PpY3dNk6yhGGC2sM+GGJGffqQnuWLdf1RuoGn4o1T/PJkZFPLZ5tRzoA==
X-Gm-Gg: AZFdTZevl6RWYeua9MXuoz5OIDGNqeRpmHCJnaB+ejJOnoYq/6AJzG6/KQzRR4gGE8K
	7gVScYSrrbcaprB5J4ro8BP9XRsa2WZxm/ypMrSiKHLyNi7AqfMFZJuF4jqdPVFUYeAW4Cr+mgN
	JI7zzoqej82aI/MfIh22t838bfmDUmQnEud72V5PEzR7/dpnfwKdIL9bCgZWLF7B/Lt5n+P5p+i
	Cmo/yTvB49sV+3mpovGQ5V718WmInGzeCta7cnWQ1UWLKYTgzKJOBK5u1TKfn92bVOH6dJmx3Qe
	fBq9yAWmyGuORW8d2BlwZwLl+Rr0CVQNgI4UMQuQ605Ww/m6TwbJQZmWr2674t8oEcdXtzA4qp1
	u7DmMDZHUtFwyrr8wSH3HVz5JMxT22KauuSKCxNAI6LsHSfNQT+fqSap/Hy0fKd2eGg8IG/F33G
	fB6m8nn1yMa8OD
X-Received: by 2002:a17:903:3803:b0:2f5:3b4c:28f9 with SMTP id d9443c01a7336-2f548b6e504mr22613755ad.19.1797533440459;
        Thu, 17 Dec 2026 10:50:40 -0800 (PST)
X-Received: by 2002:a17:903:3803:b0:2f5:3b4c:28f9 with SMTP id d9443c01a7336-2f548b6e504mr22613565ad.19.1797533439986;
        Thu, 17 Dec 2026 10:50:39 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:39 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 36/36] arm64: defconfig: Enable Qualcomm AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:24 +0530
Message-ID: <20261217184700.2460913-37-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXzJtiY2TLRby8
 B3oizTL+WgDTyO8eRDIKNae6amjIgtoCbWrS/miYsCEsNHr3q5TQD15xQRPsEJ5MnVo8TRlsrIQ
 caOwBMQe8wEbtxixXG2pS+RAj14Eod/6fTli/XBeeDq+5IFzReK7PiKElxhIcX6FYfvzKU5zdZk
 NkZDQ9jWzJ/Z0hbkDsFXaa6irNc/KONYioEjFlQiipDUmw9+UxNJ4yw4XMXqnWwik7vM/2bAbpi
 eFjeATTVdw7+1boweDvYUZkISOCSoRAzUpwa+ZJIaB8OrD2WEcud1wKfnOvrQwHEfCfHzWa1/j3
 O6Qy0wtzlEIA0nF5/0jrfavp2yob1wRvr8IQYm16dv3rjoJFdVvMg/T1PpS1GEJUIViZNa3RA2P
 MLE+B7vfBeC88IJoEz+/ePhjr8JOdMUiRbJh2B6kQRCPupStf2p0Z9GsXKl9gL7C/ChjKWqL5Bp
 mCCLhcpozi0uABMbjZA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b242f01 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=e-Ul9oxPhIZJ2wh5TQEA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX1O8VVWms2n7y
 SflIdAtm18w6VzJhkLxWeMM6PKRWfjdW6gHBgoK95kIXd5dfgAEH6D4xnJNSvzVaBjNdwRoDIQH
 smZzQZoRWQJeqRUcw6WHfwngQaohSWA=
X-Proofpoint-ORIG-GUID: DhIaC_oEzdVu7ou6ZQ4dcTVvyWdwErlO
X-Proofpoint-GUID: DhIaC_oEzdVu7ou6ZQ4dcTVvyWdwErlO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Enable the driver for the AV1E hardware AV1 encoder found on Qualcomm
Glymur SoCs, used on the Glymur CRD. The AV1E clock controller it needs
is already enabled by default on ARCH_QCOM.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..543e3585de60 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -941,6 +941,7 @@ CONFIG_VIDEO_IMX_MIPI_CSIS=m
 CONFIG_VIDEO_IMX8_ISI=m
 CONFIG_VIDEO_IMX8_ISI_M2M=y
 CONFIG_VIDEO_IMX8_JPEG=m
+CONFIG_VIDEO_QCOM_AV1E=m
 CONFIG_VIDEO_QCOM_CAMSS=m
 CONFIG_VIDEO_QCOM_IRIS=m
 CONFIG_VIDEO_QCOM_VENUS=m
-- 
2.43.0

