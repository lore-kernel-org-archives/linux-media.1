Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480366;
	b=SPwFWfVoeQGCt3PeHBSX2lVadZu7SbVERBSWYEs5DUxUt8APVbnOPYey8dzCGD5/Qomg
	 Kaix/0AwFtaDrVSDCRETqQaMcGCWahfylzYoGVFanCff2ZtUl8hhqNbs4qE1k5Kh1Yctf
	 Zt91q+1CYCOH4VKlLAhQpJ6PI9hhK1+QY9s0sqL9mgyhceq9CuXVcOyfEcorKv5AHReO2
	 QHf/MftqbD5OalbMLfELR3r0j2u9o/a5ylXNYEFMlMtlkgy9wyOk3iLotUEWSN1jkquym
	 9Wuh2tBHBH9NE0iLtVd8eApZZvS8Z8VUuAl2x7FIEwkCbDrmWMALRUFvzffKwxf/DAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
	b=Zb41i3bE3QzMKeLXVTwEGGXSuP87v7M1ydVRv2R2vIbNJ+PsnS5nsjfgytkMCavVOVgu
	 VVC8QNgnk53vnDuftoGkJu6S3ciPc+McNCUIJXUAVt4Ceyqg2jFA1Kf9h7KVtGJqKGdjU
	 MhSbVSYzx/qua+VHKeU4hWn86ALQvm3hplgj8NpwBLl3dlixZTnf5kBetRdQL6zDeem1I
	 ClWOhWDf11aqKbw+ykK7G4JM0mncAFBODxavEp3Th6aBAc+DmNMEFTHUutd21rL9XyAME
	 4y5eTKgR/qdL5AvRym+DN3jifm7oMVrx7gHwFPfwjCV2dejqmz/QwdwYdVDubCJVfgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA9O5w0K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bt2tqFws;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C291606A332
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 14:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C291606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA9O5w0K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bt2tqFws
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5D6nGD1525578
	for <linux-media@vger.kernel.org>; Sat, 5 Dec 2026 14:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=htVV4c3f4El
	249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=; b=FA9O5w0KALv5+Taoh10wCKA1osW
	XctsWGfwVRiDhpgyRB6QZI/qvkgAUlD9Dv3W5nu5Gw+LMPx/dPIXsDi+6N6HLIdb
	16t3PYpCFlOeGReDH8hH/RC4wY7u3Mwl43wIaK0JQv2KopJkOGa5UKzEKBqUnbH9
	7f17bOuR1J43AbxAJyWBMBpzaKC+8Pf6rGck5sZXuqHtcFOuJGBzMO9Ijhx0bI2j
	uSmbTzykGEE2UM7cRTwXMXrL3j3TqpBNpEqPvYeW/kkwrBF8ICtCrPHrQoZpKFW6
	VjMayoDwPN67M+BRzoW/VaZYO5L/z3pLm7UQc/x+jAclgo4MkThrIGQuxOQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjth481-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 14:19:24 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b3b74c495dso28641067b3.0
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 06:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796480364; x=1797085164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
        b=Bt2tqFwsBajdjxT6w7/2uUGtO2XNzwnzTIXF5jPx9XCZZslYMachxX7FlQ3OCuCfz8
         sI0tSKEtKVw+SEt4sS04p4tYSO1oVRg3zqjV1Yrka+tbsLpt/vvOJJHDfTzmx3s1KX7a
         jxFsmKW6en0rCQDt1uD8APpgROj3MTgPJ0iwpu1Tw2wKxTsXikIeZX1Vr7iHkgJVIfoP
         HooKITKpHdVbndPkIrfeVXxzBk5toBoIZI54GZFSKLF1Gt9SiDym8YOtjnGxWAPtm19Q
         MXcbbr/ynqX7PrfnY6hODfj+bR4x2Fge208lnRnij6UwS2H+ynFTNkOo9PIDhSgXYBmC
         re3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480364; x=1797085164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
        b=GbGpBJxGYQ74Pp1RP0dXw+f/R+uoecggdGU4Vw6b5r9+Rdn/yRlVZFRGzbkFudD2XG
         RbF+cB9irJG1DXiKpK7NVSrUiKpyq45wY/gTkfGDNMVE0S3A1ah+yF0D4tq5WyijBSIk
         q178DFrPN5czJcY4E+u1RSDgF0awsZe/6Q+dRoVVDX/6AStXEHCn3pSN6adoTpYnLLgK
         PxywoSqxe+T8L7RQQ+jIDkN01Rk8uH13mjsjsTn+nPeD813crvDussq4yLDXTDhOP2gJ
         P0brfkE37GIoFXxB1ffXxu1K719A2BzCXUzkgUoXt+zRkOOH3W45xR0FRdKNBIzm9xUX
         brLQ==
X-Forwarded-Encrypted: i=1; AL+hErF1Pv6u3KDd/HQ8c83BSLg2P9vvNDqStqNZvYc8wWO9P4J7ZEeZ2PFO6AMrpkWIJ0J1Hj7PmbYU4VN54g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuCgLbLLPXJOuRvAKLBb7iedd36IbUHXLPJnoUZ/go4oA+J/tu
	kb6efbii0yePz/dZtP7+PJt7WVY0nU1kmk1XW0Nrg7nGXt8beSVlQDg2ueAZGGG1UIkCJSHJutH
	yHn1bZHzEk0QsdzONyTkHaZQinKLbShsmJKYvHuW+mx3AjmfnnTdVwKedskSzZGs71Q==
X-Gm-Gg: AZFdTZdLqpHhNOyRAN+IyMax0Mm3PlE/Wjc9X8zdkf2hxy/VJJvTsAwUgshnlGLhDv/
	+3/k+ZsVIDVXXuHoOuLFdOM4PBW88UCOC8fw571dumjE7sqhAADm2/1CCRI7m6TCvUwrbJgBziW
	yqInD08RN6HEKLLwYKaKjHGnApy80HPX2HwV92FJ/dEASBA59BMUJxGX3wdkHgMXQbvl1R7dd5C
	y2xkOlt8TODcu4xMs5ITaMdBEV4hYAc+QV2mQbtN81VAKDnXO4fIi2U8XwyBy2/rjg/waWpHYUk
	Jc/8flAC60INmmHqLTvp86Z0I6n2suCCVE9EqKa5XyOqWipa+aRuXpSyez/EUoO98qB/jSx5F/N
	11Mo1Q3B+DGriWXI5AbyPEcPpc8BuoTYhCbkrEJcExIoGqlr08clWW2kMrMZtjqsdE+tTscLtUR
	ev6ZzbdDdeBRg6OoN1ey/D1LxlcfgF5ejYSA==
X-Received: by 2002:a05:690e:439a:b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-67f7248645emr1198981d50.94.1796480364080;
        Sat, 05 Dec 2026 06:19:24 -0800 (PST)
X-Received: by 2002:a05:690e:439a:b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-67f7248645emr1198966d50.94.1796480363504;
        Sat, 05 Dec 2026 06:19:23 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm2278121d50.19.2026.12.05.06.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:19:22 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Hans Verkuil <hverkuil@kernel.org>, Dan Carpenter <error27@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] media: venus: core: look up static codec nodes among children only
Date: Sat,  5 Dec 2026 09:19:20 -0500
Message-ID: <20261205141920.2626417-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
References: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA1NiBTYWx0ZWRfX+LxTjWtFiEiy
 7j3+YQOhnVefOaC/8qSyWE732RwqkhO+n/cQ6/ZMBAc/93KwOnYpvfl+upWDWTYEhY+lbM43lMj
 Zgh2E2idI8lmXK0V5YhSm+QWGcIQOoZfMimaCRJSiKWUKPHwt+O5pRld/sBDx/gQenvRwUT8MiX
 EWbh31P2l48PLK265mqICAt3mC0elhmcOJbo27qyktcSdtmktE6JpP94hpaF58O0catZ1qJS14/
 X4pYXCV2pErvddYmqASMwsqzbY7WSbhn7uUw7luNibfZFjq8q1UWnY5imSSmDSrd6p6AOdgE/ig
 aUKDh5YpaVPUzsFs2hljMouWBUXlhbausVGNsrfQrClKw7V8d2Y8g7iVf6ELoSTsf1hlTRUBT6v
 72f9v9F90urYplsY5WGASCPYFqFaGE4ue/Q6q6nMiLQa6O0VO2qdDQ2vPJPea9Vrwd4BXNw04ap
 X0CgfAB4be59h4PmmmQ==
X-Proofpoint-GUID: FTtuLgytU6VK1k4nNUwTLEvURun10khM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA1NiBTYWx0ZWRfXwN7BxmXRuNQq
 nnUsZ6+PcjM88QYft1ro1CVXZtzQuWuAqbCWgMghLqQSQLSdQFcnJnWD4nh4S1H+d1WHXLdpYVn
 u7D62ONOuJbOm/cM0YzT2QCKgKrUhjI=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b141d6c cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=EPkoLpHGQP8tqR419VkA:9 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: FTtuLgytU6VK1k4nNUwTLEvURun10khM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050056

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # qcs615-ride
