Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315183;
	b=XUaDWSBEhS35W9gumDGwQbac92FdpzAsqzfOkwEd6G6lPgYmQ36q36YEaZ/2JQSVO6tI
	 CkA0VdT3OBmyrqSQ1PTh/JGS6BYyNZBvmMLrnRrB2b9n6z0Ijd0t3/awz2Ylxjin5wHQz
	 M6AqIxtqa295xbzV20m8p+yagqJ0xOcC43HJWDyUey1A+LJt5Aa9Qak7u6bwblGFPMpJn
	 w1qFLISYONTTXZdYpwZo0cMsubpjnxwQFbsDkGKe4tld1vyAkIW0r1A5MjvBqwqPXBSn9
	 PT7rGbtD6Evag7hEGZonIiDBHlyFNaHhTvl4eghTgjCsgF23gT1kTor5AQtF2NKV5Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nqCsgu0ttPRXiyrxwazsxC7njyOPw2j/ea+wyUSmnQY=;
	b=QP0w98SjTMN/12o2YiCCFiRxlHGv62rQgPwE9IelZJE8HG/Vax6q21JMIHk4HIsQ4WUK
	 xY4WFYDg54SewHeRNi9Y6To6glLXP/Z0/sfUUikNMJEuz90EmvKSbTyJdBDd5CN5rlu/o
	 dOTB5+QCg95hHQYhhF1YVPxxga4Mrwsn9w3VJzBKaFHMu/BiOGYY25PYJRnOqJjX9q1Eb
	 dFfslCkjKzxdAzdGgYpOGZVwa65iqOPzAGkJNkAot6l4flsR6ufHS1Uquus2R9mDoJowJ
	 14W23PN7uZ9hc55sSkf36cPo7xhuQmeuF+BAg3rocho8N+wBapBXYpflw1IevTvx2Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvFi9Esy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VKQvMGum;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A29A606A32C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A29A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvFi9Esy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VKQvMGum
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmIHI165193
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:26:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nqCsgu0ttPRXiyrxwazsxC7njyOPw2j/ea+wyUSmnQY=; b=OvFi9Esyqy8J5t8Y
	Dy6SDiZJTYfZ5pofKTd19xlVxjc/S1T3JWlvEaZb2T6zTLfj/FqShUTlMwueG1E2
	W4HCN1GuAACU3EjCj6QzwFt9bQz5UWvidX/JLbQ2rxVmZa0r4fmDr7aW3Z3BwGSx
	qzqGSOwAnrzJozxQhcSB+DrDmlHYGsSN55D1PCvWLZjoLczGSrXmFgBqseoAJsgO
	ludW1eT370cmB9c7aTywtLeTwV1nW7+SW9dz5bUJXLgrzBI0RbgH+35GWntU9TSB
	M+cQK06fh4PtxVm4/N1Nr2TP+ZTVUdKlrszByl+5pYeJFLiadEkm+wKFpncfnjH1
	xWx85Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9a928-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:26:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99076c676cbso2762483241.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796315181; x=1796919981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqCsgu0ttPRXiyrxwazsxC7njyOPw2j/ea+wyUSmnQY=;
        b=VKQvMGumYgjZFxh7gx/s7R5xzoFTlyaTGNQDBjCKXPrbKRinaEV09qh1tAau1XQ4Oh
         hGiVSDMh1iMfc1GlxhlGJ/mDNk5m1Wtly2KMsiQjUovNfXfki6hnp+YskNO5EpmT6R8M
         SN+XF2XsEOYs8x6ULzeh4YmaVGiT/vl2tPR6wQPzN0gRERwY/Iy3dQJit7X+DBtONBwE
         HHQcvfZbDBHml6HbHgUqTIGqEP/bU4xruPdkziTcZjo9YVJiQcqWyuxXHFDDFsjS1Gwe
         S04Z2ibytajzvQglJ9uCpNXgwKDEQP01gtJiVNifZ1GVXbm262ZZYZWdxUxDnM1qne+X
         8UuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315181; x=1796919981;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqCsgu0ttPRXiyrxwazsxC7njyOPw2j/ea+wyUSmnQY=;
        b=xgt5M+fwEdfs3xzJS4hlZZrThFRoG4sj2N/201nZPd45eg9IU6ItbDy9i+EAT784Nu
         D3jqXQ2RKs13SF1C9SyJxrf5xVNdPYCq9NVvamnKYM9wXpe9m9fCv9+DdBTmbuemsKMS
         YMALFeu7yxDQzb12/UeNW0ysJXZK3ONWcrlxhhbkp6IuTrCSRIGY5D4k+ZHFg+HNWZ+b
         DyRbcMG+C5svaEAeWmSnV+TWXqb13frwF4ai2DlA2V35tUHOT9ICtp5ylr3XL9JA2m4k
         AyoA0iYFQJSKeLDU8PII/HVA7q9rFeekj5zbmzAMc9sC4o6BlZiCu8pE9Ed69GjnnvA4
         lxzg==
X-Gm-Message-State: APuU4Z9CKFWS5aqPOJbDEv/wAwVvDZXW4tl+zivMj7AYoFtvB9QhMVcW
	11K+HlHp6W1n6DzD4VF3bNi4AxPOqHovZkZ2sJ+3m0D1LQ/fvNSuUeqjWRAwh86uJxtd2HfS5Zm
	BPfmreeub8z0H29di01svKx3mpMe+3dqaQvZR2jM1P22qhWHk7k1bueMUpdVUzVn95w==
X-Gm-Gg: AZFdTZdrMoaQx/W4jx7wWOmGSNiMAwkxauu8koIm8gpPrH6wXaNqbF51zpfxuZ3GfCa
	bWrTHlbYldDaq0YfIDycCMQ4RQmyr07gtCl8xVPEY7O9znO7InUOONMiiM2uv7kbsg9Q2NR8iIj
	chZNZFBawR0pr9YPfB2b79PKO/y8D8BZSbWTJl7ctza18iFUrfmNT05toXLBHZWkApEqKmSWEc5
	OThDzYWeYnTEqkdRT2SFDCjptOmWK8kzknX1dc2CeCl9sBGMYDEBcpQMewTJIoYTxoxwYyIbZcT
	DkoJeuT1wLMnCeadW+Hry+/LRFrWx4ZtqLgHTT+gHdf2oVBCdcnmzP/CV8pj7lDq844eiftUwmD
	jWKI1Fo/aJSE8ajgW6/aNJ4c18l875dYc0kZH344k/OTN1icP8OcL4suz5KUVM24L9JJCVez+sK
	dUlDphCMK31kHzrm89fDUvJDYU/vg4DgifQG7FgIuqzWE1jco/Rf9Kdgmdv6CBtroq5tzMGfXM4
	HRxM/y1Dmw1N4Qitn3w1d6XU+wC5tVa6tLy/OvKOW4=
X-Received: by 2002:a05:6102:290c:b0:779:5049:87b2 with SMTP id ada2fe7eead31-7d71e348050mr28930483137.0.1796315181268;
        Thu, 03 Dec 2026 08:26:21 -0800 (PST)
X-Received: by 2002:a05:6102:290c:b0:779:5049:87b2 with SMTP id ada2fe7eead31-7d71e348050mr28930417137.0.1796315180505;
        Thu, 03 Dec 2026 08:26:20 -0800 (PST)
Received: from ?IPV6:2001:1c00:c07:4900:cedc:3657:d7f1:7571? (2001-1c00-0c07-4900-cedc-3657-d7f1-7571.cable.dynamic.v6.ziggo.nl. [2001:1c00:c07:4900:cedc:3657:d7f1:7571])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm1589666b.6.2026.12.03.08.26.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:26:19 -0800 (PST)
Message-ID: <22ff0499-1427-4d2e-8326-4d30262773d4@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 17:26:18 +0100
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
Subject: Re: [PATCH] media: v4l2-async: link ancillary device runtime PM to
 the sensor's
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        kieran.bingham@ideasonboard.com
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org,
        libcamera devel <libcamera-devel@lists.libcamera.org>
References: <20260922-sensors_pm-v1-1-05adf2098b5e@adishatz.org>
 <462ca475-5b95-4804-83b9-15e7040a9997@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <462ca475-5b95-4804-83b9-15e7040a9997@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11982e cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=p0WdMEafAAAA:8 a=LCWlJkpBAAAA:8 a=6YWaI9_3j2N-BHR1yH8A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
 a=z1lahxahPt366DkPXCx7:22
X-Proofpoint-ORIG-GUID: C_AnVuqKcmVqfUGFXad7n1XThjZrHKSZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX/02xokuukeZz
 xbPTby27hfBJVdOD9lliUuMp3naUb9pcMHt0zGOe+yVhLoUFpKgmfcKMXwevCE83QgSfDWgrPrU
 NIR7giKTQgRCHgEypnWvw1+sNl9jf1Mw1/IF2wwxsLexoLn6/1XGx/IYt6tXVqeybcN7Du63Zyu
 pj3u+u3UPxN7uM5uOt+iYvuEslA2exoVb9VV7gU+fnfs1+4fpElZvb00pqRBeiCFE3G5rTzlhRz
 I+LFbUO3oVoyulmo1YycLfFKVZYZm9kmzbO/gpBZABywzmoo9IfRKEpBftpO64G+PmapQJmu7Wv
 vTPkWXwNnA6EE8CWJvrq5KT49SGl3jfHxx+o1dcun8NYwRMwdxab725qMf2a5GRsydkGgkNJqD3
 VkExrdd8i/wMb1Aoa7CwN9ULlTNpYo0b+pc+F16GQ++axIIsY1KtSYTHhWIZ2YfdErf53KzP1mQ
 0AfVLhOEvZzpaRgffkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXyHVQBZgAcXNj
 bctTqgWCAGNBhpGMerSeE5ue46TQB6EKmbMSQFzCzhnPEwnvRzMZQzid9mq1FF+BaxiXvPnLddD
 MY4Ucn7cxcSLrY+/L6OvoqV4685LKCI=
X-Proofpoint-GUID: C_AnVuqKcmVqfUGFXad7n1XThjZrHKSZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030065

Hi,

On 30-Nov-26 15:42, Hans de Goede wrote:
> Hi,
> 
> On 22-Sep-26 21:39, Cédric Bellegarde wrote:
>> When a sensor's fwnode references an ancillary lens or flash device
>> (e.g. via the "lens-focus" or "flash-leds" properties),
>> v4l2_async_create_ancillary_links() already creates a media controller
>> link between the two entities, but their runtime PM states remain
>> independent.
>>
>> This is a problem for devices such as VCM lens actuators, which are
>> typically spring-loaded: holding a position away from the spring's
>> rest point requires continuous power, and the position is not retained
>> once power is cut. If such an actuator is allowed to runtime-suspend
>> independently of the sensor, the lens can drift back to its rest
>> position during an otherwise active capture session.
> 
> In my experience at the moment we actually mostly have the reverse problem,
> on x86_64 devices a runtime-pm link is created from the VCM device
> to the sensor device, because they are both powered on through the ACPI
> power-on sequences from the sensor.
> 
> And VCM drivers power-on the VCM as soon as the /dev/v4l-subdev# device
> for the VCM is opened, which now also powers the sensor on leading to
> undesirable power-consumption especially since libcamera typically opens
> all v4l-subdev# devices as soon as a libcamera context is created which
> e.g. pipewire does.
> 
> I do like this patch though since I think it can solve all of the above
> problems in one go.
> 
> What we are seeing on x86 at least is that camera-modules are designed
> with regulators, but also e.g. power-down / reset pins shared between
> sensor and VCM, assuming that the sensor + vcm are always powered on/off
> together.
> 
> And sensors are already powered-on only when streaming (vs the VCM
> drivers powering them on as soon as the /dev/v4l-subdev# device is open).
> 
> So what I think we should do is:
> 
> 1. Add this patch to always automatically power-up the VCM when a sensor
>    powers up (so when streaming for proper sensor drivers)
> 
> 2. Drop the runtime_pm_get() and put() calls from the open()/close()
>    v4l2_subdev_internal_ops for VCM devices so that they no longer are
>    always on as soon as userspace has the /dev/v4l-subdev# VCM node open.
> 
>    This also requires no longer probing / powering up during probe() as
>    this will fail when patch 3 is added into the mix.
> 
> 3. Drop the runtime-pm link added by drivers/media/pci/intel/ipu-bridge.c,
>    removing:
> 
>         device_link_add(&vcm_client->dev, data->sensor, DL_FLAG_PM_RUNTIME);
> 
>    which is in essence the same link from this patch in the other direction.
>    Note:
> 
>    3a) This needs to be last to avoid regressions.
>    3b) Maybe we should not drop this, avoiding the need for changes to
>        probe() in VCM drivers. Although IMHO just delaying the VCM detect
>        code till first power-on would be better.
> 
> Assuming we can all agree as the way forward to solve the power-management
> issues surrounding VCM devices then a series implementing this would be very
> welcome!

Ok, so thinking more about this I'm afraid that this is not going to work.

The problem is that on x86 the sensor must be powered-up *first* since some
of the rails, etc. are only described on the sensor side. So the existing
runtime-pm link from VCM to sensor on x86 is correct.

But we do want to get rid of the auto power-on on /dev/v4l-subdev open and
instead only power-on together with the sensor, but *after* the sensor's
runtime-resume method has run.

So what I think we should do is resurrect this patch-set from me:

https://lore.kernel.org/linux-media/202409a01211834.145186-1-hdegoede@redhat.com/

One of the objections against that one was (ab)using the s_stream() API:

".s_stream() doesn't conceptually make sense for VCMs. Furthermore,
.s_stream() is being replaced with .enable_streams() and
.disable_streams(), which will make even less sense. We need a different
API."

The other objection was about the design of it. But based on the libcamera
softISP from last week where there seemed to be consensus that powering
the sensor and VCM on together is what we want since the hw is often
designed with that in mind and powering on only 1 of the 2 often leads
to problems like the unpowered device blocking the i2c bus.

So my plan is to write + submit a new version of the linked patch,
but then use pm_runtime_resume_and_get() on the VCM's v4l2_subdev.dev
instead of s_stream(). As suggested by Sakari in his review of
the linked patch.

Combined with a suitable autosuspend delay on VCM drivers opting 
in to this behavior so that the VCM does not turn off + on again
on a quick stream stop + start to change the sensor mode.

Regards,
 
Hans


p.s.

We could go further then this and make the v4l2-core also do
the pm_runtime_resume_and_get() for the sensor itself on stream-on
this way we can runtime-resume both before doing any I2C transfers,
which is really what we want because of the 2 being so tightly coupled.

And also moving the runtime-pm management into the core instead
of having every sensor driver do this itself on stream on seems
to make sense to me.






> 
> 
> 
> 
> 
>> Add V4L2_SUBDEV_FL_PM_LINK to allow an ancillary subdevice to request
>> that its runtime PM state be linked to the associated sensor.
>>
>> Signed-off-by: Cédric Bellegarde <cedric.bellegarde@adishatz.org>
>> ---
>> Link runtime PM of ancillary devices such as lens actuators to their associated sensor,
>> while allowing actuators to autosuspend when idle.
>>
>> Example usage:
>> https://gitlab.com/gnumdk/linux/-/commit/82b2d71415a1d95b2170e19ce025afc8bbdcf145
>> ---
>>  drivers/media/v4l2-core/v4l2-async.c | 18 ++++++++++++++----
>>  include/media/v4l2-subdev.h          |  7 +++++++
>>  2 files changed, 21 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
>> index 460bf3dbbb88..22df627153b8 100644
>> --- a/drivers/media/v4l2-core/v4l2-async.c
>> +++ b/drivers/media/v4l2-core/v4l2-async.c
>> @@ -318,6 +318,7 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>>  {
>>  #if IS_ENABLED(CONFIG_MEDIA_CONTROLLER)
>>  	struct media_link *link;
>> +	struct device_link *devlink;
>>  
>>  	if (sd->entity.function != MEDIA_ENT_F_LENS &&
>>  	    sd->entity.function != MEDIA_ENT_F_FLASH)
>> @@ -331,11 +332,20 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
>>  	}
>>  
>>  	link = media_create_ancillary_link(&n->sd->entity, &sd->entity);
>> -
>> -	return IS_ERR(link) ? PTR_ERR(link) : 0;
>> -#else
>> -	return 0;
>> +	if (IS_ERR(link))
>> +		return PTR_ERR(link);
>> +
>> +	if (sd->flags & V4L2_SUBDEV_FL_PM_LINK) {
>> +		devlink = device_link_add(n->sd->dev, sd->dev,
>> +					  DL_FLAG_PM_RUNTIME |
>> +					  DL_FLAG_AUTOREMOVE_CONSUMER);
>> +		if (!devlink)
>> +			dev_warn(notifier_dev(n),
>> +				 "failed to link power management of %s to %s\n",
>> +				 dev_name(sd->dev), dev_name(n->sd->dev));
>> +	}
>>  #endif
>> +	return 0;
>>  }
>>  
>>  static int v4l2_async_match_notify(struct v4l2_async_notifier *notifier,
>> diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
>> index d256b7ec8f84..9f64b10afd10 100644
>> --- a/include/media/v4l2-subdev.h
>> +++ b/include/media/v4l2-subdev.h
>> @@ -972,6 +972,13 @@ struct v4l2_subdev_internal_ops {
>>   * - Multiple streams per pad are supported
>>   */
>>  #define V4L2_SUBDEV_FL_STREAMS			(1U << 4)
>> +/*
>> + * Set this flag to keep the subdevice active while its associated sensor is active.
>> + *
>> + * This is intended for ancillary devices, such as lens actuators, whose
>> + * hardware state or physical position cannot be retained while powered off.
>> + */
>> +#define V4L2_SUBDEV_FL_PM_LINK          (1U << 5)
>>  
>>  struct regulator_bulk_data;
>>  
>>
>> ---
>> base-commit: df2908090cda368b01ff43709f51890076c56157
>> change-id: 20260911-sensors_pm-787eac01aa18
>>
>> Best regards,
> 

