Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253067;
	b=DAY5d4eOGFOVuOxxmv4g20L7xkbPl0uA81Ae3eL718XZ/Z8wHP1gUYQHKnR1v+QkQvH3
	 YSzR7sXeCNPegtCJGWQT87moShnPK7mE5owFEAFXwQr/cqBqdsErFR/wjvzbE0cJsoTho
	 EBlNnaCXR/0nJ4GlB2AT9CHpgWwwbxGIIxy8e4WUPiTVJYh2F/h3PWgGCjMeN4JcQ/cQw
	 1/AX6uZAk1caPenla2P/etYgH3VE87/sbWzcobJ7lTSYRrhpNCehVPqs/nM6LzSGl3V/Q
	 i7b1kxL6+/ZPBReKJMVjdsvh68NHKu8TzlTA0baTdB2QSNd6D3k/UBkeAIyiTBB6EbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
	b=4Ys8bSqIELWRiRGS6BimCCU4EeX0A6LMUWCjBZRQBtP3v9sxKL69UWruGtWXc6zzJpb7
	 nlxYacH7Py1COq6Bmlecz+vnADBltMg9B43RC5zO86w0WsVEhUtBSDNd3IOJ4mgjWbV6c
	 70VjBCH/NdejzsTYCfujNJhM7Uj9NWFKVaeT5jGJY3wlL42n90HWFOpnQ/BEmM4RGMU22
	 bGkDV2YJXCvIWkR/dkffDMv1z9kQZT1t0pt+1HDSpISuRks/G1m7nyeAjlNO4KXGImwY5
	 Q9H0rRSsfaCs/BYcVl0/c3lIiyoawiKqvbFCCGZdUyyWQ9Vm9Gdmvn5RbwPbwUXM2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FO4bRkVI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bbCpFZG1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440EC606A329
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440EC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FO4bRkVI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bbCpFZG1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHZkA1966774
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:57:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+Bj+4evNLXg6oOEDAyEZe9pV
	Pb7y9gPVHdrlai9+Rjk=; b=FO4bRkVIv2aJMeEnvzMRphbBkrP3KLrCyy0HjU+Y
	uOupObGJUiOKJ64OHsz6nijuNNixxymZLFZZtjKyy8PTKal7SA4SLh3t1uUU08SU
	fNww0SlgWCdmxyAgGJ5eXav8pfmaXzgdyfNlocVugsbo+6dQF0qaFSDsyw6vaxsP
	UjO4oNRTvdWk/ruXbNxXpzPTvOQmnQr2C0uUa7szwKJzpARW/KwkjS7BvoDqDJws
	Z1U8gD4AO+qNQTR5qLv51DtoarG+oF0v6rV5SJ2xpxBTnnn8AkwAdQv8/lOSY3LS
	U6XCGb6sIYfDZXOITNnpHGT26Cil+cZBjNFJlGCZubMJ4g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8smm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:57:46 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f25154c37so23876751cf.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 04:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253066; x=1797857866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
        b=bbCpFZG1pA/pHeow6QMy3ObKyMlXHFiwGdZVigkLaZJcmwDBzKykY2xXs5sZX30EhK
         +K9Tyu6hjpl73Lf+mVyECbDVPaqQOEaC/2+jHm94TE5hcZRpRv2PCHXNFNx3aP+UDwUv
         S903uo1sm5c8m6BpLs1Ywl85L/Hbn8Hq8JSOBdvU+vqzoBDQQmXl5c+JdeVE2BXgrpB8
         mrhF/4S3KOHOAGx7GF2WvIf0nxeAQeT8JB3wMN2jxAkzb8r2bg+P6O77/zEnzwEt+70x
         VK+hga9VyvNgA8a9hCM9ewENb/sk+Euo3Juhelf9TTUDl5afdFmCABRYOa0nzorREMln
         c7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253066; x=1797857866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Bj+4evNLXg6oOEDAyEZe9pVPb7y9gPVHdrlai9+Rjk=;
        b=sLzEaaEEVCXtqrRaktQ/AAHuxVCUD/S7/ztYhjW1y/nSaDRUZunKFrMkyFaaTJ1Rdt
         O5uKhcRcdH/Wu8ms8nGf0hwrjjdMB7K3hS+Cw0psiBytBsU9to8vZLxsor38ZdvNPtMy
         IkbrC/sqrVZ+23/DBGeXb/EQleI8gMya8LY0l+ISm+wXl1FgFHui6Tg4lUeqeXQN0bfy
         utGPkSo3KQLlFXhwBPU+TMD8EUqNzUwFEOTzEY8FXuNOdLV0HL69b7XJxWOLO49M1m/I
         hzYV/FONXsE3oDfSOkH2lycK+wKGpLcwKu3H3M5bdGFTa+q3fd8q/oMPjsr9bllmGzin
         HzLQ==
X-Forwarded-Encrypted: i=1; AL+hErF0spER+TsjjGOFunZ9XHWRhzsmUkX8H3hq1WD6UOiq9zS97yrnVA7ekIKaB37r5Cv44AS3igrzInXI0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8lOPkjbXgCTHMHgdhJcxpfCvomW3dofF+XGmAmTKTcMEu9mBwm
	znRUeIdvSB0sb/TEAfZSK6UZhxbXo1E4Ta8eWJR70a9Dip40dtHs36p2NTDwzwcshOj+WV/Hcx7
	GjFE9tZCNOjIvSg6oPhFydBpEiHLBfo89vNGMbMzAhGADt019BWR3X1g6BLrwwkOVvA==
X-Gm-Gg: AZFdTZcHSF08t6FMP02jhG890sMffWXPU9WDgbTx4Qf2LHJY6n8699Kem24gjNHv3Mh
	6sZE/apdNyHTYFLSvCheZ5QLK9KwmhB9Ebu47zNxDKjC4Vqa7/SmxUgYM6tT3zffuuHjkzcrRHH
	d8Hl6Cuo1gS5f+OJcHinJpRIzDs43RKba0292JkI8cQsjbMjCbDepL7I39DW/ZXkAYEpkfaZDvM
	rKpaHtd9EpzudWYGveUz67OqNMPT8jick+IhZ7XyZntSIbaJeizDCjg0IwaveIRHty1vcso90Nn
	9Z6NYxOUsAPPtP72Yx/m9xoj8+FevGbIomrN8/sSexdpRbmIh3JOBZAP9DAhYQbvBYh7Ihh7tG3
	SMZdACnOzE6nNaUaB0OzUh/loBY1svHIAb99u90d3WmL1By47YoWuUp8WkW1Ea/PiULb/GkCFQA
	==
X-Received: by 2002:a05:622a:40d:b0:560:20a9:723f with SMTP id d75a77b69052e-56020a9757amr61616181cf.73.1797253065229;
        Mon, 14 Dec 2026 04:57:45 -0800 (PST)
X-Received: by 2002:a05:622a:40d:b0:560:20a9:723f with SMTP id d75a77b69052e-56020a9757amr61615961cf.73.1797253064691;
        Mon, 14 Dec 2026 04:57:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2612easm10396132f8f.49.2026.12.14.04.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:57:44 -0800 (PST)
Date: Mon, 14 Dec 2026 14:57:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: maili: enable iris on mtp board
Message-ID: <s5qi5ivnfrhzktcj6vds6eeyvaca4w5vm7hehieubysfobah7d@hwatp4pl77ma>
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-5-d47d047a3f7c@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119-add_iris_for_maili-v3-5-d47d047a3f7c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXyGp1Raa6xPuP
 K0KV1VDnsqnPJ6ZJuwtMAzMqdmaSv5G21fAER1yr+yRMCPUH9SwPLvqzk6XAtZsroTlHj4PiTO/
 3PIzKMLYEzOt6ek1bzAe5uX6If0LCOgERIDXq2jR0ZmDzI6lKkTEEx5JvQqsewpjUy6rggZgQk+
 /fr1gvg5/iS1E2uNC8YcXXkorHUxlGN2FilVGqqorPfH8CJmTUfEFzd9xd+vRaJnKwZG1sLe3YZ
 KnQW3xCtbRuJ85UrVzZgrC82ys0wzLy/uLmU2ImYYlimMD8sD6SbPPYQe7gL9mxNRgmMWfnTVIE
 cMPUqT4Efl6vDbfZn+uDn5eh5rKr3YKiJa1NtcXMQsig+5pCA+u7xb1AFgZOjzl6KrX5f08Ff/n
 Q/fOFVRWF6w/OE18F7yXu9zaJTNyzlDkXM0KTn2tLJqXaaNIYOPOio57S5ur9Ze6tDsGBnAZwpu
 GXhlm6B+He/j/Jyn4jA==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fe7ca cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=PFFbzcrH73eprBMZM_4A:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 5gMtd5iilvRVeE4hVqQVaqmPvn8d-vzD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXwwTKKrpu8egk
 40Ma0Yk4C8qjuMAyn1G1inqWnta5oK+POfbC8R/XqYLGEf5IQYkcNF2mNowVMeh7N60dvOGhpOE
 A80K6wYZK1bwe/aYaEZlwXYOs65vR3Q=
X-Proofpoint-GUID: 5gMtd5iilvRVeE4hVqQVaqmPvn8d-vzD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-11-19 13:13:28, Wangao Wang wrote:
> Enable the iris video codec on the maili MTP reference board.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
