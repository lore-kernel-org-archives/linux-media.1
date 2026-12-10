Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912582;
	b=u0pWWKCwCB/hdbyYUrxIV/9hc0E1qKGC46xjsiLSjfCkE+Q7/46VvL20qFvDQp0D98f7
	 HElRimJ7/bASxjiaKO/bbUHgV8Lctm9S+nb+BF0hGhbYqUWDNa6fvD7A3DIkXjzI9B5EB
	 hx4Vk8CSxS8z7xvfxecnzstVhuVHOLkFoDp6mt2UiB1UkXRmWFbaeoyrBfzO5o3JGsltW
	 O+AYIguWCK7s+FtyT31uF+OOcwqA8V5C+05VIwwUYpdEqy1iYPAj5aENw8AkY4y7cdikF
	 OxyGf1xwYIocMMpuIXZ8qXV/3QxSyLENclEBA6ukIHJ3L9KKIRBiNZmgiCKaEo34cJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
	b=eAxIW7lpDVflurjd5KQ7EzSbFghhbJT30cP8oysbUeeUTwgmX64CQJNlggljSr2Xx0bM
	 ISPFg+gL2lIkiyygmcNOhEtlUbwuBbx2WxmiiyRmMaFNlOMDE6rpy56R890zSqEheAci8
	 L7vHdEo2oFAovjQJT7LmAsxvvAU0o/iAybBrwJKv+aEAbJuaHJ+3+ILCfXlCiW8a5tN7b
	 MjCC+1u0lhqwNIYIXH3hcFzA7s/qmhajN/y5413Zskaq0pzmlo2w1ZPC4wgKl4x07opQ2
	 GKMYGGf75iGj5+eNW7Rqp9seFDO0OVW9WJwMLMcLzwhcsTg7QSi3q8tzdBjw7wcb2AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTGdztvM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7lGz8ut;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD68606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTGdztvM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7lGz8ut
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADU3Ze1282474
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=; b=MTGdztvMPbMaHuPD
	8vNWtC62LmvSVTbf1tnCVx0it3UM2BWGZuGhxQLSTz67sm4KbonqK9xeWOlF2wVz
	rMWOcH3mCZMJVXeWOIRfZIxKUeWKsVgqaT9c9VUAz2tA4W+MK9mANtmipNePTQ6b
	+ZTyAjOwxawyivQ5lUmVE6uFFisPc4ml44b6w6+1/9buOfRiCNNzOFnoIg7SsBWX
	F1clo9Ei3sTPVq/f3aHjeSpAGwqHCg4WyCxUIVG1VhfdERtPYIPloEfVdh03Y0ok
	ZcLuF/vlP3147cFE/D/+i5qqQWmMhVAXgOtHhoANtXrGNFsjlnkgeN32ZMMG+404
	3n2g1w==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1686sx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4bfc0b441so29379437b3.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 06:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912579; x=1797517379; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
        b=X7lGz8ut4j4YDiVG7wqG5jyg+PLXk9C/r6qmU4LogbKLn65NV5D5AMPoAkcvCScsvQ
         ioHArmIT1sHM+RNssPiCM8okutNSC4rbNE1bdR62IEvGxdJciZoiOIe9/XZKJPdt19v3
         8DZZsVCa4LKwyvFQbZ16j+UHozR2mcrxzKRKGN8WSU+nsGsR81gozsoUBHXi+fBxbTjW
         2D/aF4o9ZPZONKq/p1wmBKNeIjfCB8yukUSsOUnMZw47DZWqB7VIMgBkeEBIggMryiR+
         l2FpPL/IOx+Vv6bM3XL//H6z2GPr3yXfMF+TdZTuRyMAyAeWyecsVa3QL6cjmcr1f2hM
         Ynzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912579; x=1797517379;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
        b=BFSpHAfqeFZZNr42hXMRpihi83kAm6jM8hBalurd/lfe7O9dPsTGTW1Sv4cffp4yky
         ZQZaI9RL5+gMG7Wq5G+AydxISerq4+eVm1voGaznFII7hYuIfwcyiJRCNb19j23cMBvv
         3HNXOf/yoelrH4pipvabH6yKTT231434l/Ry5vwYulfW3rhCnIFQaW+MrTHji2jByif9
         w53AByWugoFTXm2kwNX3KSBMtaSaaZjOkcHxGMi4oWNWqZ9uFIjLTE9XGN27VxXqHCPE
         I8CqthNnwI9nxlv/hw+jyjPEcvjLBypsrdzDpjmUts3Pb9K0WR4VDW7EQkI30PUQ/d5N
         kaLg==
X-Forwarded-Encrypted: i=1; AL+hErFGBziu2cuKWBEQRTpSlRkvGr0d3lp7iVtnY8+fSZUIzxG8+ZlYmXcl+CIApoeuVM+8dwZsuv3w5rwAow==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ErJgxhr3OGS0TpHkLKVH3uJaRAhO1MYaEcsfznI5HE4M0GbXG
	15Kb9fy+sI3pm9hUVcS4S2lIraklwfer6J8TLsr6ZSTOkQ5py3SjkXVPdG+lXTTpB6KnWrAGKZB
	OUX7OQIlWKpa6io4TIR7GhfpWtk57TbJ16R9PUbRdj3F0b5WSin1RR6gMDH51gqzWqg==
X-Gm-Gg: AZFdTZfXJMj5KiIOos95FJPBFTrBD3Aq9+yBeQgZNAocwsykuwkxXzgHI2njPQCnabU
	CvMRul67g1HCLJL9xefisRwc6r6vkBMpV6Azz7Ul7vlA5QEVOEeXSS2x9rYA3kgfmH/b1gL7lMc
	7/WzeFSO3TsQGx8bojvJId46sbUQUi6YaKw/mABLS8bR6C9M5XVh6e/SSWaWDTg6NsE2Cd+Hccy
	VxvtTMnPYExbNUv/AbrusCNN+E1O+7E+BxUNT/5vHaREh0oKTbt5KnGY4nsEaBLpQBYBp1RGbYV
	5SgUohxs2RWA9PlaO0xl51RuYT1fX6EYUL4bnwFwhWNQwv7uE/wlVke4NVpvLqjTGVSdqxjKCNf
	cNsjq5hYJxS9XgSFEuUgYwUhuXWO0+/Ocp9XPldQhLLDKUQa7TiiYTFKOAuLGhJHJOgNcrUr790
	twfiQGBGlL2y3yi7ElbS6fbqXv/aEptnmHo8BZ8DAy7r/2
X-Received: by 2002:a05:690c:8:b0:8b4:deb1:4b0d with SMTP id 00721157ae682-8b735884bc9mr36851857b3.8.1796912579055;
        Thu, 10 Dec 2026 06:22:59 -0800 (PST)
X-Received: by 2002:a05:690c:8:b0:8b4:deb1:4b0d with SMTP id 00721157ae682-8b735884bc9mr36851677b3.8.1796912578457;
        Thu, 10 Dec 2026 06:22:58 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366cc74esm24539717b3.32.2026.12.10.06.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:22:57 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
In-Reply-To: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:22:56 -0000
Message-ID: <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX/8Q53jV7CF5o
 2dGG8wioviVEaR6+o1La77bGDVlYKROEdQXlntZ2Hy38yIlibLifyAqWuZojkHq9VEA6CMeE2rw
 PZq0S/6s4yBaNuHpEv61fLADVWXiUJM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX2x9CpSgf/w90
 7epDcClpuAA15Aw9pnH9tNk/FbxN0Y8xkOx4xtVfWj8HGJ3N9JwhUumvPpdrUIpiWvNy2/2AtoK
 oYaw+o0NmptexgABObOONiOIeSsKPp8pLMH3I/1Ntc0Bfd2PtK/sbQf+rCYahC+b5cABqSOoow4
 dAkY6E+P+9q9ilDW5nMMovxlKeqsnVj8qtEGJg/gLl0dLeI9C88Yn7KeGsZ2Mvxoj/dX/wka6t0
 f3eJesFnodTEKPxNmEGZ8bv5Dts/PxSNZN4lEwILrkSTQLuUWVXEOZSC5SrvVK3pX/Z+4YoAjjg
 y+gqlLy8yLlQTK+pLRrQey2QN5zI4eHJ3eXjwha+S7PGF6xn/rXxvzkEdK2cTkzGsTW27xxDABg
 srmCtW9ADKkyVYNZQ0wzm+pV7oIv5M4AP2SBDWosvFQd++yl2JqdviQ0UvX0jUSPqw2x0UADK6V
 1vvNnTee5YVXkPHtp/Q==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ab5c4 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=orrYEcdjCWz63NzwMQgA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: qQFcrIYM-XxdPCnTHuAFemNHg8XHdvVy
X-Proofpoint-ORIG-GUID: qQFcrIYM-XxdPCnTHuAFemNHg8XHdvVy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
> Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
> This series adds Camera Subsystem (CAMSS) support for the Qualcomm
> Hawi and Maili SoC's.

Tested on the Maili MTP on next-20261202 with this series, the CSI-2
PHY/CCI v6 series and the Maili camcc and CAMSS nodes from September
updated to these bindings ("qcom,maili-camss" with the Hawi fallback).
CAMSS probes with 5 CSID, 5 VFE, 3 TPG and CSIPHY2, and TPG0 -> CSID0 ->
VFE0 RDI0 captures 1920x1080 SBGGR8 with the incrementing, alternating
and colour bar patterns as expected. The CSIPHY and sensor path, the
lite blocks and the CSID clock scaling were not exercised.

Is a respin of the Maili camcc and CAMSS DT planned on top of v6? The
September version no longer matches these bindings (top region, node
name, tpg and csiphy_rx names).

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Maili MTP (TPG)
