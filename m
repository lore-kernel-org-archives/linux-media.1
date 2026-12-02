Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222590;
	b=V3KzroWhhecC9iCDlgu+TbgTK9xSf9GEW7MThvID5QHCN5Hac+QfP1ecRQ8HvCivf93W
	 4q5II37EVWg/0UGu9NiY+oRz/2LRWgTZK8mACTk0Ll+xK1OyMF3NPXxH+eu6+QzXOK4K7
	 300LewNmAxpT0XDigeNtzHo0iuph2EuL7FjhBqLR4hReKagqIHP1t4mvDRiHpsHFgQfUQ
	 iSb0uiTg0886agKJhj7/0i11bGCew7PRfbAzSpekJWcypT2MpViKXk2pXFUlLIxJNgN8Z
	 ztHRRtDO4ZcsiXfj3lsdGKAuVHc0uSUB0lUHleKFo8hA/AfUP2Kd15JmmWOe36CenyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=;
	b=IF2JyxwBI98SbIXSjx2cYD4yRkOCP9Q+Jzumf1l3Qm+cthX3b/6k/2PYyiMJQnnWjwi0
	 LJJs5WuZJSgyxnIGlRAl/jtvRG6yIyrSlCnvkbMi7Wcvm7/MpjbSsPfq0gqWenTCpAxNi
	 LfYSmaUC+srKn2YaMG9Oi/TSbBnqcw98sp4L7/sRoTmEade0+e49812Qs5phdNwZHHfuA
	 gs1OB0sFfT07qYrvZT0p+fHP95xzfEBtVRezZqHLGs5u7aeJMsl52dNC7rMhly1u2BJnT
	 qWPyCUN9tDDTnP6tF4thcHr7tyCc9eoCUiyDNMh3+cWk5slJg/ByRlhbgiHdNoVTXFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpnAe1xe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gghm/XB7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC9C606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 14:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpnAe1xe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gghm/XB7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQF1j1708449
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 14:43:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=; b=bpnAe1xeZsDQ+GmW
	5x7H4li6oUE53J3yTkC6eJozxzFrwLkGvGWXJG7mMA+chez+r5AvUAUsi+WtJpIT
	xKLR/uSAGl1hEVH1Qb0v0Pwe/dfTBG2GSFCwYZovewTIDjPnzT+nmcuGuPnD2Eme
	B50K2p1uP6Whz8wN2RK4veoNhlWcBT4edfGCg9G5C2vrdtyIZlo65CbW+bz9KGUw
	2oBf3I5PrkfD5I4J7CRw6eo7pxYA4FgK/CzvfBgrfMw7GBsJ1LdicS7D/qOGtnku
	w2P9DFBFE6YjrvAhb2t6NaSaaOwmN1uCblXBnQUD+93Q62kR0qjymH3pKgy79QHE
	bVxiaQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamykg5hm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 14:43:08 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921246186bfso256677256d6.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 06:43:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222588; cv=none;
        d=google.com; s=arc-20260327;
        b=A+TFzVNxRetJcUqxFSexnYfjOxxvdjNeUZU1XxdwPhtuN9WnQmlj9zh02YMpeUZTp0
         wVbL1s3eRh/J22wSg66ij8I+f6NWL2jEN7lVBrhUOFbaDD9v31EaIyC+bnmgOj14wdGi
         1RSyrJsAsasb7eX9kQ6EA8cjpDDgsoTH/NK87I/aHCQ1YCqu2ghxjMKtDV7StRzvmp7B
         NeUIW+kr/Cxkeh9FldBV+lxXkDHZ/fZiF/85U0aQBh0ecy0QhYWQ4am1q5BLmAfq/UcP
         koz7L3iSjr3mGoiZwaE85IphUynItmxaFI5XicZKM70cFBH/UqBSZMDckgHBWmCvnV0D
         JtHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=;
        fh=MCg4BGMGQ+3o9ELfKGJ1xKKj+M41drC6TCFmvv50o20=;
        b=b8uwOymKDE505uawRZYWhgCwKJKzc9ipU4ixa3mw+dp865i7iO3NbOzUEW+C7TzLiX
         WQLA3g4Fv2IoCHknp+twP4Jh2S8SBhuO8vNTJ4uFNLS1TPpR7VnO0QBMIWOSjZCdZwId
         FJOz84o/r1BOP/XP9Y00+xMalzlEOQP3DqP/sJtlT2Hd3TVAjxUGr4wzAir2Kpi8fQ/C
         +Chbj9BQZ+BfeM8jzSgO2K/L6gguUbQB55Hym6fWStBo2h0IjAdVuoKbIgVysXk4kcUI
         3Aun9giSrUg/ZHeefvqP9kV+i8lFktWN6hVxjiYfM/kJHln4NlqxHvtgy3NfYj8WkQT6
         OniQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222588; x=1796827388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=;
        b=Gghm/XB7eO2OY+EFt5XHLLgFloZvvn2F5L1Kj+AFQi9Wfef1T4bIFYRl0u2wvik8kz
         2IdvPNuxC3QD2wk+SJAMnyZyUMs2z/ZOCOriDL0N4mFjOmHKRiUvLZ/l63kAlYSfmKs7
         arGwOG4eSjnZp1CsiT/vw9qM5KR/q5fqggL/y/pfVhI9D5dHyp8QKXQh3J1Z9OQZbVuV
         dUup2H+u11Mzi9mmhKnUlRHzlmgGpk8XM9H33gpRlV/qaqhNs9nCmS/dzpfvU6Lj3IqR
         JvciVWJu4oiB1xGYTZBqCwJZEASLDjDYeH85h6sgWRvreRopbR/qNqxTA3M3hHNocDz0
         13nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222588; x=1796827388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=;
        b=EAMwV1J51f7JL+n2C5CZLmIewVVg+XohuYul8CkYzg/KBBHYCk4hC9xjus8D6agZEf
         mwhrKNYYFYQjhQ/sLXw/ysWzr2IUh2N33mlf70qpD/9uBwRfPUj+/IUtn99wtluaseFv
         0AdLRaQ3RpjMG0Pir3CVqYotaAFWO4Rof6SuL7ZTJKdW5++H1p1HdesdskfNNZUzZmvU
         ESjiSxC8NkOrlLDxATAKm64dZBWHrFUToT+EP6lT/WyDIOyLQLzdeVzCi2qFViU51Im8
         KyqJ2WhQqlTCchvaJrRSp99+TMh0ynZapWo8MWw5BncK76IbIDkcPw8FZKG93gRloFCJ
         mn5Q==
X-Forwarded-Encrypted: i=1; AL+hErFAQ/jQQgkAys4VZA/74K5EikRLrcTQ89D2wn7dH+9IyOMw8+dCj3+QDZ6JKLrG/tXV1jT8l/ZmTKj9CQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gNxzRn5gNL1j9MwyP7OhWivBi+N75qLWXsZdHbYqR+idWoQHj
	Mz3PzKC1d56wjJxxenejDDLGkAJC+pt4cpyx/OM0aKSkm5Ebi80EI5gbIcrPJ09bicGjmZ0rxxw
	lbR925P8Wz1NvXRvPiUqTTOyqNyCa4iJNY3idvoMMuVZJOEOFC7kJ8hjzyHjiKPBvQ8rmGyoYJB
	UtoVaD/I71VUAmf6Nv36fvUoSBf4KsJa+kalmQIZTS
X-Gm-Gg: AZFdTZeniDhjD9lkMYIyK4tkfH/qHYElpRrhUx9Bpr4HrzsViHxJ43DpeQS7cedO0Lb
	bCc72EC4HKMDo4s1+36XrAdkTBfzmYdBIkn70m/ta74tmHx9MGP7A3czF081b6V+zaWxtxWmCp6
	uoQ7cfSkBq7niFaqES5kwJb2tRgMyGq0ADO1l6FkRhw21Vb0Z8vV7hfr/zM0rL3XYhh7KP/sBy9
	G42i4DgxqapO8SB5mg4zjBKK461oirBVNjz/U8wfgVmCUgPaqYVerCOxip2GYv9+Rmznd3KNEI=
X-Received: by 2002:a05:620a:4408:b0:945:d852:1618 with SMTP id af79cd13be357-949bab14280mr7459872685a.70.1796222588017;
        Wed, 02 Dec 2026 06:43:08 -0800 (PST)
X-Received: by 2002:a05:620a:4408:b0:945:d852:1618 with SMTP id
 af79cd13be357-949bab14280mr7459866485a.70.1796222587217; Wed, 02 Dec 2026
 06:43:07 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-7-e4b6ad98ce9c@oss.qualcomm.com> <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
 <CAFEp6-0r_Q8c2neRF6=ttA94xwNR_HD27jctX5-yGFpS9Zx1rQ@mail.gmail.com> <804c1f0b-35cd-4a82-b67c-8c6397db8ab8@oss.qualcomm.com>
In-Reply-To: <804c1f0b-35cd-4a82-b67c-8c6397db8ab8@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:42:56 +0100
X-Gm-Features: Aa3M54qJEVF1lS-TIEgHaZa8vXIL8H2GX_h4_qOyp9pUwqrUnzUvFO7uMOhMNDM
Message-ID: <CAFEp6-1KO0XNic92xqVmgorw45MprqSDD6bBN-+W3ZTY_wL-EA@mail.gmail.com>
Subject: Re: [PATCH v3 7/8] media: qcom: camss: Timestamp buffers at start of frame
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXyfxau3Wl/tnU
 IVMLcJqV3byvwqEJTHZGm5kCbVildZBtRhqky4cVGTC3u38AhYs78UJk6LBshK/ANdKf5Y6toYV
 3OmN5N92ZWsJy/qgpTygEXGJqq3UWTc=
X-Proofpoint-ORIG-GUID: 8Li2POlM4_rwnSpXzMZ-HRYLzHaHreLL
X-Authority-Analysis: v=2.4 cv=R7WWitRX c=1 sm=1 tr=0 ts=6b102e7c cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=GDF0doifCFUwQklwMc0A:9
 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXw8NZWe174VzD
 5Cru/9JLwPFtmmanoAN0Zs+n0/egkWQ3vIOMCMTqlOpwnlY6eNSfjAvGEhAKZdkgwLLFClXbDOa
 EgaaizmeUPQ6jJdLOap3E2moikc31z0toDmT9DSUFArPN+zKAuy4ilVo0poenoed367KS9RBKgL
 P8kXlxuvtscmH7CCgV4065T+nnqiyOvmzAneIyWag4fruR3cO6NRP5JKd8iYBM3GQ9nLGY3KR7f
 LIFWE/4LrjQ1nyl2MqFJhDCQFNwy82YAKMpWjkTgdSKWx5rO8F1jp8BHq26CJUpr3WcYG//IhL8
 F9jT77dYB5LEeB/8Pq4jYLEJe9hwnIoJcpPPJAUYibivstrYIRT6RIfSH4muazkJznSGg743B+6
 EInE1vRp7N+yRxXnE133yTlpXdSD9Utig7gp2yBkg+9iqPPX29ZdYvUDAOcj1naKrL/3lQkmhkZ
 M6reFDEjm5ZGCzaw5tg==
X-Proofpoint-GUID: 8Li2POlM4_rwnSpXzMZ-HRYLzHaHreLL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On Tue, Dec 1, 2026 at 4:39=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/1/2026 4:41 PM, Loic Poulain wrote:
> > On Tue, Dec 1, 2026 at 12:53=E2=80=AFPM Gjorgji Rosikopulos (Consultant=
)
> > <gjorgji.rosikopulos@oss.qualcomm.com> wrote:
> >>
> >> Hi Loic,
> >>
> >> On 11/27/2026 6:11 PM, Loic Poulain wrote:
> >>> Buffers are stamped from the write master done interrupt, once the fr=
ame
> >>> has been written out to memory, while V4L2 defines vb2_buf.timestamp =
as
> >>> the time the first data byte was captured. Use the SOF time the CSID
> >>> already computes instead, handed to the VFE the same way as the SOF
> >>> sequence number. Hardware without SOF tracking keeps using the buf do=
ne
> >>> time.
> >>>
> >>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> >>> ---
> >>>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 7 +++++--
> >>>  drivers/media/platform/qcom/camss/camss-vfe.c     | 8 ++++++--
> >>>  drivers/media/platform/qcom/camss/camss-vfe.h     | 1 +
> >>>  3 files changed, 12 insertions(+), 4 deletions(-)
> >>>
> >>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/driv=
ers/media/platform/qcom/camss/camss-vfe-17x.c
> >>> index 4972d3ab65078387735ef2e853bf1c9c3d82baee..6b8df1f6e2a731ccd0e73=
9edaa82221c18203f74 100644
> >>> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> >>> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> >>> @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vf=
e, u8 wm)
> >>>       struct vfe_output *output;
> >>>       unsigned long flags;
> >>>       u32 index;
> >>> -     u64 ts =3D ktime_get_ns();
> >>>
> >>>       spin_lock_irqsave(&vfe->output_lock, flags);
> >>>
> >>> @@ -490,7 +489,11 @@ static void vfe_isr_wm_done(struct vfe_device *v=
fe, u8 wm)
> >>>               goto out_unlock;
> >>>       }
> >>>
> >>> -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> >>> +     if (line->sof_ts)
> >>> +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line-=
>sof_ts);
> >>> +     else
> >>> +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> >>
> >> I am not sure that this correct thing to do. WM done can be received
> >> after the next SOF in pixel path. I think that i have commented this f=
or the sof_seq as well.
> >> The proper way is during SOF or RUP or EPOC to check what is the curre=
nt active
> >> buffer (which is filled) and fill the sequence and timestamp there.
> >
> > Probably yes, The assumption here is that, under normal operation,
> > WM_DONE is received before the next SOF, so the SOF timestamp stored
> > by CSID still corresponds to the frame being completed. If that
> > assumption does not hold, then we likely have a more fundamental
> > scheduling or throughput issue.
>
> I am afraid it is not scheduling or throughput issue, it depends
> on vertical blanking of the sensor and output size of the IFE (IFE
> has some delay because of the line-buffers). So there is no guarantee
> that you will receive them always in same order.
>
> >
> > That said, I agree that explicitly associating the timestamp with the
> > active buffer would be more robust and would avoid relying on this
> > timing assumption.
> >
> > Now, the question is to find a reliable way to identify the currently
> > active/filling buffer from these events (SOF).
> >
> > For example in the sequence you describe we have:
> > SOF0 SOF1 WM_DONE SOF2 WM_DONE SOF3...
> >
> > When processing SOF1, which buffer should be associated with that
> > timestamp? Is SOF1 received because frame/buffer 0 was dropped, or
> > because it already corresponds to buffer 1?
> >
> > We would need a reliable way to determine which future WM_DONE event
> > should be associated with a given SOF event before we can safely move
> > the timestamping logic there. Otherwise, we may simply be moving the
> > same ambiguity from WM_DONE to SOF.
>
> In the ife implementation posted we have used the:
>
> bus_wr_addr_status_0 which contains the
> last consumed address and can be read after buf_done.
>
> bus_wr_addr_status_3 which contains the
> Current buffer address which is filled.
>
> With those two you can make association of the buffer
> filled during the events.
>
> Even further you can monitor what is the hw fifo position
> in respect to the sw queue and keep them in sync if some
> big delay happens during the irq handling.

Ok agree, we can handle that by having the VFE line register for the
CSID SOF event and tag the buffer the write master is currently
filling.
Can we do it as a follow-up though? This series aligns the timestamp
with what is already done for the sequence number, and the per-buffer
association can come on top, especially with the vfe/ife/line upcoming
restructuring.


>
> ~Gjorgji
>
> >
> > Regards,
> > Loic
> >
> >
> >>
> >> ~Gjorgji
> >>
> >>
> >>> +
> >>>       if (line->sof_seq)
> >>>               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >>>       else
> >>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/=
media/platform/qcom/camss/camss-vfe.c
> >>> index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..ab4edb14ed7486724f12f=
bd024e0600d70f8355d 100644
> >>> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> >>> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> >>> @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >>>       struct vfe_output *output;
> >>>       unsigned long flags;
> >>>       u32 index;
> >>> -     u64 ts =3D ktime_get_ns();
> >>>
> >>>       spin_lock_irqsave(&vfe->output_lock, flags);
> >>>
> >>> @@ -474,7 +473,11 @@ void vfe_buf_done(struct vfe_device *vfe, int wm=
)
> >>>               goto out_unlock;
> >>>       }
> >>>
> >>> -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> >>> +     if (line->sof_ts)
> >>> +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line-=
>sof_ts);
> >>> +     else
> >>> +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> >>> +
> >>>       if (line->sof_seq)
> >>>               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >>>       else
> >>> @@ -532,6 +535,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >>>
> >>>       csid_pad =3D media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD=
_SINK]);
> >>>       line->sof_seq =3D csid_get_sof_seq(csid_pad);
> >>> +     line->sof_ts =3D csid_get_sof_ts(csid_pad);
> >>>
> >>>       spin_lock_irqsave(&vfe->output_lock, flags);
> >>>
> >>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/=
media/platform/qcom/camss/camss-vfe.h
> >>> index c37526caf9a6fc052c3f4ab4215e635167f6da95..8eda4592257169d04027a=
9a3c45233ac937eecae 100644
> >>> --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> >>> +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> >>> @@ -95,6 +95,7 @@ struct vfe_line {
> >>>       const struct camss_format_info *formats;
> >>>       unsigned int nformats;
> >>>       atomic_t *sof_seq;
> >>> +     atomic64_t *sof_ts;
> >>>  };
> >>>
> >>>  struct vfe_device;
> >>>
> >>
>
