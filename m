Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029620;
	b=2Axb/nX7FHNuN4RQZAWe7VG68Rrzm37dCmvubZay8PiIWI9PBEPP5roFmQaC4iiy6DNp
	 Oxuk+1Jwl5380NMKttFAjOjtvnNDYAmNj+ZPBqJon0w9nVBqHh68GBuLxoaGk3lo8Mar9
	 cJwG2u7ckT2vvC1QTV4E2POOd2v7AH6Xxp3TVvlV1n02mS74wOl21Od3JlXdZgq5kYdz4
	 nmsycnH2vYPMPN2hfliieOCy23F160xMsLKhdZJUYM8q8q4IADR8bUivk+2XkKgQ8DKpS
	 bqF/RCb8tihJCwpMqlrxEC8c93i89Z0wjIOlYKSVphD7Ou0N8a9HNFjhtQX+kPB8FgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
	b=Tx9xE1K6FWs0zvJkGBDYfEevur1lG89Zai+lvEelcNw9LyuPiOZrchBw86pb/dDPYxCk
	 uweSJW2Gs0+27fqIXakk5conHTLrjwK0YES21YVuix1I3HNKVCUwSA+DAdT2WNEfpTF+S
	 Me8VcgOaXPPWXDrPEnKV88C/SYB3ubug7hF2WzBE2C8fOqkPu6oXeHa906r514l0d83Z9
	 jlaZEWh8ydLvUkhpQkQJ71xeFIZRrIqquUu9qq+KMV42Uov4ww8LpI19nGq/7Qm8CX75Z
	 UxXq2EkirPBSUYtepo4+JMNOK13gbJKRN3caJtp3Htj4jigPAdFPqfrZfdg0aVKvjyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsCkghx6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHtRXH0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113DC606A32D
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113DC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsCkghx6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HHtRXH0t
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7De6p265122
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=; b=NsCkghx6yXuImN+D
	mYkOPgjvulVOeAVnKOZEqW0hItLG7sQHvBtt2CJyPiL3xsPYVaKD2ZyNMsNmCNRF
	dh4WD6bDWp5eOrgowd4uxM/4UvXD+eaI+fnmq+dzOYFmH1ikxTiqSnj4uxqoS2+H
	Ki0k1X8GPVgoNv3hO/tcFCVdcqUWLFqrrsf/VId8zIW1c+psOxGC62/6D9IHZg+W
	GqW8Y4xWm9ECOMEyNhBqjwn2TK4E0vDC/1HZRAtRpYWZ3bsCpsLFi133dpL7Cwc2
	/Y1PexuAeOrBOptZG0EeyZ8PgFKzy2MXeB8E2WfD1lUNqtoo+1IPSuva7JGDs+Hh
	WYeeBA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgekt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:06:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so1351756385a.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 01:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029617; cv=none;
        d=google.com; s=arc-20260327;
        b=kbuEZIk0UZI0obDZ1r5OzayfYWzYB5TW70JuuTCFxONSQ1rL6ovzpNElou9eQSdw6T
         luhKVHjgZc+vigKR/OFLzjDR5CsDrin8WdBBNbULWh6ZmmHyiTGLasPPdgu1gZTGlyjK
         SNnVeHVduE/0wzQXBqGdYzvxwj71nn8fnXYbZ+ZtFWNUr8yi2cYChCAeaIyQrOEW477l
         5N6oT3J0X/UxTDVeKfNqx/NSE4QIIafjZxEyN7W+v3wgtBTNK+3SUrJnkQEBftjuT8c9
         T8nbLrYz0sfmkrv0GFr44vCkgsSm2c+by1sEXRBsrl3hpJ2xGJBUHD4Y9tHLgB/qHAXd
         qAjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        fh=hn1PQ6pTrSrwTiKiCQ76gSaps+dud/q/WSCKIL2YmSo=;
        b=YItnzS5QC1+B84vGbb+wI4vE3BDzGew0RtWaezAi+SauTyC5qaRVGj1XVC3kG7f75e
         daIN4byOPaqRlVyWby7VK727vRi0ztr5L/AV/AfgDfsNELb3ZgyigPGKgJ7CjSDm91h1
         FRdQ8jyjrTSKzMdSsgEukPSIsoUn1ut6Zs4K3OE72sIFUqDlfRgYxp7+MKCJo7w3DRxI
         vbk6GrcdnU6U9bhazpWNsAoRg/ebTxIHMtWqJI0dI8LF4024h9ZPTk3eZDj06aYZdQtO
         +ww1bNILgP4VARWi8+uru2W7jE3SNJFvpurniHA+3iIdwZse0cDrAjB1mWH5aw5+f/A9
         8sLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029617; x=1796634417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        b=HHtRXH0tQaoQ7ErLQIpi9BEgmXvw9kYH/hNOMzofsabpn026RAU2eAFoF/wbgmSexk
         1tJLaUCbBpgH0rv0WCCoEk235RQ9QTEFKRN9WWf23HSPBj2htdHHnQZAAEFpusVElePD
         Zjfg9oM0xsi6Rq7s/UskWRUSEVq64Hh1zHIRF5ofFjDL/hWVCfdZckrbEwHSN2DE43zt
         Za+u42H9D1mMIsSWocCoOd97KhFpyV2Vv3WJ154kQwqVRMUU76s1GflBURGGui95p/r8
         K+HbOFC+4NXGPKorYgspLYhSGbI+z6tJCLIxp4hKfyAkRwnh64Wd0WvKnJ3LvX713dhy
         E8xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029617; x=1796634417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATb4TCbCjJUdC4qScvVZyaW2o34GcjRfn8X0Sirfu68=;
        b=mzmZ0tFmF511XZ6k3Qlb+KrwlHGBYiYUQn8ZN6ubkkTkvhoNPwV6bQ6x++BCcD3zGS
         koJ0qfXddF8ZKwwgTZSe31yUN7u9+TM38xMcZRfjYc8JMLOztaQ/ZwXaHn0+avpjkzym
         S+/a1eiW47fQbL4aEfj0mldki+5dC1mZ/FKeKd9ZdR4Kal6gQ/LjPwjPeZkbx6WpVts0
         iwvBkXOiV2wSuyDAQkan5dyZLEZ1zM4rlJiv1JeYu//wtUDGh8PyDz6M8BB2lR2LWQjW
         3T7gQxQ+ePLWWoCda3w8wcvOEio9hdm82qvgYNKfkBdtgKavEeL19yKKodrx3QcTTe3N
         M3HA==
X-Forwarded-Encrypted: i=1; AL+hErEZ8+AMmm4Sm2UraR6QyXmvnhYp7bwCwefvqL5e197X3IEfpZGJ7W1rnhwgddW5XBnVP4P6VFuJmK7wVQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8aDdf6UXY5Ib507qdzMsrnqvvA2yED0Sqvvk9OSytN03g1MQ3t
	VXOZ8QVDA7gFEvPPnchXUWZxrVhY4g/fQuFrKy+9hvB2BuZc+DtrFlZ9lfemK+AMpWgDqFpAxe7
	yNFHxn7Y/Wkb+Zs74XX/+yz2WRyejb+Qdkr3W/RTjTQSr8BqKWMIFRLWuP3JTtN86Ux/tKib5yZ
	3ERGonMl1XfFbTC2YCY1s7vFQFmwg7UyYLlu4e4YXD
X-Gm-Gg: AZFdTZe31/TJzsLGRITbTLQhtEoX74PftwpPbOzc/x8nRuW/2d7NDfQK1wyURHsjO7h
	Xm6eCoENOOago6WI5UPWZhN/Pv8DCtrVSHz8310bz+rtnRN+uoEyxCIYKdtMrxQU6fL3RlI81WZ
	S9t69xwcyjLO1R/W2fc0hvfsedQl2pc8lnLtndUolhP/sfCURJ7JO1XSwx0jXZB7tXvu51yvItb
	RY4I4qBTlQ7yOH/Okk5lt7P6BSCHLZ+C3f9XKIIYrUiukYZj7tQyVhGdFG16bu9cuB61gw2rtwD
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a0b4dba25mr2452267785a.11.1796029617169;
        Mon, 30 Nov 2026 01:06:57 -0800 (PST)
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id
 af79cd13be357-94a0b4dba25mr2452264185a.11.1796029616674; Mon, 30 Nov 2026
 01:06:56 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-x1e-camss-csi2-phy-dtsi-v8-0-2793b8e5138c@kernel.org> <20261127-x1e-camss-csi2-phy-dtsi-v8-1-2793b8e5138c@kernel.org>
In-Reply-To: <20261127-x1e-camss-csi2-phy-dtsi-v8-1-2793b8e5138c@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:06:45 +0100
X-Gm-Features: Aa3M54pgugCRi0M6adyfWJ7SSeic-X7DulQASaU7p5jsrWCIPYba_cGtk_xRMKo
Message-ID: <CAFEp6-1=VXwp3majSU9QAcwZMdb9qz7petTiVy1S9Fz-Jh6EUA@mail.gmail.com>
Subject: Re: [PATCH v8 01/10] arm64: dts: qcom: x1e80100: Add CCI definitions
To: bod@kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfXz8pQ6muxC0sn
 cdjOKL/ZUU3Y6cIczXMSMGzzDmU2+gwfxdEWmdCLfGmqT1L6yepB3XFkki81Lq2tXdtdknp7iH+
 uUXDHFwzAUIuPtEHCcRlz3rZVyPIg2PCkum4PZcWUlknavlMF59RzC7GKKNaVtmvvBzV6qfxgUR
 z264XBXkCCzYF+4oe+NOP6U2JhTUxZA05QP+mfmDb+j2C9l/7WKdYczzK/n05UdTjuk8HyEWt6G
 5FdyVqm4z6X/sBHgjwcjzlPhSL8vzU3WUFbr8ugTMlPZuelx3TOEIT8Jwedscn3WkGTluf+GaWj
 lQ2sGCrj51AwHuuoUYJwtpByHQOqHpuYwFPphjEDoTU1hEpujskazGbgV5ymJD3QLZe3cD1SF52
 lKAbb/ClFGib/pB2kf+R/pMDeHlw/jSgmu9SMO+5cSyajuwwg0PEfpmwZPC1o6jUBt8TcPuMiHR
 RVCv0mNVDCMcJS1MbGQ==
X-Proofpoint-ORIG-GUID: OdN5TIIkE_3g_PytGEa9K2tSxohs0otT
X-Proofpoint-GUID: OdN5TIIkE_3g_PytGEa9K2tSxohs0otT
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d3cb2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=Bx0lL7UsNISbB2kDjBIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX05P7/MPvDGBz
 Sui9z/gMVaIzvZELLw117uKto1RyvyGhbICgW34MOqFffvndVsyjySm2VqDJVVIA1hTa9A/vmyl
 aRy/RLec1Pid/4Eu3zu7ypXnncNqBWQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300036

On Fri, Nov 27, 2026 at 3:27=E2=80=AFPM <bod@kernel.org> wrote:
>
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>
> Add in two CCI buses.
>
> One bus has two CCI bus master pinouts:
> cci_i2c_sda0 =3D gpio101
> cci_i2c_scl0 =3D gpio102
>
> cci_i2c_sda1 =3D gpio103
> cci_i2c_scl1 =3D gpio104
>
> The second bus has two CCI bus master pinouts:
> cci_i2c_sda2 =3D gpio105
> cci_i2c_scl2 =3D gpio106
>
> aon_cci_i2c_sda3 =3D gpio235
> aon_cci_i2c_scl3 =3D gpio236
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi | 150 ++++++++++++++++++++++++++++++=
++++++
>  1 file changed, 150 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index 443c1a5c212d9..08ec53d01b802 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -5548,6 +5548,84 @@ videocc: clock-controller@aaf0000 {
>                         #power-domain-cells =3D <1>;
>                 };
>
> +               cci0: cci@ac15000 {
> +                       compatible =3D "qcom,x1e80100-cci", "qcom,msm8996=
-cci";
> +                       reg =3D <0 0x0ac15000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>=
;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_0_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +                       pinctrl-0 =3D <&cci0_default>;
> +                       pinctrl-1 =3D <&cci0_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci0_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci0_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
> +               cci1: cci@ac16000 {
> +                       compatible =3D "qcom,x1e80100-cci", "qcom,msm8996=
-cci";
> +                       reg =3D <0 0x0ac16000 0 0x1000>;
> +
> +                       interrupts =3D <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>=
;
> +
> +                       clocks =3D <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
> +                                <&camcc CAM_CC_CPAS_AHB_CLK>,
> +                                <&camcc CAM_CC_CCI_1_CLK>;
> +                       clock-names =3D "camnoc_axi",
> +                                     "cpas_ahb",
> +                                     "cci";
> +
> +                       power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +
> +                       pinctrl-0 =3D <&cci1_default>;
> +                       pinctrl-1 =3D <&cci1_sleep>;
> +                       pinctrl-names =3D "default", "sleep";
> +
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +
> +                       status =3D "disabled";
> +
> +                       cci1_i2c0: i2c-bus@0 {
> +                               reg =3D <0>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +
> +                       cci1_i2c1: i2c-bus@1 {
> +                               reg =3D <1>;
> +                               clock-frequency =3D <1000000>;
> +                               #address-cells =3D <1>;
> +                               #size-cells =3D <0>;
> +                       };
> +               };
> +
>                 camcc: clock-controller@ade0000 {
>                         compatible =3D "qcom,x1e80100-camcc";
>                         reg =3D <0x0 0x0ade0000 0x0 0x20000>;
> @@ -6145,6 +6223,78 @@ tlmm: pinctrl@f100000 {
>                         gpio-ranges =3D <&tlmm 0 0 239>;
>                         wakeup-parent =3D <&pdc>;
>
> +                       cci0_default: cci0-default-state {
> +                               cci0_i2c0_default: cci0-i2c0-default-pins=
 {
> +                                       /* cci_i2c_sda0, cci_i2c_scl0 */
> +                                       pins =3D "gpio101", "gpio102";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;

It is preferable not to use internal I2C pull-ups. The board/design is
expected to provide the appropriate external pull-up resistors.

> +                               };
> +
> +                               cci0_i2c1_default: cci0-i2c1-default-pins=
 {
> +                                       /* cci_i2c_sda1, cci_i2c_scl1 */
> +                                       pins =3D "gpio103", "gpio104";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +                       };
> +
> +                       cci0_sleep: cci0-sleep-state {
> +                               cci0_i2c0_sleep: cci0-i2c0-sleep-pins {
> +                                       /* cci_i2c_sda0, cci_i2c_scl0 */
> +                                       pins =3D "gpio101", "gpio102";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +
> +                               cci0_i2c1_sleep: cci0-i2c1-sleep-pins {
> +                                       /* cci_i2c_sda1, cci_i2c_scl1 */
> +                                       pins =3D "gpio103", "gpio104";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +                       };
> +
> +                       cci1_default: cci1-default-state {
> +                               cci1_i2c0_default: cci1-i2c0-default-pins=
 {
> +                                       /* cci_i2c_sda2, cci_i2c_scl2 */
> +                                       pins =3D "gpio105", "gpio106";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +
> +                               cci1_i2c1_default: cci1-i2c1-default-pins=
 {
> +                                       /* aon_cci_i2c_sda3, aon_cci_i2c_=
scl3 */
> +                                       pins =3D "gpio235", "gpio236";
> +                                       function =3D "aon_cci";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-up;
> +                               };
> +                       };
> +
> +                       cci1_sleep: cci1-sleep-state {
> +                               cci1_i2c0_sleep: cci1-i2c0-sleep-pins {
> +                                       /* cci_i2c_sda2, cci_i2c_scl2 */
> +                                       pins =3D "gpio105", "gpio106";
> +                                       function =3D "cci_i2c";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +
> +                               cci1_i2c1_sleep: cci1-i2c1-sleep-pins {
> +                                       /* aon_cci_i2c_sda3, aon_cci_i2c_=
scl3 */
> +                                       pins =3D "gpio235", "gpio236";
> +                                       function =3D "aon_cci";
> +                                       drive-strength =3D <2>;
> +                                       bias-pull-down;
> +                               };
> +                       };
> +
>                         edp0_hpd_default: edp0-hpd-default-state {
>                                 pins =3D "gpio119";
>                                 function =3D "edp0_hot";
>
> --
> 2.55.0
>
