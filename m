Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349513;
	b=ua33CsAK0buUk7Rc8YbMfjzPFbR5ptrJ7LKMWhiUdCz6VQbvspZ51vYbEej9hZCGNaBg
	 pJJuh1bXkKeoHGByF40oxNS8795LCVLvaX5vtMmIopCZVQ4uSL+xS6tvGE5qfKtP1obJV
	 TDQfa19XTsye/Lba2ioMluV00eZeAdRxMxt8cvt7BbwZf3kUvJpFGLGv8k7G+RYfXNPHM
	 5CYiHvasqxXM1ms+sRo/AZnQwMYeJ4cJLTuuW+9zSaTy5wEnOjGBYxbxoSCCDfCOJlOSC
	 TLlppEu7x52krN8WhFHY+IO9TpYm8G6EDNMCroklX2qO368KweJ4ZvfMKzGX/TllT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
	b=Wf8y79d+GOFQm0awJIxnk8zyl0poElrYQ5UR4aaqbOCwpJ4liKFQD5JuZuASk+AykbLo
	 Y8lMSTbiWh7XCqEbRURi45A0Su52MmjHxM4hlWfmONMelifalY5p0dMmEoLhMvt+bCQAO
	 xz2fxw6U2wv+IJdpZopYbFkigx4aK8mpz0ycUaHC1tOvasaQrGkzoAIPlt2kQ6kQwo7X9
	 QHjUfGugaCDvjevOAYaFV/SUQpG6AtqL6uOKWC3aZKb0Wzp/ib8g1fV2OeraN2RUIkZM6
	 M6XOExddloWW7/A5yMSDPkxxfip7nGCcEZw3JzcVm9A9LvTYL3vC0KJ3iE8JMkdYIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n90N0CVe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUP6lqxJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C671606A326
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C671606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n90N0CVe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUP6lqxJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3hpY2187554
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:45:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=; b=n90N0CVeQ0A/SgFl
	Q/G2CWUSuoFyFQsx3SJJooORgB2k4yLyN6ZE3ZAff1aUqhx1hb67KPUaaZM/6zdo
	MaMxn3H8LmdctaCdOIveF/rmzR7H47tU3ue+FG5QXtJHauw0Nrr+r5ZakAxHGJGK
	JmnXkvZBG8KRk0aQewbBrrCuwzIdYQCbl+MJz5ad4o1oeB7QeFp9QZZ3LTclhQiK
	U67SAtgfYx6YXyiwQWHtFHa7AL1qcgJktA38taJ5azJLvMDcbek4jzR5IKZe1rwa
	Ww40/2XYrW+zuUyImur4ayvKtqE8zAoNg7iSmCBRkZCM7g7+rXxkjB6BIWU7m21u
	YvwBDw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8eeq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 15:45:11 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01662579cso55016e0c.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 07:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349511; x=1797954311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
        b=HUP6lqxJR2Rs4qCHkCEC5ylsQK/9d0sTTbRoYrPmljHN0oVTg8mwBM9hERVWwTUWhj
         zVYGaK4v4ziwYbvT5z7X4sNZyGlY5+5IAi3Cm3yFlV0aIKW8QCBrJpk6BD6cf2hllDz4
         fTpDINGhw3tc0ogDNpcOQfJZYD3/nYBZj3WXdIr7al4pjenBE2Lvuh/P6gNWcs25PxPB
         Dm4gQj47cEH8oIpExa9RiQk0TtHx/COZGrUonkqCh+STj7rH6iRtTH5pBLGPxRc+VPQa
         T9nf9Y/4KWffjz9dImVjMWxvcwFjIfDbOPDky8TOJde2BFqGIEmbYtr25JjqG2J4kvOM
         7feg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349511; x=1797954311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
        b=RbLpU0LE3P331bl1EWSljWoqMQcxvcXXiWtAXqyb5wRFvEvv80MBqWI6byxhpPlHtw
         2ARCOukPzVnJ9JyZRPgNZzhlKCokA+7nC7Fx6YXLeBLeskyC+CX3WSpnUh/3cwgS2u+s
         8ZN6a6EGmdlJhV6npn09HrTzTdlfq0TJHJQ4GFvgrxmJReX+Ja1DvJeFgDHrrYowQbyd
         RBZ9gtxojlyecvvDEYqocobjbbt7IuwmxqTg1c6rZDdsj5jOO877UmkHN7JM4TCIEekG
         39zGVMKyalTSN3fqRQTSxS3pc62pULWPBSf1ncFmX0TIB7Rd1XthRjXD4E+M4yFfw9ju
         TxEQ==
X-Forwarded-Encrypted: i=1; AL+hErG/xr/b4bQrG6XK0XhmpwrabAtta3f/lblxovcETAqmJcyaHwXJsBHGmfNUAqgFyCsEYrFJ7W6KlDypyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPfiZSTi1AfM4VpJfL3SehiEYb69QL56h8FVgo4BFHJurU+AWv
	54I721wNW6BZd40EBjLyZfMFDyyAYEUbGfk8UDMbf6TGSyawSI893g1ySu5LkK14O34svKpHmXh
	jTZSYrt2U3cTCZ/YdtXwbLsMv7/U+N0OmSdnyCLT8IAe0UqM2RqUdUqh0ANAkJve1Dg==
X-Gm-Gg: AZFdTZdp7+KjNFNPxQYt8ZTtsk1ghTFPCdw+GWengD4sIP2zX52V9NvIe58i3H3dGU9
	sz7dsRjHPuV0LnPN1T/8lzLgvBAFR4stJpSfYpt0BK1xIalJASq1qhGNAi+L4yI0fatgMmU+OMW
	yxhIDEIztQZ5IW/q7hWe+hUYqakRQJ/caUjDEcZLuVkpPEERvfN5jikINKNnO0k7EFdRbic40bE
	MPw/D+MOrwgRO3Lm76KIiI1pXcaIV/S9Sr+7mx/DjvOD5paj+VStim8c1OGJtkwJrpd3vMPkDrX
	TlBdBGCwaOZSX0EownU/L3oZHpL+yA/G2qGdJNEQ5WpvJZ0E1J+xZx/l3l8wf47hfsolnU/7GQ7
	DGHphtErKVgCs9S3kWjKrUO9/5xhM+AU1vw76P84q/L8mUrPQcjCopvq9YmN4YIaHKqneTnc=
X-Received: by 2002:ac5:cd33:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f180daa2damr4544997e0c.5.1797349509779;
        Tue, 15 Dec 2026 07:45:09 -0800 (PST)
X-Received: by 2002:ac5:cd33:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f180daa2damr4544982e0c.5.1797349509262;
        Tue, 15 Dec 2026 07:45:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783edc5sm72723466b.31.2026.12.15.07.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:45:08 -0800 (PST)
Message-ID: <c6a32499-a82b-499f-92fe-93f55b40dc48@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:45:05 +0100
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
Subject: Re: [PATCH 1/3] media: i2c: ov7251: fix the 240 MHz link frequency
 with a 24 MHz clock
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov
 <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
 <20261215-ov7251-fixes-v1-1-b7811cf701f2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-1-b7811cf701f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b216088 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=-mmMC37nTCahjtEXmJgA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: YRzom-y2KH22vSo6MsK0QDROmuKbQ9HS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXy/vML6k9HMre
 MkR+5Z7f/S4SWZnQHmSmKLoESYk96kcDt2HqpVxqh2/ByeJXVC3uizehzDGMsPdXBnXzCq8+fuB
 ZIP5zehs63qHBsEZUoykmQE1c0PiQIVQB6R909yzrxXSpNZ83VkWJPDXUvUmALN+pa6z5N5f3Ig
 EQyzlsXorFpom4xtlkIgb3xCu71jU/arMNRt3x6lsvKdFgLIjqwtF5gAFuTkhy7hFaizfQxZY6+
 apjdGWKy/cW2O9tcU/AmHuCxhWZ2TverofdAVxVHr92BuydlVSRWOaLsBPQa5dWUih2RU/eWRD5
 yGivflMyDVd050WTTmmrvXu8Je8Z3SuEcSicbFD8ICdHDPU4mVjngX2WW8ScbPCFUp7WN7oCgSu
 Bl/2ShJG+5LBP6UdOoED+X7Zoy6WEkq4nyemmPZw4UbgdKftaAPdmiza9CNtYeQNuoRxSL0CvhZ
 mDd5gXWKlRxG3wo7Feg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXz8pbn5jKQL3k
 F0Iq3La+YbZ0eKU+A5kdRGi7wl3quNXZpq7DIBY4eYQIGB8wuKNfAi/twxwwTR6JMZVCxb40XRB
 UV0Cd+OE8QgN16IYrs8ALYeuIqB0hNg=
X-Proofpoint-GUID: YRzom-y2KH22vSo6MsK0QDROmuKbQ9HS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On 12/15/26 3:01 PM, Dmitry Baryshkov wrote:
> On Qualcomm RB3 the OV7251 with its 24 MHz clock and the 240 MHz link
> frequency sends no frames that the CSI-2 receiver can get, as the data
> lane runs faster than advertised. Sampling the CSIPHY data lane status
> showed that the high speed bursts of a 640x480 line took 12% of the line
> time, about 800 Mbps rather than 480 Mbps.
> 
> The PLL1 multiplier of the 24 MHz settings doesn't match the 19.2 MHz
> ones for the same link frequency: with the same pre-divider and divider,
> 75 at 19.2 MHz corresponds to 60 at 24 MHz, not to 100.
> 
> Use a multiplier of 60. The bursts then take 20% of the line time, which
> matches 480 Mbps, and frames arrive. PLL2 drives the pixel clock, so the
> frame rate is unchanged.
> 
> Fixes: d30bb512da3d ("media: Add a driver for the ov7251 camera sensor")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
