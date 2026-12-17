Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533427;
	b=ppNNVyn9HTAqXe41Cn68OIwvxDCDLjfsEEnv8BYggzK4ZmE8SlE0bqpKDPuZEHfps3ze
	 Us5g4yV14itd9ESHwOoecokORIgT0LVt8fb68a4nSYSccNdNqsBMsJxtb3vmsMI31gXdl
	 VX3v1XUC5hsMmhTt8zT2BllAs1scpQ8ziYTrEeatSIvU6w9LF3op/VqR6T5l3ymL7d4H6
	 BD9Xmc7P3PsRre9xY/48MrDDiavGC5lnQkcaKsEFs8dId/oTGK1MW/WO83k66XVdQ6+7+
	 P0Ub4+F5lClu/4Dptb28AtfNWQEZSuKawe3DSgiRumYINptedExty9xuko03/zcxKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
	b=kwarkvro9hehwVMAgc/8LsI4z5rSGgePKeyKIqBzt7vBMw34/HYqD6jvAcOOEAYeFW7U
	 4x/dJVPUzE3aJ0wrzUJ+VSI3d0yT0EoJQYq8QGhXjQHcxXTUFRPlPsw7Z5r7N9UmUR+19
	 IqlXwiNA9s27kPOeLg1Q3rlnb1mB1WPTtVKJ4VP/tsAwaoIzyrTkDDS0QiyZme/34Bwhh
	 YEmurp6iUgF0hNpw21JR6M0mTAqHDSHxOiUih+0qDZaidrnYgx53encBMt9m45mCjByWE
	 f5L2xLszfsi1bYMrSAPvuK2x7Po36ALjEC6g3gmPi7K852P9O0nzZR4ecgzE7JSSDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4RJVTNh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iaE4CV/h";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EF6606C947
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EF6606C947
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4RJVTNh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iaE4CV/h
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8kR5045981
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KTCB78vctVz
	8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=; b=F4RJVTNhJQhzfJQtMVvzPo+xKit
	Wkndaml9q5svCG1vfECQw5KV385hUtedBfKe+A9pWbD/aIeFIbK5XkIB0zBX81oQ
	D1GW0eUV4CXSxVB6BSLAl5OXacJILWVX4ORDv+GFGTIHKPKaBh6I47JKS7UqzQmK
	Ji+5yGnQphiH0jg5Na7SSPC4zOVV+lFKIR3JTOhcqB6lEuzmDtuwYHaYyhyAW3l/
	Cez8hDXavExvpXjOHYxwFzYkQ1lv5grTAgKNSlilVIdRAiWCK0KoD7+0ru7ZIwvr
	cLIsVMCOFImx07OcfiXHrUHAoPeMXwGyzeL/Gt6KUvEGzejt+z/M4GBI+GA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgknut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:26 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so803658a12.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533425; x=1798138225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
        b=iaE4CV/hQ4xishORh/8aLXxSpIpehSi+kS7V3d1GqJRZi1k8C3RHPmONtdWO2SzOvq
         CpOfYKlrBWdoQGXfaweuwYeBiFpiCmV/Y5wWbkEt8YS2JwdmtA/4Y9sk0tXQO6TciNAO
         sBehUcnHZ6vbT4Wkfwon6Xwvej7G2EejDhtFnRxqO0v1rSRzkiWLERKtFiJmkBnL/CpH
         2Er16nfdrjofNoCrbRhO/Csh5bEaysOA2SQAnLEPuRvsrOJPFUjdziAUyen5bL1I9L5M
         cHPVj5W4dJ+g6iOBYv7tDKAL3EO8sMEPs3/ZGTUjo6cHbFeoSNsjVHaMJKzY6wXrcs5r
         kpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533425; x=1798138225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KTCB78vctVz8KoGTundCaPrWtQcq7pjRyZQbYb5e/Mc=;
        b=LlMLbSSnYl05Sb+fDcL0MJFSIV+QhFLnaX3/AwgYPKPSy+lUCH7J73qIQS08/doOnK
         nfFOki8salpGxHOOmV55YG7NZy/BRT44h+6v7PpXBGl+NlSdvuP80vQRBc48mzJQtc9L
         hYG7+laNuMrUIsVnHDQ8Hu5pvwaOV72ssXYJyyygvj8Xtip7OpNENev9j9kS8kgYDeS1
         ySJ2G/h6eWxbNdoUkegXH/koCUDe+3ZG0o0J7m9XekczDMVgHg3kxsA2GdMj3u/UuC9x
         QJupkJ07zKIGmPxbTXhm1YjmZO7IUYe5q7L853iyyq14xNLuXzir5b3WWd5w3BRyVFEw
         mbBQ==
X-Forwarded-Encrypted: i=1; AL+hErGLZJb4d0WEAkEhBdRsqn82gKjaAxfCEJd3EQKzzguPN9p/4rrR7TdqujaOA/dqqyr4fbsqNlv4OAOVmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFdk07/GeOKhKxL0AY3un/q1ZUTKMMetqq0DlAoLIAoZ4J7BdN
	tjB8ADfWyDgHYKUhKPee5XObesaO2ztYcJ9wWPJUnO/7Qa2K+ED+rHtkjRKCSwPYFJ2lsCbwG0J
	XnVXfYeoQSsaPRjmWRwG/AwE5CpNGcIxSUYavoIENrFIS8bPrIis3VUXch4aBWxb3yg==
X-Gm-Gg: AZFdTZdX+c1slEFih/dz0T2Cbh400EgeC6IlZBhDsG2X6rHWIiKdtJmSz9OryYfUkLB
	cOXYvgmsW58de9N/sW8Tyf4kH6KHd2E3eOfOEXpPlnEW5y8EJHORdrIfK48LAJaAZxTJfmTNlMz
	2Z1RbUy3zf8knTDHNX7BK4GV/I97tksO7j404GluJTVBljTDbJ/AcY0TDuj9J6L37RnSD4wC3E6
	J3Do2RpU/0jpjmf5Dor1TsRuoLLqnwjGHRwnOmUwzn/gp7SpOAJOiB9wGiu9HWzLUlUdVg7tzNz
	meX7DWucn6RYQ0KeihaRlHunp15wSoSdNO+Vd8O6HJ7azF3F+GBTXw0yFejWrPnASLs0qpOoUBd
	xCsu6Zyj93PFPqdlP6H2FJvGnNhMw4LWCa002bpsBFS4ivctCvpHKIJZz5e+MqVN73X3GQUz4vB
	i1wUFY5eieTR6Z
X-Received: by 2002:a17:902:e5c2:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f548fe8ec4mr26554555ad.53.1797533424989;
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
X-Received: by 2002:a17:902:e5c2:b0:2f0:30ad:b9e4 with SMTP id d9443c01a7336-2f548fe8ec4mr26554225ad.53.1797533424512;
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:24 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 33/36] MAINTAINERS: Add an entry for the Qualcomm AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:21 +0530
Message-ID: <20261217184700.2460913-34-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-GUID: Fbm5XVvxxHif4VPU6XBmrYZ9PEQALRYX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX72JF2a3RBnmR
 t1YlQo5RtmADgsauJJOcyEPcPW5TS5/WrmG+r/wLoQpF8Rk5ipIA+6hUVVKmlxO0vMTJTKqgs37
 nk8D7Ih/tICQnu9ceFqADAuGsekTISE4f1aSTVjfwmgfeKBeSWs0SowZtbGTtE45qd5zB5OOPRM
 a+EHdOimL9xZjF1gpa1A553x4EkJXA9sB7o6iMHDUZEuE2l0i76ft+ws6dL3sHQA9pDVj2UFDqb
 8ABrLtivjjxVrKbbbiiMXNAJkOFrgrQoRs2GEmyg8QkrjgJar/lNiekWbu7pQaIUIHfsrJyyaBQ
 XNvfhwGcqimW+q2uJDIhZjFE8aapdDYAwVKShq3uwnZSYtosr9rhzlDr+Ei3I6KSdcUbxE0oj19
 veNGhq0OR66L1196r4MqGLz+VC2nQ1//xMYmlrAgSnMwkJeKkB4ajyfE13+BX8n80hwcPvRpRYX
 wdNdlx182DT65Ebr99w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX+Y/9WFkTqyqW
 C2Jfs63LEraPqhf9TWZ9uw55aH+I4jDeVqfqkISoUj53dUrnk4tR2oVvTEd9kYw0k+fUXfidL6R
 V+S8s8ps657g3N8+mgMyMPGg8U7t9tw=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242ef2 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=j8Cu_9a8AAAA:8 a=1fOjjRI6dswQx0cew7MA:9
 a=3WC7DwWrALyhR5TkjVHa:22 a=A2jcf3dkIZPIRbEE90CI:22
X-Proofpoint-ORIG-GUID: Fbm5XVvxxHif4VPU6XBmrYZ9PEQALRYX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Add a MAINTAINERS entry for the Qualcomm Glymur AV1E video encoder
driver and its DT binding.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..ff1891ba33b6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22878,6 +22878,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/net/qca,qca7000.yaml
 F:	drivers/net/ethernet/qualcomm/qca*
 
+QUALCOMM AV1E VIDEO ENCODER DRIVER
+M:	Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
+M:	Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+L:	linux-media@vger.kernel.org
+L:	linux-arm-msm@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/media/qcom,glymur-av1e.yaml
+F:	drivers/media/platform/qcom/av1e/
+
 QUALCOMM BAM-DMUX WWAN NETWORK DRIVER
 M:	Stephan Gerhold <stephan@gerhold.net>
 L:	netdev@vger.kernel.org
-- 
2.43.0

