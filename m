Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205645;
	b=nqfM8qEuNyevvn5zhIqAw7AwoN/JTmJVV8ZllKmY9qkWmGJZ3HAciFpx0sJyI2/Yhb2n
	 4Lla10UuQBOO8VjM5ilZXCCEjUbJoi3Wsfa9YeVovbnnRnoq7U5IKr8EeTc8V4EAeg2SW
	 1lQwvpTAhI01Uh423/iUsQ743WfLioCnHdF2XDRNPkKmGY9tEbU/PWqJbhRt+/l6ubyr7
	 NnplxudY9PaOnmutm9Q5zg3ytQwtZN3KzqDYig0egZkzGJV6azX/oztRJ0u0+V9syGh7p
	 VgGNBp5cY/lBHWYzvbPfNevXsT05Lyq65IQJUdc+9I7MXV2SB7BldHhD+8xceX3IegQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
	b=2n9YtWFALdXWO9nyZRhBt53o5zHS9XKLyv1lolZNalCP2N7CpQsIVa49ZybgefrAsnGg
	 g15hzJOzuBrVE82crATmEU7O9BP+AUOsyONTcHBVRdvtZxNkIsbyJjofaMok5Kyt7Nx+F
	 STVOoKcEE4kf+687GR6dxqC09bw0K4pylP/cWdlEiHLxyQd6m3aDIEDjM9y/ZntQi2dMw
	 pezhufIZ25k2WqZ57FvlSk/xI8myZAWUccskd93kaFNtmoECs3cUS76MjiFBhMjRf5Jdi
	 +U8Gz4DHbM0KjTjYlxzBTTxGd4k4biI4SXoxugmBw1gDIVwva4qtECXQtc+EJ6PiFEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EAhTBb8y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96229606A329
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96229606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EAhTBb8y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qBDo1566313
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=; b=mHeHR7js54H38UR6
	VjaraH5WOlIraeiths3MO5EgnUNyc5Pp7g7n35dwRDRBTnBbUC9Zct9u9DBMBm+h
	isi4MIWp182650kAi27ylJUQ+b9Q8lrR76dCdDOnsw6XGL9vsLN+dX3HBdlMwYLf
	GaQNl9pVnvTQmKniYw9brVOJcdeM9RP2agDb5LbTijF+x5V2bqb6DmyGav/8IOt4
	u4pUb/sIQgvpiYrM3wiAC3evoW5Sx3hlWrSSVSeK/2a2BgX5fOeqox0uHac9hTOR
	fOGgBTQ/dtZP/xPIYPkqLbEhnDbLDkQwpUWrzs2fQT2OBX0YQ800tWicvaHO+Kdp
	C8vdUw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8ax13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:00:43 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-920f97bcad4so44913656d6.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205643; x=1796810443; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=EAhTBb8yQrwZVo9hcDul9tlZ1fGfSFtPgpKKdYkcdFUa+79wjBKvLPXStAirz+vqMh
         GG0VZ1qfbxQKRZyViP9Eyqq/gfnEnBboasqVQhOAJsCVMudsquv5kqU8VI4NyNgNi7KJ
         kXcGNRYcBCF/mm+O8rCWaPRdtkAAUfdUAciCgB7juPkbdqvLfdf8Hy0lIFkTMmBYxk+E
         RDEW1vMoWfLvjGOZ7o1BUrMTSs9O/OmJjGr/XmLaJGUztgnOi4cszTZMQLgAvZRmBuvS
         wHGDe5/inutRhYQzY8b+X7rXXGSfohAY7X3leoB5HIljy9QI42l/Y1zS0svLVnS60HD0
         lsAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205643; x=1796810443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=x/VMwFU9RxS4TZ0M72+UiLWHRJtbsufvCCrchMKevu/8oAMqDd5Y6rLf+EWEnco3QF
         DMwiDFfW7hiuu+FRcB4T+XUsvfHOncqALGBlprxzdoPTKgaA+3ysONAcCSwx+4mfHNgy
         c/YRNCIpLMS22X7OQoDfnP/sJ2M4Rgekf11vBKwMaEY8sIlbYJP9EPQFefhR3ZNR2lIK
         llgvSZbPX2LCb8g7CBh5IAz7frLMgwRHYdxbGcrRT2urSAhqzkQUyNbgPA1fpJBxHc0A
         PJ/4xFppSa9OA3BGJcMc2QQ3KOs4Oto5+eW8+DQP2YoyDMnxGLbVVekZ9e2pOiFxDQhc
         c/jA==
X-Forwarded-Encrypted: i=1; AL+hErEI310sKnOaUgba8wqh6Pr6qvv2Cqfi2X2oA3vY+8eqG+L8Bscrc6uU9I8c/Vlti4P3GY6aV2k6WuKjDw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8qJJCuZBYx0NkPtgTefRjwmNRnEawOSO2+osP08J0gW0Pv6C0p
	FqqNLMWf/e3/cEYhDEWSelfg3GkOJILSoUR5xi8kzUbJA4SaKLVDygBQWRWbYna8e4FdTV8WLwR
	mKHzlc36NL3u340PtycB+knueaOPlionCLMcvpJiUCqz7KkGmddaoLyaix2t9RmoZ+A==
X-Gm-Gg: AZFdTZfbbjxvYwvumxDGielBSErDY0aGwnI8T68lzIr4TvOs5AEPCl/VBXJLeCMDx5H
	Mh6856Y1HxdBu/O/zV6AklStUqeNGbTQrlVslCvwXl5SgWpluORRnh8FKPKZH2TcnrkFVUZGz56
	G6+Cyf6P/yWSsozBhEmfRK3hUHiINkICkmJcub7+OP6mowFhzIit5JDswZMRkdMBvHm7evowAzr
	O9OXvySybwYxR090lZFRS4GEFv0A1WJQRVcPkRfG9vwI9VGo0MC5sY3iJ/ipgDVBqI+rRO5uUw3
	3rqp5Cbq+z86jCgtFrHXZqYESjXfxHR4uBhWFtgUpXX2tJgVZJ9AHkov9/5WtMxbwvcSYaEstFz
	c/hqqb/bLm5bkCpnYCd+wRCCwUGvX5DGkPXel7LaFqjnkx7/a/nZiA4AI3EYEx5eu3jrEK+UePj
	Fv55h3VFxZqlr6nB3BS3sPvcPMTIRaa5CWLaY4wGp4zQ==
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743186756d6.0.1796205642367;
        Wed, 02 Dec 2026 02:00:42 -0800 (PST)
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743185876d6.0.1796205641814;
        Wed, 02 Dec 2026 02:00:41 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:40 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:37 +0800
Subject: [PATCH v8 05/23] dt-bindings: i2c: qcom-cci: Document Eliza
 compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1142;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9ZRxqhSXodt/kYFnZ7WCBluoxn8Krq0lCrdQ8xANof0=;
 b=fUSanZAYmlaQEKYhhQZpGeA3F6mnDhCXJv0IVMOiTJarZPsWPQCqhk1Mqr5CLAtEFs1TxCnm6
 prKWm/lKNZMCd+xf8n2zzDj0Z899Fyn87reAiIyOdaEhHiiDkRHthL6
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+Jfy2usoUuFl
 UkzZGpW+xPGYAB1aeLdL8E1uvKQYnvJymRGbvy4VgnByM3HGyvTxEy2b1Qizbrzr+beHzzbN5mu
 siXi80slGdREM1fkcbu5G7TySy+gaJ0=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fec4b cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=phzA4CzYhpZqrDFsW3YA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: jAibDTt3RDRfv9ESPAxVd3fQZydkq_L3
X-Proofpoint-GUID: jAibDTt3RDRfv9ESPAxVd3fQZydkq_L3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX97tqUnd6RT6k
 2DuSdhTlJHufQ/ZnA2A7WalRKRE77Gw2QqXdz0dlXDiQmSmLqT+ZWBkRkvlawzpjmB2F6RUDYw2
 jd9e+HSai2T6oKGY2ymhc87sdChAQT9itzFXmpaDHV+M3qdikED65QojKLr5mPDWF8MJHJ9dXRc
 Oxy93Zj4Nj8cVt6IjZJbrVPxAsXC5wjHy7o5cZ4+gblbnlccYk+YtY2a9ZcG6/D86PTc1MbOd1a
 DijcKM56oEPaNdEKPbnat5ld4is3XXdmWw/ZMFlJ+/mmp45cGs4WT85HGzZOv1rZKrWjvur/Kpy
 cwzADS8flZfcjF4r9Iu5I3XpAvqbl3AtksJGf6IYZ4T6t6fmJe3Lr6Nl3d1ZQjkcsbOQfX0NyOX
 kAJfg9XylS4zz3dcZsNK4fCxGEqhHlsls6L3FvOTOqx6cui0LRm3fU5YnbG3YckkpJdZqSs02Dr
 vknEgMHcLNNls54XK6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

Add Eliza compatible consistent with CAMSS CCI interfaces, falling back
to "qcom,msm8996-cci".

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index 1e8def25ec0ec1ef6b34859709d10a2a36fe36f5..f16298d94177f906790c18831bfbcc5557a5accf 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -26,6 +26,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
@@ -136,6 +137,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,qcm2290-cci

-- 
2.34.1

