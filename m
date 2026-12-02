Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205619;
	b=vkftXVdiFPMjaZUizqINCFrd93666tTq1IkQXdDAZ2MjBoFPFnf73u5zFHXxHMRGdY4E
	 An8esspUR1PiJF5/KoT8UZRYZNr1yqzDDGou7BZs60ewef7X7ZzTFjGLAhX3CwuQo7wwS
	 RGOfJuaIEg9pALWimhOwBfpy/vQ1af6OKRa0khUyPyNiw3K5kGROio9XLzsk225zuJl4n
	 3V+F/fifqjnRsHk7TUQMs0Cxpj2TeHaLb8BbodGtJbuyqMex7k3whks4gLW7zO8TKuO5o
	 KUnsOvugR8ikXm7cEtMfK49fsgKQG72L8WNs3M4HMLxiBUF171rj2kQqIjB4lZsnjwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
	b=C5ca3LMk5a8MBxYJnQITfGw4aOdZonh90C8ql6dhjiu9/1W3kvuA8TckdT8h14bfcpA9
	 W1wYIs8HK8iGGpSzK/d5EBb7UqdA3+Rk2a8KA9brpmxtUumMsB1RPBtlcQENBH+gGIyga
	 SDFTDlwaJGieNX9PiARqnUpRzsAErhKQlyjOfy2GweY2dVt6L+UoiJMNMTsMA1MJAdoPx
	 QH1lE6PuWYBCxsyOH65/GLtBNhRQO4axHwUJRw33/DBbx2aAdySeTKonS6RaXIXlz42LK
	 KzQi/kerbHqqwij5DibglgljwXGEfX5v3ztqXiLHXwo8XRKZnh2B2r34/GRRNpj+vIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MJ6yqI/l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDDB606A32E
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDDB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJ6yqI/l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLd63193174
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:00:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=; b=jrGCyn7gva0KmTEu
	TmSe18jsP4GrdvVBwrOV5c8NwvIuHVv0q4UgvARg/i6mNNgsKOcJ7vO2mP1nsYGy
	MEwKkZD0tukQOizD70WOIKC5Dz+mAPhZwhAD9ePOe1+eiidQsp9rZTqwq4UyWCQp
	mbWBcKoaNF8V52EccPGW3qCzNUc2cM7VT6ANodj3sE2YXpt0ex4pDQIPIIbl8cXo
	OE5QEPV1TZScGDQMsqr5Y9KxRyfwYJ4iOz+XJX/B79FEyJjDSPK9wwXAiNHtTXyZ
	HlS7tDsLnGdH98U7ljHvh37ei/2hYc/da2p6mfgGmMZ+ceWAo+gF5/3cPYG2dFJv
	NXnGeg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m930nx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:00:17 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9212335e257so139081326d6.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205617; x=1796810417; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=MJ6yqI/lcq1VfatfiGNqlKhVKZSloW+m5cmeeS2uQTvwseEt/MtUr+SgUfXVU7BdCf
         AL8sF+/ET+zi7Go8t+95/UUqKXEdQyhKsF+CMS+/AzKDA1kE0TZ7rYysEgGNRvtzWCMx
         8Nj1dhfItG69wwyQsDPcYwV4PFj524JOzlqtaTBuVS/RYl+BbRpQPy2UXQa2CcJXq3St
         OffKKcx2AUZia53e6Q5l8pXzMlbemGZKIEMWcqNxH5iH/3odT7gJOLFIrCZMxu8ol+AI
         1SIIuM24J7ANQpkkxYdMxNf7lH1Uy0XGlp9djUCN+WiNBilIAJRRG1/m4aK4gkfQ3s2E
         ONiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205617; x=1796810417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=eV716XmJoe7QrHBhCCrDCYPA+T796fZ03v0WtnyY77XDAkEZzpC73KUwE66X0/EuBy
         6K+D3PgzOrOx0+D/ffOORnqtXXU2EgmdSkBYfSBwYrhr1QQj2e+0U6tjbgmvUG+KiyDM
         hcqtHYxm+9pe2xI58FBhWd5XzGS4XgAWGe5vtZPGZtTmJpo1b9Px/bEXqI3mBnsXWTNA
         Cqp95l0lR+4g4RhcJQZhHs6CplhgLeqMMsmONLW4YTQNMB5kpTKWmhSt63GGJbWqOAO8
         NvSs0DlcVcW9iAAVMgiDMjyWia2tqRxl+125ejVVjqX1edVaLsDktv7MW/RLLEaTeNFr
         GQqQ==
X-Forwarded-Encrypted: i=1; AL+hErEy3vAyge+Fy32+ukP+MTdqGHmzqF1X2RNlRqcugEgdcOwqAEOD3TeTbWpRfXb74iNDOqR4VoQrjYIrxg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KPKl+cf3KYZdeAPjATnI2n+Em7ntsBPEAD5jOFswN4CLvw/gT
	humArPbHqh60F9RPECUHkfEaQYh+LE+dnoJfxlFr8LJmOEf9QWD8LBfE18m7xDu2yzlobc4ouRG
	1pCZmSO1anUwQQ2lTdUcqravxYFPurcU21Ia3kD5nYxEuXWKEKhQ3zSmScltnXTzUow==
X-Gm-Gg: AZFdTZeHS7FPLs+z7DIUepH4Up/nieFaFOPRr4siW0XnArNT9RowRhSlku7EW1Qjq5n
	/Bvgnp8nipadfjJkCuJiE6w3YlESuVTwRDOaypkEESsrpIibF70Ubw2e4shXfZHTkg+oRZqm9Cb
	9bSw8a3buWHYkHmvDlNPgzpKldpcdykh6SBPVfio1/jzN8WQdJjcxsP9MNZXkzwsj9+3ysvTxcm
	eYk+Z5K2rqzMOUZy+c/iN96r/Tu85Rzo+r5FHZZaayuWYU8Rkct0+sGbbgQ1HGt5BzjfdR2kVTI
	bVQRJntVCEfHzp8j6zgmlZ0B3FElFw0dly5jd6+iJb2yEuXxAL2AKtbwN33p/nZpGPNfEZUzzd8
	WfYo9dEKZMpCtxQ3UGXFIueajg6qmhOt0pxCH/s9nQwUSXX4egvdBwwUAxBg3b9OXWyvjdzciss
	xY81IVN6mtLK8cTbXixbA1OL8ktcw/xLlznjqRBoSQdg==
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750028156d6.50.1796205616777;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750026816d6.50.1796205616132;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:15 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:34 +0800
Subject: [PATCH v8 02/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 Eliza CSI2 PHY
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-2-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1652;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=SpyN4bB/niwBFGAqhdOlRIa1Ze6fqvGRKP0ZRLx2ZUo=;
 b=qOK/ouMXIaZXKoCg1pOYdihG2//Xz+FsbJoa1oVM9lE4GbYg3vjUeANaOEG9N89WCaAkqZ8WZ
 Rd+cWcrYBFRBoUIut3h8mrFBAjClessMxMay217Xu8pTqDc/G2exs3E
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXwAj1WLiGROjk
 PBC4ZpjOTa1N5kryWHqjSULYka8PV4jtEJQdc2h3G+mF/1CLlvWD+pWXQWknmQ3PL9jLyIRrREB
 yWFydqULB1TZTIZpPINlY9rHYOyqyZKA5BC6r+/j8cvxb3LufzMFCZruuCuWF8BecF6EOBMa8Jf
 piqSvzLg/Cu3bPdn4SB4+Fg9+OHflwugVbehxPROvtbAKNPbqtYNRYjcFOnjYsFaPkEGrbnrDHE
 CsyLDC+ggEmqp/ZxLOFxFQDGg3PTOl0i5iWCLjnuJTDiOsKpW6IuU/EIz0sC7mygiciM3eUSvZT
 1lzDTiT0GVU3HMAOKdx9bFWBB4V3vvlVMNeCrRPBayto5Q8QLjx3Pv8GgPJajY518iSz24Z/hYl
 JLjEGwEJx8te+zaCfYvzIMq4saHktOaBnh4v5hFlvIIINwYtWaM7ft6A1SbRkhuTJhmNZu0LSiY
 Rrag6RPqQpzzB/sFnxA==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fec31 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EkbDzaazYXS0S9PKDw0A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1Tf29g5moOFm
 IpEf2esa2P/OyqSQHEHIDIgajyCrj0ihgy+9zRU1k8PMrjCDAGsfyJWOB8Bn0mp9NvjB32ULzvt
 66TzX7czQSLsWwCAvC+nRR03VZa1BZU=
X-Proofpoint-ORIG-GUID: h_hVJs-DlCj1nElSIaxqrJm16E6ZG_eG
X-Proofpoint-GUID: h_hVJs-DlCj1nElSIaxqrJm16E6ZG_eG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

Add "qcom,eliza-csi2-phy" falling back to "qcom,x1e80100-csi2-phy", as
Eliza integrates the same CSI2 PHY IP.

Eliza has no MMCX and MXC rails: CX feeds the existing "mmcx" input and
MX the "mx" input, so only the power-domain descriptions need updating.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index d410b8fb9a13ca26ddb99ffd22ffe08e0288140b..42718bdc58baf9558a327d2cd72aa16adec56e5a 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -26,6 +26,7 @@ properties:
           - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
+              - qcom,eliza-csi2-phy
               - qcom,glymur-csi2-phy
               - qcom,sm8450-csi2-phy
           - const: qcom,x1e80100-csi2-phy
@@ -53,8 +54,8 @@ properties:
   power-domains:
     items:
       - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
-      - description: MMCX voltage rail
-      - description: MXC or MXA voltage rail
+      - description: MMCX or CX voltage rail
+      - description: MXC, MXA or MX voltage rail
 
   power-domain-names:
     items:

-- 
2.34.1

