Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099164;
	b=gU9U4nNVSgxGcHvwhCXICDYkM4n/3IveAKC27dl5nNK24jjL81j8ov0LudnJOSHVcZ4u
	 A5kDkru0Q1tykfdzp9x1cIrIyaNwCt22vDeD8MqQE1aSMANOspsNTF1IVVohZI/97mn4O
	 O4lfcAd4D5VjnM4/gZF+lZhOXs2TXkk16D1+Z1ITaHeuINkathl6lmwd5trkt2Btz3gPm
	 KlJCzwCmHyWuf4B/IC2ti23hDshceHgjrqWQEF/Bk0CD/0oZs418viIChlA3uxigNae86
	 CpcYHxQVk/TbQaD57X10887s/9f9G27cYW2ZA+9zCIUnKpVmzdH/UZ0MAqjHJDCgeBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
	b=EimmHGjnmkMl823++6y/9uP7yqlWho1MZ6I/bIo8K8MIZEiQ5EGLoiXOsoOywAg4HOHu
	 ls3vS4GFGVJqyd5ZqQZlGF/olhpulBMw/IV0g7xQqCCaJDw7H9FPlqQNcErJMVsg5Fn3n
	 XC0UE9jZg/bwzeIzAWF9lS6sYPWJlmmjXn7TQkuy6q70iKcBHPXLsGx9bxIZq65sxLQR8
	 uvO1MbvbRUEe2lnCWmL+/i1ju8BiEM0BHmC9NSlOxtZ+7ilHCJZA3JnfTzUUJuSMjbzz4
	 2uuGt5y1y8Gl8+hopubrjQeDTdfVlncJ8XNwzHsrwxFpmdZ/jgfzFNDEAQJ9z+nPlEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTr1dBRz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fy8Gk6y2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3514606A31D
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3514606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTr1dBRz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fy8Gk6y2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58ns12109337
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=; b=iTr1dBRzZOBRFWeg
	D6ZszMOBzta0QVw5jQFWwxIGgh82igwwkY8kFpBprFqvUnPH5mykbEGxuQr2CYWs
	zQG74yromET/mpdf8XCPNg7FtIBW7OqciAC8c6+Ji1PwAjVl105vN2+SrxW3Kzwg
	g+J9Drdc69UfiyOAsc5NlA6W7gISzpWz32OAYzizS0KA5gGkKRklSZUA3nUSgbKo
	FvbGT08YTujsuDGmhgbui6vZiw+XuWUZY2i9ktQwWa4jU6VZnGXf6vSy87iRnx2T
	jNjv+ZVL5Ln/rTvG0HMkqp2veFydwhYLo+HvNuEhquY6/bMFdF6S9YbLpFP3dKCZ
	kDTPfQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj316qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363b06bcb2so40967461cf.2
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 10:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797099161; x=1797703961; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
        b=Fy8Gk6y29mka/L+EvsYHUiZtzbmf1/K1+vhjlp5YYJFyk2yjTEO+xshTwh4unWb0LV
         6cUXXCojPQfyQ01aAf78aWR7ticuFuaR1NtVkoPAWVwwrhmoFGftR4igfMr+zAlzRjFi
         u25F42SMErNMciGilsw19Be+k6g5cHacAyVviRgcCaT3BfdSzJXjE51iGfsHJG5lC8Lh
         4a0GgMsicXLSGYyDxFDYB2JXLVR/qNwJ72F/bLrwVPVgLXkdmLG4u3nHgfzlbamygNsK
         tY+NfkN2oYdjsMvLLM+dvstzVdLpd7OYG5YBYCgx2fotK96Z8fmKDdkk9zwVZBR7/2Xw
         kf6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099161; x=1797703961;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
        b=gjOC4Sk9AZkGnVxrzalo1WWnLZXMXic/jVM2p4H3gEVg3PPjgyLs4r5WUdpLyYdzXa
         VIlUpbx5BiAdm2EHjFnbm1DAepOTaddOPwWXsPVFLaSfhJvn4owcKYp6TQF5gEnl1+8S
         bCqqcRLUDuJjl/17HzarNpJOhpJVoeROCRyZpz+gLSlFzcRQdSWokuWRFQZ5BmOkVXj6
         TRwLhh/iNKvBdqL7zSC/+mKLURbBXyKfpRh3NtLxc+QLSaq8k40ZmR4tqnPXx3S90488
         WnlRz69FcDs+hvuN9Dq36LjVUX2coPL1GS3Cus347WXMuhVtDhMr6g3My+evstA5ZPji
         pnXg==
X-Forwarded-Encrypted: i=1; AL+hErEWOzThhrAsLwhi5O48ta6qWRfLgAEPh+pA53UWMqWvB0aBJ4wl1kdfTMVXz3FcWk4yOftc5HXxwGdzLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z//7VDVCxmsJGyd+bauf0UZj0acHtn0oDTeMLE7PPHSOgX61Tdx
	gfoX5hF0Fi+LWViD/LnsZA48nC/WhomwIZXtTJY6qkj4ceKSgZmcKWNx7jxDiIFHFZqy88FUa+d
	QJaKxlA2usv0yxB8jRVSdtaERfvJ3+Js5u2F7qqxZCir75VXmj7wuW6GOMTWX8AVxRQ==
X-Gm-Gg: AZFdTZeJ55H5ZL8JE29XOG9nbtABnZ+U2H9j6lircg1swOPc9n03Lp+ZsBqyOh6KG+7
	1Ccz9i1XPdJyvX3onNTQa9XDE7plAzBgNjr5VO92Bo38OuMOeG3OxtW2UJFeGGw3XTZlhpUc5U1
	+5bnpJE+N6uOX1HwUu4RNaMighsyss+fZj6E4D8ycu/z/a5yZ7lrhIPcHWBEd3OICc57iNdNhZd
	xG++IfWszYXe43WLeDZbXfT/Y8ZVIx0Sr9jvfOWeNf2f6HYIDgouqKmNcKT5MaI51B44WwDXqp+
	dboNbgpAif47qhE/BhqSIHgPhQKKpi3Aas4RSNd5QzxVHS9UtfjuKp3JWCtKUxFLdHyuYQ3g8Jf
	kXKBPHTHAG6pIrowY0ZCQ4IFG/7P9RKtaf8WXXQROKlRWUdOKoA7TYSqU8ZpzZHLvGfx3elGEWZ
	CWoxTOM6ZPmDqV98xEY7lhF4s5YyWeVxza0svCcX1kaR8qCdQq5zTtywFCcKiEXw==
X-Received: by 2002:ac8:5992:0:b0:535:2794:851c with SMTP id d75a77b69052e-55ea9d94f9amr32104871cf.39.1797099160924;
        Sat, 12 Dec 2026 10:12:40 -0800 (PST)
X-Received: by 2002:ac8:5992:0:b0:535:2794:851c with SMTP id d75a77b69052e-55ea9d94f9amr32104501cf.39.1797099160451;
        Sat, 12 Dec 2026 10:12:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13c7esm235174e87.11.2026.12.12.10.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:39 -0800 (PST)
Date: Sat, 12 Dec 2026 20:12:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas@ndufresne.ca>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] media: iris: sort out the 10-bit support on HFI Gen1
Message-ID: <irlapietufglwspmz3r4cgkgxoyuzwh5uomvvf4kdyyu7yhhog@ukcxbeibfbej>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <55da4e709ffb199b2e3e661cc81459de0b7d1261.camel@ndufresne.ca>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <55da4e709ffb199b2e3e661cc81459de0b7d1261.camel@ndufresne.ca>
X-Proofpoint-GUID: nKlGCwC-Gdb6Vb6fdmgqZg9W-9ol4GOF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfXyhptaVQYQIRA
 IDzBuyUtmPvUXiWABx/kHeJtZ5v2oozDmKT2ccMT2AQfmMTDaPmw256hMXMxge2eByYhHQL3MQV
 jnBcDYvzSHLfPLqnKoX2BtNPelFDxChH44bK2Qb33ipmyIUi5HjSVOHrScMrYNNRsI7l06XHxkx
 STgm66YqzcnJbM5SIvFPUYUiknGzNMzRu3W9ZtGJ+R8OAOA/Abt/5HlQ4y35N2L6DXMMmfT2eLe
 P4YN0zMeNqTsekc61dgNmEREarPGGoPC/44VBgzRWLKlduXIGjIQXuVGA64sGYBsQmvJzU3HEi8
 kH65F6FRQZQwNFTl2U5erD96X3j2ZzvQjkki538L1+6NobF59sshUWJFk4aPs7t+fOS8rAnboT+
 ERKmpcgpFvJlTrpw89mvdw7Rbwc2rDqZXe2kzVToArVJv3RuokTdqx+S+oM4vOvOApO0EPU3zs9
 RuhgN360Wnv2YjvpsaA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1d8e9a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=sG__LmZMd8-NzKpndacA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfX4+uCAVqFsAbD
 RnVgOKaYg3c8eQANwKemgfF0DrgQnewAA3Hw5UEprH4NwT/TSTKQHChBp2xqZNTlusLKE8/E76x
 2Mus8Jr1IYaPVIKENpSQ7VXjwkS6GYk=
X-Proofpoint-ORIG-GUID: nKlGCwC-Gdb6Vb6fdmgqZg9W-9ol4GOF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120072

On Mon, Dec 07, 2026 at 10:32:45AM -0500, Nicolas Dufresne wrote:
> Le dimanche 06 décembre 2026 à 01:09 +0200, Dmitry Baryshkov a écrit :
> > Implement missing bits and pieces to properly handle P010, QC010C
> > (P030+UBWC) and NV21 on HFI Gen1 platforms. 
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> > Dmitry Baryshkov (5):
> >       media: iris: give the gen1 encoder the visible frame size
> >       media: iris: decode 10-bit streams on HFI gen1 platforms
> >       media: iris: add NV21 encoder input
> >       media: iris: size the encoder buffers for 10-bit input
> >       media: iris: encode from P010 and QC10C
> > 
> >  drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +
> >  .../platform/qcom/iris/iris_hfi_gen1_command.c     | 80 ++++++++++++++-----
> >  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  8 ++
> >  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 34 +++++++-
> >  .../platform/qcom/iris/iris_hfi_gen2_command.c     | 38 ++++-----
> >  drivers/media/platform/qcom/iris/iris_venc.c       | 91 +++++++++++++++++-----
> >  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 36 +++++----
> >  7 files changed, 218 insertions(+), 73 deletions(-)
> > ---
> > base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> > change-id: 20261125-b4-iris-gen1-10bit-fdf18085c4e6
> > prerequisite-change-id: 20260708-iris-vp8-8130cdae989d:v2
> > prerequisite-patch-id: 626f96eadaad3cbdbb42fb21afbb1bf84deb3c78
> > prerequisite-patch-id: 4bf69def16b7dba300d296532d15e98e249d3a2e
> 
> [ . . . few hundred more ]
> 
> Seriously!? what is this based on?

I had an older branch tracked as the b4's base-commit.

-- 
With best wishes
Dmitry
