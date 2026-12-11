Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966708;
	b=ozNea2Sy2l54hwmYc20A23Kf8x/2NVWqL7SyYPUIowazEU/E7PYlXibb93KMXTJhhMNY
	 iCN4Hx65/Hrh5kS6v9AB5vouTpgQPXmoXJ5tbBO01F3nQ4X0xAiQcTUhTbWGMRO/kbtLt
	 RiOsk8Pun2cEO/8vdXZd47pksyCioL67ZtqEesdGBstCa+P4TiAWDABoS/0QsWwE45zFm
	 j3w8nlMV5x9MQ4WNbekL4JUE7Nzotqn3DDUxYRsJt4YxBdt/VPu7aw0Sb88b86QAOfFHq
	 HBJMptgB4iNNrF7MApVsbQGkMGufqbbD4zW0GxrXmmyJ5RgEWnRRQ+G1dR4uS75CMzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
	b=nPCoD/DjzF6XedArxN+z17gRVVh+r0WsxSaE17CVA8epJ8QmWS3u4OS8Np3KZBjdmgtb
	 F7IcozkDtN3KKu2gvshS735rMK6xrVmfr4lD7l5n83+4fiU1gTNg9tDVJPqOl3OmDMxhf
	 /rha9iMaH1Bi56lCve2CigGnmpMh7CSlLiIasKl96N7qE5SkTkoj84owUfeUteJx20WA3
	 IggLKPcUuDNe/w+h/7mGyrSQP9U5PJfn5BPPXWD6Qy3v42khZ5UBCY6FsoDB0rke8Hb9J
	 xKxELs9DPzFMlj3ITbChkooQHTDhONgo/y3cpcTmmAMTWV7XlFmkA2qWVPw8LuXgZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEAeluYn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0B9606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEAeluYn
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u2F32870304
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=; b=D2eUbNnZPxyETeAD
	lhNOamL3quPCCs4oMlI5WxtPwO6S+nJOA24eknpbFqH7KjaKTVT+bN8Cc/WdE2+0
	KH+octedwbuvDdOcaAwyVjk/6r4M+FaNuq4mTXIvM0RfcqAKcto24dKAArYjHcBs
	7PZkMS0k3NyqVDgOB+awBg49AqbOJBm+CEFlb8SlcXKE9exjJKprD0+XKnVKbFHi
	NNk4siS3CxMLUKnvUMNq12a5OOL8rzXcGz4LTQz/RzjtQHx/GQCqLoRrfQyRkwJQ
	cPkmB2eaDEI9BgOn/j56/QBmJFlnnY/yi020PWx8KYcJGAanbhs6+DBbeeDx+AM+
	A8EPmw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb90bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:25:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so689929a91.1
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 21:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966706; x=1797571506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=WEAeluYn+TbHShApUFpl2xFOT+WBmU/EG6GLGNdZl1LDYyRtR/X/Pb2mT2qpTxMZh5
         ynYKD3xECJYn0aM0piI5QlANbUpp1+Ft3WCrzWfZeuJ9picXuL6be2RYUC8x4bRoUn56
         HXy4rUFKT6MSbvD18ws0UK/bl39xy9FLRNRmBFFQbfV0/9GlVRTzYDA95N51yEn9ytDV
         l1UtNN9SqGVPTFaJnyGhS/Iv8fNbrjJ+3qSZ87X+U6MuC4kB0CS3uUCnv1U+zlcAfHJJ
         0tzQLD2eB/1154BHgyOFwfbk4gJ44XeDO33VAdRjcFlTm7pQXPFzUvXcezLf9eULbufp
         3Zfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966706; x=1797571506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=QNAbc3lohgcx1W9NL55t7wbG3QuG/TIog95Mx6/+lwZ/V0did9Lj8WfWxu70u6YvbX
         QEncMvPfNd3OByiu+ahY9uvYD4R7Wen3Zji6uxyw8ENTtB1i3Dz0+E5aP/yeKNo6ZnwK
         54tqOGQKm8u8R8dUDvQt5g53XGVV/95/HWji8d88lRHVeJ4EH/2X/L2Lj6fTjrROHksI
         BSZ75j5PpfVhTuOnonbj1AT36x9A7OPAtCHapsEbKbrR7akKCRPlBXlbtPbKudOsft+e
         R1KQNp8dUgjxRdE5lFwmCcYbjjXZbgJBtIVVinhEodDSCeUHPSO/nRHMOufyVWzJZwYJ
         sAwg==
X-Forwarded-Encrypted: i=1; AL+hErHRN5rMjWlZn2S5pmU8FRcJw/xX9GK23A20cluyRG0nSERZMA6ZeGORdqm8A642i80w3PVwKe5YfLuSSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0k+BIqj+InJjFm7zgmMLOo4NEQBOI6eSrZb1Fj9PunivtR1Le
	U86wMU6Bon1FB87OZAR2pDVUGI2ZiI67R+EbDO5TZK05cuGwb+5Yr8jQPd4PWBlZsythguNH3Gi
	BGetxboMmoU4MulI671TnZGmpH4hWT1yzTSOt+kx09eLcNNziIvQNLqpP0qzZIR3hOw==
X-Gm-Gg: AZFdTZeQpchEd771kPkJ+ORpI4J9b3rHP7UWxoNRNl53kZW/7AcB8eUcj11pVjr0NnL
	tuV82Gteff90vKgDbbxkMd4m94AyEcnbHbGXCWHzs7JSDgmGI1sbMoWNnpNxg2It9YyN0pVeWXG
	a88wDuy0YLzzZq1i4eUI7HUK9W6OgmL4RP1CCceIJJ529araQo4SQ0nbg+un4nt0ITJt2msN7TL
	ulBSUzG2t8f5szj44QdyrlUMk2TAyuFUSWhxReiWJBw1Sky9r/iLVTQTas4hOZPTY/yK28BUmPv
	2hxbXBquKXgtzBeBTyQga/yQZJ6cHGm8DiRgybQ4yVx5u/dLCyY/+sb5HEFRA/cmzUvfB2oEPvh
	Pb9vX1C9RiwGvaqrmddvp74QfLHUoFZ9odoYo54yjHYUSEYC68hioLBLAF9G6S2WYgyl61Dm5p/
	t6
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174162a91.8.1796966706143;
        Thu, 10 Dec 2026 21:25:06 -0800 (PST)
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174133a91.8.1796966705626;
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm1513082a91.9.2026.12.10.21.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Message-ID: <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:54:58 +0530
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
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2 PHY
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
 <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dCYugWU732Fn_TDo-v-2uHTd01OV4zXY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXwyujb7MJs8WW
 8l22f1QSLnw1L5N3DbzUcZue6piKeSr9shHFX4eqoAqNc02ajGe6l7TfAmdJm5oGuNXytlVSYrv
 MJOGTDKQGOOHWkhvnKiqGTDv0g+cvuFBnYt3kWzMRiqJQMRwh/VS8eaGygKAdhS3nEIMkYtLdFz
 vWKUaRtQRft/iWV8WRraHpCP4ohBFcu7WM/Odk3LiiNs4f5BfcMHoH9r19cvqyqtvpnr8cbTRcd
 k9+ydhL/qf5WuqmAaWWohWn3gpnkfEvn3inQgZ5M2HJXqEMXAuUPIUUfHy37ry80GDPeTQzMku+
 BiZBom49uScoqxCnZBQAnUxV1t0kvG7KwpZpPCoViKfzg4Mpmyvm/17WLdZZ+dqx/rDJG0kK0ql
 n+Gp/RNXz56rIvX1rZbd1sbK8C3onE8OLaD1VufPRgmy6/IC9qPHHkQDrY0zOB9FkXxunsXUG+Y
 IJN2CFfKquSeGwXF8nA==
X-Proofpoint-GUID: dCYugWU732Fn_TDo-v-2uHTd01OV4zXY
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b8932 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=a84Z0TuvFgdpjECkbFUA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXyZgPzG6RKvZf
 blzKQejWDZ9g5z/lln9zQe9w7UtfW8ex2kfjbZ74GtIys80MUlPAUC9TPcL29BRoGANQeiSrqju
 PndK2lq3drYT8z8hYAMXfjDlsIVFB0o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Hi Andi,

On 11-12-2026 03:23, Andi Shyti wrote:
> Hi Nihal,
> 
>> Hangxiang Ma (2):
>>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
>>       phy: qcom-mipi-csi2: Add Hawi support
>>
>> Nihal Kumar Gupta (1):
>>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
> I'm sorry for the very late reply. May I please ask you to rebase
> this series on top of the latest i2c/i2c.

Patch 1: the I2C patch, applies cleanly on the latest i2c/i2c branch.

The other two PHY patches conflict because they were rebased on linux-next,
which includes the KNP PHY patches.

Would it be easier for you to pick patch 1 from the existing series, or
should I resend only patch 1 rebased on i2c/i2c?
-- 
Regards,
Nihal Kumar Gupta

