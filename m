Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914540;
	b=t9U4aI5kzPPmh7GGMR+b8BD4KiUcY3ZL86nlJ5ynl6gQU9Ys3JaWOCHNUliu2ZEx5hTj
	 n7Ri+6GiRXqA5cwG2XPB7aoVLUvCF+Nyhxw+6iX0qkQrHCcsNtkog6i1Ur+jurWqwyw+H
	 0bme5apaB5dLHl5D1PwpYNimVGuWlzpDobfIfdGR0dFgVIenZi1J5ww4KPnT5UwLteJr1
	 PMnqI4bunOX00Y4MLzffoRx5GhQ5LANkQt1JIQ1KbgFjjUdwiGDQIjCRNe2NTZM1mGOYI
	 FIj7FWKh+jV6BzeYqAplHRI/J96RjH3jItV4Z3bLVSFgBiWdMr2YbWfDzcKVpSHponQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=;
	b=A2Kx2AzbZvSJ6Glm+SRD4eV838rwTUpW6Tbz0bw/chRkaI8Mz5PghTT1/CGHfvZ9e0CL
	 4ywiPvT3tCD4hsvzY31gOvfrnOhWbq0r0XKEMZFrOqZ7NVXuEPcqzbczVPncJQdKbOWJk
	 iHkLQ7JR01eJYcKomNbIfMZCoyHJdUORdZdxUb0HgH8ELP5Gno1VM9hCF3nuteM8blFrd
	 3mmx21XP4ykbdhI5KblYVKVqeTfjuwrDiPhm62E3Tk1iE5pySnj96HvFplBxPiuTg4Hid
	 UNOphAdp+bd9syfHFrd9uKkDKVrPUlm6u8mrySLfyWx58WFADNpk46YOPUY/ToTQMJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfQtOYjI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JimxrZdQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6AB606A327
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfQtOYjI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JimxrZdQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD1XUN3749543
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:55:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=; b=hfQtOYjIly0co9KQ
	aq2WCvRjgYkmmMbbYVyx/uSVPW98N3CLqC5VUaV+UcoX9eduFsgloMdq8CgC1x9E
	k3lW48oZUIpEBvHu9JMVAQ51jmpxxOtrTrwkYmwHzEvzoxSgOoqfWqHIi8DDLAbr
	cyqGrmnIrYkaYMfyMYGgMDuAvFXoPrMgI3+stFWErYtgeoI2bYqv9fGY2Zl9DyVs
	Aa66VJbkQX5NzAy/4iY1OzuQa9QkGAgKoWWcsRl6GRczEnrKwcqocYttKm9qU7kO
	Rn1i+cmosO2io3SS9mTZmK2cGl7pVMtcI2qMFx8iZdHaBvxPVgtl32bOJteCkIGZ
	iALMjg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphpca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:55:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3e7ba879so46168171cf.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 06:55:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914538; cv=none;
        d=google.com; s=arc-20260327;
        b=RHjPIbbVHRxROpOhcJFgIssdB3lTjEVydjzEwoZEhFkRpdwbMi9S23I6TcfhUMgYza
         jVKtn/Jbp5YsIgRghE3IynzUoicI0dc6Vl4abxLH2IXuf4oJclvtcltCJMwtAaBos4on
         a/V751sYCOXzla7b5u1VVFuzbCX6A2MxAYrjgxSH2S3O2pt9arjk+CyXm8KQRY00njHJ
         Bj2IY2qwPGDaVvfOeATMwtNoSKzo/HyayWl4GqwpwET5o3JiGrK37KPtbLOYh894DqsO
         L4wuLHCmo6GunxI0pVZLKDiJJEQ7av8YJiOPQ8UcUwITf+mnAtXHXxY5HbbI04rpwyGi
         WQCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=;
        fh=JF7/e4TSF5ohSs8iYXU3Lgt7xHGDR0qAJDAF3valhn4=;
        b=i6H5bFaaobcXF8mjyV4usWyvh4dwA7//ZXI0CYgFqPxyD08mfWL9sO6kU7A6QhG+4s
         TvFRsQ67SfAAEB5HSnt9bfMjNPTI6fZLjD1yoihVcgymHYxfpsVoRfOxOPPfj3Qy47jJ
         C0kX5BEVvgh6o08iMoPbGcEOr9MTv1fPy0Hh9jTefxdMoW/e/rsvyQT1yihtV85w1XRV
         9laTS5VW3jyIiw1922iu3A+tDZipnN524SgpRXglRIvL73xBqGfcvGZtW3sfOZYCPio1
         juQY2xuCQW+dvgk4N/zGwVdXnmmEnpdfO+uxfaOWP1nBjsJyRVsTRfOq4aeF+pErVbcB
         FUAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914538; x=1797519338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=;
        b=JimxrZdQ7QdwHhUF+ftE84tWTOBiaSbSHOB02Hjsq/vOWnEG04nvZ7Y1Cl6zeP7H5w
         E8+jwXGi3auxee2YJ6MuDdC+B+VR56DZVAPgVUj1UOdpliD3WidwcwEF2lMb5QYyn9Zm
         uMcNFv6Iw7O/mN31EZGFxXuN9SSacGbTRfuPcTOCgtzxR9kaVcRuQ0vOC6Whabr2h2tA
         0cTqLzZN48mMfd5E646Hl98Wjpwr2OONnxkWtjEAt24XSxkYKTWyxQI3bgilWXwkaoI4
         WCCS+UZmNFsMSVsRP5bEBXL4gARlTTI5fvudMqEAfSslBZJidGQalDuXmjgPW+A42jxA
         +muA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914538; x=1797519338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJhb4CMbou4fJPVPL+R1RJnvU8TN6gXHmO460McQZoA=;
        b=lKieErWCtAnIVsVxke1rj7Mzxu3YyfJN3m4Ux9vGmGnwyvbpHjhfUTEIgPy1tYDw6u
         kvNMPK5YGKy1lvuS1qNr/o/Q8ZmUv5ru90IIpB3T5hS1XN0xAxflTyY/lNxmGcjUmeYZ
         JFsv9cn2RE2PWBgUm8GI0zo9vt1SeoKf6/3mN+9yK+72c7VGkMQ/xPyVKLBjkjVZR6AO
         nQhn3lz8zlfxPLZSTLLuM0EVMfhpIoPnW0jDzhc/dNYzHHezLM6mUejLlFKBYD63OhQF
         lE1WsVgpA3IomPtf/l8b2ETbWJDVpqBWgf6PFrHMBIKXAimQOGWsvFagXhTGU6G1dHN8
         ts1Q==
X-Forwarded-Encrypted: i=1; AL+hErFQET0WBIOuHw805YcZ1RLupMhS6TEWsLokaK9XV5WiXdFygn8Qo+c7pbE5DSOYpLz8blTmIh9CwSw80w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GhVjNo5IAkPrjxeQyMGYJWFl5dzwnsrVDN/8MQSNumFs/gTqg
	oThMX802XPI0I8cZL1v3UFeXPEm6CaGL/0SIQA6blXKzAFfRvQe1MCo3R5+lgt54yg88EVkD7l+
	tA5FExY7vnvnaRoa3lIxCZPm+a3smdXw+MRgeZ3tJ+LV0z5CcVPXLXi4DzX3obqmwVIZJw3Gkv1
	dhxAbrlusczJW7U6jTSx6jaWQ2XzUJ1ssbZOsMPBjD
X-Gm-Gg: AZFdTZcOoe2lPD2A+zxX+rzsOHXJco/d161HMwJvWlE02hMMn366ntYnQVplZKwTfio
	p3FfpUhxPdK/e6KxKcwlK3tMujsAAZnlU/mP3nQ4s1oWu98feYpL/8Fxb1ns14Oz6sqSjr8d+26
	fj/ginsGTOBsje4x9Pg1On87S2g54Ih3ulzuYCZxOUYs914QPgaLyobmfz/LEj5hqOfd5gGgte2
	T7eJp//dQdYtOXgUaUstY4406JD7ODxxAauHwiZThw1+FylaPuK9IMrP1ynl69Ovx8QVecN1D4F
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr81589081cf.76.1796914538108;
        Thu, 10 Dec 2026 06:55:38 -0800 (PST)
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id
 d75a77b69052e-55e7daa5d5dmr81588711cf.76.1796914537543; Thu, 10 Dec 2026
 06:55:37 -0800 (PST)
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
 <20261203-camss-hw-ts-v4-11-c271022b4b0d@oss.qualcomm.com> <0d6301cd-8720-4bdc-b83b-2393e425d3c0@oss.qualcomm.com>
In-Reply-To: <0d6301cd-8720-4bdc-b83b-2393e425d3c0@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:55:26 +0100
X-Gm-Features: Aa3M54rquCamezx4pBq6_5XNT9JVU7xR5vtASGGvOO3lN88pugoKLEOeyDCs5o0
Message-ID: <CAFEp6-09TJ5e+Z17gfVPxOg9FX=ER4oq8WjzZCCxmrUrbnPO7A@mail.gmail.com>
Subject: Re: [PATCH v4 11/14] media: qcom: camss: Stamp the buffer the write
 master is filling
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXzfSa6wRG48OL
 wJItQKcjTLakROPSIisytg8GB9tmW5BVtKq6j5VupG7qtaPgyeqoE6aONjMoGtGAMwSXJgHX9X1
 my3iwZGnLOkxnu1Vlr5xK+ViUuVRKNl06RgGXD/n8uxqzkVs358G+LsWU7+HiVh7ePTyCZbaG43
 uGXtmL1GOD+razuDy2pqnGXa5m8U46V706lOmj25TPrpPvJ8Hc4wDKlH+BK7rOjBYTABcD+/Je3
 8QgyExGBDc8pv34QB6hVCjGZPkbzZJAsn3Fq2iH4pPtQCpu40oYuBjJ6+8yLpUeimiXE/qToXoG
 qp+sR3tg6IzeXIfDwQ43SmsVr2E2y6Pn4TvPOO3FO6lFBkM7OiqODLFK5eoGpd43eboNj8+xepj
 XgZdfY6x4IkCUCFCHwFG6G25emI3MHPLSYicoH1U8F73QIfEOc+/ZR+rZpvPmFtzXX85bvgadct
 Xi14YHkmpdoB1N6xwSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX9Z6KMFBb0QuI
 tsBVfXqFuzMKasfIm5w8d/+rZsr7Pnh3YEhVdRrZZmWMbtp3oxlnvl7FfE1jaPLwTGnFeWT86lm
 YyNl1dIxOboUepJRqq0INW0LHNUAV7k=
X-Proofpoint-ORIG-GUID: 5XBVUugYg4fPKYxFG67kfCFrfiJnidNv
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1abd6b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=JcS6h-fWqrz9WAc4-BoA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 5XBVUugYg4fPKYxFG67kfCFrfiJnidNv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On Fri, Dec 4, 2026 at 2:31=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/3/2026 6:53 PM, Loic Poulain wrote:
> > The SOF timestamp is read at buf done and applied to the buffer that
> > just completed, which assumes the frame that last started is the frame
> > being handed back. With two buffers in flight that is one frame out: th=
e
> > buffer completing was started by the previous SOF, not the one whose
> > timestamp is still on record.
> >
> > Describe the buffer from the frame start instead. Ask the write master
> > which address it is filling, match it against the buffers the output
> > holds and stamp that one, leaving vfe_buf_done() to describe only
> > buffers nobody got to, which keeps hardware without an address report
> > working as before. A zero timestamp is the sentinel for that, which vb2
> > guarantees by clearing it on every queue.
> >
> > Buffers are filled in order, so a frame starting into the second slot
> > while the first has never been described means that first frame start
> > never reached us. Say so rather than describing the wrong buffer.
> >
> > Suggested-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com=
>
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/camss/camss-vfe.c | 70 +++++++++++++++++++=
+++++---
> >  drivers/media/platform/qcom/camss/camss-vfe.h |  2 +
> >  2 files changed, 66 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/me=
dia/platform/qcom/camss/camss-vfe.c
> > index 87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb..0d06728e54456ea56923611=
cf9c19f3a0cacec98 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> > @@ -473,12 +473,15 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >               goto out_unlock;
> >       }
> >
> > -     if (line->sof) {
> > -             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(&line->=
sof->ts);
> > -             ready_buf->vb.sequence =3D atomic_read(&line->sof->seq);
> > -     } else {
> > -             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> > -             ready_buf->vb.sequence =3D output->sequence++;
> > +     /* Tag TS/seq info now if not already done */
> > +     if (!ready_buf->vb.vb2_buf.timestamp) {
> > +             if (line->sof) {
> > +                     ready_buf->vb.vb2_buf.timestamp =3D atomic64_read=
(&line->sof->ts);
> > +                     ready_buf->vb.sequence =3D atomic_read(&line->sof=
->seq);
> > +             } else {
> > +                     ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns(=
);
> > +                     ready_buf->vb.sequence =3D output->sequence++;
> > +             }
> >       }
> >
> >       index =3D 0;
> > @@ -509,6 +512,55 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >       spin_unlock_irqrestore(&vfe->output_lock, flags);
> >  }
> >
> > +/* Retrieve the buffer starting at a given address. */
> > +static struct camss_buffer *vfe_wm_curr_buf(struct vfe_device *vfe,
> > +                                         struct vfe_output *output, u3=
2 addr)
> > +{
> > +     lockdep_assert_held(&vfe->output_lock);
> > +
> > +     for (unsigned int i =3D 0; i < ARRAY_SIZE(output->buf); i++)
> > +             if (output->buf[i] && output->buf[i]->addr[0] =3D=3D addr=
)
> > +                     return output->buf[i];
> > +
> > +     return NULL;
> > +}
> > +
> > +/* On SOF, associate the current buffer with the seq number and timest=
amp. */
> > +static void vfe_sof_notify(void *priv)
> > +{
> > +     struct vfe_line *line =3D priv;
> > +     struct vfe_output *output =3D &line->output;
> > +     struct vfe_device *vfe =3D to_vfe(line);
> > +     struct camss_buffer *buf;
> > +     u32 addr;
> > +
> > +     guard(spinlock_irqsave)(&vfe->output_lock);
>
> Nice. But i think we should have constant usage of the spinlock/mutex api=
's
> It will be nice to modernize the whole code and use RAII patterns for all=
ocation
> and locking... But as of today adding it just here i am little bit agains=
t.

It saves me a bunch of special handling or goto for early return, I
would like to keep it, but I agree that then we may want to align the
whole code. I will be happy to follow-up on this.

>
> > +
> > +     if (output->state !=3D VFE_OUTPUT_ON)
> > +             return;
> > +
> > +     addr =3D vfe->res->hw_ops->vfe_wm_curr_addr(vfe, output->wm_idx[0=
]);
> > +     if (!addr)
> > +             return;
> > +
> > +     buf =3D vfe_wm_curr_buf(vfe, output, addr);
> > +     if (!buf) {
> > +             dev_warn_ratelimited(vfe->camss->dev,
> > +                                  "VFE:%d line:%d SOF while no buffer =
ready at 0x%x\n",
> > +                                  vfe->id, line->id, addr);
> > +             return;
> > +     }
> > +
> > +     /* Buffers are filled in order */
> > +     if (buf =3D=3D output->buf[1] && output->buf[0] &&
> > +         !output->buf[0]->vb.vb2_buf.timestamp)
> > +             dev_warn_ratelimited(vfe->camss->dev, "VFE:%d line:%d mis=
sed SOF\n",
> > +                                  vfe->id, line->id);
>
> This is interesting. But if this is the case most probably the buf done w=
as also missed,
> do you think we should add code to make buf_done on stalled buffers? Note=
 that Atanas
> is hitting this stability error with his tests once or twice when system =
fully loaded.
> And in ife pixel path implementation if this is detected we are returning=
 the done
> buffers to userspace (most probably they are not corrupted just that we h=
ave missed
> to serve the irq on time).
>
> Atanas has some local patch which can be posted later if you think it sho=
uld not
> be part of this series.

Let's go with the Atanas solution as follow-up improvement, I tried to
reproduce this with a huge stress load on cpu/memory, and though I
observe missed frames, I never saw this ordering issue.

>
> > +
> > +     buf->vb.vb2_buf.timestamp =3D atomic64_read(&line->sof->ts);
> > +     buf->vb.sequence =3D atomic_read(&line->sof->seq);
> > +}
> > +
> >  int vfe_enable_output_v2(struct vfe_line *line)
> >  {
> >       struct vfe_device *vfe =3D to_vfe(line);
> > @@ -569,6 +621,9 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >                       ops->reg_update(vfe, line->id);
> >       }
> >
> > +     if (line->sof && ops->vfe_wm_curr_addr)
> > +             csid_set_sof_notify(line->sof, vfe_sof_notify, line);
> > +
> >       spin_unlock_irqrestore(&vfe->output_lock, flags);
> >
> >       return 0;
> > @@ -849,6 +904,9 @@ int vfe_disable(struct vfe_line *line)
> >       struct vfe_device *vfe =3D to_vfe(line);
> >       int ret =3D 0;
> >
> > +     if (line->sof)
> > +             csid_set_sof_notify(line->sof, NULL, NULL);
>
> Why we are doing this here can we get some explanation?

This is not strictly necessary TBH and was here only to balance the
csid_set_sof_notify in enable_output, I will drop it.

>
> > +
> >       vfe_disable_output(line);
> >
> >       vfe_put_output(line);
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/me=
dia/platform/qcom/camss/camss-vfe.h
> > index b0921e348f2c73a5533c196400c70da187be2cee..ca2d47219545ea91b1bbf1a=
616bb0b4b36b507d6 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> > @@ -122,6 +122,8 @@ struct vfe_hw_ops {
> >                            struct vfe_line *line);
> >       void (*vfe_wm_stop)(struct vfe_device *vfe, u8 wm);
> >       void (*vfe_buf_done)(struct vfe_device *vfe, int port_id);
> > +     /* Address of the frame the write master is filling, 0 if unsuppo=
rted */
> > +     u32 (*vfe_wm_curr_addr)(struct vfe_device *vfe, u8 wm);
> >       void (*vfe_wm_update)(struct vfe_device *vfe, u8 wm, u32 addr,
> >                             struct vfe_line *line);
> >  };
> >
>
> ~Gjorgji
>
