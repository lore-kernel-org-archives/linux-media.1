Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436316;
	b=zpux2NM9p0rMMfMC1eNG9ejghlxLen0O/+5hVkNnkBuUthLMtkFTbqjJd/wX0rCNxko+
	 Yhe+WO3uEjxvJBBagUe3DzUkkh38Kux7QIQmcM3n/eLkushrg2/p17CzUUJnvV2FlS6TL
	 A/BOWuF0pS9K/x7kQaEzjlHq+PCXwr+pN+AteqpZ+A1CnlTTMsGV00yzBC+O7Aswz2KkM
	 5ziMALoMo+hGs4Mnit0hmzm+IFLNsvhRW9UCWxCaA9nhLq5gEISR940EbC7Yw/yQxpMCP
	 PfQRMH9RcZGxAAhWRBZZQ0NwWxOw09R1wAUfXuB/Kseh6D5rnKtZa+WBYpK5OARtAnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wrxETMplELecoeHYnkQSix7UelJYgZo2ZVxRUqgJRCU=;
	b=aXqftzhkBlxoz6VP5u0U+j9PLipyGyQ8jWie/yWeW25KZgFGb4M9+ypqcErRNtt7yljI
	 CcLiXN1ZnHzD+ykxeB//h7S5pgvmDn6aheZ8r7IeafP1CvWjI1lJfBm7niqzIiIPFDfye
	 MrTx6PIOWhC8yMo31PYg0iciC4/iI3EpLK2Y/ZQeG0EK/eRShpZtkLCCWk3AdYGMAoe4b
	 mB5XOfGT784M1yFBeKYlV5xo98AnoT/8zlw/T65zlQJ9qoyrio0QyfstTZdw8vWCzompU
	 w5JnjSw/5e85clEceaH7k/WVRfiND7fOSzBSFTLTRtG3+uG5q8ejhVcVb/t/h8gkEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bPONkl+B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f4dF4SGB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8309C606A68C
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8309C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bPONkl+B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f4dF4SGB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pF0p3069128
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:38:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wrxETMplELecoeHYnkQSix7UelJYgZo2ZVxRUqgJRCU=; b=bPONkl+BBhYiFurb
	3N0xl0c3UXZAuvlJtBS+xeNoH0x1wEzqIyXUaDkGpva+mKfbUsZBhtuytpIq/Nzp
	+XQl017kdY2i5Y7kiiO4puXPbhIwob63HQE4/cfm/hMdeh5PjgSxEUvWx7t8ixuw
	sOfLrdq3vtqlpKqZXW6e0WVOfVBsIk/HoTzzRX60D+ADmRcNUgo7CPpqrNC1IyYi
	uiOvO/RFkTXyNXZJWi9eFCaM1AmMxLRuvKT/TeziBxrOmVbraGaBOaBKg8gyHiNZ
	wV2JIh33YgW8Ota19eV7ZS1Rr3cWv09tV2fP6qys6FgOMSeYa9J3+gt733QHGgb9
	sqCOGQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6c4ff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:38:34 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so3632484a12.3
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436313; x=1799041113; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrxETMplELecoeHYnkQSix7UelJYgZo2ZVxRUqgJRCU=;
        b=f4dF4SGB7aM3b+TqAWHxs258BTDqShUkxwQ+gj2Aml5/eW9kjnQ5sX0X5EfhgIDFSi
         w/xWs3pErXGK37snEsbrUIXea4oIfhzmkVRkvJjXXT3+yxrUOg3ulHd4OWTEGN+DIkEO
         ULpmo60lgiGu03Kcxft0t9f7NxnyTKcap81ke9wrha79i+poUJB6oVJ9ASNLhdn4ycHp
         pwESaHLm/by5pvHKX/8T3CoXGep9PHrJdIf/5+qd77L7H+OfOGQCNBq3Aihsb1QNhS86
         NTSF10qea1k2XXYI3u2/PGKCycAw9mQuBMOInlBG9A6o6Dx+Gt9Iend2r2l+rGAw880H
         UP0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436313; x=1799041113;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wrxETMplELecoeHYnkQSix7UelJYgZo2ZVxRUqgJRCU=;
        b=adkz+KsZ3ec/2asGSEFGFsT8qZYhjWc2F55pAgDTkRO0fZWioDuQDx2g+wrOsDefwk
         UsTeuJRRntFeemXH1CmoAKcsv5+koHGs3ywNWuOGacY/QkNvvhDKKcnqSUpdIf2cvw5h
         ektpUUFmdSFBBNEMMVTYFWAAHGAld0Lr3mB5G+SnRxTZVh/uKqodUuzU1Txmw87KHUAr
         /j1MJmRtNciQ6fl/SRXh53JXwuW0bDpiZbSjkAc/uiMj5e6i4s07QOYnWX0Yp9Ku1IpF
         no/dMB31d8LElSgXJGpdaTAl6yQvGNRrxRXEj4Dkxy3URsrmDlT88hoX+PBxkyD6tdLG
         cVIQ==
X-Forwarded-Encrypted: i=1; AL+hErGhCHS5JdUhg5Rr78nDE+VY+C3Xz/W8pDRagQl9N0O8uBpJiSPHoWePDSjKOIE/e+2dQ2WyZY6jvMfg1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmIYJ8d6GHznqkzWN4P+gAWXwCVt5cWepYoLtr3uCtBFrU2C5d
	lQ9/l43vjOGXE3HJD6EgvNAn/0X4o7JP7YPOF5kLA9IIueApsybosWfCi4xoUyHMV9jwFy/VgQA
	L9/G4eWZ05w8ZdzV4C4bD9Qnt0cnlF0HxHPrSC8FZB3RKKyWWZ0XmRbsdiieaVl9TNw==
X-Gm-Gg: AZFdTZdkX56chwJ2zm8FMnwLYz4GQx6BIuHgrDUdLF4+Um3lyjVx+ZfvVaDlqZFfFqf
	qlZ3on0TOVJOfCHqbV9XM59warav01bChzoU0i4hidJ3KId9VkVhBCmrnZVSQqBJuM2ZpqjZLlR
	MMWe0ZdETiA+gyNZ5BUYVRARGhFPPc037ip+1L9lYeg5rKWJ/bgTL42z3oYF/v/VbEe2XT+Azrf
	v0ku/Y3eRUw2eI6TWyNsmoMagJw4gxGdSo8co+FkgI/cdijLdvUDZSYuedSoirlXp4Ga8/tvLJR
	epGZb6RnMPaOiR/9QJuFsONpUmDcZWlsr56ltawaSFPhGrzqmiHUHlTEP6CHgeOdF4pkuCcXaLc
	s/v38CgSoBoWgNPWffTz08Xfr72kETMKhN65B7GJ44gV077Gz4WWvgnwAENJkDjzAc+DpR6vjc/
	bNkkXACOS2ysTVhII=
X-Received: by 2002:a17:90b:6c8:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3bbbbbc88a4mr14801132a91.61.1798436312893;
        Sun, 27 Dec 2026 21:38:32 -0800 (PST)
X-Received: by 2002:a17:90b:6c8:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3bbbbbc88a4mr14801082a91.61.1798436312281;
        Sun, 27 Dec 2026 21:38:32 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:38:31 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:49 +0530
Subject: [PATCH v5 18/26] accel/qda: Add remote memory unmapping from the
 DSP address space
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
Message-Id: <20261228-qda-v2-v5-18-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=16748;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=kKtfKR1DZxUsb9qofdZS3EgCU5iM/Agbde+Xt6oLoTA=;
 b=F3mqztOjhAP5NxeE639SwWs+0DyN8VeMQm/8BYhy/KGKE0uNrj8qRv4kjl+JP1P/JPZu3880h
 qwwNyiLqTe0AtTutn4ekztXiVYQsqDvePxQ8Zt/7hlhdjNWOn4s7u+j
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: C1bz8OXprtvVSlvVYtiKk7EnhISFIUC1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX+pcIat5eg5EY
 yJ7JX3jCcH2YqShV2+9fU92tEu2e/Z6bmdR67XbV7t3ZUjzJI89U952CLtfyqzBFDzNjA9vpHFk
 ztWmb0dzcGhLytc5pSnP+vxuM7aeZtE=
X-Proofpoint-GUID: C1bz8OXprtvVSlvVYtiKk7EnhISFIUC1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXz/k5xVC1u1oL
 183/uBaHawL44NyiKmiPZLeyxaHCjW/Pklb+fAHV0baZhM5Ij0qFHToN2/Nz1+9RjzxPdcx5n26
 6mHRoJUnvhwXJ8oWdmHbT+ZpAIlJj9F43gutEUY4HE/sQjiH6S4rfHAN99/BgJZ07A9cpo3o5Oo
 vWlf85rSAxs8CpDm6b1m5xq2RNoTcg10jsYd3Hj0LGkAhlLZ2pcF4XQLe3T0V0a6qUCsOYSJUiP
 H0vYmR+WUOmX0OpeLUXJXjAw3zQWqkUp5kg5vhjLnb/Ypm/8RFTjRqaURGoawwX+CR7HSffFfLE
 Sxt9AhqUm2o3uiOEchRpuv5Q/kFcJDV+0z9pltfiY5Cjb8KV/TJiMf+fYa1Q+XRB7egUqmadTSG
 jaOYpZryJwSTi8TtxQGc+3cMAq9k0P4NidQqjRkUFzYFGQS8XVeaf+jeJ8Vxf+8RX5uWZwkauHK
 sXfmK2x6emXzJ12bstQ==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b31f5da cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4NfExbgkLtmvuOfAkPwA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280021

A buffer mapped for the DSP stays mapped until it is explicitly
unmapped, so user space needs a way to take a mapping down once it is
no longer needed.

Add an ioctl that removes a mapping, naming it by the address that map
returned. As with map there are two flavours, selected by the request:
one matching the plain mapping and one matching the attribute-based
mapping, which also carries the DSP-side buffer identifier.

The mapping holds a reference on the buffer it maps, so the GEM handle
may be closed while the mapping exists; the memory is released once
the DSP has dropped the mapping. A mapping still present when the file
is closed is not unmapped individually: releasing the session's process
makes the DSP drop everything it held for it, and an unmap issued for
a process that is going away is refused, so the buffers are simply
released with the session.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     |   8 +++
 drivers/accel/qda/qda_fastrpc.c |  88 +++++++++++++++++++++++++--
 drivers/accel/qda/qda_fastrpc.h |  32 ++++++++++
 drivers/accel/qda/qda_ioctl.c   | 128 ++++++++++++++++++++++++++++++++++++++--
 drivers/accel/qda/qda_ioctl.h   |   2 +
 include/uapi/drm/qda_accel.h    |  24 ++++++++
 6 files changed, 274 insertions(+), 8 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index f6be74323206..eb8cca523284 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -209,6 +209,13 @@ static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 	struct qda_session *session = file->driver_priv;
 
 	/*
+	 * The mappings are not taken down one by one first: releasing the
+	 * process makes the DSP drop every mapping it held for it, while an
+	 * unmap issued against a process that is going away is refused, and
+	 * freeing the buffer after such a refusal would leave the DSP using
+	 * memory that has been freed. What the session still holds is released
+	 * with it, by qda_session_mappings_destroy().
+	 *
 	 * Only a session that created a process has one to release. The
 	 * release is attempted whether or not the device is still plugged:
 	 * the init memory is the process heap, which the DSP uses for as long
@@ -232,6 +239,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_CREATE, qda_ioctl_init_create, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MMAP, qda_ioctl_mmap, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MUNMAP, qda_ioctl_munmap, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index a7fd7acf14c7..636448d9cee6 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -1268,6 +1268,78 @@ static int qda_fastrpc_prepare_args_mem_map(struct qda_fastrpc_invoke_ctx *ctx,
 	return err;
 }
 
+/*
+ * INIT_MUNMAP packed layout:
+ *   [0] req	sizeof(qda_fastrpc_munmap_req_msg)	IN
+ */
+static int qda_fastrpc_prepare_args_munmap(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct qda_mapping *mapping = argp;
+	struct qda_fastrpc_munmap_req_msg *req;
+	struct qda_gem_obj *kernel_gem;
+	int err;
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_MUNMAP, 1, 0);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 1);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, sizeof(*req));
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+
+	/*
+	 * The address and length come from the mapping the driver recorded
+	 * when it made it, not from the caller, which only named the mapping.
+	 */
+	req = kernel_gem->virt;
+	req->remote_session_id = ctx->session->remote_session_id;
+	req->vaddr = mapping->vaddr;
+	req->size = mapping->size;
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, req, sizeof(*req));
+	drm_gem_object_put(&kernel_gem->base);
+
+	return 0;
+}
+
+/*
+ * INIT_MEM_UNMAP packed layout:
+ *   [0] req	sizeof(qda_fastrpc_mem_unmap_req_msg)	IN
+ */
+static int qda_fastrpc_prepare_args_mem_unmap(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct qda_mapping *mapping = argp;
+	struct qda_fastrpc_mem_unmap_req_msg *req;
+	struct qda_gem_obj *kernel_gem;
+	int err;
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_MEM_UNMAP, 1, 0);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 1);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, sizeof(*req));
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+
+	/* As for MUNMAP, everything the DSP is told comes from the mapping */
+	req = kernel_gem->virt;
+	req->remote_session_id = ctx->session->remote_session_id;
+	req->handle = mapping->dsp_handle;
+	req->vaddrin = mapping->vaddr;
+	req->len = mapping->size;
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, req, sizeof(*req));
+	drm_gem_object_put(&kernel_gem->base);
+
+	return 0;
+}
+
 /*
  * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
  * is also responsible for having imported every buffer to a GEM handle.
@@ -1332,10 +1404,10 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 	ctx->pd = READ_ONCE(session->pd);
 
 	/*
-	 * RELEASE tells the DSP to stop using memory that is released as soon
-	 * as the request returns, and it issues from the close of the file, so
-	 * its wait does not give up when a signal arrives; see
-	 * qda_rpmsg_wait_for_rsp().
+	 * RELEASE, MUNMAP and MEM_UNMAP tell the DSP to stop using memory that
+	 * is released as soon as the request returns, and RELEASE issues from
+	 * the close of the file, so their wait does not give up when a signal
+	 * arrives; see qda_rpmsg_wait_for_rsp().
 	 */
 	switch (ctx->type) {
 	case QDA_FASTRPC_RMID_INIT_RELEASE:
@@ -1353,6 +1425,14 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 	case QDA_FASTRPC_RMID_INIT_MEM_MAP:
 		err = qda_fastrpc_prepare_args_mem_map(ctx, argp);
 		break;
+	case QDA_FASTRPC_RMID_INIT_MUNMAP:
+		ctx->is_teardown = true;
+		err = qda_fastrpc_prepare_args_munmap(ctx, argp);
+		break;
+	case QDA_FASTRPC_RMID_INIT_MEM_UNMAP:
+		ctx->is_teardown = true;
+		err = qda_fastrpc_prepare_args_mem_unmap(ctx, argp);
+		break;
 	case QDA_FASTRPC_RMID_INVOKE_DYNAMIC:
 		err = qda_fastrpc_prepare_args_invoke(ctx, argp);
 		break;
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index 8ab955ba3718..ec36ff3a3ed1 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -46,9 +46,11 @@ struct qda_session;
 /* Methods of the initialisation handle */
 #define QDA_FASTRPC_RMID_INIT_RELEASE		1
 #define QDA_FASTRPC_RMID_INIT_MMAP		4
+#define QDA_FASTRPC_RMID_INIT_MUNMAP		5
 #define QDA_FASTRPC_RMID_INIT_CREATE		6
 #define QDA_FASTRPC_RMID_INIT_CREATE_ATTR	7
 #define QDA_FASTRPC_RMID_INIT_MEM_MAP		10
+#define QDA_FASTRPC_RMID_INIT_MEM_UNMAP		11
 #define QDA_FASTRPC_RMID_INVOKE_DYNAMIC		0xFFFFFFFFU
 
 /*
@@ -210,6 +212,36 @@ struct qda_fastrpc_map_rsp_msg {
 	u64 vaddrout;
 };
 
+/**
+ * struct qda_fastrpc_munmap_req_msg - Request to remove a plain mapping
+ *
+ * Layout the DSP expects; do not reorder.
+ */
+struct qda_fastrpc_munmap_req_msg {
+	/** @remote_session_id: Session the mapping belongs to */
+	s32 remote_session_id;
+	/** @vaddr: Address the mapping was made at */
+	u64 vaddr;
+	/** @size: Length of the mapping in bytes */
+	u64 size;
+};
+
+/**
+ * struct qda_fastrpc_mem_unmap_req_msg - Request to remove an attribute-based mapping
+ *
+ * Layout the DSP expects; do not reorder.
+ */
+struct qda_fastrpc_mem_unmap_req_msg {
+	/** @remote_session_id: Session the mapping belongs to */
+	s32 remote_session_id;
+	/** @handle: Identifier the DSP tracks the buffer by */
+	s32 handle;
+	/** @vaddrin: Address the mapping was made at */
+	u64 vaddrin;
+	/** @len: Length of the mapping in bytes */
+	u64 len;
+};
+
 /**
  * struct qda_fastrpc_msg - FastRPC wire message for remote invocations
  *
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 701456518e31..db646c2ebad8 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -97,7 +97,13 @@ static void qda_session_set_init_mem(struct qda_session *session, struct qda_gem
 		drm_gem_object_put(&old->base);
 }
 
-static int qda_fastrpc_invoke(u32 type, void *data, struct qda_session *session)
+/*
+ * @map_obj, when given, returns the buffer a mapping request resolved, with a
+ * reference the caller owns. The context drops its own when it goes, so a
+ * caller that needs the buffer afterwards has to take one of its own.
+ */
+static int qda_fastrpc_invoke_obj(u32 type, void *data, struct qda_session *session,
+				  struct drm_gem_object **map_obj)
 {
 	struct qda_dev *qdev = session->qda_dev;
 	struct qda_fastrpc_invoke_ctx *ctx;
@@ -131,12 +137,22 @@ static int qda_fastrpc_invoke(u32 type, void *data, struct qda_session *session)
 			WRITE_ONCE(session->pd, QDA_USER_PD);
 	}
 
+	if (!err && map_obj && ctx->map_obj) {
+		drm_gem_object_get(ctx->map_obj);
+		*map_obj = ctx->map_obj;
+	}
+
 out_put:
 	kref_put(&ctx->refcount, qda_fastrpc_context_free);
 
 	return err;
 }
 
+static int qda_fastrpc_invoke(u32 type, void *data, struct qda_session *session)
+{
+	return qda_fastrpc_invoke_obj(type, data, session, NULL);
+}
+
 /**
  * qda_ioctl_invoke() - Run a method on the DSP
  * @dev: DRM device structure
@@ -207,7 +223,11 @@ int qda_release_dsp_process(struct qda_session *session)
  */
 int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv)
 {
+	struct qda_session *session = file_priv->driver_priv;
 	struct drm_qda_mem_map *map_req = data;
+	struct drm_gem_object *map_obj = NULL;
+	u32 type;
+	int err;
 
 	/* Output only; the unmap ioctl takes the handle this returns */
 	if (map_req->map_handle)
@@ -223,11 +243,111 @@ int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_pri
 		if (map_req->attrs || map_req->offset || map_req->dsp_handle)
 			return -EINVAL;
 
-		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MMAP, data, file_priv->driver_priv);
+		type = QDA_FASTRPC_RMID_INIT_MMAP;
+		break;
 	case QDA_REQUEST_MEM_MAP:
-		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MEM_MAP, data,
-					  file_priv->driver_priv);
+		type = QDA_FASTRPC_RMID_INIT_MEM_MAP;
+		break;
 	default:
 		return -EINVAL;
 	}
+
+	err = qda_fastrpc_invoke_obj(type, data, session, &map_obj);
+	if (err)
+		return err;
+
+	if (!map_obj)
+		return -EINVAL;
+
+	/*
+	 * Record the mapping now that the DSP has made it, so that the unmap
+	 * can name it by handle and the buffer it maps stays referenced for as
+	 * long as the DSP has it. qda_fastrpc_invoke() resolved the buffer and
+	 * left it in @map_obj for exactly this.
+	 */
+	err = qda_session_mapping_add(session, map_obj, map_req->request, map_req->dsp_handle,
+				      map_req->vaddrout, map_req->size, &map_req->map_handle);
+	if (err) {
+		/*
+		 * The mapping cannot be named, so it would be unreachable:
+		 * take it down again rather than leave the DSP holding a
+		 * mapping nothing can remove.
+		 */
+		struct qda_mapping orphan = {
+			.request = map_req->request,
+			.dsp_handle = map_req->dsp_handle,
+			.vaddr = map_req->vaddrout,
+			.size = map_req->size,
+		};
+
+		qda_session_unmap(session, &orphan);
+	}
+
+	drm_gem_object_put(map_obj);
+
+	return err;
+}
+
+/**
+ * qda_session_unmap() - Ask the DSP to drop a mapping
+ * @session: Session the mapping belongs to
+ * @mapping: Mapping to remove, as recorded when it was made
+ *
+ * Everything the DSP is told comes from @mapping, so a caller only has to
+ * name the mapping rather than describe it.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_session_unmap(struct qda_session *session, struct qda_mapping *mapping)
+{
+	u32 type = mapping->request == QDA_REQUEST_MEM_MAP ?
+		   QDA_FASTRPC_RMID_INIT_MEM_UNMAP : QDA_FASTRPC_RMID_INIT_MUNMAP;
+
+	return qda_fastrpc_invoke(type, mapping, session);
+}
+
+/**
+ * qda_ioctl_munmap() - Remove a buffer's mapping from the DSP's address space
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_mem_unmap)
+ * @file_priv: DRM file private data
+ *
+ * The caller only names the mapping; the address, length and request type
+ * come from what the driver recorded when it made it. The mapping leaves the
+ * session's table before the DSP is asked, so a second unmap of the same
+ * handle finds nothing rather than racing the first, and the buffer is
+ * released only once the DSP has confirmed it is done with the mapping.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct qda_session *session = file_priv->driver_priv;
+	struct drm_qda_mem_unmap *unmap_req = data;
+	struct qda_mapping *mapping;
+	int err;
+
+	if (unmap_req->pad)
+		return -EINVAL;
+
+	mapping = qda_session_mapping_take(session, unmap_req->map_handle);
+	if (!mapping)
+		return -ENOENT;
+
+	err = qda_session_unmap(session, mapping);
+	if (err) {
+		/*
+		 * The DSP still has the mapping, so put it back for the unmap
+		 * to be retried, rather than dropping the buffer it holds.
+		 */
+		if (xa_err(xa_store(&session->mappings, unmap_req->map_handle,
+				    mapping, GFP_KERNEL)))
+			qda_session_mapping_free(mapping);
+
+		return err;
+	}
+
+	qda_session_mapping_free(mapping);
+
+	return 0;
 }
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index afb3ed0e132e..2efd8860dd4c 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -16,6 +16,8 @@ int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_fil
 int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
+int qda_session_unmap(struct qda_session *session, struct qda_mapping *mapping);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 6880a141c897..8b48bf9a3ea2 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -18,6 +18,7 @@ extern "C" {
 #define DRM_QDA_REMOTE_INVOKE		0x03
 #define DRM_QDA_REMOTE_SESSION_CREATE	0x04
 #define DRM_QDA_REMOTE_MMAP		0x05
+#define DRM_QDA_REMOTE_MUNMAP		0x06
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -32,6 +33,8 @@ extern "C" {
 		 struct drm_qda_init_create)
 #define DRM_IOCTL_QDA_REMOTE_MMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_MMAP, \
 					 struct drm_qda_mem_map)
+#define DRM_IOCTL_QDA_REMOTE_MUNMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_MUNMAP, \
+					 struct drm_qda_mem_unmap)
 
 /* Request types for drm_qda_mem_map.request */
 #define QDA_REQUEST_MMAP	1	/* Map a whole buffer */
@@ -220,6 +223,27 @@ struct drm_qda_mem_map {
 	__u64 vaddrout;
 };
 
+/**
+ * struct drm_qda_mem_unmap - Parameters for removing a DSP mapping
+ * @map_handle: Handle DRM_IOCTL_QDA_REMOTE_MMAP returned for the mapping
+ * @pad: Must be zero
+ *
+ * Removes a mapping made with DRM_IOCTL_QDA_REMOTE_MMAP. The mapping is named
+ * by the handle that call returned, not by the address and length it was made
+ * with: the driver recorded those itself, so it does not have to trust a
+ * caller to describe a mapping it already knows about, and the request type
+ * does not have to be repeated either.
+ *
+ * The buffer the mapping holds is released once the DSP has dropped the
+ * mapping, so closing the GEM handle first is allowed. Mappings still present
+ * when the file is closed are dropped by the DSP when it releases the
+ * session's process, and their buffers are released after that.
+ */
+struct drm_qda_mem_unmap {
+	__u32 map_handle;
+	__u32 pad;
+};
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.34.1

