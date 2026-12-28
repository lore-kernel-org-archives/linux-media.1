Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480562;
	b=1r0/nn/Sxjhl9BNQk4L4BfxOJKpetellLz8xY+gzzYf4oX5jfyD6w0wSWlvrxabFisb6
	 vBKOF/jR0XoPsH+NxMwWPVR2LyNJQ3ag2jWduBjGvLOclTK5agIeGDehCYpVmWRFMziqA
	 hf/juWaggZZl8/35teIXIXQ0pw534Uyc0HWOXoYRv7V2R0ZJMtUPDSand4QKnN4WW2a4A
	 g/qccxYVCMf94EgJZTkNB71enJxZ5FeAjYpzf8/EqJb6RNqQgOCSHAPD9s5Du70RCFemE
	 7arI9AWfPO1S9NlQEp8lB+0RviSRvxkLRU4shIntdpHqeaB8Bp7QS+hktiKYPiCbW6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
	b=YCh6liVP8boWd3LnZr81jsznASG3AG/GDxo2NRVmdE4q0cWz4lZdqIUhcuuQA+1ukROg
	 z9bsCIcgocu9B0O3/tNHTB7imwFMVcDx4Ct2V/LDuEvKwVBgRKu6SlKUfdpXR5cdE0hqq
	 /mkW5KN6w197LhDh7WduqmLY9xydX9U7GH2RkoIG7Us8gs7TjjgHjG3OTkN6MgNKHpTHY
	 TCEhpNnbglI0BICECDUc+CL9Px9sZ9balHiiGb2FJF/51WVupfL/CDCVz4azXQyqQQZrf
	 dI08HsOnbEtgcu86hsltoEd8XtyH9KaTFY6ErNoH6RcDVDOOd+u5Sik4COA4ivlGO4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkmnOuwR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNhZWwb5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A069606A682
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 17:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A069606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkmnOuwR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNhZWwb5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkNdQ1424957
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 17:56:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zOdNK/JmuychbpUul8qDsqz4
	AcJwc2CzRelQgW6PsVE=; b=TkmnOuwRc+InOxHNiHEhgKe6ieZ93Vi9mmWlbl8D
	guGCO+4fd+88RISkduBQMJkPBVFul/190TN47dY99hpAsttgN2IG9nn50doeHLbx
	CwOgbzAqk+zhPtvsObGu+y40mr+EB83spWFcrf3Cwj3tmut9/HLFCQ7SPo8FjQHd
	/tzLPKcNGZQzT943rSqvyytmOsRDEcQ/Jm9DnHzHFtmCoqXG06lfoqf9v+gbAe+s
	A3TFrxnMUv7IiL9EykBvujDEbrUj9+eXGi0f62K3TF95dND+msEf1vE1WgxuGPWF
	f4ho2heyblzoqbv2d0Avq6zIIb1Qf9VpYN1HfGn+z1L55A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justr8hnm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 17:56:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75e01so763866185a.3
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 09:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480559; x=1799085359; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
        b=eNhZWwb5Az/FuETUrQGlPyr8a5vXEfi5DU1Z/ncgOPCN6f4DOM5PgU7fIKmm+gf3T5
         1TgkP4/+obDuaYu502Iv+PFqbaPY4pEd5z2JveBnXQOhfI6EfdUF7PKBsEg+NuZD6I2D
         lEDI+mSXjkL3oP67l3yEU3KIR4THa46U9E2nwrEQZvlbsnENrwRA99aH96ju7g92yUvN
         gTFmE1gaYrCR8nse8PnOTII/M5nqvuJvyMWwb9vnuGY/QLgKk065GQesAnJTer29TJyv
         McoLWzmfDJ0t7VZodB1f3YFy9bTh7+jjUZheLF2+iRMqtQn8f1vpEGFa+pg9UNN+MMea
         RwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480559; x=1799085359;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
        b=tic61xjlPNm7dQ5t09Q02DClpK2+EfLZeDCK6U9RPKb+sOgWMnaciqyBTvxXvixyRd
         uduFGq7ya0890ZloIfxK1MAMyzLh0t7Zwrp7esMERxvKzHhvbp10yaYRIpAlf1LTVZWw
         w4uvK3BzaQVL11zxjiICQv0D4eDeMy9HkstooUM5o5p/XtE2+5FD5dlOpLE5BcKgKBqM
         kK3W9nLsiY1rbWFkFUjEpff8htTLdMa8Hd0Py6dd+nmPbvSc4nff3Hq1+8QgWK+eb58Q
         z58JDf42pXE/nxD7BsVlSBNtexf8Ubpw8f3LlVgeeyyq+mChpFmcrHaLK67y32UVKuQq
         8NEA==
X-Forwarded-Encrypted: i=1; AL+hErHMLziDF8QpXvd7rLijorUWuf3fvbvLoruclJbuSNPoK/IoThVrTRFhIs07uB10sJenx8/3zlatafAnHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3IHEh3XQ34rKMOS+D+8dOimBHtyx5nbh1Xrfb4RkkeE9FGglF
	cfk98sULW9JYZ8msZC2imB8ZlLT3Wo0k2Lf5qWdYuaY9dwv2GxzV6KqRLcP78wXRfDc/Aajv0PG
	JTQkw5oZHY4X+eNDIaNHycy9yMbwxUkf7dTeS4b2nIXnT0QL7vKl9jcawGUd+zWvx0Q==
X-Gm-Gg: AZFdTZf3ujAAGLI1oR3XxkwMpwhFYoCHKhGEfSD1FVlYVFHLeuV+sUGPkNd5zvHmZxX
	jla+ZGXJyoI4RIcrrGL+cD8jpIC1PKkoiVwgkTwZT4SR9wpp9jKydeEKPNnOrLdpMABRpfzKGM4
	/BBIc2yizlxpbTjku/MleCEHrgI9j62cZCDoef8KHDseaYc1eqivinklAlcNTuh8Ka4bo7cjxrL
	OXUuK1yvd6e1yg5MoNd+7IgOsZx61NTP/zZ4sxhtSgpbPD9lhXvE7fvMYdlkDLEOKm9pd6mjDZy
	7NswPGBMUK9adcbrtTQS1jSbNkb1/wfMZWkqT8U5OM5KIvX0zkRgLmaXsEXkWNDe3P8L1sEMtfa
	sLbbbaxccrNNoDMnQ/EwmhiBJ+QTr0Otu7z1HxPDTaNGdI0GYc5JaC6zvZU7yrVKS0ewPrRdO41
	SCPGOk1gsbFompVQvIR0m0U0+Ue4OfJDeojiA2kfLZM183645AkEZfU7Mik+s9qi76qsW5CRd+
X-Received: by 2002:a05:620a:4712:b0:955:bda3:56cc with SMTP id af79cd13be357-9562ec8f610mr3816850685a.83.1798480559377;
        Mon, 28 Dec 2026 09:55:59 -0800 (PST)
X-Received: by 2002:a05:620a:4712:b0:955:bda3:56cc with SMTP id af79cd13be357-9562ec8f610mr3816846485a.83.1798480558876;
        Mon, 28 Dec 2026 09:55:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a7c5sm5314548e87.74.2026.12.28.09.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:55:57 -0800 (PST)
Date: Mon, 28 Dec 2026 19:55:56 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: River Zhou <riverzhou2000@163.com>
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
        abhinav.kumar@linux.dev, bod@kernel.org, mchehab@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/1] media: iris: fix SM8250 HFI Gen1 decode EOS and
 add VA-API
Message-ID: <lvbrzf4dhbqshivswqyc2j3rleyutcntxcvlpyjrs2kjwwkefs@okt7yzzfwqqb>
References: <river-v2-08-media-cover-20261228@163.com>
 <20261228162350.6602-1-riverzhou2000@163.com>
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
In-Reply-To: <20261228162350.6602-1-riverzhou2000@163.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX733QOiRUNRSA
 opsd2XocCrQMJwdztlLdwjFQr2hhYnCwDQI3MrqO8R5+/CY9VNifsJxliIgwF3DeWMhLY9OSUhH
 YEvHQ0hvVLQvsrkP0cQiFpE2nAi5eLE=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b32a2b0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=Byx-y9mGAAAA:8
 a=cUwr9a_Mi5MtUGE6glEA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: Xnj-YjMXQoeo5tE8wKvr-yFR0CRYwiNU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX0bf291ShUsKX
 HwaMBBG1DFRejuHxUC+t7/BH2voVT2xZ1SpLfPdXdQb+rtXtqh3r4p7oX5DSX0JiMtvqAaYjcU5
 GOllDiuUGyYLyjoqlM4ThnYmsA22op5utMkZGQcvGw8I18T1pG96kKQW6/6A4HZusT467MTNJ9g
 PItiMTvfkAb5KJfJipSF3bncHG+qEM+d5BCWMpmFhVvgexXSk8SPG/CZbzLBooiso4bjIVAtuG7
 2i6AV13WzFJZgzue1Slh0Ojr+rWnJ3G+AnnKieey2GQnlHucouEL0UoA5YXDF4duzXdxBVFIjUD
 +XyIwUaPVNejVBHQvRa/+BnLddAkhLAni8f0CqM7IcQnb9PTi0MahWbwLYqfakaNUvl8Pl5dGto
 tsL8MGQrPK1LdK81zTATwJaum5zDmIAvGhCTdIozZmPm8ykNbNt/usldqesxtkXXI2hloP1H2u8
 zbZ7jZBa1btBZ4IQPsA==
X-Proofpoint-GUID: Xnj-YjMXQoeo5tE8wKvr-yFR0CRYwiNU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280070

On Tue, Dec 29, 2026 at 12:23:50AM +0800, River Zhou wrote:
> Signed-off-by: River Zhou <riverzhou2000@163.com>
> 

Missing commit message. For v2 please split this into logical changes
and also write a sensible commit message for each, descirbing the
reasons for the change.

-- 
With best wishes
Dmitry
