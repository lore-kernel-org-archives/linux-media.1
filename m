Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238990;
	b=AqlZ54/sdG6opXyDysGAv+CMUfTNGyS6nv3Psqj1uoYlm9PS1JN9Q/XFMyjsI8muPyew
	 PQbLm+KmZewQsGObTg83hxxD/o+Zf5ZhswPbAxLH5tSuA72xXQ+saK7XpNrQo1PwymINb
	 i3Fko63/6nuJ3f3WBdDtiyYjLneuHqPYeP14RFbpqmxtjStLl2HBtYu1fCgdNM/sc5yrg
	 oDD7OLTgv1CuKJX1SyZr0BIgpUsj+PGjTO35eCHTZTOL10EMaz5a7oH3hepL5QtaiSc3X
	 W7HWOiabHmG6ysKN3+m878FVpO1j+ihwKIIS9dJIsgPfthdnBu6lGNc0+C1fI96QLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
	b=dNOjzmeVAfLWn+oQPOmkEnnb+kzMyt32XFIVCv4p0Cj7oVnzrgrFpjj3oKRShvcFwycV
	 2hSUp6nPfpsF93UtxlY19o+jjNjAOrKnRSAwEcsLlF9LeNU/iTTNX2Hqg0V6JKtCyjOMv
	 dUGh/pFPVWM24OdQ+4yuV8lDjEVolP7FYK0RAisQHNK9XwXjfVwC6iEftC1TQHHHHPdoI
	 Ai/8I7SnvlhzxzLrbOFS7vnAFQhHZkcpDq2iRWI5i789C1u3SZRXVS79ot6BeYIZUmi1B
	 /8ivPjGTtXAd7j7L2viLQ74sJhjg1SdKCyPipXEtZ/qilKE6y8NMPj9naWlmRTjatcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV4VnCIp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOV1W7Wk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92848606A339
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92848606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV4VnCIp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOV1W7Wk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8veLL2988386
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=; b=IV4VnCIp+ueBQiDp
	Wq+yMO0BMz4Fz5yUEN+CYMrjoIL5sQc6Qokd2E2kkq05zfcdzihwyIrcjUMWExEv
	EZmtr2YCee8HWUhBgrZ8nEhD0JD7AXHhsS7EtXtZEWBF6TkdqyfTEIuMzYrc2eVb
	B3LdDEibb3YdR9Gtl/Hu0hAlrmhR88QRlKX6Wsl3lC/eG80J+SSAX/bc2wUqqkqS
	Y1hsPCowXS9o91Rd1W4ExI3sQMePBF0fIDpPwAnokjqDE48wm/sGR2VVvPtM57ZC
	LllXoiBi7iJfHNHN0tX5OOeovw/k7i5qPxhjyDG0gmO1XLXf5N2Ye6dZ9BOT8oz7
	fVIy/Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd980nk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:03:08 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso4891281cf.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238988; x=1797843788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
        b=NOV1W7WkLxa3AerXJXaiEsY+n2bS1gSzGe5PuwmQicJq7w4KKtOCMORyc1deKycy4w
         6azdDR6wBR7yxPHbRnDk0mG2uQqFofCJOi/hs6hTsFw7pko2GFmxbJStzKA3zBYP4iWK
         dBB/Pv2LHAJ7G8A0+S+vUBEe3Zw71Nd6j5zKUq8ZYVCetYZZdaLNuFfnhhGFI/q9Lo/L
         5JREX2a5i1ato4pKHLdX9/tuv/5uAmh44JwYlk1GT795QORa+/ZMJdwXc+MOVcD+E8mv
         iezhWRm+w61pYO4SutTlTblNDcjLQrTnck88b9EAuUg1zYcU2GtTgEonhe5S51kpWBWg
         Di3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238988; x=1797843788;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
        b=xEjWtBvjzh1uznpSVgGncxgt3JijPeiTes7+PVAYVZyyrqOsmZr3ocaKS7MXtw50Zh
         9NIAo1P/z+DIDalXKwcwDO050F/dj2jDAMlcErsnxWHJ4/OjFvfVWJ6ddRBre73LI3S9
         E6y9qXL6N5SQ5RoQgYT5hpZ1MxHr6BNLA2qbeqgEJ+bAKgMTjTXzl4Sh+6EM6mqhBj/w
         nqp8D71lsq9grWq4mMKJQNd6LezVsxdFng0H27KrzQRkI8lqmNpYIWospgBEloqBqTsr
         EtxLERVgx7G4nOpLgcXqmA+ry/kaaCoHjituhJe9igZue6ha24OergtO8DZk3ND61j0e
         jJUg==
X-Gm-Message-State: APuU4Z+zMR8/ScIb6F47QA6GmLu78oQNBjxhS51AuJ1EnYHPV1W4eR7T
	/tOk17Y1GmkEIhspamc3zT+gwX8MgvZC3NuSta6V5T+0tl+DUoSJdoqqZP7LtUBU2t14wx3gmH9
	SLE2WrVAlwU/cZIzJVU6BIpZmK6khfe9KatyQUNzCbMoXGIsLkORtqrHZQB6Ssi1wcw==
X-Gm-Gg: AZFdTZcGOnCClH/YEfXSfplkY7ZyE2ry8Rx708g3RiN+93Le74vQBTa9MU1tKH64kVG
	h4BJ01XEEj1bcvqfaniVZeZ1rp4cNK8j/x/i4QT3FujuWShP6yEVC7OuGDJdeifoPd89N+fXzk7
	sbazLHg5OMy8uiGmAeeuSK8dQK0amd9OAtoIF6BnOv5HJozfwtywD4l8bwVzq0zDGPKEBQ10EX4
	p6BObhnuK+Y0MaR7Lx0yf+eYFepLhIydUBXfqbKbtMHt8ReVJK6S6QN8LzqvbsixtLDjSjSnVQa
	IYI+8hBNTMOxX4RquFF89eiZMLNeFtW8ZRJzDaEAdKKpJdquDZdCIfLKk0JkjG6WJJqaxCXVR2T
	lHauiSTIIJwiDR0c0SdiRMY2FPMmyVIuRa5cewKT1zP8MNsLWYMJuQZV2H42tOgUSwJEJYqE=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr59530521cf.1.1797238987899;
        Mon, 14 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr59530051cf.1.1797238987479;
        Mon, 14 Dec 2026 01:03:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d46sm150353066b.38.2026.12.14.01.03.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:03:06 -0800 (PST)
Message-ID: <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:03:04 +0100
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
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: bod@kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fb0cc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=IXGdgDJHzA2u6TacE2MA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: UVJroudhc8fsz8pwZzXMmAWHJkpNNz-K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX7HxStGurpxTH
 Bp9UGUpE9qstHbF898BSGK311fp9fo7QbLLMtsDQXaA9y7KUV5LIsChN+tpM9boKVXp/uVBwQ72
 9jCUdnDOs8i+OEhG3bNi1c6kIkWEgi88bJiugcmkwTIgx0WEXhVwLeBABBp4oOgDa5KdrZ+/eUM
 kNV+56d3om5u143PCab9gz9VGa99gyeLoFye51H97GF0PCvm5E6lN9tKEjPptJ5ZmsKwDNX1bYz
 hYyktG0urhWjTj1fu7qOc7Hd//7jYOHyvGO334UTkcxJxVfeEGzA5uLEpQak6KCdfT0jEBmCyX3
 qQHxVL4sckBKaJP8By5oMRte4f2i6Zu1bygGmPU9SeZjNuFsO8pr280WRnaeLf2/cQx36UHRvMD
 Ky1LDvX64krVcOHN/U4LvLRtawcpV+a1T9n0yA0IXgq6mmLI/VhH3k8so59swWQfSqc4R/OVwd2
 ZhA1H19DOYfV5YxNC1w==
X-Proofpoint-ORIG-GUID: UVJroudhc8fsz8pwZzXMmAWHJkpNNz-K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX9jquWRK7IslR
 q83ZPa3o8YpS1MEoaJhQGqEuzAuKQJ0o7NiO9hjvviPu/JERe7SS+6I1SVipesCYseIztQ0Edxf
 VAfrq+f+b1Uyr4jWh1HqnOy/QOwWCHA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On 12/13/26 6:11 PM, bod@kernel.org wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.

https://lore.kernel.org/linux-arm-msm/2c31e18b-18a6-48f5-b892-b343f47907a7@oss.qualcomm.com/

I would still like to get an answer here.. it smells fishy that we
would have ever needed the cont buffer support in the first place

Konrad
