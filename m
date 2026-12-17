Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525546;
	b=QSBwKNU8dO/2Lq1b3WCt3x+9pTWHJ1qIvIoFVA2lb5yGOtkmg8ITjZdRiQqYXaic/e8z
	 AykKcHMvOKK2JfsHB7Y6jso2k3wAYXe7Dos1Hm5G7UWH4XogXZWwapuEethxeR1PfcRiX
	 JgZ1DKiXFhXLvvRzcvGT5snpujXPX7YX6rpIQng8LjIE/G0SQSNKqiU05oDx0E3s3G/Nq
	 ukusY9AjtXq889bmCAGP/YzTtijEY1OUUs4ZZeh2EzDFseGw313ZDdm2ubOHQTU/fthGK
	 XUUndvylVTi309+pmV8GgaNi3gp8RbppfyiFGjrwBuGg7EQ1MeSwLGwcWu6VhPwu45Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
	b=Nrjiabbt2XphzIdZ6AhA9dRBjk7gEltNRrVpk7IbLTkWlwbr1ve34HMUjzisL1mNPN86
	 qSQKur7TIMWyNLgZTtXeNo1Oa3vLo4V6iYxg6/flL852CjS5X+8b7X02RtIRbRzqJE0AA
	 xVH0DuMKNA4jk0XXAFetKE+JJN7qg3IJloP81EdFHf8SN53rnDVTDER4JfxZc3FhE14Ps
	 5JKaA1gnwfmUTfSmqVnLlrfEWjsTO94ZjZM9OQRGhEReplGnuB7ngQBUOyMuB4CUAh2lS
	 teLHlOnlNiHCz5sOGiXyrbMWJ9BOYOmLlFrw2vCx8JvrfluDP9kz++Xvw3fbuPXQ9rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJQUQ8zY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASgbvXNk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9777606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9777606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJQUQ8zY;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ASgbvXNk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcicw463743
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:39:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=; b=pJQUQ8zYTw1LfzVl
	bIIZ+zFE1Prm5Xp8p/FIOrGvtmeRpO6oMeIL1ul6q96jyYUfKAak+jnor9xEAZ1X
	bFujqZvEdhpBA9nWdMJE2+7wP7KZggLoVyOTKyXeSxdguaJOd9OW8AmR1wIzCM0W
	E5qK0Eaw4nqkyE3XjQKYnkc92yraXoW9+IlFx8veVaK0VVqr3eIptrBB/SEjy9tN
	A2CXrYZd32EjAQURhtNqn/f7HJeG9HTvnrN1a5qFYMARqP1IhIBwj0rlumNqxtBo
	aDpskfIZkhohTO5KE4UTzo9qAvkZth75yZnVRDP6bPylFqMQw/GfKMb+4UQtsvLA
	72j1Qg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9mhh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:39:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so275196785a.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 08:39:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525544; cv=none;
        d=google.com; s=arc-20260327;
        b=C3aUrRw/YIah2LK52+HTIo4LHhWrFmsUlC5N4Y6wfk9Fj/v5lbXzKO81LncV5HwlqD
         79G03e1J9CfAlAny1AnY5ZfwrwIazRfjmPo79IjqcJvu70K8cWeJaTFvuQY++8xG8K08
         gqgEnBIRzZKdLQ21br7jWgxQ/vdt1Jd4bZ/zRIijo2Papyo6EG9cNtzU5iQi8Bjo6WCn
         /wSu4wJtD7ItJ4gYoT3MH+gbXzCwb/NBJ19N96d4hGi69kVParXFsaOmJSvtbh3ACaxA
         jk5xQ9lq3QCRAOeV97sMz61F5FdMCjFgeig8oiGP4pzTbOBhGs66rFJG15ldOka2rNbc
         bFNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        fh=VB7AC895Ub7EUQXqZw+uGf1HMi/EI7iuHpZEO51jow4=;
        b=DhOCy5NOyCoKza63fVxREmrDkpG0y3sh0aBNUJ3We+YNI3JLaa9+CXgFA+6MZwirTN
         qmApS7LxAksQNojTpb6BoVnjxfOQZdVAb8M15AamoIWuPUF0bvEFfRObJJjTLRtn4Fel
         a9zy+xAFgl6X0RSTN4tZHVF04Z8bmHXeaaxqdzbMuC8atSmjeWiHWiqVNKQt7R1Z2apZ
         CTYA5SBI5j4xKk0hGEfwG7bmeDW2+lxyeqW8Cro7EUfRzwp3MhZrYzy5jywv1PPmVulm
         dNlb2VkZa3dh87MXQQI4muOsPy3rcYjwZeFpWub2pZTXcdGW6CZXM/IkK8Ko8k86odG4
         dCUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525544; x=1798130344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        b=ASgbvXNkmY6pMDC5UdC8v3jKpdnYeRdffWw5Y5xTT+jbuOlcX91F+DlaQtlrLWOtjO
         5Rfqe10gLmmvFhWBOrxX16jIYgnvYF1S9tSlbhR8pY1YpC/vLiLVLC8iAGOEwWzMw18K
         /ZedFG9zr+KjwELTweA2l+/5g4EJwOyBVEL00RNfUz/Jd4O/HwdeNH0j053CrDL4Uu7d
         GeWphZAPQsCkv160lfWqq+heV90V/KllgLw9OjNaTtJUpXwcU16XlPwnOUsRKJ323SJl
         H9lxLt6TfmEX7GAyHMqkfUQ4v1jsvhlMZmM42ubfragwIHYQHkdtBvLp+FOhWD+BSQcW
         rXsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525544; x=1798130344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3DvkyI4RL93WNOLzvKIvJ6nCp5Gk1AkZZN6yPx8wgJ4=;
        b=1eCWXqf7UEJY1Ze/17Ib5oLahs1mtiUM9d7b7ocAzR3yudVN94Xj1ONpN58yfgqtUn
         Df3ft13N0tQsdRfFQ64Z3jsUq/x97ZhTU6AOB9e4W05+b5lSEWWV5RW7VprrXyIDw01O
         v4a9P/ZdQhpmbQgCLofMor8mjCupBgtXaXjuxFjnAVO6cStB4QgMOTtCtIgKQ2up30yJ
         DXYzpWfPjuvGF7rPYC8DVG8dJfZ9ZMNZ4T7+Y8V1z6ZQsN+LZdiY6s2NFnIj4vRUO8Ly
         ZaxFFM67OJQR581wy1k4nwgYAzQP7qa7V9Bs0Rx4f7zVQdDAduCRLhL/++WXJERqEuYS
         ahQw==
X-Forwarded-Encrypted: i=1; AL+hErGWwe1krEAWlkNE11t4gRvklIeY1c3uwkpBR3WeiPlzbLkXPkHLmrOM/trGZ4fj9uZE3fRPstPt7xnA6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbR4bJryAKYQEuFvN6XBVTInRab/mhOPBbDXWot1GwKea9QwDU
	qHPC9sZj1xeEiK8Kpicuf6qT1LFCuEpT8b4KkstneQm7hBnaLJetGWxtCOX2I9pZ8Nf/Ja2GizA
	bhZTzqN0y5laI40LhRiCrLAUJzsIBpfeKaJloeX5q7D2+Yr4b8D6Yye+eZey+XEVM6+FWdVO0Hu
	jAD56jN9CIGxJjJAgpG+QGiu3ynGbWoOc+3Oh/ZH4H
X-Gm-Gg: AZFdTZc/EcKX5kKM/l7JZALRZs4V5Agqc1vtAyjcAVHs2hlePWACYHhFIi7eQvRKvSh
	HEcAQ2P/NSaVAIs5+7t8bqhl+1H6CtgFJwxRZ5nXvEXjASr9n8EQGZ7Habm5mkdSbAF8nBJVEKq
	6j1zo43010jmRJeqv2E2WODbCqDm3X2A9lqhtsGGYehZGIjwG4qVHZJ/D9gfrz0wgPIHePeDQIR
	JfMrkX7lZXdOx7RmmnMO63BCCQrOJ3bRIme9ui0PBR9PsyyS45KtUoTpCm58w9uZjjJfuBHBalk
	SLnIl9kt5cPfyWNgSfvOOJ0kDd0X/2gAuFEQJ80=
X-Received: by 2002:a05:620a:480b:b0:946:2a0:a11b with SMTP id af79cd13be357-94f126c80c9mr443544485a.35.1797525543627;
        Thu, 17 Dec 2026 08:39:03 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:946:2a0:a11b with SMTP id
 af79cd13be357-94f126c80c9mr443534285a.35.1797525542800; Thu, 17 Dec 2026
 08:39:02 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com> <20261217-multicontext-v3-18-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-18-29a163b875eb@ideasonboard.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:38:50 +0100
X-Gm-Features: Aa3M54qfz9-v1yaY589a9q8StLQCqFvAxfJyos4rVZSK4XhQ9EK17Dvkw54QDY0
Message-ID: <CAFEp6-2aoQ_FRk=FJrgLvZ92BK-KMLjHtb407NMo+-6niMNZNQ@mail.gmail.com>
Subject: Re: [PATCH v3 18/24] media: media-entity: Support context in pipeline start
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Jai Luthra <jai.luthra@ideasonboard.com>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Naushir Patuck <naush@raspberrypi.com>,
        David Plowman <david.plowman@raspberrypi.com>,
        Hans de Goede <hansg@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Anthony McGivern <anthony.mcgivern@arm.com>,
        Vincenzo Frascino <vincenzo.frascino@arm.com>,
        Nayden Kanchev <nayden.kanchev@arm.com>,
        Konstantin Babin <konstantin.babin@arm.com>,
        Linus Walleij <linusw@kernel.org>,
        Michael Riesch <michael.riesch@collabora.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Antoine Bouyer <antoine.bouyer@nxp.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b241028 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=P1BnusSwAAAA:8 a=o2NEQ3SqNzGrECgs80oA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: uLQblJei7LvxqAS6uzzfulpzsQVBvE5A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX08u5sF0ypmCo
 B4YimhwM6ZA3bxB3XSkBZuvLH5pRZKJ7ndZCpWiBUOwWDFlwcUzVE4VSyeKWAWe3H+aKkkBNogA
 PNflW9hsxcFpRk3frDN/mr4wE9xZjG8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfXyp/0Uyb1w6/i
 fguVWvPQr5DJz0kKBIQjmYC5pA6TIS2csr/KLPNGNbEKRfHeGtUiUK3dD4erG2JH7+46gI81K0D
 T+Id1fUn5Lytf04Q9A107WcdFSe3CMs7B35PIq+MoSDpWfbBW7q4oyGt4UUeXd1XFld2FfjfqWL
 Qq9zzTY7JFmO/I/8LUCLFNGAIJDd/XkCISl9wVJWnr+5GgAWi3TLhkKefUQNY6YuRKzq322U+wm
 VDCIJjNdr7eghP9+jV3C7zBJi9KI6ZpqCMLxI0ScxejmTkodV62oda6nb+pAZ8jCCRFcV9Yw2FR
 Hqn8vBvRrtKCmG0pgVxS0/KqPyNnu1I922PkGTROAEmdntKenz+PI78bQ5F1Uaq6w5jfR3nyAtj
 3MRbBxCbKywHJTWR6UmlUheAE8Dj8ysafCeSNEkrnBooi3uWnJXmpZrs7YkBrk3PKTgbQ1ZJ2hi
 rNtssI5Q1j+wKjBES7Q==
X-Proofpoint-GUID: uLQblJei7LvxqAS6uzzfulpzsQVBvE5A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170066

Hi Jacopo,

On Thu, Dec 17, 2026 at 10:53=E2=80=AFAM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:
>
> Add helpers to propagate an execution context when starting the media
> pipeline. Starting a pipeline with an execution context implies that
> when creating the streaming pipeline all the entities part of the
> pipeline shall have a valid context associated with the media context in
> use.
>
> When creating the media pipeline increase the device context use
> count to guarantee that during the streaming phase drivers will
> always operate with valid contexts.
>
> Add 'overrides' for all the video_device_pipeline_start() and
> media_pipeline_start() variants to support contexts.
>
> Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
> ---
>  drivers/media/mc/mc-entity.c       | 146 +++++++++++++++++++++++++++++++=
++----
>  drivers/media/v4l2-core/v4l2-dev.c |  44 +++++++++++
>  include/media/media-entity.h       |  56 +++++++++++++-
>  include/media/v4l2-dev.h           |  57 +++++++++++++++
>  4 files changed, 286 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/media/mc/mc-entity.c b/drivers/media/mc/mc-entity.c
> index 0b4d2127efb6..eb94430082c2 100644
> --- a/drivers/media/mc/mc-entity.c
> +++ b/drivers/media/mc/mc-entity.c
> @@ -773,8 +773,49 @@ static int media_pipeline_populate(struct media_pipe=
line *pipe,
>         return ret;
>  }
>
> -__must_check int __media_pipeline_start(struct media_pad *origin,
> -                                       struct media_pipeline *pipe)
> +static int
> +media_pipeline_validate_context(struct media_device_context *mdev_contex=
t,
> +                               struct media_entity *entity,
> +                               struct media_pipeline_pad *ppad)
> +{
> +       struct media_entity_context *context;
> +
> +       if (!mdev_context)
> +               return 0;
> +
> +       /*
> +        * It's not mandatory for all entities in the pipeline to support
> +        * contexts.
> +        */
> +       if (!entity->ops || !entity->ops->alloc_context ||
> +           !entity->ops->destroy_context)
> +               return 0;
> +
> +       /*
> +        * But if they do they should be bound to the same media device c=
ontext
> +        * as all other entities.
> +        *
> +        * media_device_get_entity_context increases the ref-counting of =
the
> +        * context. Store a reference in the ppad for later decreasing th=
e
> +        * reference count when the pipeline is stopped.
> +        *
> +        * Fail validation if no context is associated with this media co=
ntext
> +        * and be loud about that as userspace should be informed it has =
to
> +        * bind all entities of the pipeline in the same context.

Isn't it a bit too loud for a user related error though, it should
already get an error returned, maybe a simple dev_warn would be
enough.

> +        */
> +       context =3D media_device_get_entity_context(mdev_context, entity)=
;
> +       if (WARN_ON(IS_ERR(context)))
> +               return -EPIPE;
> +
> +       ppad->context =3D context;
> +
> +       return 0;
> +}
> +
> +__must_check int
> +__media_pipeline_start_context(struct media_pad *origin,
> +                              struct media_pipeline *pipe,
> +                              struct media_device_context *mdev_context)
>  {
>         struct media_device *mdev =3D origin->graph_obj.mdev;
>         struct media_pipeline_pad *err_ppad;
> @@ -834,7 +875,15 @@ __must_check int __media_pipeline_start(struct media=
_pad *origin,
>                 }
>
>                 /*
> -                * 2. Validate all active links whose sink is the current=
 pad.
> +                * 2. If we have a media context, ensure the entity has a=
 device
> +                * context associated with it.
> +                */
> +               ret =3D media_pipeline_validate_context(mdev_context, ent=
ity, ppad);
> +               if (ret)
> +                       goto error;
> +
> +               /*
> +                * 3. Validate all active links whose sink is the current=
 pad.
>                  * Validation of the source pads is performed in the cont=
ext of
>                  * the connected sink pad to avoid duplicating checks.
>                  */
> @@ -880,7 +929,7 @@ __must_check int __media_pipeline_start(struct media_=
pad *origin,
>                 }
>
>                 /*
> -                * 3. If the pad has the MEDIA_PAD_FL_MUST_CONNECT flag s=
et,
> +                * 4. If the pad has the MEDIA_PAD_FL_MUST_CONNECT flag s=
et,
>                  * ensure that it has either no link or an enabled link.
>                  */
>                 if ((pad->flags & MEDIA_PAD_FL_MUST_CONNECT) &&
> @@ -910,6 +959,9 @@ __must_check int __media_pipeline_start(struct media_=
pad *origin,
>                 if (err_ppad =3D=3D ppad)
>                         break;
>
> +               if (err_ppad->context)
> +                       media_entity_context_put(err_ppad->context);
> +
>                 err_ppad->pad->pipe =3D NULL;
>         }
>
> @@ -917,19 +969,35 @@ __must_check int __media_pipeline_start(struct medi=
a_pad *origin,
>
>         return ret;
>  }
> +EXPORT_SYMBOL_GPL(__media_pipeline_start_context);
> +
> +__must_check int __media_pipeline_start(struct media_pad *origin,
> +                                       struct media_pipeline *pipe)
> +{
> +       return __media_pipeline_start_context(origin, pipe, NULL);
> +}
>  EXPORT_SYMBOL_GPL(__media_pipeline_start);
>
> -__must_check int media_pipeline_start(struct media_pad *origin,
> -                                     struct media_pipeline *pipe)
> +__must_check int
> +media_pipeline_start_context(struct media_pad *origin,
> +                            struct media_pipeline *pipe,
> +                            struct media_device_context *context)
>  {
>         struct media_device *mdev =3D origin->graph_obj.mdev;
>         int ret;
>
>         mutex_lock(&mdev->graph_mutex);
> -       ret =3D __media_pipeline_start(origin, pipe);
> +       ret =3D __media_pipeline_start_context(origin, pipe, context);
>         mutex_unlock(&mdev->graph_mutex);
>         return ret;
>  }
> +EXPORT_SYMBOL_GPL(media_pipeline_start_context);
> +
> +__must_check int media_pipeline_start(struct media_pad *origin,
> +                                     struct media_pipeline *pipe)
> +{
> +       return media_pipeline_start_context(origin, pipe, NULL);
> +}
>  EXPORT_SYMBOL_GPL(media_pipeline_start);
>
>  void __media_pipeline_stop(struct media_pad *pad)
> @@ -947,8 +1015,11 @@ void __media_pipeline_stop(struct media_pad *pad)
>         if (--pipe->start_count)
>                 return;
>
> -       list_for_each_entry(ppad, &pipe->pads, list)
> +       list_for_each_entry(ppad, &pipe->pads, list) {
> +               if (ppad->context)
> +                       media_entity_context_put(ppad->context);
>                 ppad->pad->pipe =3D NULL;
> +       }
>
>         media_pipeline_cleanup(pipe);
>
> @@ -967,14 +1038,14 @@ void media_pipeline_stop(struct media_pad *pad)
>  }
>  EXPORT_SYMBOL_GPL(media_pipeline_stop);
>
> -__must_check int media_pipeline_alloc_start(struct media_pad *pad)
> +static struct media_pipeline *
> +media_pipeline_alloc(struct media_pad *pad)
>  {
>         struct media_device *mdev =3D pad->graph_obj.mdev;
>         struct media_pipeline *new_pipe =3D NULL;
>         struct media_pipeline *pipe;
> -       int ret;
>
> -       mutex_lock(&mdev->graph_mutex);
> +       lockdep_assert_held(&mdev->graph_mutex);
>
>         /*
>          * Is the pad already part of a pipeline? If not, we need to allo=
cate
> @@ -983,18 +1054,33 @@ __must_check int media_pipeline_alloc_start(struct=
 media_pad *pad)
>         pipe =3D media_pad_pipeline(pad);
>         if (!pipe) {
>                 new_pipe =3D kzalloc_obj(*new_pipe);
> -               if (!new_pipe) {
> -                       ret =3D -ENOMEM;
> -                       goto out;
> -               }
> +               if (!new_pipe)
> +                       return ERR_PTR(-ENOMEM);
>
>                 pipe =3D new_pipe;
>                 pipe->allocated =3D true;
>         }
>
> +       return pipe;
> +}
> +
> +__must_check int media_pipeline_alloc_start(struct media_pad *pad)
> +{
> +       struct media_device *mdev =3D pad->graph_obj.mdev;
> +       struct media_pipeline *pipe;
> +       int ret;
> +
> +       mutex_lock(&mdev->graph_mutex);
> +
> +       pipe =3D media_pipeline_alloc(pad);
> +       if (IS_ERR(pipe)) {
> +               ret =3D PTR_ERR(pipe);
> +               goto out;
> +       }
> +
>         ret =3D __media_pipeline_start(pad, pipe);
>         if (ret)
> -               kfree(new_pipe);
> +               kfree(pipe);
>
>  out:
>         mutex_unlock(&mdev->graph_mutex);
> @@ -1003,6 +1089,34 @@ __must_check int media_pipeline_alloc_start(struct=
 media_pad *pad)
>  }
>  EXPORT_SYMBOL_GPL(media_pipeline_alloc_start);
>
> +__must_check
> +int media_pipeline_alloc_start_context(struct media_pad *pad,
> +                                      struct media_device_context *mdev_=
context)
> +{
> +       struct media_device *mdev =3D pad->graph_obj.mdev;
> +       struct media_pipeline *new_pipe =3D NULL;
> +       struct media_pipeline *pipe;
> +       int ret;
> +
> +       mutex_lock(&mdev->graph_mutex);
> +
> +       pipe =3D media_pipeline_alloc(pad);
> +       if (IS_ERR(pipe)) {
> +               ret =3D PTR_ERR(pipe);
> +               goto out;
> +       }
> +
> +       ret =3D __media_pipeline_start_context(pad, pipe, mdev_context);
> +       if (ret)
> +               kfree(new_pipe);

Do you want to release pipe instead? what new_pipe is used for?

> +
> +out:
> +       mutex_unlock(&mdev->graph_mutex);
> +
> +       return ret;
> +}
> +EXPORT_SYMBOL_GPL(media_pipeline_alloc_start_context);
> +
>  struct media_pad *
>  __media_pipeline_pad_iter_next(struct media_pipeline *pipe,
>                                struct media_pipeline_pad_iter *iter,
> diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core=
/v4l2-dev.c
> index d38c7e6780f9..87a05eb716b8 100644
> --- a/drivers/media/v4l2-core/v4l2-dev.c
> +++ b/drivers/media/v4l2-core/v4l2-dev.c
> @@ -1267,6 +1267,36 @@ __must_check int __video_device_pipeline_start(str=
uct video_device *vdev,
>  }
>  EXPORT_SYMBOL_GPL(__video_device_pipeline_start);
>
> +__must_check int
> +video_device_context_pipeline_start(struct video_device_context *context=
,
> +                                   struct media_pipeline *pipe)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return media_pipeline_start_context(&entity->pads[0], pipe,
> +                                           context->base.mdev_context);
> +}
> +EXPORT_SYMBOL(video_device_context_pipeline_start);
> +
> +__must_check int
> +__video_device_context_pipeline_start(struct video_device_context *conte=
xt,
> +                                     struct media_pipeline *pipe)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return __media_pipeline_start_context(&entity->pads[0], pipe,
> +                                             context->base.mdev_context)=
;
> +}
> +EXPORT_SYMBOL(__video_device_context_pipeline_start);
> +
>  void video_device_pipeline_stop(struct video_device *vdev)
>  {
>         struct media_entity *entity =3D &vdev->entity;
> @@ -1300,6 +1330,20 @@ __must_check int video_device_pipeline_alloc_start=
(struct video_device *vdev)
>  }
>  EXPORT_SYMBOL_GPL(video_device_pipeline_alloc_start);
>
> +__must_check int
> +video_device_context_pipeline_alloc_start(struct video_device_context *c=
ontext)
> +{
> +       struct video_device *vdev =3D context->vdev;
> +       struct media_entity *entity =3D &vdev->entity;
> +
> +       if (entity->num_pads !=3D 1)
> +               return -ENODEV;
> +
> +       return media_pipeline_alloc_start_context(&entity->pads[0],
> +                                                 context->base.mdev_cont=
ext);
> +}
> +EXPORT_SYMBOL_GPL(video_device_context_pipeline_alloc_start);
> +
>  struct media_pipeline *video_device_pipeline(struct video_device *vdev)
>  {
>         struct media_entity *entity =3D &vdev->entity;
> diff --git a/include/media/media-entity.h b/include/media/media-entity.h
> index 873392cf3491..7ce1e95ffbc2 100644
> --- a/include/media/media-entity.h
> +++ b/include/media/media-entity.h
> @@ -22,6 +22,7 @@
>  #include <linux/types.h>
>
>  struct media_device_context;
> +struct media_entity_context;
>
>  /* Enums used internally at the media controller to represent graphs */
>
> @@ -121,16 +122,19 @@ struct media_pipeline {
>   * @list:              Entry in the media_pad pads list
>   * @pipe:              The media_pipeline that the pad is part of
>   * @pad:               The media pad
> + * @context:           Reference to a video device or subdevice context
>   *
>   * This structure associate a pad with a media pipeline. Instances of
>   * media_pipeline_pad are created by media_pipeline_start() when it buil=
ds the
>   * pipeline, and stored in the &media_pad.pads list. media_pipeline_stop=
()
> - * removes the entries from the list and deletes them.
> + * removes the entries from the list and deletes them. The context field=
 is
> + * populated only if a valid context has been associated with the pad.
>   */
>  struct media_pipeline_pad {
>         struct list_head list;
>         struct media_pipeline *pipe;
>         struct media_pad *pad;
> +       struct media_entity_context *context;
>  };
>
>  /**
> @@ -1219,6 +1223,39 @@ __must_check int media_pipeline_start(struct media=
_pad *origin,
>  __must_check int __media_pipeline_start(struct media_pad *origin,
>                                         struct media_pipeline *pipe);
>
> +/**
> + * media_pipeline_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @pipe: Media pipeline to be assigned to all pads in the pipeline.
> + * @context: The media device context the pipeline belongs to
> + *
> + * Mark all pads connected to a given pad through enabled links, either
> + * directly or indirectly, as streaming. The given pipeline object is as=
signed
> + * to every pad in the pipeline and stored in the media_pad pipe field.
> + *
> + * Calls to this function can be nested, in which case the same number o=
f
> + * media_pipeline_stop() calls will be required to stop streaming. The
> + * pipeline pointer must be identical for all nested calls to
> + * media_pipeline_start().
> + */
> +__must_check int
> +media_pipeline_start_context(struct media_pad *pad,
> +                            struct media_pipeline *pipe,
> +                            struct media_device_context *context);
> +
> +/**
> + * __media_pipeline_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @pipe: Media pipeline to be assigned to all pads in the pipeline.
> + * @context: The media device context the pipeline belongs to
> + *
> + * ..note:: This is the non-locking version of media_pipeline_start_cont=
ext()
> + */
> +__must_check int
> +__media_pipeline_start_context(struct media_pad *pad,
> +                              struct media_pipeline *pipe,
> +                              struct media_device_context *context);
> +
>  /**
>   * media_pipeline_stop - Mark a pipeline as not streaming
>   * @pad: Starting pad
> @@ -1325,6 +1362,23 @@ __media_pipeline_entity_iter_next(struct media_pip=
eline *pipe,
>   */
>  __must_check int media_pipeline_alloc_start(struct media_pad *pad);
>
> +/**
> + * media_pipeline_alloc_start_context - Mark a pipeline as streaming
> + * @pad: Starting pad
> + * @context: The media device context the pipeline belongs to
> + *
> + * media_pipeline_alloc_start_context() is similar to
> + * media_pipeline_start_context() but instead of working on a given pipe=
line the
> + * function will use an existing pipeline if the pad is already part of =
a
> + * pipeline, or allocate a new pipeline.
> + *
> + * Calls to media_pipeline_alloc_start_context() must be matched with
> + * media_pipeline_stop().
> + */
> +__must_check int
> +media_pipeline_alloc_start_context(struct media_pad *pad,
> +                                  struct media_device_context *context);
> +
>  /**
>   * media_devnode_create() - creates and initializes a device node interf=
ace
>   *
> diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
> index 0fe8248975f2..53d28617ece8 100644
> --- a/include/media/v4l2-dev.h
> +++ b/include/media/v4l2-dev.h
> @@ -602,6 +602,48 @@ __must_check int video_device_pipeline_start(struct =
video_device *vdev,
>  __must_check int __video_device_pipeline_start(struct video_device *vdev=
,
>                                                struct media_pipeline *pip=
e);
>
> +/**
> + * video_device_context_pipeline_start - Mark a pipeline as streaming st=
arting
> + *                                      from a video device context
> + * @context: The video device context that starts the streaming
> + * @pipe: Media pipeline to be assigned to all entities in the pipeline.
> + *
> + * ..note:: This is the multi-context version of video_device_pipeline_s=
tart()
> + *          Documentation of this function only describes specific aspec=
ts of
> + *          this version. Refer to the video_device_pipeline_start()
> + *          documentation for a complete reference.
> + *
> + * Validate that all entities connected to a video device through enable=
d links
> + * by ensuring that a context associated with the same media device cont=
ext
> + * exists for them. Increase the reference counting of each of the conte=
xts part
> + * of the pipeline to guarantee their lifetime is maintained as long as =
the
> + * pipeline is streaming.
> + *
> + * Context validation and refcounting of all entities that are part of a
> + * streaming pipeline ensures that device drivers can safely access devi=
ce
> + * contexts in a media device context during streaming. References to co=
ntexts
> + * retried by a call to media_device_get_entity_context(), are guarantee=
d to be
> + * valid as long as the pipeline is streaming. Likewise, the media devic=
e
> + * context that contains the device contexts is guaranteed to be valid a=
s long
> + * as the pipeline is streaming.
> + */
> +__must_check int
> +video_device_context_pipeline_start(struct video_device_context *context=
,
> +                                   struct media_pipeline *pipe);
> +
> +/**
> + * __video_device_context_pipeline_start - Mark a pipeline as streaming =
starting
> + *                                        from a video device context
> + * @context: The video device context that starts the streaming
> + * @pipe: Media pipeline to be assigned to all entities in the pipeline.
> + *
> + * ..note:: This is the non-locking version of
> + *         __video_device_context_pipeline_start()
> + */
> +__must_check int
> +__video_device_context_pipeline_start(struct video_device_context *conte=
xt,
> +                                     struct media_pipeline *pipe);
> +
>  /**
>   * video_device_pipeline_stop - Mark a pipeline as not streaming
>   * @vdev: Starting video device
> @@ -646,6 +688,21 @@ void __video_device_pipeline_stop(struct video_devic=
e *vdev);
>   */
>  __must_check int video_device_pipeline_alloc_start(struct video_device *=
vdev);
>
> +/**
> + * video_device_context_pipeline_alloc_start - Mark a pipeline as stream=
ing
> + * @context: The video device context that starts the streaming
> + *
> + * video_device_context_pipeline_alloc_start() is similar to
> + * video_device_context_pipeline_start() but instead of working on a giv=
en
> + * pipeline the function will use an existing pipeline if the video devi=
ce is
> + * already part of a pipeline, or allocate a new pipeline.
> + *
> + * Calls to video_device_context_pipeline_alloc_start() must be matched =
with
> + * video_device_pipeline_stop().
> + */
> +__must_check int
> +video_device_context_pipeline_alloc_start(struct video_device_context *c=
ontext);
> +
>  /**
>   * video_device_pipeline - Get the media pipeline a video device is part=
 of
>   * @vdev: The video device
>
> --
> 2.56.1
>
