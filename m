Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240350;
	b=IQv35QKwsFRXPIDfaWBgJ9bAVYdRI2GSLBd0HVetgQuYcHbp8gYrr1QvNEHFOJwqFyLN
	 TIO2ZwV8Ip1+xZzuyHxvbLkqhYoQ5p3H8siOUzyul8K6BxjZk8V1COcawFjPqlP6Z6g8b
	 YiBHGt10Vi6z1iQ9VZroOFeF1yFfndKEwdY76SY9Qt058PGQyPh0oXpnoP0ooTuCsCE1V
	 mxarByQEb19p8leMdpndiyWkd9/8yfSPmNbGiR9YWUR+ohYZlS2Tn3Y+Q71I8Qoff1Mxx
	 5TSdz+GE23CAwYI06A98eK6tM3RwRSl+L46yspssoIYZuiHuUFXC/7lqO3J7t0fbXTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
	b=x3M+vP7PdtSB/j1BRpPpnsSb4TeBXnv02GGN79mw0EnLVJld9AfEP4LqJAeRKC5rwp/a
	 jUJZnuZUtVTQH3/SnVMeaUoycXjaeTDM8QtYZyrlpgOyY5PMZD63iItrRIoayIuLYXppy
	 sV0g7pEqJa8FLW6aKOuY3PWnCUN0eARovSM9aD5B5MOUGYCianvJxCfXYSc5OcH6gF65R
	 uqR555JKfrjD77ssN8+YpH950OPUmySkBQR8PuG4kRXMyal2v8RDTC/nb3TQGOEYUmfwd
	 ww2o6r4h37pz95fayHN/h0dZULGp9iavJQ+zVdXo6jpC0jHvfzTRfpFKSBet0RIGD9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0BB++mQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QjdmoQh8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C350C606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C350C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0BB++mQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QjdmoQh8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VF6b2832277
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=; b=b0BB++mQIOE4VHUL
	2lQmozicbamjX2pKq72jPvtvZAto/m33yT8484BlIoDrWnOj067Pwk+Y1E/1DHC5
	gvZy5JXVXZLhkadq9+32GYeUhYcBokFtY9zkVkH6E7e80/oaRMuXWJSOdgAPgGRB
	d+4hzFpXvPQHs8pzNdIxV1aWmJjTzgedFu9Ub7yIKCE7CIQGPSxPzkit4bQoFYjU
	i+M6nruvFYt9zDMEPybOtiJ86PGnHzS1j1jIGENO/Fs3z3YoNG228ucbQuxRzaME
	keHdBqaf04adnBE7SeGF81Xq0w+WjphCRQXWYZh5eNYqQidBYCYTXjoeuEZ9OpUV
	8wPawA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrn9kw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 09:25:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b0b5cdadfso292016385a.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 01:25:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797240348; cv=none;
        d=google.com; s=arc-20260327;
        b=dmQISCSqzeT0U1yFJ6NpgM8GlRd0d+8b7Btge0UyR5vab0bgsoHn9IKLwNlfruzMSt
         8dMCEZl3b8eD8U0bBweGujNMEHlgIMNwLDxL+ZWwiOlcqanwnn7aGcXf4Ffyh8Ypwk6x
         Wi8KlwoLKg5HbYKIt+uRMsSTzd5oA1y2XE1Q3FxTrASPXzMmiQG/kARk87Dcl2ddLHs6
         W6T3ai0La2Ri37d5NkgHpHmDLRsbXKdzoFXsjQRSW+vOC8uyWgV1jcAv/nJNoqwbwW5H
         aQk0iUX6d676zODReGkqGaho7plb8kwhUHEP1kkiGoud0jbRTPxfQ1Alo1ELlN2i5e2C
         ZNLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        fh=XQ1OCoGWeC9CxivPOlN8sTs/Nw6AsfqL3ZK+d7y75HE=;
        b=qIXB5F1klbs5QKJqsqFY/zXNCGhFtTt6w/KTpTmHG1bDiFwezON8Yj8yV3YgeA8l6w
         GnD7v5h7ZdRIK+Yt/ebydDCvIoGPnxYZjE/snwWHiA0nAx9HaucKfgNsBcD7/JKHRjXM
         WTWyUv1IWrAdc8b4B0W4YVJlLA9yTep4+hxlevq/JQrukT87pUrcDzej704O8dAAqVQk
         t3h0/N2um/ewQsLkIvQG3jOOqHLOuYQjN5WKupvUwufLeMNK1QaOCP5TuBYKz+rvFEi9
         XMYL7SXDi/rTEqp4JvcV0H2Krb6vXFT6AUFe3oIy93Leeb0RVp3TRC3E2t2paqhopo79
         JK5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797240348; x=1797845148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        b=QjdmoQh8l2q46Mf9td4mmAobtxYiy9W1BPEFbsXXOdpHJzYc+NxwIaxkncHrlz01ty
         Pl9jJkYR85Au6atFjKEb0v8rPcCNG1sp4ZXQT5QKKjtpzw7otWV8pTQJhWS+GYXWw4Zp
         Y45pfRQuKZCnnmGQxUNzntZo4pflkQi8teSnDDYYL0N4CiDt6rZUe5VwTZI5TB467983
         aWCLx0iESMbMOOL8L/RYE2zApBQDjclIzn/VSgJpX8/pgj4cWlLbyoH4qXwC6BYsJb9A
         NDyLEW8FcYLSGeDbc6ylpANwjdtxItQvhVUemnXeQ1GLOXD5BVxjXE/yVcCsSQaX5FXM
         t3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240348; x=1797845148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        b=KOgCSRPdyDokMQrcl5kZRu7a55/4lg8GOIdF+qHVOUBHBfh2/O+gOUDxym0zC4Dzph
         6eXuW4chYCFXsuhB4DCXoLR5kkP4n4GjL2lstoWMah+96arhGJ8DKW08pKfGrP4Kak+1
         MpssF6eM/4l0Yq/4HHICKqSROzGnsNkwszx4zFtOcONsRZ8p66rRNBpTJ+7MO16Fi6iy
         vFE3+aC+u/CTcz7/q5+hOmLI2Yw9wPhpcavkWof7/GMHuZxksav1z/SAnvWLY0l/nSXw
         8Tv4aTMk2hz3h/YyASZKewsPK05bOVlDV0tLJMttEoT89y0DH99yfhW/6uYj3euzVNSH
         f9sA==
X-Forwarded-Encrypted: i=1; AL+hErHM/osYhuspxAABuhrmX6C2K1sDdyJQSg6ptw1ZopbGp+pJnD9Pe9pnkb2BD62qcM+UBP5CXhY/Hupwlw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9kuXyUz3bAOB+bkQWbfI8lsBVSR/AF81sINT1Zp/z/J4vp0hvP
	6RvMqGxiIuaf/gusRasyEGIVpUFChwnPMZYbYR14wgiHPGG8ICnjlV7xEC0z9UsE0waFFe34lN8
	Sl6FI62pgeEUg/1P4jiv8XirYKlrO/8Cq7cDkf94EhD27DB+IOsvcSVTPl5Je/DHIOCw55yvL84
	Xe0R7j7umT02s5bj6VlGwQK6RRmplBi32lqYW0x0x2
X-Gm-Gg: AZFdTZfM1SA1zBS36hFE2JmUu1CzpdyQkMTNNFo5ks5zvWMgn216ac0N8JAJmYhePwI
	GHC6CT2RV+F/CDWNc6L9JhS5fnxONZrRKMM/Nxiuc3pwyJPXI6J0nyh9v61x5TvmlT1nkdXv9Fi
	zwk+UbhUmV+gkah29K8ZoTvwfYEvHuz0Xcsj4Vyhd0Ick5/Ld2q3j4qAHChL/f7FxhCzt7l1yxA
	UDEKoSoKcmkN2Psl6W9KvsMK08wkeefrsSOcgoQVPRvJa2Zl3OItmgQG/yQN6bKEGxLXms+W4hX
	Y5+AXCMQkzN27tA8OpJWE4lGOQLl7cnk7aJ+AjM=
X-Received: by 2002:a05:620a:25cf:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94af85e8966mr1293367685a.24.1797240347930;
        Mon, 14 Dec 2026 01:25:47 -0800 (PST)
X-Received: by 2002:a05:620a:25cf:b0:93c:d209:4ea1 with SMTP id
 af79cd13be357-94af85e8966mr1293365185a.24.1797240347565; Mon, 14 Dec 2026
 01:25:47 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org> <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
In-Reply-To: <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:25:34 +0100
X-Gm-Features: Aa3M54p_5oemJc7LuCpMMvBYHkhUDTGPlmdVgXrhn7APxKQP6AqaejzRKzMt7zw
Message-ID: <CAFEp6-0HK3VXQp2BFNQsYXyJKyRf5Rbjz6k4Oe5+VLr2+X4now@mail.gmail.com>
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: bod@kernel.org, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        David Heidelberg <david@ixit.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX37Um+ys2oozU
 pdLT0xmIhz4YRyEJDy/9oNIqcILFuAuQPXsL3p3AdRRnpX7zHon+RnimuaYAPzCHFk71YJtU0mr
 GZRA3APEA+HsFg2mbMjeHAfAWjq3TiwbbpeDJkCSc49PSsSfk4q/sr8Kt4raAKo3CZIb4FIny6T
 Ya9P6xA0nwjZpZeZU+KlGSTGeoJJlLbYwmxpyu+4J9TXOET+sYQsYL4bYjbe5K3Sw1H8fbRKvgA
 GiGhTXCPOIvsP690n+Vp1vHV/nMFOyTljnjpeVsE9sCZLf0YzCzy5OlJkK7xieT19th97dXJX50
 FM33HVIxvhwJocSYsaPl2y0sWGS+hDPvhsREkpPWykls2t3N3bA0qnAeUg0CiMLJ2cLp7sik92A
 GEIujNfpYnO572baF1iAqwv3wMhi940yPefhdPot4m3R9VyR8tQEEPF5RZIBCjLsJbQnga7XD8o
 yIZEJfioRG0ygto8OCw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1fb61c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=HtVphOfzkCW6XcmvQmYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 2Iha3khLUhJG41x5N4T5Er6p919bWadj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX8cWavKLhPTHg
 DaXAvbWdzd+adiw4TiNa6Gqg3NZQb5FA63d0mcvvOvHcAgzG3RB5vWxui9gVWqKuYAEA1Ly9L5X
 GALoAhrmROs73JmeAzfScJ2f9G8/P3Y=
X-Proofpoint-ORIG-GUID: 2Iha3khLUhJG41x5N4T5Er6p919bWadj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037

Hi Konrad,

On Mon, Dec 14, 2026 at 10:03=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/13/26 6:11 PM, bod@kernel.org wrote:
> > From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> >
> > A previous commit moved all of CAMSS buffers to use contiguous buffers.
> > This was done because on systems without IOMMU we need to guarantee tha=
t
> > addresses supplied to the upstream writing bus-master are physically
> > contiguous.
>
> https://lore.kernel.org/linux-arm-msm/2c31e18b-18a6-48f5-b892-b343f47907a=
7@oss.qualcomm.com/
>
> I would still like to get an answer here.. it smells fishy that we
> would have ever needed the cont buffer support in the first place

Because the CAMSS write engine is programmed with a single base address,
so each buffer must be one contiguous DMA range, with or without an
IOMMU. The hardware has no scatter-gather support builtin.

vb2_dma_contig_memops is normally exactly what we need, it guarantees
one contiguous DMA range and leaves the physical layout to the DMA/IOMMU
layer (physically contiguous without an IOMMU, IOVA-contiguous with one).
vb2 allocator sits above that layer, so the driver should just state its
requirement, a contiguous DMA range, and not care how it is met.

Regards,
Loic
