Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967913;
	b=uOs1DdW+ALcaQ3bcmA7ik+erMFyVxq8OuvHGqcTGAQtpFS63xxIfr6c1xxFSojtx299z
	 ojUFWxD67XhcVGe2OmkgURvJtY2WZZFEPGWpPjFmFenVYIpPZXr4rP4UTGf7uRJvAJAIE
	 5pmC0dKMXquimzV3tf93sa5nycWnCgfELiznlLd85p71rIpHH+0rcmUXbL8B1FdlQCqv1
	 uM9gRxtwBwxu4d3el1BeKLCXzC60BGqVzDPw46b7879/BTnI80MrVXjgBgEeN2VJ02BEb
	 RwPUOqmj3pq6h/BsGpQh98z5aID73SeGhYk0PFrtAEUMriHtS61Gpd6xqz7yaKpi3eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
	b=VI19h73BlVPyTFKcmarV2vlBXd/JXtl+0w7p9mVxoPfHBkTnqjKMWLbQ0AFwKFyCxYvh
	 ty139WKk8Sg//ZpE4+5Alua9nj9bgVmnlfPLHUtlnXmLWbrONoZaqbHKFeDFIvmoAT1N+
	 TwKV/Zb1edrp0VBmEYCqn7gNwoIx3Ja5B8TRzcGfgpCddHRK9n72NI/FiYXgUwPKlsR8P
	 NxLIHE1IIwkI2hHpf+ExKWDWzah8+AnRreyFNG7FkLnDB0SYCrXZjWJGe5n5SkjvZZtJ3
	 O6/igqg11ofRrrMaV5aPKG7v0UmGVKiDBhpR7M7L5PM3Z5y/Cg+Vn/jmmwJYFJTbj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJiFVowU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UPi/HQvk";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078EB606A335
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078EB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJiFVowU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPi/HQvk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uT432975655
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:45:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=; b=KJiFVowUPJtNLPZt
	1IcGb4dlDB4pstY3y7nJRm30ixKD/FaiaHz4BdLZl91Wt8em48X01Krf+3wvpLu4
	lU5gjBg4ghMNZpsfs9MhpUCtFK2dV2r4P2aeLtd+gszD3SmpafZf2+2OyTMbKUrM
	knYcVEXgYltztOicdmS1WA1qWhBhGywAKQiZY9hDLSfKxyYJQ4SVLrR636qFVGnB
	XVlRKweXihcDL/jMw+K8TBfiIdZi3GJegqV8GfwePwfqVQLk8SWwvBDcZU0KLs3I
	oh1lT2PKW4B4X9drRjwhYlUidnnVsB5HQ6xe+iLqEF3LkSPkHVDCHAL1CcC31OqI
	o4Xl4w==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd9u5x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:45:11 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so743023a12.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 21:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967910; x=1797572710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
        b=UPi/HQvkc1y8uHGIN5JHNpf1EG1+LAZ0mhUCA6PqM6mc6azhO7tbejV2DW0TlBF3lS
         SxGUhJVRxDROxRfkvwP1y3vEvad5VCAxGwzJjdc4L/NEsoQss2yzG+f2p+CCYBgB0x0W
         lWwslkqKd05xQpkOQciH6OHMFdkGUbaEaH3Py/Qtrlsecz71GZvUYBvwcxnTYAOCo457
         4rHr62BgZvOoPoJlnn7RtRFeHhB8DmPrLetmpF8+0HOtRy9hQnQ1POPV3+3yMnGbDj7j
         baTyGRe3tjA70xeAOBfjl1Jy0pdkaC9hNwYY3EsxgQVNHN6iRsiWo0Ahehqlm+Q2a3Jt
         Em/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967910; x=1797572710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5S8Fe26GLJnq3uammyfJaU+4I2TEbZuNBoPekCWahU=;
        b=xNvgN5ip8B2e0RqGnGNAkN/R1qIAE2ekv5bdojD7Wo5muyKJP4ZAvuYOv9jQ05du9J
         ByR9Oq5NJ3I3ZubG2X+Jf69XGsLt9kWy5OugfZOYZXUAFkqvxoTHl7fybol4oEMEWIzu
         nRQhueItyv5GOpCKyrMyT8nQ/o8CyXcUkj+r9NoeAkzA8IvOTVKRd6kDOV5r7mWqILIc
         NLkQR63+TSKFIplTupwo109m+idMdYL3nTBVEOqMSacTkHRjFWTzuXcnex+W+350ydsw
         PJS/1HYFTDHfIjTWRhQCQnfMQoghCKyZQHjGgt2j3hrZ8+1uIjnTzH2MbTDfQBuUYY7b
         /Ycg==
X-Forwarded-Encrypted: i=1; AL+hErGcSMT36KfvDDNQ+VgP2aGrg5UBN1Q74kmzkR6LK8E1HHO5n+/7m8/GJ1rmm1IW0MTmOsPrjGwvhNG/ZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KD9dr7gYJdz5X4WCOGP0EaSVJkdYJzu07uIR5cKl+K7Ox+W6q
	eL4CbZX5iYs01iL7EZk4pzMLoDS0SaE7oJT2axDAtSlVNSFzuxk91MHSlsOGxW27gQLM20FWeD4
	JDiUFUQAN58aMfWGJPtHci2oKuRKLzfVweNvI2mQkr4vKo/QpHLK0zMYUEA7RnRXTvQ==
X-Gm-Gg: AZFdTZeUO0w02M9wbdH2GHbozWW7vKKyjpi+xkfYpoewzXpvmmoQppdnb1zyiJ2FhQh
	hg1Tg4wODIL4d4Ae1bbHdQiJkEZMyayt7qhV/NqZy2nzFFmveDBvWtjKhqCI9fehVkNuhlGNEw4
	2gAwEWD08ldEYJyhh7g/r0CPAQy6Y+S1nV/MhH5v6/Mg6ryaSReZmVQ6muF+hJTzpQJwIOElvdZ
	kKuzrJM0uUEPjOL6FbhXS7yO25GYxTHgkZqdZi7OMQO9uxXH/88a4CG/CPXZxee7oFEASybLPfW
	SFY8WMwGSO2tKR7JqhSaiyNUsiRFDVeAEunbQtJnv+UZqn83DeMFBNkJFJFEVdf3J459R3hdyNv
	E9uyYFIEIKpZXIOmY/yeb9XxpD2NNLx9j9/1azCIquD6RSBg/UJiEQ/NOeK1fHSipPWeak8ZLos
	KM
X-Received: by 2002:a05:6a20:7d9f:b0:3fa:7d10:d1d0 with SMTP id adf61e73a8af0-41f3197d217mr1898766637.15.1796967910186;
        Thu, 10 Dec 2026 21:45:10 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9f:b0:3fa:7d10:d1d0 with SMTP id adf61e73a8af0-41f3197d217mr1898725637.15.1796967909706;
        Thu, 10 Dec 2026 21:45:09 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm675471a12.12.2026.12.10.21.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:45:09 -0800 (PST)
Message-ID: <3600159b-e043-45cb-a5de-8da7d6fecd06@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:15:02 +0530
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
Subject: Re: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NiwxcLJLk9y6Lpx9NI-Vup_xupR2mLoZ
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b8de7 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=FNk1lXGqoG4URJTtXA4A:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: NiwxcLJLk9y6Lpx9NI-Vup_xupR2mLoZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMiBTYWx0ZWRfX9InRGagkI+Q5
 +Psdua+ChSLcG6FKCT5ktOU7ixrJA+o0uENUcZdC64SYhIebGK8Lzhn/wTIMbhhlYUhwHTMvc2L
 UOSYj6OH0IIFVmhBrHnYPEQiCr7VGauXBZhU53HKekVJnp2zvZCsV3PAZhgXoqPp2/OEusN7rlk
 YViwKeXrYF08zkxw8dbiKBlUcUH18pZ1S3nvzfL96CB37+tH31nxy6fyGKZJFnxwEpoilt42Fca
 fYqo/1Q7Cd7nZaUwRDIBR5vvFVcqUc42YM6N2ZkFKROn+2oiSbJs0/YkKIfHNgqxVYoxEDvlhTI
 1AHkmZED882VF/bOvbscHHFOp4LwGT04SLZ3F437G2FdW0rshiud0ExnXDOF1xOmgWGwVl/HXnV
 Pf4XcbYlsbftpwfdQpaPVeMPx6SBGU17jPKBa7qXFA0/M+mpseqGneeJ3HR9gp4eCdwWFTk0dYe
 Tauzczh7T05YyQdQyQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMiBTYWx0ZWRfXwossJvDErBsQ
 hBtbUU4OJ0b9xlPyy0jPiM53pL4MNFKziGAub20Ipwichp1gMXV6YelnMJFOoD2yybychtx4Qk7
 mh4HXJTjkyXgRtOqK3fgp86mwGonuCk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110022



On 10-12-2026 19:52, Tyler Baker wrote:
> On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
>> Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
>> This series adds Camera Subsystem (CAMSS) support for the Qualcomm
>> Hawi and Maili SoC's.
> Tested on the Maili MTP on next-20261202 with this series, the CSI-2
> PHY/CCI v6 series and the Maili camcc and CAMSS nodes from September
> updated to these bindings ("qcom,maili-camss" with the Hawi fallback).
> CAMSS probes with 5 CSID, 5 VFE, 3 TPG and CSIPHY2, and TPG0 -> CSID0 ->
> VFE0 RDI0 captures 1920x1080 SBGGR8 with the incrementing, alternating
> and colour bar patterns as expected. The CSIPHY and sensor path, the
> lite blocks and the CSID clock scaling were not exercised.
> 
> Is a respin of the Maili camcc and CAMSS DT planned on top of v6? The
> September version no longer matches these bindings (top region, node
> name, tpg and csiphy_rx names).

Thanks for testing the series.

Yes, a DT respin is planned. I will post it in the next few days and mark
the I2C/PHY and CAMSS series as dependencies.

It would be helpful if you could test the next DT version as well.
-- 
Regards,
Nihal Kumar Gupta

