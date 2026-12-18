Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595081;
	b=B4nWffuhbuzE5O51INSCW42uvn1fIBwUfYM4bPf8lADjgRXoqfRa6OsjedJLkoWov87L
	 AcJAx2/pCQ8VvArSIBcV/kqPxP0VqMbAUPw+iJZQNpaTa4da+lSub2Zj7K1IkQeslIp3y
	 ZzId3tWIsp2V2T1bELhIgcXpL4vvFPAmId+ilVqAVjgZEvUO5UY/3RnwOTF2B3Ofau01g
	 hajlwqSKtwaFXz81mOPccTYIx7BnFdotBxcyvKsVujGRUQ3nydawp07gSjPj2dqB1JmTb
	 u0LBbRUda23FgQR51PPX/CwQ5Dvs9b1FApEAP4kFywsdW2FKgxtFlLdA+VdGgFOgcSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
	b=mbHwtamxesHQ5E0S66Yl5AersP64q51pk46Cagy4G4d0pAXBRfa2QBqLqu162zey8ll5
	 BMdfqcSjERTVIFJ7edVlyoj0AQoSWRvRw6jHhpE2/10MhesIxMS3rrS+MNw1mf0qlskKD
	 TtS3LrvJwapMWfGA1rIPaM18zkt1kOGCiURcCHYkIPiNqGIh9ZI85oFqBHrVQdYhqaBSC
	 vY1d8exrXFjt/PvwOBtKlLIIe6oSdi/6eryGtfUz8LUrNazHVLxHEZ87LsEI4/ZIPt83K
	 vTCXB/UuIwJMZS4f2JBN7M2UQTr69Wmfs7ONJLADDzx4j0sySiZPPWrNB4dBSnWmEBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5z9yqTf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S68ZhXyj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F184606A333
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F184606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5z9yqTf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S68ZhXyj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfs5F1523778
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:58:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HOT16iJZPig4be6FfIRu+jxi
	1ZOEWn7E+ZqG0shjJz8=; b=I5z9yqTfD1EfB/1imVAeEu4x8Gr/xmUEojGM7vh5
	RfNqqOfY0aeqek7av4cWHcXbW0hBlBKi5rVETNU/9pKsEdThC+4/QEfUBx9RR18H
	eltybPD7U00rp+nUKSdMwFSn+/1A4AH+Kauw5Fz6bxIo65hpMQxUvbG7hcNFXcD4
	aksRDUb43Ey5gOczS5IhPk2+f1g2HzaS7BYrAe+KzuJZE8f9EcyZOi03y/Gk5pHz
	oa+Ao4kHPJbM++FgBh/BDPY5c2ePdub+qkijD9wJe6/4UCij8+9l5smRMA7Fdzhk
	Jn7DOvLjG+xhrGl/HgUJH7rVkp03atMXlGZDD7GYuP/4VQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hugs6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:58:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b03c45677so386417385a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595079; x=1798199879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
        b=S68ZhXyj9W1ZPpoIlxK1tMfF4mbtcbcVsPgOW2Ng6jYdLYbyKi6nwGwWx1haAnFypf
         CYYiWrg9af/7kiAykGMMm2+Ni8ggOblGx9pmI7TVY1RTHtegEt7mQng7qANF3B/nPOVN
         7qI9z8Mme5+yqLu275OlJZC86dAfpZUFG5UeOuKheSsuSk4ZyurMQZDP+S++z4O9BCJ2
         BxWCgC3klPO9IVLswPbZiZZWOYZRp806HMafHQ6ckOKGWG27oGkng53j4cQ7jHk0n5TL
         AUZ+oX8YzI6aPCmBpuETJFj3eXN1NxipJOibcagd1i7IOyXC/4Lyhxr2GUa6prcErwr+
         R2Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595079; x=1798199879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
        b=2W8ZDqcvqN1Z7wmw3ZSaKLBIh4kBgrN2xYpvLXrJhUZnhJmXiKWxsKlHDM8IgEOH4O
         9K9Qfj22db2FEnhydIAu/JPEhUrw+v7+qV7XewDHa8mjuxkVem3Jcfw/mcDWaZYOP1+z
         XKac69bfmW4TAaMBrNRBiegBH6kwy7ddf2clY8cTsR5DaO4Gr8YgiBrr6Z7blz3AzKA9
         pcqSYxox6fmtENbZtOYR36jKf95OS7BlPubF8jwfX2KipfomHtWpvtrkmeDP8Ma6brJm
         pCUuPtw2L61eZa3tilppoY6hyR6EPkFh26rx0KJYrv4E8/nxdHAxrbM3RMA26oEldXey
         XRoA==
X-Forwarded-Encrypted: i=1; AL+hErEaKzUrFDlsjmP5Rpi+lUqoFKHzadPsmQhZMgvkxeM2ubA5v5/J8m4Nb5itGJtJP0gdPP+/BD7H8OSjXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnp7Wl4eq9H1c3sPA8eSj/WhduaIWkx/zyYQ8J1UzN+YCfUeGy
	TjilnyPt6WV9/61DAzT/NxTS13BwuYcrxd9vKFNDwNkq3YPJQ6a5X/WLtXVzienicAHJ/awFfyh
	L3NfwrFCGX95CZ4FcfPPwKl1nDeceNpeEnsioL/QDz3ME5HIxKM89Kv0gPQt99G6cpJ9eP0omHg
	==
X-Gm-Gg: AZFdTZdhuJs6Ssrma69N1cAP0aGrhF8j4fA4ZZWhwaIOtXcwKOvuLJzbTLgoYRugstX
	lnHdjQCspSQpYbkPsljePgaOS27A9Ea5D3ZBeoZjHRZOG96cMMZD4qMYhKvUMfQ/92FDV/vOW13
	5xQoXclNoS32+VSwGl7hji+bkmslg0H2bLQ2Ul/m2si7RAy1stfVEenfb6nvLaxyPqR6wWtZ5yZ
	JiCotBzF5yzBR0z7sdyfdcmA9B6Tr3jkO9Nl13zlV2G2Dx3WOPRElgL7ogquFIO5IBFVzbXjmmQ
	z3YXSw74KHNLaDCLr8Ddwak8k3lUk6/vjQsqDA5NIJ5scH9IlvdpQJo7wv83vcBSdnQ6mmhQQTK
	bL5WdDjuTz6PNBiuCNlPO8gn/z6o/4ciZX/u7QnFwk7k6M5o57LiJEv/12hlGoDcC/89Xjg3rwE
	Gl+VDsUZUaW4EVNJMftAl6UPVe2j8Ky24cRWTJxNMl281W9K04CvtOZpyMelMpb8Lk7mserYv6
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr953038685a.81.1797595079424;
        Fri, 18 Dec 2026 03:57:59 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr953034985a.81.1797595078854;
        Fri, 18 Dec 2026 03:57:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043e122sm2396755e87.76.2026.12.18.03.57.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:57:57 -0800 (PST)
Date: Fri, 18 Dec 2026 13:57:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/11] media: iris: add SC7180 support
Message-ID: <p55h6upgk5v7sxsjhvpfbvhju6ypzjbfibd4anhndhi3geujer@5u4lwxkp4ok6>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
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
In-Reply-To: <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251fc8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=kpI_bFNhS16sppGhzYoA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: f-PDRw_7NXntZGAEKAXlbkCGiHxKUVYG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX/5I/73bWaExb
 GoDpgbxzalgEtJtgbEfTDR6dotmcAQXOD339nA8AOtrO8YF4XjayZNSDc3E5JYFkT11V2M+rrZJ
 DXZwCRaYI6rMksicVxrsd8gfl4Q2foB68XxLs3sVAi6p6NSWDxJprbYFDkH9h3X57JQOEPxQ+qy
 NKqC4zh4Z4XQWtATWL0UsNotY8jFPoNGn2C2n6zQSUNpINlhDdLPC4k4tHQDZOilkykiZR2EGsL
 QsoNaV0S9lMFrdoQ1D6xqoaF12hokzu5U/z2SChnXkInD1zCPrdN3ZfEU05f+aGdoaOPlw7//OU
 ZevkNLfDsyxXiPBnJhsJAAonlREDsi4ESlIh8UdDGme2mjLAVgeRjXw+WC4kDe6rdSWiHV06n5h
 NpJIdemT/M3b6QJqq75wg2HFwYGztfGikzZnnpQ2tPW98n0b6EUkDn0AjIgOestcXIT46PI+0gr
 tYQr1AB0ildaE3gxqMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXz9JaKhC+16+T
 bjvYgxSef4NobTXUJ0dUwyk5WCFzNQgjQcvLD9tGx4oOA5tE8c7xkNu5DNunkv89RFpG/Cgmg0/
 dOUqFkZ44YSBW6RNVi5oHhy0RCKOTew=
X-Proofpoint-GUID: f-PDRw_7NXntZGAEKAXlbkCGiHxKUVYG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

On Fri, Dec 18, 2026 at 12:31:18PM +0100, Konrad Dybcio wrote:
> On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> > The SC7180 (and QCS615, which uses it as a fallback) video core is an
> > AR50, so far handled by the venus driver. Add it to iris: VPU ops for
> > the AR50 register layout, platform data for the HFI 4xx firmware
> > (qcom/venus-5.4/venus.mbn), and booting that firmware without TrustZone,
> > which the trogdor Chromebooks need. Venus stops probing these devices
> > when iris is enabled.
> 
> [...]
> 
> > On SDM845 (RB3, with the DNM patches) the series was tested with both
> > the venus-5.2 firmware (VIDEO.VE.5.2-00023) and a venus-5.4 one
> > (VIDEO.VE.5.4-00064), which the RB3 boots fine. v4l2-compliance passes
> > on both the decoder and the encoder with either firmware:
> 
> If that's any useful, my sdm845 phone uses 5.2:
> 
> QC_IMAGE_VERSION_STRING=VIDEO.VE.5.2-00051-PROD-1

I think only 5.2 is officially supported on SDM845. Using 5.4 was more
of an experiment, mostly because it needs one more quirk
(HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT).

-- 
With best wishes
Dmitry
