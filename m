Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436179;
	b=U+nQunxpfnPXAk7JEaBRJSLfYZnlJezLt+ZB1r3jrKODE6Sl0/trnj75iKf5e83IvwQO
	 Qq7ouI/pOESqchNGSSg6vBSR636Akx1tVrjuyRZxUe+kFG+PQOel0Il5H7baABOZtDzch
	 Wh/TMbSWBYrPRcmBUafe9/YMs9PggkiF+6F1sNo7g81Y7lbYbtwUkkcJiknfswkzjJ/It
	 1M8ypr4KdlZhCgPVGh0TJh+9jP/uQYQpTsY8Up71QlRTCF9FVY3C8Qcvew5Y6xSh1Wdim
	 ty3+Rx+ZKsjfnoTHDEpYYq2Aeda2YnaaGbCNwmKs4oMCcLAylMVP6thp9vv6qarp+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OAtXOapXw5mGE5T/TZ7XsAOe2ZpKJyefU1e/0dQx1EA=;
	b=OCLvLVHGE1qf28lFiVzI6Gsjf2A/xPYDSlbODpccBy4SF9iyItMnp4L3Z36nMBbamQvH
	 +/EPihrS6oL8ms3PPua8zcoPNWOcw4QgqpnO7flBbJjPcq5sYSrbKfUHw8xd5wdzRtlQa
	 ajhjck/gVoDLrXnkUMqq4NkRAHstpzFV+meXPEZxOZg5sdi8yjBLAWS3XK+9UKT0bjwks
	 KLv0KjUS4EQmwKIGDmfu9IohVhDepMuONZeOqF4uFE9G+JeyRTWKk88MbiJG5V9RmAhQi
	 vkQkyEJSHFUQDJQy0zag4wx6HzWxfl7aAI8QTs3WTHBNtjPNYFWdDcl1I6Wvr3T420w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG5SD804;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gSdm6/QA";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB36606A686
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB36606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG5SD804;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSdm6/QA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3phhw4047305
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OAtXOapXw5mGE5T/TZ7XsAOe2ZpKJyefU1e/0dQx1EA=; b=aG5SD804ukTK7AYR
	j7WETrb7H5BmbY0s1AEeSVJAcjQONit1HDMgpHUkHu9CwU1+Uf1qfmdwK34Gu4jz
	vfP/2uAc3eb8BdhnrjAa8RI/LbN9atEA1NFvrUBvl8rj6VkG7lWvSHt2QAndyNYd
	96uflL1S/DSfWnMLyez/0ZRowIKDkq4gZCnmOmc/6UpK4XxMisYxPwMZPXd4Ael2
	M6n4emj2lrPX6i7Bqaf4SaaepMdWZR/7BaNh63x67IhWteeAgyECP86h6HGTJqlG
	K5tjTP5W9yIbX4XYkkWvioHJFzBM1X6xDzcc27qe2ePLfHBIVoulAywpH5+s5bhp
	xUBmGw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns40ne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:36:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so7004919a91.3
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436176; x=1799040976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAtXOapXw5mGE5T/TZ7XsAOe2ZpKJyefU1e/0dQx1EA=;
        b=gSdm6/QAG0K5Y0SeIrn8opSwHwQ39t5Ks6WSAfZ4SckAIQ0iJimXjARdcOC2JT//xq
         6ZYcqliJuEvun8UtsJFDe1PdGDipBeaAGW0XPfmJdhKN5E17oEPkKoFgJLbiYAHXfLSh
         a9i0hFgV12C1gsnoy3T44/+p4TPDkLNO2yQZkGDUCe3Wz89ElUCLV63oMi8mLVY5Bjnc
         7e7Csemf45KrHfpOIOfuFRLVgA+CZiFxqS8Sdt810FUBsmqTgaC66E4aVIhfnG5EAEkY
         uhZcapCC/ZFxkJ6rXiRmQpBRg9J6UO56h56P/ArulhGgMc+hmnvEvhfzh6LczgoZudY6
         t5PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436176; x=1799040976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAtXOapXw5mGE5T/TZ7XsAOe2ZpKJyefU1e/0dQx1EA=;
        b=dRDFeEuDQJYsVkFQRAfaKPCeVrNh56S0ZcK9sOUXP7zHXc4Jfu4029TNxGegb8yeDS
         TSw8Q8mcQsGqLjDSNYB0+9OeCSGwEJ7tlln6Dj5SOdjMmMxGiNZedoYctEqNnoDHOEOs
         SnTu58sH0htTLXQPB+qt4woZ7L5F6DU3eTkGXe6U7Yn62mXZ0+7n5BlajZMTGmf2ENft
         /tTOVRRD78TKWiT57/z5uOLureiJV2291EBDzWkjwryCKpRGPhk95Xnj029ZkgQFa3HL
         6O8CoT68P3LrBoS121vKvDtizixQK5pp7l73P16Yykj6pPxVuuSiWQqDRzEqZbJEwiSy
         yjjg==
X-Forwarded-Encrypted: i=1; AL+hErHoxZ3h5bFpOwayHKH0xtEvhwdKTkZiQldGDubc6u7WKYvHbHGkIlu8P4VMROMaBQYiFISayoCl87LSTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9wi4+jD/7mfMvvVodkS5bJMB6KDMIMcMIjNASgikMImu2A47M
	0OFk8ST9hKYt7WkyJGwFZNWabQWtl+HaHWcWMWF7Xxh4QEw38i6nOUNRYAwR9qktrGteV67H7Uj
	JTT56ERBAWAGE38Sma1hEEIaRTFRldWAGbErpEqOEvd8osXcVe03I+wjQ/jQGSUVUzw==
X-Gm-Gg: AZFdTZcH3PXZiJjoeIKlj+GNbJMqyRU5WGzR8Wj8VpTkA30y5ZtqxWY6kev2DX15HZ5
	badPDw/oZNXd3yrj+erACamS0yUSEZiMq1YhqiuadhdkwRO2Jn2AqhcQKJAqzWsagxVSX9zZgWQ
	KnNocnoLN/Tit4O+xGVJkjQCP6kowXePGsUgJeFhl0GdoTjlLg7EVFx4RIqL2JhYMYItblDfhng
	iEvJNx1ktPNxQN6ned9pK4l0xdgGB5dcyQPryKYxzE3fEDd9+iBpVnHEtWT/gqkmd5cUjy2NmDx
	7Vd2h7Lgx8McWyHhiTY1BPHmVap/YTMUj7z9Y1xdmSGmAj8J+RiPHMh/IoUQl2k7p5MuWkAF3q0
	lyzBvLj8M5dK+onCHEiN2HxZtGb9zcmUNH4Z2h1FyudW8qGF5oCWgexGwOUWdLsce4TZ0e2663y
	cK7i3VP4rscvH6b3Y=
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr15630666a91.36.1798436175868;
        Sun, 27 Dec 2026 21:36:15 -0800 (PST)
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr15630623a91.36.1798436175236;
        Sun, 27 Dec 2026 21:36:15 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:36:14 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:36 +0530
Subject: [PATCH v5 05/26] accel/qda: Add UAPI header and DSP query ioctl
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
Message-Id: <20261228-qda-v2-v5-5-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=7644;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=RHDvdj14QZTknNDjRAw41YXP4uXgJsreZ9lX2N3qRyM=;
 b=F8dmoSyHX3wnYzk6+c+iX6K6PDqhJ9XBaYiFqgcHy4h9X9ByTipHMWISa26UDoTyE5gA8vGwa
 ZccZ8QyuNKzBwwuVC3iC+n/T/mI/8KVvfhgjwE7tAEwGIuQnUnUuP7c
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX+bRNESoZF1cS
 ck7UZklKJukUdfMrakBEb0aLd8cbGTHc2F7luPDDf3IXKP3ZI4ILbHR4KvSUjmOtusgncEgrdZz
 dqiB9dYB0siTK68BXSlJNpcggNm+uVI=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b31f551 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=x5-Yha2B3Jn1hk4Oc1AA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: -FUjHj_mr-hXLIpvtUWE-vHS-iI4OrK6
X-Proofpoint-ORIG-GUID: -FUjHj_mr-hXLIpvtUWE-vHS-iI4OrK6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX15VYjWOBrWrz
 Jg8GTlQoG3DIWpVEKMj2LnPd1bSndqcJk1j+zGlps4EFPutNwQzhaiWPy1K8A+bLHYEuYtM8w22
 ofO06RA7AcgMhj5pQAg1rUBC2mXRtB1k9Zco/Rh4PboT6RHkF5ifoATAbGdoJU36+1ghWPlXBpi
 7auyNQyYfvOmGM+Ooa6Be5A23qaVzi4Z/3NkKATeuWAzrpGjWScXNxAHfXkqfspkkc0dRQatPaC
 +1c+VsrBIMp8hGsvBXSX9H+83BQzFaw5TW0nq4kbqls1e17x4r62nKV7INTZreQKQ6TSRF0ZDNd
 f5mRcJ7zGg45KwdjjafX0zq7welf3pFg5xDLKF3b9TzLTAhjDxDm4RzFawzLArSk97j6141W0EL
 b/57/+ecWcy2a9rB4Rwqwn+1EmAVeSkz37pNEGBrhiYV+9ochcJBEYtxlerQbxnLVFiHu+ggxHb
 uMuujw5mFe2Rxc0uFTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

A system has one accel node per DSP domain, and which node is which is
not something user space can tell from the node name: /dev/accel/accel0
may be the CDSP on one platform and the ADSP on another. An application
that wants a particular DSP has to open the nodes and ask.

Add DRM_IOCTL_QDA_QUERY, which returns the name of the DSP domain behind
a given node. The returned name is one of the domain names the fastrpc
binding enumerates, so it is a defined value rather than free-form text.
The ioctl is DRM_IOWR rather than DRM_IOR so that the selector reaches
the kernel.

The query takes a query_type selector rather than giving each queryable
property an ioctl of its own, following the pattern of
DRM_IOCTL_AMDGPU_INFO, DRM_IOCTL_IVPU_GET_PARAM and friends. To keep
that extensible without surprises, the payload of each query type is
documented in the UAPI header, bytes the selected type does not use must
be zero, and a reserved member fixes the size of the structure so adding
a query type never changes the ABI.

Unknown query types are rejected with -EINVAL rather than returning
zeroes, so that user space can tell an unsupported query on an old
kernel apart from a query that legitimately returned nothing.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 MAINTAINERS                   |  1 +
 drivers/accel/qda/Makefile    |  1 +
 drivers/accel/qda/qda_drv.c   |  8 ++++++
 drivers/accel/qda/qda_ioctl.c | 37 ++++++++++++++++++++++++++
 drivers/accel/qda/qda_ioctl.h | 13 ++++++++++
 include/uapi/drm/qda_accel.h  | 60 +++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 120 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2e0df402e9cd..d01b59df644f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23511,6 +23511,7 @@ S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	Documentation/accel/qda/
 F:	drivers/accel/qda/
+F:	include/uapi/drm/qda_accel.h
 
 QUALCOMM EMAC GIGABIT ETHERNET DRIVER
 M:	Timur Tabi <timur@kernel.org>
diff --git a/drivers/accel/qda/Makefile b/drivers/accel/qda/Makefile
index 1ca991e198ed..402e7dbebbf0 100644
--- a/drivers/accel/qda/Makefile
+++ b/drivers/accel/qda/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_DRM_ACCEL_QDA)	:= qda.o
 qda-y := \
 	qda_cb.o \
 	qda_drv.o \
+	qda_ioctl.o \
 	qda_memory_manager.o \
 	qda_rpmsg.o \
 	qda_soc.o
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index a99e23933f6b..e722135238f3 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -8,8 +8,10 @@
 #include <drm/drm_gem.h>
 #include <drm/drm_ioctl.h>
 #include <drm/drm_print.h>
+#include <drm/qda_accel.h>
 
 #include "qda_drv.h"
+#include "qda_ioctl.h"
 
 static struct qda_session *qda_session_alloc(struct qda_dev *qdev)
 {
@@ -54,11 +56,17 @@ static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 
 DEFINE_DRM_ACCEL_FOPS(qda_accel_fops);
 
+static const struct drm_ioctl_desc qda_ioctls[] = {
+	DRM_IOCTL_DEF_DRV(QDA_QUERY, qda_ioctl_query, 0),
+};
+
 static const struct drm_driver qda_drm_driver = {
 	.driver_features = DRIVER_COMPUTE_ACCEL,
 	.fops = &qda_accel_fops,
 	.open = qda_open,
 	.postclose = qda_postclose,
+	.ioctls = qda_ioctls,
+	.num_ioctls = ARRAY_SIZE(qda_ioctls),
 	.name = QDA_DRIVER_NAME,
 	.desc = "Qualcomm DSP Accelerator Driver",
 };
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
new file mode 100644
index 000000000000..6ba2bbbf5fd5
--- /dev/null
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/string.h>
+#include <drm/drm_device.h>
+#include <drm/drm_file.h>
+#include <drm/qda_accel.h>
+#include "qda_drv.h"
+#include "qda_ioctl.h"
+
+/**
+ * qda_ioctl_query() - Query a property of the DSP
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_query)
+ * @file_priv: DRM file private data
+ *
+ * The payload a query type does not use must be zero, so that a field given a
+ * meaning later cannot already carry a value an older caller left in it.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct qda_dev *qdev = qda_dev_from_drm(dev);
+	struct drm_qda_query *args = data;
+
+	if (!mem_is_zero(args->payload.reserved, sizeof(args->payload.reserved)))
+		return -EINVAL;
+
+	switch (args->query_type) {
+	case QDA_QUERY_DSP_NAME:
+		strscpy(args->payload.dsp_name, qdev->dsp_name,
+			sizeof(args->payload.dsp_name));
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
new file mode 100644
index 000000000000..b8fd536a111f
--- /dev/null
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_IOCTL_H__
+#define __QDA_IOCTL_H__
+
+#include "qda_drv.h"
+
+int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
+
+#endif /* __QDA_IOCTL_H__ */
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
new file mode 100644
index 000000000000..e99b024d9c04
--- /dev/null
+++ b/include/uapi/drm/qda_accel.h
@@ -0,0 +1,60 @@
+/* SPDX-License-Identifier: GPL-2.0-only WITH Linux-syscall-note */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_ACCEL_H__
+#define __QDA_ACCEL_H__
+
+#include "drm.h"
+
+#if defined(__cplusplus)
+extern "C" {
+#endif
+
+#define DRM_QDA_QUERY		0x00
+
+#define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
+					 struct drm_qda_query)
+
+/* Query type definitions for drm_qda_query */
+#define QDA_QUERY_DSP_NAME		1
+
+/**
+ * struct drm_qda_query - Device information query structure
+ * @query_type: QDA_QUERY_* selector naming the property to query (input)
+ * @payload: Per-query-type payload, selected by @query_type
+ * @payload.dsp_name: Null-terminated name of the DSP domain behind this node,
+ *                    one of the domain names the fastrpc devicetree binding
+ *                    enumerates, for example "cdsp"
+ *                    (output, QDA_QUERY_DSP_NAME)
+ * @payload.reserved: Fixes the size of @payload; must be zero on input
+ *
+ * Used with DRM_IOCTL_QDA_QUERY to query a property of the device. One query
+ * is made per call, and @query_type selects which member of @payload that
+ * call uses:
+ *
+ * - QDA_QUERY_DSP_NAME: no input beyond @query_type, returns
+ *   @payload.dsp_name.
+ *
+ * The whole of @payload must be zero on input for every query type defined so
+ * far; a query type added later may take input in its own member, but never in
+ * bytes another type has already defined. The driver rejects a non-zero value
+ * where it expects zero with -EINVAL, and rejects an unknown @query_type the
+ * same way, so that user space can tell an unsupported query on an older
+ * kernel apart from one that returned nothing. @payload.reserved fixes the
+ * size of the structure, so adding a query type does not change the ABI.
+ */
+struct drm_qda_query {
+	__u32 query_type;
+	union {
+		__u8 dsp_name[16];
+		__u8 reserved[28];
+	} payload;
+};
+
+#if defined(__cplusplus)
+}
+#endif
+
+#endif /* __QDA_ACCEL_H__ */

-- 
2.34.1

