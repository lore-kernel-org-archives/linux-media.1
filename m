Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594998;
	b=em3Du5ZlnJDH1C8vK1+0lv2qarNvUkLVGDfP/3DKzpoi94spXw+4WouvxKWvGKWIOknB
	 dAUQgQkRThsxch6wU4HH5JUV818QaPa45OEMkAYvwwMWg3AbOMeJzEzMnVK/nEy+wJjiS
	 QZ+8miwWvVC3W/NxmGwuX7Ksk7KCEBpGjpAz0vI65lJH09GymtJYsn9SEtqTFTF6EY4/R
	 FUtZ8E9Q0d+L3lkGu9xa7tqDWjEWBMBhc7wEQSWM4Ag30zjFdHVlBPNJC2kktdvnMEv2T
	 Nzl8ueAA79RU0z0++XSVtk63xXtftqKNS+gC7opMfnXVg26NDbNGCKLipLmppuXJwAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
	b=BN8KKqLGIcirghXPJ863UpoRFUpt0S2ceBObEBKLVXk2vAymwwYZwXfxo1I891E7UPtx
	 Tyn807rs/C0jG/HBfsegVuxO+gcLiZ9ee8jDvYevYRMtiX/WnvxSJt+x8CFqQnWA/oWwJ
	 B9boxm9ygVZf/snKjygXehu0g0lk9KBA70dhutn8qHE+/H7StTPJmgxSpjW5PoQNkNQHV
	 R4hjx88whDNetO07TewgwmXaxKa2WvF5XEc5oMXqgG0ZFgfZRWuAZsUbD+JrnOKC2BbAw
	 9R88Byr9T+2IOw6+O4k3xsR+J3qw+0QuO4aukRCU5oG1/W7WYaS145M2U6IttnpCTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Lc1g/xxE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Byw/Jj85";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA9E60A6F71
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA9E60A6F71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lc1g/xxE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Byw/Jj85
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2KV173421
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=; b=Lc1g/xxEG6VJ94/6
	bubUtEtRwXV4tvKGy6cMVMohGMwPegtgxQWNUAgTQLMx21Hb6xuiaN0188RUV4Hz
	J6EtKLJt7uMm0e5DeSzdeNvHwZyO1B9zCvZNRQz9UdMJtRosozLYZWn1sysvGMdx
	yb0sdgCTRDvWyUpzgY3Ts61YNBXz4+0Fq+/gH4JDiJZIUfG9F3r/MbVwqhwk9mVP
	bKQXufH/srVod5aMjPHUQlkndwnsm3P/YvfnNJq+yWgbQQOne+hSKDImr6tIImuG
	9+wB/LTPeRQ6sgX3ZKWiya57nmmu1YZLJNHQl+1SYEhGZOtHeRTiVWeypI+RCmp9
	gTG1HA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmm5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:36 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so321927685a.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594996; x=1798199796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=Byw/Jj85XfG+KDGy3pfg12vXBzxVq9U13qvGx9zZKqau9T0o8h1cP2yIb3XS2YAVqY
         1aAD6pIfSUhROpXZRFbB12HEkw/0B815Anpn5PokH7AO1/ZKINWRUy6Kfk64dZhfbcc/
         lvW0WSKCWJLKHHkbFVkOcfdvN6zO3SJXhj8f5AN9NOCPy/RHb6Adp7Yv/iZ/pbIIWnCg
         nqWiSi0ZuWA5oNJvbsMY0vZVcSRx1PRttz0h3X3k/fHrVDfFOlgcFWEblx+vydio2FXh
         nTt07NDw5tfofTf+pl1N0/J4pZ4MyfP0oIdRfbYkl+OZE9S203BFomy6GgfmjfBmmsPi
         Gpkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594996; x=1798199796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=cbu6HRZm2FosB1UwXE7Nsj97VbtyttPjZ/E/uDO5BV1ZyVEwFjXh1Luaeh4r5Y7yPl
         o31jV+6hjk5dyuQQbl3B98TSbx1zyS/TpgxKGaOXRw0h6Q7JutPP6qkONb+ahSRza+Y0
         WGuWn8vggAEnbsOKDywLrXYJj76D6R1W2ko0SSaEg+jF+wBf/5xNjgrKuStF5dvOwLs1
         seuD2kPaRVvZkfdW7MoORf4MJNS+txkJo+/S8rqITvCLwdH5Yh4i7Iy09gnjR1cEfqYH
         N/1FeOXmqjQ5xq2yj+OeusRf0kBOF5qUtFU26v06+9umhj9ZCg08rPXf/xdZR8soVdwT
         eVMg==
X-Gm-Message-State: AB4q+uH3uVyO+rArB7d4NE5fw+XeVXz3fgIuvwOzv4aVJc2+QOviDm5f
	Dbc/QSbNACPAMlm/OIuogERF4m0QsdowvqudWgrheCArbY3AEX51/XzHiXkXKcgTdtD10bB2ggK
	IF4eVw5l/AxvP21klyvXNiizsiyoVopS1HE5Es/AtkntlZJZe1PjJQoZXrhuoQv6VDg==
X-Gm-Gg: AZFdTZfNJJreuUin7j7xN5CY5o9y7v7BiNLFRdT1aviw+keccWo+NQKCiUat1DYO/3O
	QBl+5kO+6W/t9rkSIHu7XHVBlwCT8Ixb2FdlpiH819yBZMzYJZP+tlB5j/JpMm3GqpEGeNnBX5C
	wupnBq0ezyetScVAuMbC1CtVwTmZ+UZEmldS/0KGI9Pwkls9VzzJivfs2DSmRNw0OGks46Sof0f
	B/vNG8e6k8mlX3QZbPMPumjGI7JYu/D8u2SO+vNu2w4AnFmb/tvCsieT0bcoQ7Uu1/GclSzWPbX
	nr260z8kZtLMcv3yLCe4vUKLpD+KB3H2H4Ae/UziouSjUGPpFid4rFQS3WbHA1b7WpHAJSyGVX5
	LiHuEOscxWprEUoHp2ATuruRMHyqOZTG25yLV21OhiCn6XOSeACi5fN10Z14uYB5Q5XDGpy3hQn
	dOf3woDkGBMB9Rwxhc9OlVhkqkVetTwlmY2sZnQ7L9Guoia8rbROHmW6VvU3rUevWNvWFf5zQT
X-Received: by 2002:a05:620a:4556:b0:949:7497:7c22 with SMTP id af79cd13be357-94f13e1cb50mr885070785a.80.1797594995815;
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:949:7497:7c22 with SMTP id af79cd13be357-94f13e1cb50mr885067685a.80.1797594995376;
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:47 +0200
Subject: [PATCH v2 24/26] media: iris: don't reprogram codec power collapse
 on resume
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
Message-Id: <20261218-iris-gen1-fixes-v2-24-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1648;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3WDhpjh+Im0GSDkpL3yxeSkYiFwdH9sCWbXIsvFpv0w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR89V+Nm7ykwuiYmnSPwVu5flVTRanpSTunEE
 YB8W1l/Fn6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPQAKCRCLPIo+Aiko
 1RExB/9gkQRy7CFoNU+uUMoQCT5P0QTpC5c1EUCMaczh8wD6XOSJTxDz/80nN4nuM86upSjNHB4
 bVO3YVcg2fDpirL0SH7K+plaK3hL+Sdt01uvuFqkXp7BLFpfT3sgFiwvxGs7QkVw46RIyMOwU5d
 xzlIK5FLTdBJoszfV321Mh7+HLA0gUr4T5y+uDuy4yxWOAtFHWQN1O59iC48a8SSHKwLl3WbTwB
 m8WVBChPu8Gru0tHg5CIkaLMGq21TxFcOFE6/zFXS7EgsSxzICaaZ7lsYVly51SOFshNkqjb5B3
 MIKxtIjr7TLzwPinZBCmT9sAOH7e/4yHzpShOYM9t8yBSl34
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: HhWclzjFJHcngF2F7QuN3vzGQNRNbWXf
X-Proofpoint-GUID: HhWclzjFJHcngF2F7QuN3vzGQNRNbWXf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX0SkJL5SuwUGK
 UIW7QzzqzhUf5uxWzI80ylyFL0esbKNNYCq7yncfpTjRNmfBsm8mdrvOo1AVlsqdkmEDA9aSykN
 hAhL3PjdhS6dwfiCsXJnE+6HM/CtbVgR6KP49XrZWBpivrhL4Y4GEIsw/Gkq+6q1Vs3G3qG+7qv
 VD3TVJNS4hPgn+r4hdTxh6oNOjSo9zvUOSVCa3t0T0vHF8WbFMJQlRtl9DgWDnLqkP923XV9VlP
 8aGrBr410wKattYDwB8pOgZ9QAeMFpXB3m2ioJM7Go6fRoshmnys/0/+ClHRSSPmGdiE2YiMxmi
 bjDdW+toepDUtMulp+JKa2Ozymz/GsxYi3kMFg939YPtuvug4wumbILAZz8OWgYkiHsjr3Z5AGZ
 /gvkRWU8WqK0t2ut3Cfj/1MvrVhmlwNLOTTPoAZZTQxHa8NzIma6bfRauZumYjBkzQw8IkhjLzT
 HGfSgyDhySscm/oMA3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6IvMuYFYLl/3
 lQZ2gVvpXKsJGCdR4RpCaBSNLWrh6XNQ7l+s1+w9xilw4Z+CMYqeSj41bSyt7LU4tvddV3xCuba
 OuXro3KCfxzpqTVutbgz5IF1eJGDn2c=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f74 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=oj3awCtuIBH5lvURozoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

Each resume sends HFI_PROPERTY_SYS_CODEC_POWER_PLANE_CTRL again, right
after the firmware boots back from power collapse, possibly with a
session still open. The property is already set at core init and
survives power collapse; neither the venus driver nor the downstream
driver sends it again on resume.

On QCM2290 the Gen1 firmware occasionally stops reading the command
queue during long decoding runs, and reprogramming the property on
resume is one of the differences from venus, which doesn't show the
stall on the same firmware. Stop doing it.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index 7ae38a2d1b94..0ae3d28c9a2a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -147,7 +147,6 @@ int iris_hfi_pm_suspend(struct iris_core *core)
 int iris_hfi_pm_resume(struct iris_core *core)
 {
 	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
-	const struct iris_hfi_sys_ops *ops = core->hfi_sys_ops;
 	int ret;
 
 	ret = iris_vpu_power_on(core);
@@ -169,10 +168,6 @@ int iris_hfi_pm_resume(struct iris_core *core)
 	if (vpu_ops->disable_arp)
 		vpu_ops->disable_arp(core);
 
-	ret = ops->sys_interframe_powercollapse(core);
-	if (ret)
-		goto err_suspend_hw;
-
 	return 0;
 
 err_suspend_hw:

-- 
2.47.3

