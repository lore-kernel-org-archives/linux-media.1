Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797972369;
	b=V0udEMgauaC6S8bJAGCX65PbHCzsZXwaZ7g4EbDD9CC7gDd7QrWsohih1pse1MArnwMI
	 0DSJIly8oi4JH7jfKuzcctUxTCEY3NIep6gQdZvmJyWWCPDe0XbHVrBATYRXtx9uTJ87F
	 /HY+VYL7K8VdK/MIMr0DsdRcQ99Tn8wmWPKUYtSIEoCZPqkVhRLEqMGnElU9hWiD5GAMD
	 GRMvGdR2+FusPyPnB9NCrjUjSz/gZhI3eVtCJkOPYBALibCBeHQ4ZFtiYMl4G4SEZ66t5
	 P2rPNVL2RLegmu/NJwYji4cTcf0WtaUl+Yz8u+vq28grf+hLeZaFWAicbacL3bbujfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
	b=1eomlN3exjWfdAsoHiPkP0cusQtzSvznYfIpW9p06bPB08i2PU8K3Xxx+1Z+K8F67j0+
	 vzSvVqMcQvFM5Dup3RNZ04YAGqcJWhhNBWurE49ioUrTsE7V3ohy8zeFKL6ZFDJf5seRP
	 LfDXwfHR7IJfWLq+h4j193TbXdXpVHaXjFjC4mXJt7zjb7YC2INhDKLOoHz9z25SVpU9M
	 LLPGTMeG0Tf20ch82ULMb7i3fwYMtJqDBTr68bIkInC/KWBmPIGtNqe5l+JVNj73sYPi/
	 DbXq93wMb+fuw3H/CnG6uqGi+kPJ1C9X6T+99orbIeiPW66tyctJSsvljnnwoNeSDkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D84606A33C
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 20:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D84606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZw7h607341
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=; b=RDwfF6cwllEHPv88
	I9GyvRZRN2Bf8UZBqibO4E0uZuPaLpHWpKrvYSGX9Y+XtWWfgttB3/EGTID0iQiC
	DDiweMiapv63RhuccJhbUSTAjapxyKTM/KO/os4ZyJpm8CyJPleYBDmbTQrJc+HH
	ndoKSDk/tjt4cvjy1KikCmo55PYgbdPXtr6DSOk+0hNGyNSKDMV0mZzWCs/knuir
	JkuxEtD2dE3azJs1RQXrYaoNPOGRyd/7aZPBoFnQ7IE82VXqsKkRvvRNSV4b9kun
	gU3l/0ZvLAgeJcMvNQFTXpc7uW8QpP92VnM+cFE9f1tmuZ94+VpOzAUEeerR5RMn
	e3pC6w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac8r5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso175865585a.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797972367; cv=none;
        d=google.com; s=arc-20260327;
        b=TqJsQp9EObc0TE0b8Seo0IKYawhytDNT7xxI9dMm2QNoPMkuoJ7eezO41XtKzON2TQ
         ugAgb6LmuauLYbIYNxl4qw8PvaFBq0wcfltFpZAEQuwZqFcRCYvua7bRrRo/+zlqrJMj
         zHW0ieJnAVKDT77eWA1BU+LnBFSyEUG38/aG1IcD7PuYoAg2/kDiPin8b2+yATIAfKKX
         aDu7qVmwfUUzVJd/PgRS5AExll31m1ppv0lYTU6Kqj0eeYqnTjLbWwPUhqIwcLc6kGSD
         ln8KN3KPiV6RzZQvioy5cP7pxLhgsDOdPbQvVASpSMzjLgcmTq33NL9/wimjI2bX8rZY
         e61g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        fh=dArkMT4Hke26X6Er7m/pcM0rPR//02qhfxLul346gO4=;
        b=Rq/VldoYLkllt7vPQ5q6coMQWS6hWzUFuyfzkhvaAccu7vpPiq+ffqHYovQhWplU5W
         CaJ40I0RRnwQcQox1oxTPSjJwMwFkejib4S8XyEOVc62x0fvq0nrZl2u9u53BT7NIj5J
         2boSNkK3D9RAbIDqqfZ04WEercPWyqwZ3cBMjohecztCQ9ImRGUBtQqVtFdWMQ3x20qs
         tfl7XF3X/CVj65TLrPK5c3r402dAzEX4+TM2uSsnUcjMqm6Yrns968qMHnqrqSOLLv7A
         bHAr1NxqSW9elLp2W2SqIS3o3EtvZ+lk9sXrdQkpAkyYtCJYwCguZ3y5ImNJWjBoAOyu
         CozQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797972367; x=1798577167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=hWa40BpavTg69rtkfW1Z2VH0lTQj8PhQuQQw0jY34t/Ugm/fRp5nlEFfOjgwa4N3nF
         VTdBDJBWRjMDXLoEuE6T99PIwDa/OLqR/LD02ftB0nWm0atoPKsZ2Z2MiZXkEmVUInIp
         fxTccNdqNCgj/Ww6G4Z3h+LWJGADy054/lJNyiZ+9nbfA/QOdACCicJCIpXjfSB0SegC
         hH1DPfuaxZzVdYuJm1N/PpXQIy61UA3XQY13gSh8KlpsPEN7jXmLVcXB9Vtlpkw+VwW7
         l94JfubWdfHJbL7Y2fY0pH2GJYichlBR5iXpxCw5E/pB38B1oACej8W8qnjeS/ZkMt9o
         K7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972367; x=1798577167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=C2cqtwDN+zLI5aNdfyJi2kDQkL3O1Z5oCovDLvle1FGbF9VdU7hmaHDydEM7Lv06mL
         k/Ki19XadtBYFTIvq6TuaMnDVXzVmdrDMXUOqo94PIXDRrkt3A2JuYgrSPbFPVi8bn0m
         MQKmEvGPozu/Q2w51gU5O7VxNXSMiwgW5Kc6oFeC2Wv5sUiV4PJzuixNgMm1bP1ryG0i
         zmn+iE4pmvfKEuX684b9adseDgXnrKjVPrCYXdPxdn4dOAvpR4wC/klxgVyWR7wHDLyq
         184Op3WEoyXgzWwVgMY2+e7OnnJ8m1DWXWjscS76t0PshP+ZuFEph7BUeBU5Bmnhibtq
         2wRw==
X-Forwarded-Encrypted: i=1; AL+hErFllJJBeuzN2U3/m1vHL9p7viF1spY4WLm+2mm/UdCld2pPYpmHukEbUhCY2uec3FvxJkp4HfKTXsO0jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtSPUOJChJ87Yv8YE6tCraoGXf5GReVqZrZVkDrkcywkCSHz0r
	qwOP1BXfB1fB+zs5HpsqIoWOMkjXE6LF3psDmD9Ug0L9ObP52V7BRV1484XyDk49aL19W7bW6rq
	ANw9HI0CuuBybcRyx6eFcj7YoPXYznFRk7EDVWK0I8sSVxm05+JaWT/5b5T/lKDS0fXEQJlnFLN
	NVJhIHbKgpnk4+nYWLSu9Y5QUtSalux4s0cqiuNf6P
X-Gm-Gg: AZFdTZfxFXiYdvllUL55PxrGlyesI5vAM2QmDQY6RNGKnxKYZlacJJJop5f0kthXPP+
	4hCd+IB6kQPlL8hjmhjG6o+ZABZBggRNrlLmP9lIsZMptqUsY5/kic0ir+Qzo/y7ntISePSG/oB
	zHozMbrKvgfDMafpQ5NBA4MBPFDOq2Ui/+VItTfOyyxT2BaVlJ9z1LPF1DnoYCDIumOe4/1KjB7
	wC2daARk5dpRbyHVRV4292rvUPFYwFLHtUrgdO8MPwrXBtYkRc1Y4y6F3OA3VIDuRdM2AzJS5vT
	P4PuUjkMD1V4ia+acfyXSJ7kdXobI2n6RwfpIug=
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id af79cd13be357-9562b83dcaemr617201885a.38.1797972367354;
        Tue, 22 Dec 2026 12:46:07 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id
 af79cd13be357-9562b83dcaemr617195285a.38.1797972366805; Tue, 22 Dec 2026
 12:46:06 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
 <179795397462.221401.4069527757164235286.b4-reply@b4> <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
In-Reply-To: <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 21:45:55 +0100
X-Gm-Features: Aa3M54ocHuAmFrWThBkc875eA1MVjbChwRfYTM1yRw28C4R2gQTo01pvSJ7IcIg
Message-ID: <CAFEp6-2-jMaT1JXCWXva5Sv_rtu-FSMAR3r37FPGEvnuH-qH_w@mail.gmail.com>
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table properties
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "Bryan O'Donoghue" <bod@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: FFfknFx8h4RsYsOoDhw-1Fgb6NaoQJ0Q
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2ae190 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=OuZLqq7tAAAA:8 a=ukP0vH8hnOSFVnnFPhwA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX023U5XIRyYLk
 U2nYQunIZBxw73rctwmPFm9xqNQx9qfA35ZYnWY8VNvMaFALpzQaUtThi/KWyBnSfAr1ZpuU23D
 WeE+aPugVRYB2bnYrLaDaXNKSArFJUiA+GaoKmsGIa5QQEzxVlWEarBOElNjKRE+uf0GMF4d7Fs
 wI8W2nJxv0ber9SjfUPkJQ5AzJYJTBUAT7rJwqYKD8TUJmGDzsZsCY54d+7fawTP72CNqLVrKST
 CRFiaqntRJuowAdzbouBP7yoGzpeJ3YmNJO/Ik6gMVgamsymrONbY9RxfahJcMKlAs4Oeq2nDnA
 gKoQxLm22Z7q/HmG/e9xRnMjffqbj46HksatzlDsKpEibDs2MuxzA1BI/H/De9g1XTJr9gGBg3i
 ob9gDtEES981ZraYrioUOjDuWI45iCKEfNkPqPWf5Fjhq0ilTIYjiuAbTTwTUiIEZ1xWRTKXlug
 OABQmu84vtpG45/LiSw==
X-Proofpoint-ORIG-GUID: FFfknFx8h4RsYsOoDhw-1Fgb6NaoQJ0Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX2CPrjehI5D8e
 WHRi6QRXWSAflm6jykoXu36kWvLBZlAJRcoRWcwTfixvVmFFO2N02YMeKN08+JrDvKVfPEKck5O
 Jb6y8eKg6+odovGxbY/pwUX5B5rvxE8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220066

On Tue, Dec 22, 2026 at 5:47=E2=80=AFPM Muzaffer Kadir
<muzafferkadir@mainlining.org> wrote:
>
> Hi Krzysztof,
>
> Thanks for review.
>
> On Tue, 22 Dec 2026 16:39:34 +0100, Krzysztof Kozlowski wrote:
> > On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
> >> CCI support for opp tables were added in this commit:
> >> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock ra=
te")
> >>
> >
> > Hm, so how was it even tested if DTS could not have any opp-table
> > reference?
>
> I can't speak for that commit. I tested it here with the OPP table
> from patch 8, on GM 5 Plus (shamrock).

To provide some background, although this was not the primary
objective, the mentioned patch does indeed introduce support for
DTS-defined OPP tables, as it relies on the dev_pm_opp_set_rate()
wrapper to set the clock rate, making it DTS OPP-table ready. However,
dev_pm_opp_set_rate() also sets the clock rate when no OPP table is
defined in the DTS. In that case, the available OPP rates are
determined directly by the clock's capabilities. This is the
configuration against which the patch has been tested so far. No
DTS-defined OPP table has yet been used for this purpose.

So it's important to double-check that the CCI bus frequencies and
voltages are correctly correlated/applied (e.g. by inspecting debugfs)
in regards to the DTS-defined OPP table.

Regards,
Loic

>
> >
> >> But wasn't documented.
> >
> > It is one sentence.
> >
> >> Document it so we can use operating-points
> >> on cci.
> >
> > Explain why do we want it briefly. We do not accept new bindings just
> > because someone sneaked in via driver subsystem without review.
>
> CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
> each rate needs its own VDDCX level. The OPP table describes which
> level goes with which rate, so the driver can request it.
>
> I will improve the commit messages in v2.
>
> Best Regards,
> Muzaffer Kadir
>
