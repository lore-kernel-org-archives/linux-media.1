Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796987551;
	b=UyL3K0XYnYtK2sFIlLegePYXLh+jLhGzQ25jVle277Ijbzhs95IWW9a+/9uDGqQQG6Zh
	 2v2OJxZQwcss0nPC1TPeC1zlTpqaTvD6ivblJP83rD+ngCfdZ929R0eE5x082xqx5HA/t
	 xj78pc+WGHouvZqHVSGS3rVVFrrEaDdvtc0TD7jywYCSjsucqg4Y6HaKJEMwtMx7yetgs
	 /5ZnVsd09EKpZ3nROb8W/a2CxyARi37ri73eAuw1dSf1VJbfqbPAxzWzrjXtzHZEzW5oC
	 /kfQPwcFinW9Ot7H2Re6UIAW+MeYe6uC0sc7YH2+kSDEPJt/ULbNTSxjUWor4vGDcrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=;
	b=X2Kno/Xkp7J76oohIJQRmiMceetyql1UdZbCDWxx2sJFr2Yxsp5Fz8dLzkL8Bt45hVeu
	 mkH7X/38zUOdx5l/EUS651u0uQxI89bE7l7AgA2wVxx6N+niD5sc7jTVXaa2O+q+ztVIz
	 7xAG7VFp3HaQuqXbkSgHDicBCNFp7I39uAayi278rqyyOEC94t7uaXONBUlc6C4CJcb8L
	 pv1mdoRpKA9ReYfFzoo7nhDNgSstH4RIrgfW9n5rIZy8H9EcLPbTixbaJbrw99Y4/Oe9f
	 TI3WmEA+tPC5yEtwjAeHfwDIDitAsPfu9eb0NQBn6vbLl4Vy0Sw7rQF499thPI5D5bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjKJM2ll;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1tmM7xx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E495606A325
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 11:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E495606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjKJM2ll;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1tmM7xx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5Cg1483862
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 11:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=; b=XjKJM2llumaH3vVl
	H+5kOvDaA3XHjpx4q3DN1Ax6y9lRSd7rQhGBbE/OzyMpgG2MvTMLNwzZAOB8/B2b
	lZk131nLMFIS89zjV57MnTt6JalugZkjXXyTwzTp0ZNrj6szXnLDA+Qkkna+7jY7
	BzyyfIg8VaGnCIgKKLD0uH8UOw6bb0Te4ZQ0YObVD/4RZHEexnsJ6Z5hH6gwy6p+
	3UnNwov/i+c47gPwMMHR81vgR/1f3WTUHdAVd8cpm91V4rDXcAaEPliHj+IV7wy6
	VFM9Vrvxwetqp8NiLk0mW6MuOiyN4HTbiLWUdOBtVHqJXnwpP8PtgscxrVkh5xmz
	Pqn7ew==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukh17t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 11:12:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94960131b4eso164991685a.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 03:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796987548; cv=none;
        d=google.com; s=arc-20260327;
        b=Bqu8HjFI4KEgfhQp/6lYBFNP13HrETNu/ghw9IymbdyvFXNzgVD7OUbdtVgVwS5ZDC
         9NR97hjNm1VsgYjfYL2Q7zvY0iHNq/tRHdcSWUxo+Etc36lpcuKduL/5Ou0o2epyk2nV
         n7quXG/OSwiLN/hhSTJT0OeYlasDJ8c3fhkyilLA+zAp0XkacbkoPkQAkee6FpmJ80wX
         Bu5lY/WQ1kYi1foAJ2MaABZCpoFvTNlWYhJpdseldyVZu+i76yNco7mDJUq58nNtm1qv
         rSGvCInjOOmgmNmI3gtL2lYyuOADoFeJScpxuNSmwc9oD9c/SC2st7hrYHQW+2PxQCs9
         IBjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=;
        fh=9R+pTyyKFaTTz6T6WtdMLnMm7HWBFFKhHSZH3qm/Qn8=;
        b=MFZNPLzndjlUlT7UtY99ifU0xr4K3xXbNfGXUATgtK31omJE9KC3x9iwaz6vfcjJBP
         htUHb1gbPasJF65DX6eSDv66WMSaIHAOyUdN7VV5eeeG/Tve69Kjlbw7yf1eue9JGrll
         Z6pHcDa7yjxVt4JpMndM2kcC5KctusYgFD41bmKG+t5LnPlVeyd7A9HTbohOl2O/RDY6
         KpnlHbolXyLRMk8OuluuYfF23ajLE4sCpZYZHnY+X78yXIAnV/cPE/1u/j7/spToHrDI
         5C/0qFJ0gv4Jc+O46NpjHAmlDbj2Yx3RjDIlHUBhZ/l8rdaoUZyj9dO1ay0/A7cG/Nt4
         qClw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987548; x=1797592348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=;
        b=W1tmM7xxjP+a9bW6l9cP/xf/QfvlijZtyvWkeMsFoCvdsODDrqyEam3+wFrefYMfCK
         gJcsqiLfrR6eJpzGakjM1HCQcWBLkFL+1weS00cygFsAh9HUZ3ZT5ptaA0pG9L3Eis1J
         FvcY/3iNs9jbipSVi/1qW6m1G0NTdOWm26LSKExwCHI7Xqbg1NYoYWvLjFqWHiXYaWpd
         l+075ec7H9jybaoMrES37+khay6sWTvyCop64fLoc1uo668UGlgAeG8fkoN6WefXk3up
         DM9Krwj3qekmMAlUCy0bZumY/mTxTzEE/LLzROQ59mqvWf0IJFybH4FCovMmmdwd+7IX
         VbLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987548; x=1797592348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=;
        b=K7+ciWxavvHmhD669db4HzJm+PXbHiPQbfhSzqZ5502NTIy7HG727pI/udtmJOW+fj
         MTI3ikggF1ebjnhbygB/z1nJKKzx6+UMnqmDGkpPc/5kqYwH+SecxcAp6fGdLe8+elk/
         OyQKf/KgBCrx5bRqZYWtkOyRYkzvNGRkKTc8b+LqX2qPx1PFZikZXJUJDcAOmpgL/BQK
         4MCiYDppSA2oklXMCH1NScVdiXORXymlT4vMLcAOWKTsG6IRwZurXdAtmX4fJhrnW/qk
         +CBRHTizl8bAmNWiEx3ZVVwox7YvXGy/0e48xfh8Dz080hfmBnFzwpnC/AyyIjpPX0YN
         BMpw==
X-Forwarded-Encrypted: i=1; AL+hErEkeVfgBOPcfP+vuQhjFreRZwBjfY6I6MGEETDwXDEFP8DC/M329IqVI/nfKQD1QKUa9C2ZkafqEp/bww==@vger.kernel.org
X-Gm-Message-State: APuU4Z9srG+Zar0nuFUAgsKkKC+3q9/45PTnIvIMfag2boPY7+iZY3d6
	JetavbpZgu0WdOVpUJOMsn1Ttz7JAWIise3q1hLpB9snmvu68/NxamD0UaHII6P9nZd5anDKzUs
	TGLMfUpVfYEyBj8sInw0f6d0FejT5kLbanVpBIzqEPAUcwlCtun4Zo9Pn5CTA0O5749j3N3JY5O
	PdkucvgOWxI4XPnWKFEBZprMl65+w8a5GL21jmrDyjB+GYIdQ/2n8=
X-Gm-Gg: AZFdTZetSIiPILBoPsOrlvGtAiK4CFKBsmqQS1/vDAPXsIS+uxZ7Y4SCIcu2aL7uyA+
	IoLc6ZAKlLAQwY7f4pbA3uDwDAXrM//zGjY8qHmRFL8xvvANHc72VGTDoVab64629N7c/5ulYpW
	P2IpcFO+5DMSwwJY7+yzcImWwehzSEXsqb1Sjnf61aEY67Q/n2IihJrAU2v3gsyQQWtF9URkBi+
	vDJXT9EAEfwt3kwpI5Sl6DIry0cyoEi8joMPq9yZH8LeTPpuFmGFr4HFuVl6qHYIMIxwljNm/WK
	ZNx7VbWyrQ==
X-Received: by 2002:a05:620a:3912:b0:949:a690:e658 with SMTP id af79cd13be357-94ae6e7c57amr290177085a.77.1796987548198;
        Fri, 11 Dec 2026 03:12:28 -0800 (PST)
X-Received: by 2002:a05:620a:3912:b0:949:a690:e658 with SMTP id
 af79cd13be357-94ae6e7c57amr290171885a.77.1796987547453; Fri, 11 Dec 2026
 03:12:27 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com> <f52fd5c0-1a76-4147-8ba0-e51331c321a3@linaro.org>
In-Reply-To: <f52fd5c0-1a76-4147-8ba0-e51331c321a3@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:12:16 +0100
X-Gm-Features: Aa3M54r5bGBB01YascUNhcfrF9wK-y7zslsObQyuxriIRvv6VpSd-FZK1eLgF9Y
Message-ID: <CAFEp6-3kcR6RhjrFXRP522vmC1AkX9ACGJHxqkM+GMuu5RXCBw@mail.gmail.com>
Subject: Re: [PATCH v4 02/14] media: qcom: camss: csid: Add an operation to
 read the SOF timestamp
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Ssj8EJGG2OCFJ7LR8E63MgvYJJUce8FJ
X-Proofpoint-ORIG-GUID: Ssj8EJGG2OCFJ7LR8E63MgvYJJUce8FJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX9fBvmY+po4nl
 dSLjrQQg31+LniYrx+aZkR1sbNLuLWjDw4M8MqVl5q2s4OCJovatrRU1OpYmUuE8MCqKyQTAtj0
 g8/3nYST25Oszkde5qPHAzt1i4/VHw6IqUCOuLZY8AwJStRiXD+UpEYzL9kjPBdpZ/8VLrE3FXW
 cx9FKoTU64AbIA3OHSHCHc5bk5UnOe4q6+Tz1DHkmkrtN+PWuhBgXn6TFqAm2Kcd8Cu0XETfmYb
 4gcQipDjnOPg3fE46Uh1+DckqfSwMqojrO66KpchkosKgDjWhvGtSuuBxw1Wyh5CdgJQXraUXEM
 e/DH0+mGe9mMm/KGPU8Yll48lpqz0yCbZma+JZqfQZs75Lwn6fPVf/L9fgPGjQpIRi47CUn5tJw
 wwNZ7Gk4ZY++qZoIzua1/gXYmS8tPh1rIfN2uz37ZuhV/6ms3tLNpGVdkNn5nsM9FzPdQPgpq9K
 3a3QVp7jEJdqL8mnjTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX16pRavLa7Jko
 H2tzKiqem35lF5BAUaa12jfWXxee8WqRwxz5lAkLHHdMelWPQ4yYefRz8AhIu2HsMkgRtXQTuSQ
 WAbMaEUTX4BEe12NG8WEo9vdlcoSZps=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bda9d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=n8IlR8rfZ27013JM:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=HVAFQUdU2PzGIC5IQJQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

Hi Bryan,

On Thu, Dec 10, 2026 at 11:22=E2=80=AFPM Bryan O'Donoghue
<bryan.odonoghue@linaro.org> wrote:
>
> On 03/12/2026 16:53, Loic Poulain wrote:
> > Modern CSID revisions latch the global timestamp counter at SOF. That
> > counter is the ARM architected counter, so correlating it with
> > CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
> > into the time the frame actually started, rather than the time the
> > interrupt handler ran.
> >
> > Add a hardware operation returning that counter value and do the
> > correlation in one place, leaving a CSID revision with nothing to do bu=
t
> > read its own registers. Keep the result for the frame being captured so
> > a consumer can pick it up the same way it already picks up the SOF
> > sequence number. Revisions not implementing the operation keep reportin=
g
> > the time the SOF interrupt was handled.
>
> Its not amazingly clear to me from the commit log or the code if the
> resultant .ts is consumed in this patch.

Cf below.

>
> > Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/media/platform/qcom/camss/camss-csid.c    | 119 +++++++++++++=
+++++++--
> >   drivers/media/platform/qcom/camss/camss-csid.h    |  27 ++++-
> >   drivers/media/platform/qcom/camss/camss-vfe-17x.c |   4 +-
> >   drivers/media/platform/qcom/camss/camss-vfe.c     |   6 +-
> >   drivers/media/platform/qcom/camss/camss-vfe.h     |   2 +-
> >   5 files changed, 142 insertions(+), 16 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/m=
edia/platform/qcom/camss/camss-csid.c
> > index 0f819c34e760e2df1aebf2215b8717521f11bb86..fd53e854454a6fc9d7cbe0c=
946a852a6f009cab3 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.c
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> > @@ -8,14 +8,17 @@
> >    * Copyright (C) 2015-2018 Linaro Ltd.
> >    */
> >   #include <linux/clk.h>
> > +#include <linux/clocksource_ids.h>
> >   #include <linux/completion.h>
> >   #include <linux/interrupt.h>
> >   #include <linux/io.h>
> >   #include <linux/kernel.h>
> > +#include <linux/math64.h>
> >   #include <linux/of.h>
> >   #include <linux/platform_device.h>
> >   #include <linux/pm_runtime.h>
> >   #include <linux/regulator/consumer.h>
> > +#include <linux/timekeeping.h>
> >   #include <media/media-entity.h>
> >   #include <media/mipi-csi2.h>
> >   #include <media/v4l2-device.h>
> > @@ -37,6 +40,20 @@
> >
> >   #define LANE_CFG_BITWIDTH 4
> >
> > +/*
> > + * The CSID latches the global timestamp counter on SOF. That counter =
is
> > + * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
> > + *
> > + * Every CSID revision implementing this latches that same counter, so=
 the
> > + * width and the rate are kept here. A revision latching something els=
e
> > + * would have to describe it from its own implementation instead.
> > + */
> > +#define CSID_TIMESTAMP_WIDTH 56
> > +#define CSID_TIMESTAMP_MASK  GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
> > +#define CSID_TIMESTAMP_NS_MUL        10000   /* NSEC_PER_SEC / 19.2 MH=
z, reduced */
> > +#define CSID_TIMESTAMP_NS_DIV        192
> > +#define CSID_TIMESTAMP_MAX_AGE_NS    (2 * NSEC_PER_MSEC)
> > +
> >   #define MSM_CSID_NAME "msm_csid"
> >
> >   const char * const csid_testgen_modes[] =3D {
> > @@ -779,9 +796,11 @@ static int csid_set_stream(struct v4l2_subdev *sd,=
 int enable)
> >       }
> >
> >       if (csid->phy.need_vc_update) {
> > -             /* Set to -1 as we want to do atomic_inc_return to read *=
/
> > -             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
> > -                     atomic_set(&csid->sof_seq[i], -1);
> > +             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
> > +                     /* Set to -1 as we want to do atomic_inc_return t=
o read */
> > +                     atomic_set(&csid->sof[i].seq, -1);
> > +                     atomic64_set(&csid->sof[i].ts, 0);
> > +             }
> >
> >               csid->res->hw_ops->configure_stream(csid, enable);
> >               csid->phy.need_vc_update =3D false;
> > @@ -1367,7 +1386,7 @@ static inline unsigned int csid_pad_to_port(u32 p=
ad)
> >       return pad - MSM_CSID_PAD_FIRST_SRC;
> >   }
> >
> > -atomic_t *csid_get_sof_seq(struct media_pad *pad)
> > +struct csid_sof *csid_get_sof(struct media_pad *pad)
> >   {
> >       struct csid_device *csid;
> >
> > @@ -1378,17 +1397,105 @@ atomic_t *csid_get_sof_seq(struct media_pad *p=
ad)
> >       if (!csid->res->frame_sync_en)
> >               return NULL;
> >
> > -     return &csid->sof_seq[csid_pad_to_port(pad->index)];
> > +     return &csid->sof[csid_pad_to_port(pad->index)];
> > +}
> > +
> > +static u64 csid_timestamp_to_ns(u64 ticks)
> > +{
> > +     return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTA=
MP_NS_DIV);
> > +}
> > +
> > +/*
> > + * csid_timestamp_to_monotonic - Turn a latched counter value into a t=
imestamp
> > + * @csid: CSID device
> > + * @ticks: Counter value the hardware latched
> > + *
> > + * Return @ticks expressed on CLOCK_MONOTONIC, or simply the CLOCK_MON=
OTONIC
> > + * time of this call if the architected counter isn't what drives time=
keeping,
> > + * as there is then nothing to correlate the latched value against.
> > + */
> > +static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 t=
icks)
> > +{
> > +     struct system_time_snapshot snap;
> > +     u64 delta, delta_ns, now;
> > +
> > +     ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
> > +
> > +     if (!snap.valid) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: Can't use hardware timestamp, no c=
lock snapshot\n",
> > +                           csid->id);
> > +             return ktime_get_ns();
> > +     }
>
> This type of discovery should happen in a probe() path and be a flag not
> IMO on every timestamp latch.

You mean the snapshot? the snapshot *is* the correlation data.
ktime_get_snapshot_id() returns the (cycles, systime) pair the latched
value is subtracted from, so it has to be read at conversion time.

It's not extra work either. Without a hardware timestamp we call
ktime_get_ns(), which does the same single clocksource read; the
snapshot just also hands back the cycle count.

Caching an offset at probe or stream-on wouldn't hold, the clocksource
is switchable at runtime via sysfs, CLOCK_MONOTONIC's rate is steered
by NTP (tkr_mono.mult), and suspend/resume stops it while the counter
keeps running.

>
> > +
> > +     now =3D ktime_to_ns(snap.systime);
> > +
> > +     /*
> > +      * Translating requires reading the counter the CSID latched from=
.
> > +      * If timekeeping is driven by something else there is nothing to
> > +      * correlate against, so report the time this event was handled.
> > +      * Below CSID means clock-source ID.
> > +      */
> > +     if (snap.cs_id !=3D CSID_ARM_ARCH_COUNTER) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: Can't use hardware timestamp, inva=
lid clock source (%d)\n",
> > +                           csid->id, snap.cs_id);
> > +             return now;
> > +     }
> > +
> > +     /* How long ago, in counter ticks, the timestamp was latched */
> > +     delta =3D (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
> > +     delta_ns =3D csid_timestamp_to_ns(delta);
> > +
> > +     /* Fall back rather than reporting a nonsensical timestamp */
> > +     if (delta_ns > now) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: SOF timestamp predates CLOCK_MONOT=
ONIC, ignoring\n",
> > +                           csid->id);
> > +             return now;
> > +     }
> > +
> > +     if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
> > +             dev_warn_ratelimited(csid->camss->dev,
> > +                                  "CSID%u: Too slow! SOF timestamp is =
%llu us old\n",
> > +                                  csid->id, delta_ns / NSEC_PER_USEC);
> > +
> > +     return now - delta_ns;
> > +}
> > +
> > +static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
> > +{
> > +     const struct csid_hw_ops *hw_ops =3D csid->res->hw_ops;
> > +     u64 ticks;
> > +
> > +     if (!hw_ops->sof_ts)
> > +             return ktime_get_ns();
> > +
> > +     ticks =3D hw_ops->sof_ts(csid, id);
> > +
> > +     /*
> > +      * For double-buffered CSID registers, the CSID configuration is
> > +      * only latched on the first SOF, so no timestamp is captured for
> > +      * that first SOF.
> > +      */
> > +     if (!ticks && atomic_read(&csid->sof[id].seq) =3D=3D -1)
> > +             return ktime_get_ns();
> > +
> > +     return csid_timestamp_to_monotonic(csid, ticks);
> >   }
> >
> >   void csid_sof_event(struct csid_device *csid, unsigned int id)
> >   {
> > +     /* Read before the sequence number below, which arms the first SO=
F */
> > +     u64 ts =3D csid_hw_sof_ts(csid, id);
> >       struct v4l2_event event =3D {
> >               .type =3D V4L2_EVENT_FRAME_SYNC,
> >               .u.frame_sync.frame_sequence =3D
> > -                     atomic_inc_return(&csid->sof_seq[id]),
> > +                     atomic_inc_return(&csid->sof[id].seq),
> >       };
> >
> > +     atomic64_set(&csid->sof[id].ts, ts);
> > +
> >       if (atomic_read(&csid->frame_sync_users))
> >               v4l2_event_queue(csid->subdev.devnode, &event);
> >   }
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/m=
edia/platform/qcom/camss/camss-csid.h
> > index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..4925ea714aa74081a2b602f=
08696734b1087babb 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.h
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> > @@ -111,6 +111,15 @@ struct csid_hw_ops {
> >        */
> >       int (*reset)(struct csid_device *csid);
> >
> > +     /*
> > +      * sof_ts - Read the counter value the hardware latched at SOF
> > +      * @csid: CSID device
> > +      * @id: CSID src-stream ID
> > +      *
> > +      * Return the raw counter value of the most recent SOF
> > +      */
> > +     u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
> > +
> >       /*
> >        * src_pad_code - Pick an output/src format based on the input/si=
nk format
> >        * @csid: CSID device
> > @@ -155,6 +164,16 @@ struct csid_subdev_resources {
> >       const struct csid_formats *formats;
> >   };
> >
> > +/*
> > + * struct csid_sof - What the CSID tracks at start of frame, per src s=
tream
> > + * @seq: Frame sequence number, -1 until the first SOF of the stream
> > + * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
> > + */
> > +struct csid_sof {
> > +     atomic_t seq;
> > +     atomic64_t ts;
> > +};
> > +
> >   struct csid_device {
> >       struct camss *camss;
> >       u8 id;
> > @@ -178,7 +197,7 @@ struct csid_device {
> >       struct v4l2_ctrl *testgen_mode;
> >       const struct csid_subdev_resources *res;
> >       atomic_t frame_sync_users;
> > -     atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
> > +     struct csid_sof sof[MSM_CSID_MAX_SRC_STREAMS];
> >   };
> >
> >   struct camss_subdev_resources;
> > @@ -271,12 +290,12 @@ u32 csid_src_pad_code(struct csid_device *csid, u=
32 sink_code,
> >   void csid_sof_event(struct csid_device *csid, unsigned int id);
> >
> >   /*
> > - * csid_get_sof_seq - Get a pointer to the SOF frame sequence variable=
.
> > + * csid_get_sof - Get a pointer to the SOF state of a CSID source stre=
am
> >    * @pad: Remote pad of a consumer's sink pad
> >    *
> > - * Return the counter or NULL if @pad isn't a CSID or the CSID doesn't=
 support
> > + * Return the state or NULL if @pad isn't a CSID or the CSID doesn't s=
upport
> >    * SOF tracking.
> >    */
> > -atomic_t *csid_get_sof_seq(struct media_pad *pad);
> > +struct csid_sof *csid_get_sof(struct media_pad *pad);
> >
> >   #endif /* QC_MSM_CAMSS_CSID_H */
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/driver=
s/media/platform/qcom/camss/camss-vfe-17x.c
> > index 4972d3ab65078387735ef2e853bf1c9c3d82baee..75f83601da8ef671d8a9f63=
e8df264729bf256f2 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > @@ -491,8 +491,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe,=
 u8 wm)
> >       }
> >
> >       ready_buf->vb.vb2_buf.timestamp =3D ts;
>
> So as I read this code the vb2_buf timestamp remains as is ?

Right, because we assign this from the SOF interrupt in the following
patches, but logically I agree we should assign it here. Will update.


>
> > -     if (line->sof_seq)
> > -             ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> > +     if (line->sof)
> > +             ready_buf->vb.sequence =3D atomic_read(&line->sof->seq);
> >       else
> >               ready_buf->vb.sequence =3D output->sequence++;
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/me=
dia/platform/qcom/camss/camss-vfe.c
> > index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..73320bffcd48936372a2b2c=
4f79b09d3575bdcec 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> > @@ -475,8 +475,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >       }
> >
> >       ready_buf->vb.vb2_buf.timestamp =3D ts;
> > -     if (line->sof_seq)
> > -             ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> > +     if (line->sof)
> > +             ready_buf->vb.sequence =3D atomic_read(&line->sof->seq);
> >       else
> >               ready_buf->vb.sequence =3D output->sequence++;
> >
> > @@ -531,7 +531,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >       }
> >
> >       csid_pad =3D media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_S=
INK]);
> > -     line->sof_seq =3D csid_get_sof_seq(csid_pad);
> > +     line->sof =3D csid_get_sof(csid_pad);
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/me=
dia/platform/qcom/camss/camss-vfe.h
> > index c37526caf9a6fc052c3f4ab4215e635167f6da95..b0921e348f2c73a5533c196=
400c70da187be2cee 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> > @@ -94,7 +94,7 @@ struct vfe_line {
> >       struct vfe_output output;
> >       const struct camss_format_info *formats;
> >       unsigned int nformats;
> > -     atomic_t *sof_seq;
> > +     struct csid_sof *sof;
> >   };
> >
> >   struct vfe_device;
> >
>
