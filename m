Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602730;
	b=ZE70U0qBO8X9guV5KzgOaLnkC93LucWeuAEXYAb0mgtLGe1POEuuzmSHHG3XPZHLKRfR
	 afrOorAzdt4d/kcHIk9JptXxH0lvCbif/9htRLvkhTfn/FlxRoaPYLb/79tkByXHkggod
	 vuejCyxI9NVXBjTulnvDSJJHXcKc+iJ14fxDds4tkfJs2WZ4SFMYulVcvbqFsGS2FXHGv
	 SC4Rt4hq1DiJEGTQcQl0LMJUcoAP3Jllu9vpusQQe/+3HWbWf9PnUzjP5JrzCB+k+zywu
	 lX/eMDt4B/4+XTeHTtvdOfB9pACslgMTA5VAqlbRAKbMjHbCvlGUkPnGYdFHMUJpxlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OIgWxXdm9EnBi16U0UFiPYBSDwL6imIZxYqw20+Tq2k=;
	b=kVO5Cfsk1qkTxfsnHGKNRndknP888mvore9k3cm85HOAwyAW4i0nvbsgau4amY7KpW4D
	 QdoqRNb5Q6Gj6mFRVamVcEM0H4a6jywnI2RAI+BP1y049ditTZ+5hcAk49jBBKSyvHFZT
	 922iy8nQ6Mr0FgkkVfcU++6V7/Y+0UQcHXJHcixYYGU7rS8/G8NqRvRUYrqfYSfbKqA91
	 Nyq85CA3OyQa0C30cNFxggefekwK2vcx8lJSpzdrWDbzzonNlkaOo2DbTrPYcX1foEbYw
	 8fJbZBMRZLoUywUjtxe8qBx9IKmP7AYNhed++b4FgmTu1PvzkdYcIkf4YZ1egkErMvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIiGKX78;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIUjvNB9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7B7606A336
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7B7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIiGKX78;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIUjvNB9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmGo3460794
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OIgWxXdm9EnBi16U0UFiPYBSDwL6imIZxYqw20+Tq2k=; b=AIiGKX7864kfyilW
	sJhDrBj8uHCD0IZe5rJH2ujMrb992e8lOuZXBk2ogRrbtjCPi3YX6UADx23xRYOR
	Qy63FJ5+LTVZVdYFGCMR3aMuxZbbZSRk3Z8RglG/15cCUGuF4JCfx3b1qD+suuf/
	1ivuNt5PySHuAotwyudgA8l85IK4OVoE/K9x9s8FU7i3HLu/9vCau1KAkJurPywf
	gqdf80kkgRsyGEr8CA9m2s5Li/ubKIy8cLUbwOuTFMvrCQYWqqQdl5ZsyQ1IlqaO
	SD0vF2fJNdZO/zASUTLoLNnqf0dW9G71CYd2nUGKAI6Jmigbiy55RE4HQVzDexEg
	n0T9gQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9u30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:22 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db14347e15so145945137.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602722; x=1798207522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIgWxXdm9EnBi16U0UFiPYBSDwL6imIZxYqw20+Tq2k=;
        b=FIUjvNB9HKI1XvEVNfDwvuS7UqurCbx6V6wkH0aLZcpFbvLT9VxvChoYSY999mshkD
         UvOBrrWjy5lvYMrVCCFAY3J7m41GLCkwsBM2ev4+aTH41SFwHoVozF/GDZsNZPM7gbR8
         /OABGnhOxiIBRTrrrWy4nespbgYaTQ4INsSY0mHxxTlaD/Gop0aM7ndCgMrpJcXnwLVf
         p+yFplVPdQa5gnwNPYaNc7T/lRyrbxWYXuIs9wqqlqIQDDqqRnKFm9BDqbXuySmjekxh
         n0znAKIMTa3LIomi2UlQnhm+Rnrjj0uRzIsHY0Kz96/adL9NBbNpC/kpt8PVj3/5SRVD
         MutQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602722; x=1798207522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIgWxXdm9EnBi16U0UFiPYBSDwL6imIZxYqw20+Tq2k=;
        b=RRDYaJZhorSYPIVui0nC8IXz7XEp3hhwvrwJ0NmLiRiir2GBpXxgFTB8RNZxxCaaG/
         8YAjOVVG6Ud3xV107FpEOw1aIsotOfTFY9a5zuS3CZr2T3piewe0srvZ5qJaEMeaXh3n
         tqd3fhEXR6Jp2n1tcqh0MyKP0OFeKiXHwdu7nxEc/w9e8qFm1hXqDqZqQBPJR+/4Y0pK
         uPadixgVNbyamxbaTWD6TpX5SZx69uTxKhrFADN9qhDkf3XT3rC3b7h7P0J8V2Yuli/b
         NClhc05Yf1LOQptcyHwRYMu3Lm1HjWgNBYuzckEe6CNNpzKszBLRU+u0RoSJvi5cxdGH
         7BdA==
X-Forwarded-Encrypted: i=1; AL+hErE3U4olvcL1Zoxy45WdHgGAP9CSNcH9xpNr0BsPcLy8IUyfThtVIbfTKidhbrhABmixMpMeeq4hdfR+Ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBLblR3opf9i9i/OFmJQrhEo74Hu5XDUen/efRt2hIOHiYbAZi
	Sak5duHkWjz3KIAJcu6flsTTuIloOkUu7qB+l35N5tpZRUFR4WgUX+fo+iiP7CG5ECmXwXqC3FZ
	V97SjXCN+4Y5k48kRJV2wz4eBVyvDZlvsD3QNFpEXaCXYegtPCJSi2aJqmbZUkS770A==
X-Gm-Gg: AZFdTZeHcrfsQs6FheC6I1Kanbg8IM7aIu2n7pWtDWC0o7bOwwzaEmUE/WgBEouu6sy
	AEFgEx5az8gfPLZeSytt0X0jb9TxI8joU647lNo2CKEq6pU8DbLn0Twxw7xU7HUQIfdPBGM7F3c
	RoKh9+f9naDb/6vBcKZlJx/cPZyJ/ArJ5vJnWdM8PhfoKtIY3uDiwuhkiFCAa0wXkINrx99uR/e
	PFPKuSp6Qoav+CpYCOZNjATpBmbzqRkAr8gp/Bu6wDBMbl0wKgiZRDT18Duz4KEYUGssfv/JcXq
	Tc1VmyvVJdo/hay51brUjh9KphWRGmj+J0seTUIakHygcHoSF8yHqKLjGXmGPeSLSpK1bSaMUQt
	/3SxzJVgZDdeuZixiIos6Yl6FwxQpWQ1I4kYx9hgXgAEYrXuIclqXYLsASyFaPY9GK59ig6jDFi
	2Stl7BMZOlq5pqa5ELKuhhwBQ9mt1UL7Q6DC6EwYc+SwB0cgluZBh4VOtrwVVapSwunW9R3ngt
X-Received: by 2002:a05:6102:a182:20b0:7dd:783a:8d09 with SMTP id ada2fe7eead31-7dd783aa84bmr1161829137.3.1797602720525;
        Fri, 18 Dec 2026 06:05:20 -0800 (PST)
X-Received: by 2002:a05:6102:a182:20b0:7dd:783a:8d09 with SMTP id ada2fe7eead31-7dd783aa84bmr1161740137.3.1797602719485;
        Fri, 18 Dec 2026 06:05:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:48 +0200
Subject: [PATCH 1/8] media: ci: add fluster conformance testing for V4L2
 M2M decoders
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
Message-Id: <20261218-media-ci-base-v1-1-61d2f4bc3964@oss.qualcomm.com>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=52167;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3EJ4x72VDG2nmVuZeR+nInHM5Zxn3HpkucgcYyd3ia8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2VMk8prIb/On522gM9jxt6iWLG+7spmOZSo
 o55spoY7qKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9lQAKCRCLPIo+Aiko
 1b34B/9iwlUT8h8ZJ/lBEcznvOK2erpAvsDxv76tZXysrr0OgVwv2u7Xg4JX4M8KvpES3jH0Za2
 MhFFfiXvsbriq6GBZIe06wpC5MD/Trsx9yf7BFlDoallW61NPgZDMQwrrjoHNp4MjdWPMBkdNPz
 yxTytbj458DySkZZAnNyBcnwFdry8oCh+qZU4eohTM3N7GKeTZ2SHRwQubVp4PnD8EqodgFYCx9
 2HrobbmSTWywChlEGtqawWUH9vBnxw5P05E2cj04tsBfeGRe126lOoCMacL2QFTl2jpDBKWLwIb
 OMnpnrpc4/k8SLavyaqgBCZ9eGpXV+cMzrLl2WypWH4PI9yZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: NEsI4yP59vafqYk-V8vmkMSIVqVbP7r6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXyMtDzeGV6l96
 TrwDCp6b2LGFmAQEXhxwxROhQ/nZD9o9UJ1xIgViTbzP+mrSR9uqc1DubzNz2iyKVLvHzSIgc1X
 qDWEyKVAoLqTB45h24v5LllEkmJjmAw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX/4SMk6q4mJ2m
 vXKhizxQsWW+r2fTuz8qZdXOBq6YyzT/J8KVGQoqtotiNAQLxc6cShpdP6Mj0y1nJzxmxZg5oGy
 io6tzRfv61Pn798iCBCftZce0SSZWSVSH/dnm7ylxYrXFArhiVfyijU8+Ob50313tuP0VMMHHwl
 srzUoDemTz6uuCMUPxp0mle2pgKkeOOQjqv+KWIzgAhxG62OrZetLkVNwTKuXMsRj5wPXx9/kUg
 MPwRNe1NyNzQUhH3pp4guVgAtpxWS5m529C9JDMvfsveIxUqLnOkKeMh8x/zhh+cso6cD9WNSZ4
 +GnT0JlpwND2FGeEEemzKZ0PnxS4E+3wWnbgesV2O8PDfNEEgyCNrlrnmBv84WXM5mDMMclDd6u
 LQZdv89FjcE6Ro7jj9XPfmPK8i34y/uxSPVNiBtXptlZpw+8NKnaj9Hr0KfU02YpXqR8kB0n29z
 qtdQUzXbPBQ3KBHgE3Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b253da2 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=NEAV23lmAAAA:8
 a=e5mUnYsNAAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=xq3W2uTSAAAA:8 a=QyXUC8HyAAAA:8 a=P1BnusSwAAAA:8 a=A1X0JdhQAAAA:8
 a=QcKirKgIuP3l1TbKrZUA:9 a=QEXdDO2ut3YA:10 a=s5zKW874KtQA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=Vxmtnl_E_bksehYqCbjh:22 a=P5L7wpMTXyg1GfFA3Gwx:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: NEsI4yP59vafqYk-V8vmkMSIVqVbP7r6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180055

V4L2 M2M decoder drivers have no automated testing on real hardware, so
their regressions are found by hand, if at all. drm already runs IGT on
boards in the freedesktop.org farms through drivers/gpu/drm/ci.

Add the same for media. The pipeline builds the kernel, boots it on the
boards with a Debian rootfs carrying GStreamer and FFmpeg, and runs the
fluster conformance suites through deqp-runner against expectation files
kept in the tree. Stateful decoders are run through both GStreamer and
FFmpeg, as the two drive the API differently and find different bugs.

The structure follows drm/ci and reuses Mesa's CI at a pinned commit, and
drivers are named by their kernel driver name, as in drm/ci. The rootfs
is Mesa's arm64 test base plus the distribution's FFmpeg and GStreamer
1.28 built from source, with only the elements fluster's pipelines use:
Debian trixie ships GStreamer 1.26, which has no stateful V4L2 AV1
decoder.

fluster and its vectors are uploaded to S3 once per FLUSTER_TAG and
applied as a LAVA overlay, so neither the container nor the DUT
downloads them for each run. deqp-runner drops a vector whose source
checksum it has already seen, which loses vectors coming from a shared
archive, so the copies of the suites get unique checksums. The overlay
carries the H.264, HEVC, VP8, VP9, MPEG-2 and AV1 suites.

The MPEG-2 suite carries no checksums: fluster decodes each vector again
with a reference decoder and compares the frames. The ISO reference
decoders it defaults to are published under ISO's licence agreement and
cannot be shipped with the CI, so use FFmpeg's software decoders as the
reference. FFmpeg differs from the ISO decoder on 10 of the 43 MPEG-2
main profile vectors, so the results are a regression baseline rather
than proof of conformance. That is still better than not testing the
codec at all.

GStreamer and FFmpeg pick a decoder node by codec, so before the tests
every V4L2 device not driven by the driver under test is unbound, and the
driver is bound to any device left without a driver. The latter also
catches a built-in driver which loads its firmware at probe time, before
the root filesystem is mounted.

Each vector is marked in the kernel log, so that a firmware crash or an
IOMMU fault on the console shows the vector that caused it. Either one
fails the job, as it breaks the tests after it. A lockdep splat exits
with 101, which the jobs allow to fail, as in DRM CI.

The suite files list the decoders to test by hand, so when a driver
gains a codec, nothing tests it until someone adds it to the suite.
Building the list from what the driver offers would hide the opposite: a
codec the driver stops offering would silently drop out of the run. So
compare the suite with the compressed formats the driver's video nodes
accept. A codec that the suite misses fails the job after all the tests
have run, with an error naming it, if fluster has a decoder for it with
the backends and APIs the suite uses. The others are only listed.

The boards are added by the following patches.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 MAINTAINERS                                   |   7 +
 drivers/media/ci/arm64.config                 |  14 +
 drivers/media/ci/build.sh                     |  78 ++++++
 drivers/media/ci/build.yml                    | 128 +++++++++
 drivers/media/ci/container.yml                | 166 ++++++++++++
 drivers/media/ci/container/build-fluster.sh   |  76 ++++++
 drivers/media/ci/container/build-gstreamer.sh |  95 +++++++
 drivers/media/ci/fluster_kmsg.py              |  75 ++++++
 drivers/media/ci/fluster_runner.sh            | 193 ++++++++++++++
 drivers/media/ci/gitlab-ci.yml                | 368 ++++++++++++++++++++++++++
 drivers/media/ci/image-tags.yml               |  21 ++
 drivers/media/ci/lava-submit.sh               | 108 ++++++++
 drivers/media/ci/test.yml                     |  45 ++++
 13 files changed, 1374 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..edeaf76858f4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16715,6 +16715,13 @@ L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	drivers/iio/dac/cio-dac.c
 
+MEDIA AUTOMATED TESTING
+M:	Dmitry Baryshkov <lumag@kernel.org>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+T:	git git://linuxtv.org/media.git
+F:	drivers/media/ci/
+
 MEDIA CONTROLLER FRAMEWORK
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 M:	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
diff --git a/drivers/media/ci/arm64.config b/drivers/media/ci/arm64.config
new file mode 100644
index 000000000000..6709bd049bee
--- /dev/null
+++ b/drivers/media/ci/arm64.config
@@ -0,0 +1,14 @@
+# Merged on top of arch/arm64/configs/defconfig. Modules are not built, so
+# everything a board needs must be =y.
+
+CONFIG_MEDIA_SUPPORT=y
+CONFIG_VIDEO_DEV=y
+CONFIG_V4L2_MEM2MEM_DEV=y
+
+CONFIG_FW_LOADER_COMPRESS=y
+CONFIG_FW_LOADER_COMPRESS_XZ=y
+
+CONFIG_PROVE_LOCKING=y
+CONFIG_DEBUG_WW_MUTEX_SLOWPATH=y
+
+CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
diff --git a/drivers/media/ci/build.sh b/drivers/media/ci/build.sh
new file mode 100755
index 000000000000..843091250a18
--- /dev/null
+++ b/drivers/media/ci/build.sh
@@ -0,0 +1,78 @@
+#!/bin/bash
+# SPDX-License-Identifier: MIT
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#
+# Build the kernel-under-test for the media CI. Adapted from
+# drivers/gpu/drm/ci/build.sh.
+
+set -ex
+
+. .gitlab-ci/container/container_pre_build.sh
+
+apt-get update
+apt-get install -y libssl-dev
+
+GCC_ARCH="aarch64-linux-gnu"
+DEBIAN_ARCH="arm64"
+
+export ARCH=arm64
+export CROSS_COMPILE="${GCC_ARCH}-"
+export CCACHE_BASEDIR="$PWD"
+KCC="ccache ${CROSS_COMPILE}gcc"
+
+# The kernel doesn't like the gold linker (or the old lld in our debians).
+mkdir -p ld-links
+for i in /usr/bin/*-ld /usr/bin/ld; do
+    i=$(basename $i)
+    ln -sf /usr/bin/$i.bfd ld-links/$i
+done
+export PATH=$(pwd)/ld-links:$PATH
+
+git config --global user.email "fdo@example.com"
+git config --global user.name "freedesktop.org CI"
+rm -rf .git/rebase-merge .git/rebase-apply
+
+ccache --zero-stats
+make CC="${KCC}" defconfig
+./scripts/kconfig/merge_config.sh -m .config drivers/media/ci/arm64.config
+make CC="${KCC}" olddefconfig
+
+make CC="${KCC}" Image Image.gz
+mkdir -p /kernel/
+cp arch/arm64/boot/Image arch/arm64/boot/Image.gz /kernel/.
+KERNEL_IMAGE_NAME="Image Image.gz"
+
+make CC="${KCC}" dtbs
+cp ${DEVICE_TREES} /kernel/.
+
+ccache --show-stats
+
+# Pass needed files to the test stage.
+mkdir -p install
+cp -rfv .gitlab-ci/* install/.
+cp -rfv bin/ci/*  install/. || true
+cp -rfv install/common install/ci-common || true
+# The media CI scripts, suites and expectation files.
+cp -rfv drivers/media/ci/* install/.
+
+. .gitlab-ci/container/container_post_build.sh
+
+if [[ "${UPLOAD_TO_MINIO:-0}" = "1" ]]; then
+    FILES_TO_UPLOAD="$KERNEL_IMAGE_NAME $(basename -a $DEVICE_TREES)"
+    for f in $FILES_TO_UPLOAD; do
+        ci-fairy s3cp --token-file "${S3_JWT_FILE}" /kernel/$f \
+                https://${PIPELINE_ARTIFACTS_BASE}/${DEBIAN_ARCH}/$f
+    done
+    tar --zstd -cf kernel-files.tar.zst install
+    ci-fairy s3cp --token-file "${S3_JWT_FILE}" kernel-files.tar.zst \
+        https://${PIPELINE_ARTIFACTS_BASE}/${DEBIAN_ARCH}/kernel-files.tar.zst
+fi
+
+mkdir -p artifacts/install
+mv install/* artifacts/install/.
+cp .config artifacts/${CI_JOB_NAME}_config
+for image in ${KERNEL_IMAGE_NAME}; do
+    cp /kernel/$image artifacts/install/.
+done
+tar -C artifacts -cf artifacts/install.tar install
+rm -rf artifacts/install
diff --git a/drivers/media/ci/build.yml b/drivers/media/ci/build.yml
new file mode 100644
index 000000000000..ee1f577c9832
--- /dev/null
+++ b/drivers/media/ci/build.yml
@@ -0,0 +1,128 @@
+.build:
+  extends:
+    - .build-rules
+  stage: build-only
+  variables:
+    CCACHE_COMPILERCHECK: "content"
+    CCACHE_COMPRESS: "true"
+    CCACHE_DIR: /cache/media-kernel/ccache
+  artifacts:
+    paths:
+      - artifacts
+  script:
+    - FDO_CI_CONCURRENT=${FDO_CI_CONCURRENT} bash drivers/media/ci/build.sh
+
+.build:arm64:
+  extends:
+    - .build
+    - .use-debian/x86_64_build
+
+testing:arm64:
+  extends: .build:arm64
+  variables:
+    UPLOAD_TO_MINIO: 1
+
+# Disable build jobs that we won't use
+alpine-build-testing:
+  rules:
+    - when: never
+
+debian-android:
+  rules:
+    - when: never
+
+debian-arm32:
+  rules:
+    - when: never
+
+debian-arm32-asan:
+  rules:
+    - when: never
+
+debian-x86_64-msan:
+  rules:
+    - when: never
+
+debian-arm64:
+  rules:
+    - when: never
+
+debian-arm64-asan:
+  rules:
+    - when: never
+
+debian-arm64-build-test:
+  rules:
+    - when: never
+
+debian-arm64-release:
+  rules:
+    - when: never
+
+debian-arm64-ubsan:
+  rules:
+    - when: never
+
+debian-build-x86_64:
+  rules:
+    - when: never
+
+debian-clang:
+  rules:
+    - when: never
+
+debian-clang-release:
+  rules:
+    - when: never
+
+debian-no-libdrm:
+  rules:
+    - when: never
+
+debian-release:
+  rules:
+    - when: never
+
+debian-vulkan:
+  rules:
+    - when: never
+
+debian-x86_32:
+  rules:
+    - when: never
+
+debian-x86_64:
+  rules:
+    - when: never
+
+debian-x86_64-asan:
+  rules:
+    - when: never
+
+debian-x86_64-ubsan:
+  rules:
+    - when: never
+
+fedora-release:
+  rules:
+    - when: never
+
+rustfmt:
+  rules:
+    - when: never
+
+shader-db:
+  rules:
+    - when: never
+
+windows-msvc:
+  rules:
+    - when: never
+
+debian-x86_64-no_gfx_compute:
+  rules:
+    - when: never
+
+lint-test:
+  rules:
+    - when: never
diff --git a/drivers/media/ci/container.yml b/drivers/media/ci/container.yml
new file mode 100644
index 000000000000..298e32d25993
--- /dev/null
+++ b/drivers/media/ci/container.yml
@@ -0,0 +1,166 @@
+.container:
+  variables:
+    CI_REPOSITORY_URL: ${MEDIA_CI_PROJECT_URL}.git # So ci-templates clones mesa instead of the repo to test
+    CI_COMMIT_SHA: ${MEDIA_CI_COMMIT_SHA}
+
+# The kernel is cross-built for arm64 on the x86 runners.
+debian/x86_64_build-base:
+  variables:
+    EXTRA_LOCAL_PACKAGES: "crossbuild-essential-arm64 bc python3-ply"
+
+debian/arm64_build:
+  rules:
+    - when: never
+
+# Mesa's arm64 test base (deqp-runner included) plus the V4L2 decode
+# userspace: the distro's FFmpeg and GStreamer built from source (see
+# container/build-gstreamer.sh). Exported as the LAVA rootfs; fluster and its
+# vectors come in as a LAVA overlay (see fluster-vectors).
+debian/arm64_test-video:
+  extends:
+    - .use-debian/arm64_test-base
+    - .export-container
+  variables:
+    MESA_IMAGE_TAG: ${DEBIAN_TEST_VIDEO_TAG}
+    FDO_DISTRIBUTION_PACKAGES: >-
+      zstd
+      python3
+      v4l-utils
+      libglib2.0-0t64
+      ffmpeg
+    # The job checks out Mesa, so fetch the script; .container points
+    # CI_COMMIT_SHA at Mesa, but not CI_COMMIT_SHORT_SHA.
+    FDO_DISTRIBUTION_EXEC: >-
+      curl -L -s --retry 4 -f --retry-all-errors --retry-delay 60 -o /tmp/build-gstreamer.sh
+      "${CI_PROJECT_URL}/-/raw/${CI_COMMIT_SHORT_SHA}/drivers/media/ci/container/build-gstreamer.sh" &&
+      bash /tmp/build-gstreamer.sh &&
+      bash .gitlab-ci/container/container_post_build.sh
+
+.use-debian/arm64_test-video:
+  tags:
+    - $FDO_RUNNER_JOB_PRIORITY_TAG_AARCH64
+  extends:
+    - .set-image-base-tag
+  variables:
+    MESA_BASE_TAG: "${DEBIAN_TEST_BASE_TAG}--${PKG_REPO_REV}"
+    MESA_IMAGE_PATH: "debian/arm64_test-video"
+    MESA_IMAGE_TAG: ${DEBIAN_TEST_VIDEO_TAG}
+  needs:
+    - job: sanity
+      optional: true
+    - job: debian/arm64_test-video
+      optional: true
+
+# fluster, the suites we run and their vectors, uploaded to S3 once per
+# FLUSTER_TAG and applied to the DUT rootfs as a LAVA overlay.
+fluster-vectors:
+  stage: container
+  extends:
+    - .container-rules
+    - .use-debian/x86_64_build
+  variables:
+    GIT_STRATEGY: none
+  script:
+    - curl -L -s --retry 4 -f --retry-all-errors --retry-delay 60 -o build-fluster.sh "${CI_PROJECT_URL}/-/raw/${CI_COMMIT_SHA}/drivers/media/ci/container/build-fluster.sh"
+    - bash build-fluster.sh
+
+# Disable container jobs that we won't use
+alpine/x86_64_build:
+  rules:
+    - when: never
+
+debian/android_build:
+  rules:
+    - when: never
+
+debian/arm32_test-base:
+  rules:
+    - when: never
+
+debian/arm32_test-gl:
+  rules:
+    - when: never
+
+debian/arm32_test-vk:
+  rules:
+    - when: never
+
+debian/arm64_test-android:
+  rules:
+    - when: never
+
+debian/arm64_test-android-tools:
+  rules:
+    - when: never
+
+debian/arm64_test-gl:
+  rules:
+    - when: never
+
+debian/arm64_test-vk:
+  rules:
+    - when: never
+
+debian/baremetal_arm32_test-gl:
+  rules:
+    - when: never
+
+debian/baremetal_arm64_test-gl:
+  rules:
+    - when: never
+
+debian/baremetal_arm64_test-vk:
+  rules:
+    - when: never
+
+debian/ppc64el_build:
+  rules:
+    - when: never
+
+debian/riscv64_build:
+  rules:
+    - when: never
+
+debian/s390x_build:
+  rules:
+    - when: never
+
+debian/x86_32_build:
+  rules:
+    - when: never
+
+debian/x86_64_test-android:
+  rules:
+    - when: never
+
+debian/x86_64_test-base:
+  rules:
+    - when: never
+
+debian/x86_64_test-gl:
+  rules:
+    - when: never
+
+debian/x86_64_test-video:
+  rules:
+    - when: never
+
+debian/x86_64_test-vk:
+  rules:
+    - when: never
+
+fedora/x86_64_build:
+  rules:
+    - when: never
+
+windows_build_msvc:
+  rules:
+    - when: never
+
+windows_test_msvc:
+  rules:
+    - when: never
+
+windows_msvc:
+  rules:
+    - when: never
diff --git a/drivers/media/ci/container/build-fluster.sh b/drivers/media/ci/container/build-fluster.sh
new file mode 100755
index 000000000000..703f4e7dcd27
--- /dev/null
+++ b/drivers/media/ci/container/build-fluster.sh
@@ -0,0 +1,76 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: MIT
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#
+# Build the fluster overlay: fluster, the suite JSONs we run and their
+# vectors, unpacked at / on the DUT by LAVA. Uploaded once per FLUSTER_TAG.
+#
+# When changing this file or FLUSTER_REVISION, bump FLUSTER_TAG in
+# image-tags.yml.
+
+set -uex
+
+# Named suites only: "download --codec" pulls every suite of a codec.
+TEST_SUITES="JVT-AVC_V1 JCT-VC-HEVC_V1 VP8-TEST-VECTORS VP9-TEST-VECTORS MPEG2_VIDEO-MAIN"
+TEST_SUITES+=" AV1-TEST-VECTORS CHROMIUM-8bit-AV1-TEST-VECTORS CHROMIUM-10bit-AV1-TEST-VECTORS"
+
+ARTIFACT_PATH="${DATA_STORAGE_PATH}/fluster/${FLUSTER_TAG}/vectors.tar.zst"
+
+if find_s3_project_artifact "${ARTIFACT_PATH}"; then
+    exit 0
+fi
+
+WORK=$(mktemp -d)
+git clone https://github.com/fluendo/fluster.git --single-branch --no-checkout "${WORK}/fluster"
+pushd "${WORK}/fluster"
+git checkout "${FLUSTER_REVISION}"
+
+# The MPEG-2 and MPEG-4 Part 2 suites carry no checksums: fluster decodes each
+# vector again with the codec's reference decoder and compares the frames.
+# Use FFmpeg's software decoders as the reference instead of the ISO ones,
+# see Documentation/driver-api/media/automated-testing.rst.
+sed -i 's/^    is_reference = True$/    is_reference = False/' \
+    fluster/decoders/iso_mpeg2_video.py fluster/decoders/iso_mpeg4_video.py
+sed -i '/^class FFmpegMPEG[24]VideoDecoder(FFmpegDecoder):$/,/^    codec = /s/^\(    codec = Codec\.MPEG[24]_VIDEO\)$/\1\n    is_reference = True/' \
+    fluster/decoders/ffmpeg.py
+[ "$(grep -c '^    is_reference = True$' fluster/decoders/ffmpeg.py)" = 2 ] &&
+    ! grep -q '^    is_reference = True$' fluster/decoders/iso_mpeg[24]_video.py || {
+    echo "failed to set the MPEG-2/MPEG-4 reference decoders" >&2; exit 1; }
+
+# deqp-runner lists every JSON under <test_suites_dir>/test_suites/<codec>/,
+# so expose only the suites we download. <codec> is the suite's codec in lower
+# case, which is not always the directory fluster keeps it in (mpeg2v).
+for suite in ${TEST_SUITES}; do
+    json="$(find test_suites -name "${suite}.json" -print -quit)"
+    [ -n "${json}" ] || { echo "suite JSON ${suite}.json not found" >&2; exit 1; }
+    codec="$(python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["codec"].lower())' "${json}")"
+    mkdir -p "test_suites_ci/test_suites/${codec}"
+    cp "${json}" "test_suites_ci/test_suites/${codec}/"
+done
+
+./fluster.py download -j "${FDO_CI_CONCURRENT:-4}" ${TEST_SUITES}
+
+# deqp-runner drops vectors whose source_checksum it has already seen, but
+# vectors that come from one archive share their checksum. The checksums only
+# serve the download, so make them unique in the copies.
+python3 - test_suites_ci/test_suites/*/*.json <<'PY'
+import json
+import sys
+
+for path in sys.argv[1:]:
+    with open(path) as f:
+        suite = json.load(f)
+    for vector in suite["test_vectors"]:
+        vector["source_checksum"] += ":" + vector["name"]
+    with open(path, "w") as f:
+        json.dump(suite, f, indent=4)
+PY
+popd
+
+tar -C "${WORK}" --zstd -cf vectors.tar.zst fluster
+# The upload is stored as <URL>/<file name>, so PUT to the directory.
+curl --fail --retry-connrefused --retry 4 --retry-delay 30 \
+    --header "Authorization: Bearer $(cat "${S3_JWT_FILE}")" \
+    -X PUT --form file=@vectors.tar.zst \
+    "https://${S3_BASE_PATH}/${CI_PROJECT_PATH}/$(dirname "${ARTIFACT_PATH}")"
+rm -rf vectors.tar.zst "${WORK}"
diff --git a/drivers/media/ci/container/build-gstreamer.sh b/drivers/media/ci/container/build-gstreamer.sh
new file mode 100755
index 000000000000..e5eaa4fac1df
--- /dev/null
+++ b/drivers/media/ci/container/build-gstreamer.sh
@@ -0,0 +1,95 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: MIT
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#
+# Build the GStreamer elements fluster uses, for the arm64 test container.
+# Debian trixie ships 1.26, which has no stateful V4L2 AV1 decoder.
+#
+# When changing this file, bump CONTAINER_TAG in image-tags.yml.
+
+set -uex
+
+GSTREAMER_VERSION=1.28.9
+
+EPHEMERAL=(
+    bison
+    flex
+    g++
+    gcc
+    git
+    libglib2.0-dev
+    meson
+    ninja-build
+    pkgconf
+    zlib1g-dev
+)
+
+# Remove afterwards only what was not installed before.
+missing=()
+for pkg in "${EPHEMERAL[@]}"; do
+    dpkg-query -W -f '${Status}' "${pkg}" 2>/dev/null | grep -q "ok installed" ||
+        missing+=("${pkg}")
+done
+
+apt-get update
+apt-get install -y --no-remove "${EPHEMERAL[@]}"
+
+mkdir /gstreamer-build
+pushd /gstreamer-build
+git init
+git fetch --depth 1 https://gitlab.freedesktop.org/gstreamer/gstreamer.git "${GSTREAMER_VERSION}"
+git checkout FETCH_HEAD
+
+libdir="lib/$(gcc -print-multiarch)"
+meson setup build \
+    --buildtype release \
+    --prefix /usr \
+    --libdir "${libdir}" \
+    --wrap-mode nodownload \
+    -D auto_features=disabled \
+    -D doc=disabled \
+    -D base=enabled \
+    -D good=enabled \
+    -D bad=enabled \
+    -D tools=enabled \
+    -D gstreamer:tools=enabled \
+    -D gstreamer:check=enabled \
+    -D gst-plugins-base:app=enabled \
+    -D gst-plugins-base:playback=enabled \
+    -D gst-plugins-base:typefind=enabled \
+    -D gst-plugins-base:videoconvertscale=enabled \
+    -D gst-plugins-base:videotestsrc=enabled \
+    -D gst-plugins-good:isomp4=enabled \
+    -D gst-plugins-good:matroska=enabled \
+    -D gst-plugins-good:v4l2=enabled \
+    -D gst-plugins-bad:debugutils=enabled \
+    -D gst-plugins-bad:ivfparse=enabled \
+    -D gst-plugins-bad:mpegdemux=enabled \
+    -D gst-plugins-bad:mpegtsdemux=enabled \
+    -D gst-plugins-bad:videoparsers=enabled
+
+# Install only GStreamer's own files: the build also installs other libraries
+# that would overwrite the distribution's.
+DESTDIR="${PWD}/install" ninja -C build install
+for file in \
+    install/usr/bin/gst-* \
+    install/usr/"${libdir}"/libgst* \
+    install/usr/"${libdir}"/gstreamer-1.0/ \
+    install/usr/libexec/gstreamer-1.0/ \
+; do
+    mv -v "${file}" "${file#install}"
+done
+
+popd
+rm -rf /gstreamer-build
+
+if [ "${#missing[@]}" -gt 0 ]; then
+    apt-get purge -y "${missing[@]}"
+fi
+apt-get autoremove -y --purge
+
+gst-inspect-1.0 video4linux2
+gst-inspect-1.0 parsebin
+# fluster runs a decoder only if "appsrc ! <decoder> ! fakesink" does.
+gst-launch-1.0 appsrc num-buffers=0 ! fakesink
+gst-launch-1.0 videotestsrc num-buffers=1 ! videoconvert ! video/x-raw,format=I420 ! videocodectestsink
diff --git a/drivers/media/ci/fluster_kmsg.py b/drivers/media/ci/fluster_kmsg.py
new file mode 100755
index 000000000000..4ae476ae294c
--- /dev/null
+++ b/drivers/media/ci/fluster_kmsg.py
@@ -0,0 +1,75 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: MIT
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#
+# Run fluster.py, passing its output through unchanged, and mark the start and
+# result of every vector in the kernel log so that firmware crashes, IOMMU
+# faults and stalls show up next to the vector on the console.
+
+import glob
+import json
+import os
+import re
+import subprocess
+import sys
+
+FLUSTER = os.environ.get("FLUSTER_BIN", "/fluster/fluster.py")
+RESULT = re.compile(r"\) (\S+)\s+\.\.\. (.+?)\s*$")
+SUITE = re.compile(r"^Running test suite (\S+) with decoder ")
+
+
+def kmsg(msg):
+    try:
+        with open("/dev/kmsg", "w") as f:
+            f.write(f"fluster: {msg}\n")
+    except OSError:
+        pass
+
+
+def arg(args, name):
+    return args[args.index(name) + 1] if name in args else None
+
+
+def suite_vectors(args):
+    """The requested vectors of each suite, in the order fluster runs them."""
+    if "--testvectors" not in args:
+        return {}
+    wanted = set(args[args.index("--testvectors") + 1:])
+    suites = {}
+    for path in glob.glob(os.path.join(arg(args, "--test-suites-dir") or "", "**", "*.json"),
+                          recursive=True):
+        with open(path) as f:
+            suite = json.load(f)
+        suites[suite["name"]] = [v["name"] for v in suite.get("test_vectors", [])
+                                 if v["name"] in wanted]
+    return suites
+
+
+def main():
+    args = sys.argv[1:]
+    decoder = arg(args, "-d") or "?"
+    suites = suite_vectors(args)
+    pending = []
+
+    proc = subprocess.Popen([FLUSTER] + args, stdout=subprocess.PIPE, text=True,
+                            errors="replace")
+    for line in proc.stdout:
+        sys.stdout.write(line)
+        sys.stdout.flush()
+        m = SUITE.search(line)
+        if m:
+            pending = list(suites.get(m.group(1), []))
+            if pending:
+                kmsg(f"start {decoder}@{pending[0]}")
+            continue
+        m = RESULT.search(line)
+        if m and m.group(1) in pending:
+            kmsg(f"{decoder}@{m.group(1)} ... {m.group(2)}")
+            pending.remove(m.group(1))
+            if pending:
+                kmsg(f"start {decoder}@{pending[0]}")
+    return proc.wait()
+
+
+if __name__ == "__main__":
+    sys.exit(main())
diff --git a/drivers/media/ci/fluster_runner.sh b/drivers/media/ci/fluster_runner.sh
new file mode 100755
index 000000000000..5d5d73fea7b3
--- /dev/null
+++ b/drivers/media/ci/fluster_runner.sh
@@ -0,0 +1,193 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: MIT
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#
+# HWCI_TEST_SCRIPT for the media CI: runs fluster conformance on the DUT through
+# deqp-runner. Executor-agnostic - the same script is used under LAVA and
+# CI-tron, which both invoke HWCI_TEST_SCRIPT. Modeled on drm/ci/igt_runner.sh.
+
+. "${SCRIPTS_DIR}/setup-test-env.sh"
+
+set -ex
+
+# Which suite file to run (drivers/media/ci/suites/fluster-${FLUSTER_SUITE}.toml).
+FLUSTER_SUITE="${FLUSTER_SUITE:-$GPU_VERSION}"
+INSTALL="$(dirname "$(readlink -f "$0")")"
+SUITE="${INSTALL}/suites/fluster-${FLUSTER_SUITE}.toml"
+
+# Mark each vector in the kernel log, like IGT does, unless FLUSTER_KMSG=0.
+if [ "${FLUSTER_KMSG:-1}" != 0 ]; then
+    sed "s|^bin = .*|bin = \"${INSTALL}/fluster_kmsg.py\"|" "${SUITE}" > /tmp/fluster-suite.toml
+    SUITE=/tmp/fluster-suite.toml
+fi
+
+# Driver specifics live in hooks/${DRIVER_NAME}.sh: driver_setup prepares the
+# firmware, so it runs before the driver is bound below; FW_CRASH_REGEX matches
+# the driver's firmware or hardware crash messages.
+FW_CRASH_REGEX=""
+IOMMU_FAULT_REGEX="Unhandled context fault|Page fault (at|for|while)"
+driver_setup() { :; }
+[ -e "${INSTALL}/hooks/${DRIVER_NAME}.sh" ] && . "${INSTALL}/hooks/${DRIVER_NAME}.sh"
+driver_setup
+
+compressed_formats() {
+    v4l2-ctl -d "$1" --list-formats-out 2>/dev/null |
+        sed -n "s/.*\]: '\([^']*\)' (.*compressed.*/\1/p"
+}
+
+# ---- V4L2 devices: only the driver under test -------------------------------
+# GStreamer and FFmpeg pick a decoder node by codec, so with two decoder cores
+# offering the same codec (e.g. Hantro and rkvdec) they may test the wrong one.
+# Unbind every V4L2 device not driven by DRIVER_NAME (directly, or through its
+# parent like the venus decoder and encoder), then let DRIVER_NAME bind any
+# device left without a driver. The latter also catches a built-in driver
+# which loads its firmware at probe time (e.g. venus): it probed before the
+# root filesystem with the firmware was mounted, and failed.
+driver_of() {
+    [ -e "$1/driver" ] && basename "$(readlink -f "$1/driver")"
+}
+ours() {
+    local dev
+    dev="$(readlink -f "$1/device")"
+    [ "$(driver_of "${dev}")" = "${DRIVER_NAME}" ] ||
+        [ "$(driver_of "${dev%/*}")" = "${DRIVER_NAME}" ]
+}
+for d in /sys/class/video4linux/*; do
+    [ -e "$d" ] && ! ours "$d" || continue
+    dev="$(readlink -f "$d/device")"
+    [ -e "${dev}/driver" ] || continue
+    echo "unbinding $(basename "${dev}") from $(driver_of "${dev}")"
+    echo "$(basename "${dev}")" > "${dev}/driver/unbind"
+done
+for dev in /sys/bus/platform/devices/*; do
+    [ -e "${dev}/driver" ] && continue
+    if echo "$(basename "${dev}")" > "/sys/bus/platform/drivers/${DRIVER_NAME}/bind" 2>/dev/null; then
+        echo "bound $(basename "${dev}") to ${DRIVER_NAME}"
+    fi
+done
+
+# ---- sanity: decoder node and backends present ------------------------------
+# Fail early with a clear message rather than as thousands of test errors.
+ls -l /dev/video* || { echo "no /dev/video* - ${DRIVER_NAME} did not probe"; exit 1; }
+for d in /sys/class/video4linux/video*; do
+    echo "$(basename "$d"): $(cat "$d/name")"
+done
+gst-inspect-1.0 video4linux2 2>/dev/null | grep -E "v4l2.*dec" || echo "WARNING: no stateful GStreamer V4L2 decoders"
+gst-inspect-1.0 v4l2codecs 2>/dev/null | grep -E "v4l2sl.*dec" || echo "no stateless GStreamer V4L2 decoders"
+ffmpeg -hide_banner -decoders 2>/dev/null | grep v4l2m2m || echo "WARNING: no ffmpeg v4l2m2m decoders"
+
+for p in /sys/devices/system/cpu/cpufreq/policy*; do
+    [ -d "$p" ] || { echo "no cpufreq"; break; }
+    echo "$(basename "$p"): $(cat "$p/scaling_governor") $(cat "$p/scaling_cur_freq") kHz (max $(cat "$p/scaling_max_freq"))"
+done
+
+[ -d /fluster/resources ] || { echo "no fluster vectors in the rootfs"; exit 1; }
+
+# ---- coverage: the suite tests every codec the decoder offers --------------
+# A codec the driver starts to offer but the suite does not list fails the
+# job, after the tests, so that new support does not go untested.
+fourcc_to_codec() {
+    case "$1" in
+    H264|S264) echo H.264 ;;
+    HEVC|S265) echo H.265 ;;
+    VP80|VP8F) echo VP8 ;;
+    VP90|VP9F) echo VP9 ;;
+    AV1F|AV01) echo AV1 ;;
+    MPG2|MG2S) echo MPEG2_VIDEO ;;
+    MPG4) echo MPEG4_VIDEO ;;
+    esac
+}
+
+offered=""
+for d in /sys/class/video4linux/video*; do
+    ours "$d" || continue
+    offered="${offered} $(compressed_formats "/dev/$(basename "$d")")"
+done
+
+suite_decoders="$(sed -n 's/^ *"\([^"]*\)",*$/\1/p' "${SUITE}" |
+    grep -E "^${FLUSTER_BACKEND:-[^-]*}-")"
+tested="$(echo "${suite_decoders}" | sed 's/^[^-]*-//; s/-[^-]*$//' | sort -u)"
+apis="$(echo "${suite_decoders}" | sed 's/.*-//' | sort -u | paste -sd'|')"
+backends="$(echo "${suite_decoders}" | sed 's/-.*//' | sort -u | paste -sd'|')"
+fluster_decoders="$(python3 /fluster/fluster.py list | sed -n 's/^ *\([^ :]*\):.*/\1/p')"
+
+untested=""
+for f in $(echo ${offered} | tr ' ' '\n' | sort -u); do
+    codec="$(fourcc_to_codec "${f}")"
+    if [ -z "${codec}" ]; then
+        echo "Note: ${DRIVER_NAME} decodes ${f}, which fluster cannot test"
+    elif ! echo "${fluster_decoders}" | grep -qxE "(${backends})-${codec}-(${apis})"; then
+        echo "Note: ${DRIVER_NAME} decodes ${f} (${codec}), which fluster cannot test with ${backends}"
+    elif ! echo "${tested}" | grep -qx "${codec}"; then
+        echo "Error: ${DRIVER_NAME} decodes ${f} (${codec}), but fluster-${FLUSTER_SUITE}.toml does not test it"
+        untested="${untested} ${codec}"
+    fi
+done
+
+# ---- expectation files (same selection scheme as igt_runner.sh) ------------
+FILE_ARGS=""
+XFAILS="${INSTALL}/xfails/${DRIVER_NAME}-${GPU_VERSION}"
+[ -e "${XFAILS}-skips.txt" ]  && FILE_ARGS="$FILE_ARGS --skips ${XFAILS}-skips.txt"
+[ -e "${XFAILS}-flakes.txt" ] && FILE_ARGS="$FILE_ARGS --flakes ${XFAILS}-flakes.txt"
+BASELINE=""
+# Run one backend only, e.g. FLUSTER_BACKEND=FFmpeg; the expectation files
+# cover both.
+INCLUDE=""
+[ -n "${FLUSTER_BACKEND:-}" ] && INCLUDE="--include-tests ^${FLUSTER_BACKEND}-"
+[ -e "${XFAILS}-fails.txt" ]  && BASELINE="--baseline ${XFAILS}-fails.txt"
+
+# ---- run -------------------------------------------------------------------
+set +e
+deqp-runner \
+    suite \
+    --suite "${SUITE}" \
+    --output "${RESULTS_DIR}" \
+    ${BASELINE} \
+    ${FILE_ARGS} \
+    ${INCLUDE} \
+    --fraction-start "${CI_NODE_INDEX:-1}" \
+    --fraction "$((${CI_NODE_TOTAL:-1} * ${FLUSTER_FRACTION:-1}))" \
+    --jobs "${FDO_CI_CONCURRENT:-4}"
+ret=$?
+set -e
+
+deqp-runner junit \
+    --testsuite fluster \
+    --results "${RESULTS_DIR}/failures.csv" \
+    --output "${RESULTS_DIR}/junit.xml" \
+    --limit 50 \
+    --template "See ${ARTIFACTS_BASE_URL}/results/{{testcase}}.xml"
+
+# A firmware crash or IOMMU fault also breaks the tests that run after it, so
+# it fails the job even when every result matched the baseline.
+check_dmesg() {
+    if dmesg | grep -E "$2"; then
+        echo "Error: $1 detected - see dmesg."
+        if [ "${ret}" -eq 0 ]; then
+            ret=1
+        fi
+    fi
+}
+
+[ -n "${FW_CRASH_REGEX}" ] && check_dmesg "firmware crash" "${FW_CRASH_REGEX}"
+check_dmesg "IOMMU fault" "${IOMMU_FAULT_REGEX}"
+
+# Lockdep check, as in igt_runner.sh: a conformance run that trips lockdep is a
+# driver bug worth surfacing even when every vector passed.
+if [ -f /proc/lockdep_stats ]; then
+    debug_locks=$(grep 'debug_locks:' /proc/lockdep_stats | awk '{print $2}')
+    if [ "${debug_locks}" -eq 0 ] && [ "${ret}" -eq 0 ]; then
+        echo "Warning: LOCKDEP issue detected - see dmesg."
+        cat /proc/lockdep_stats
+        ret=101
+    fi
+fi
+
+if [ -n "${untested}" ]; then
+    echo "Error: codecs offered but not tested:${untested} - add them to the suite."
+    if [ "${ret}" -eq 0 ] || [ "${ret}" -eq 101 ]; then
+        ret=1
+    fi
+fi
+
+exit $ret
diff --git a/drivers/media/ci/gitlab-ci.yml b/drivers/media/ci/gitlab-ci.yml
new file mode 100644
index 000000000000..6cb2f2826267
--- /dev/null
+++ b/drivers/media/ci/gitlab-ci.yml
@@ -0,0 +1,368 @@
+variables:
+  MEDIA_CI_PROJECT_PATH: &media-ci-project-path mesa/mesa
+  MEDIA_CI_COMMIT_SHA: &media-ci-commit-sha 9b47f2a0f71f890321469c977851b42cc8558c76
+
+  FDO_UPSTREAM_REPO: lumag/media-kernel   # The repo where the git-archive daily runs
+  MESA_TEMPLATES_COMMIT: &ci-templates-commit aec7a6ce7bb38902c70641526f6611e27141784a
+  MEDIA_CI_PROJECT_URL: https://gitlab.freedesktop.org/${MEDIA_CI_PROJECT_PATH}
+
+  # CI-tron job template, at the commit the pinned Mesa uses
+  CI_TRON_JOB_TEMPLATE_PROJECT: &ci-tron-template-project gfx-ci/ci-tron
+  CI_TRON_JOB_TEMPLATE_COMMIT: &ci-tron-template-commit 1b26a57f7d32e8301eb7190af475d111b3bf1951
+  CI_TRON_JOB_TEMPLATE_PROJECT_URL: "https://gitlab.freedesktop.org/$CI_TRON_JOB_TEMPLATE_PROJECT"
+  CI_TRON_JOB_PRIORITY: default
+  CI_PRE_CLONE_SCRIPT: |-
+          set -o xtrace
+          curl -L --retry 4 -f --retry-all-errors --retry-delay 60 -s ${MEDIA_CI_PROJECT_URL}/-/raw/${MEDIA_CI_COMMIT_SHA}/.gitlab-ci/download-git-cache.sh -o download-git-cache.sh
+          bash download-git-cache.sh
+          rm download-git-cache.sh
+          set +o xtrace
+  S3_JWT_FILE: /s3_jwt
+  S3_JWT_FILE_SCRIPT: |-
+      echo -n '${S3_JWT}' > '${S3_JWT_FILE}' &&
+      unset CI_JOB_JWT S3_JWT  # Unsetting vulnerable env variables
+  S3_HOST: s3.freedesktop.org
+  # This bucket is used to fetch the kernel image
+  S3_KERNEL_BUCKET: mesa-rootfs
+  # Bucket for git cache
+  S3_GITCACHE_BUCKET: git-cache
+  # Fluster vectors are stored at ${DATA_STORAGE_PATH}/fluster/${FLUSTER_TAG}
+  DATA_STORAGE_PATH: data_storage
+  # Bucket for the pipeline artifacts pushed to S3
+  S3_ARTIFACTS_BUCKET: artifacts
+  # Base path used for various artifacts
+  S3_BASE_PATH: "${S3_HOST}/${S3_KERNEL_BUCKET}"
+  # per-pipeline artifact storage on MinIO
+  PIPELINE_ARTIFACTS_BASE: ${S3_HOST}/${S3_ARTIFACTS_BUCKET}/${CI_PROJECT_PATH}/${CI_PIPELINE_ID}
+  # per-job artifact storage on MinIO
+  JOB_ARTIFACTS_BASE: ${PIPELINE_ARTIFACTS_BASE}/${CI_JOB_ID}
+  KERNEL_IMAGE_BASE: https://${S3_HOST}/${S3_KERNEL_BUCKET}/${KERNEL_REPO}/${KERNEL_TAG}
+  LAVA_TAGS: subset-1-gfx
+  # Default priority for non-merge pipelines
+  FDO_RUNNER_JOB_PRIORITY_TAG_X86_64: ""  # Empty tags are ignored by gitlab
+  FDO_RUNNER_JOB_PRIORITY_TAG_X86_64_KVM: kvm
+  FDO_RUNNER_JOB_PRIORITY_TAG_AARCH64: aarch64
+  JOB_PRIORITY: 30
+  ARTIFACTS_BASE_URL: https://${CI_PROJECT_ROOT_NAMESPACE}.${CI_PAGES_DOMAIN}/-/${CI_PROJECT_NAME}/-/jobs/${CI_JOB_ID}/artifacts
+  # Python scripts for structured logger
+  PYTHONPATH: "$PYTHONPATH:$CI_PROJECT_DIR/install"
+  # Mesa-specific variables that shouldn't be forwarded to DUTs and crosvm
+  CI_EXCLUDE_ENV_VAR_REGEX: 'SCRIPTS_DIR|RESULTS_DIR'
+
+
+default:
+  id_tokens:
+    S3_JWT:
+      aud: https://s3.freedesktop.org
+  before_script:
+    - export SCRIPTS_DIR=$(mktemp -d)
+    - curl -L -s --retry 4 -f --retry-all-errors --retry-delay 60 -O --output-dir "${SCRIPTS_DIR}" "${MEDIA_CI_PROJECT_URL}/-/raw/${MEDIA_CI_COMMIT_SHA}/.gitlab-ci/setup-test-env.sh"
+    - source ${SCRIPTS_DIR}/setup-test-env.sh
+    - eval "$S3_JWT_FILE_SCRIPT"
+
+    - echo -e "\e[0Ksection_start:$(date +%s):media_ci_download_section[collapsed=true]\r\e[0KDownloading mesa from $MEDIA_CI_PROJECT_URL/-/archive/$MEDIA_CI_COMMIT_SHA/mesa-$MEDIA_CI_COMMIT_SHA.tar.gz"
+    - cd $CI_PROJECT_DIR
+    - curl --output - $MEDIA_CI_PROJECT_URL/-/archive/$MEDIA_CI_COMMIT_SHA/mesa-$MEDIA_CI_COMMIT_SHA.tar.gz | tar -xz
+    - mv mesa-$MEDIA_CI_COMMIT_SHA/.gitlab-ci* .
+    - mv mesa-$MEDIA_CI_COMMIT_SHA/bin .
+    - rm -rf mesa-$MEDIA_CI_COMMIT_SHA/
+    - echo -e "\e[0Ksection_end:$(date +%s):media_ci_download_section\r\e[0K"
+
+  after_script:
+    - >
+      set +x
+
+      test -e "${S3_JWT_FILE}" &&
+      export S3_JWT="$(<${S3_JWT_FILE})" &&
+      rm "${S3_JWT_FILE}"
+
+
+include:
+  - project: 'freedesktop/ci-templates'
+    ref: *ci-templates-commit
+    file:
+      - '/templates/alpine.yml'
+      - '/templates/debian.yml'
+      - '/templates/fedora.yml'
+      - '/templates/ci-fairy.yml'
+  - project: *ci-tron-template-project
+    ref: *ci-tron-template-commit
+    file: '/.gitlab-ci/dut.yml'
+  - project: *media-ci-project-path
+    ref: *media-ci-commit-sha
+    file:
+      - '/.gitlab-ci/bare-metal/gitlab-ci.yml'
+      - '/.gitlab-ci/build/gitlab-ci.yml'
+      - '/.gitlab-ci/ci-tron/gitlab-ci.yml'
+      - '/.gitlab-ci/conditional-build-image-tags.yml'
+      - '/.gitlab-ci/container/gitlab-ci.yml'
+      - '/.gitlab-ci/farm-rules.yml'
+      - '/.gitlab-ci/lava/gitlab-ci.yml'
+      - '/.gitlab-ci/test-source-dep.yml'
+      - '/.gitlab-ci/test/gitlab-ci.yml'
+      - '/src/amd/ci/gitlab-ci-inc.yml'
+      - '/src/freedreno/ci/gitlab-ci-inc.yml'
+      - '/src/gallium/drivers/crocus/ci/gitlab-ci-inc.yml'
+      - '/src/gallium/drivers/llvmpipe/ci/gitlab-ci-inc.yml'
+      - '/src/gallium/drivers/nouveau/ci/gitlab-ci-inc.yml'
+      - '/src/gallium/drivers/softpipe/ci/gitlab-ci-inc.yml'
+      - '/src/gallium/drivers/virgl/ci/gitlab-ci-inc.yml'
+      - '/src/gallium/drivers/zink/ci/gitlab-ci-inc.yml'
+      - '/src/gallium/frontends/lavapipe/ci/gitlab-ci-inc.yml'
+      - '/src/gallium/frontends/rusticl/ci/gitlab-ci.yml'
+      - '/src/intel/ci/gitlab-ci-inc.yml'
+      - '/src/microsoft/ci/gitlab-ci-inc.yml'
+      - '/src/nouveau/ci/gitlab-ci-inc.yml'
+      - '/src/virtio/ci/gitlab-ci-inc.yml'
+  - drivers/media/ci/image-tags.yml
+  - drivers/media/ci/container.yml
+  - drivers/media/ci/build.yml
+  - drivers/media/ci/test.yml
+  - 'https://gitlab.freedesktop.org/gfx-ci/lab-status/-/raw/main/lab-status.yml'
+
+
+stages:
+  - sanity
+  - container
+  - deploy
+  - git-archive
+  - build-for-tests
+  - build-only
+  - code-validation
+
+
+# YAML anchors for rule conditions
+# --------------------------------
+.rules-anchors:
+  rules:
+    # do not duplicate pipelines on merge pipelines
+    - if: $CI_COMMIT_BRANCH && $CI_OPEN_MERGE_REQUESTS && $CI_PIPELINE_SOURCE == "push"
+      when: never
+    # merge pipeline
+    - if: &is-merge-attempt $GITLAB_USER_LOGIN == "marge-bot" && $CI_PIPELINE_SOURCE == "merge_request_event"
+    # post-merge pipeline
+    - if: &is-post-merge $GITLAB_USER_LOGIN == "marge-bot" && $CI_PIPELINE_SOURCE == "push"
+    # Pre-merge pipeline (because merge pipelines are already caught above)
+    - if: &is-merge-request $CI_PIPELINE_SOURCE == "merge_request_event"
+    # Push to a branch on a fork
+    - if: &is-push-to-fork $CI_PIPELINE_SOURCE == "push"
+    # nightly pipeline
+    - if: &is-scheduled-pipeline $CI_PIPELINE_SOURCE == "schedule"
+    # pipeline for direct pushes that bypassed the CI
+    - if: &is-direct-push $CI_PIPELINE_SOURCE == "push" && $GITLAB_USER_LOGIN != "marge-bot"
+
+
+# Rules applied to every job in the pipeline
+.common-rules:
+  rules:
+    - if: *is-push-to-fork
+      when: manual
+
+.never-post-merge-rules:
+  rules:
+    - if: *is-post-merge
+      when: never
+
+
+# Note: make sure the branches in this list are the same as in
+# `.build-only-delayed-rules` below.
+.container-rules:
+  rules:
+    - !reference [.common-rules, rules]
+    # Never run immediately after merging, as we just ran everything
+    - !reference [.never-post-merge-rules, rules]
+    # Only rebuild containers in merge pipelines if any tags have been
+    # changed, else we'll just use the already-built containers
+    - if: *is-merge-attempt
+      changes: &image_tags_path
+        - drivers/media/ci/image-tags.yml
+      when: on_success
+    # Skip everything for pre-merge and merge pipelines which don't change
+    # anything in the build; we only do this for marge-bot and not user
+    # pipelines in a MR, because we might still need to run it to copy the
+    # container into the user's namespace.
+    - if: *is-merge-attempt
+      when: never
+    # Any MR pipeline which changes image-tags.yml needs to be able to
+    # rebuild the containers
+    - if: *is-merge-request
+      changes: *image_tags_path
+      when: manual
+    # ... however for MRs running inside the user namespace, we may need to
+    # run these jobs to copy the container images from upstream
+    - if: *is-merge-request
+      when: manual
+    # Build everything after someone bypassed the CI
+    - if: *is-direct-push
+      when: manual
+    # Scheduled pipelines reuse already-built containers
+    - if: *is-scheduled-pipeline
+      when: never
+    # Allow building everything in fork pipelines, but build nothing unless
+    # manually triggered
+    - when: manual
+
+
+# Note: make sure the branches in this list are the same as in
+# `.build-only-delayed-rules` below.
+.build-rules:
+  rules:
+    - !reference [.common-rules, rules]
+    # Never run immediately after merging, as we just ran everything
+    - !reference [.never-post-merge-rules, rules]
+    # Build everything in merge pipelines
+    - if: *is-merge-attempt
+      when: on_success
+    # Same as above, but for pre-merge pipelines
+    - if: *is-merge-request
+      when: manual
+    # Build everything after someone bypassed the CI
+    - if: *is-direct-push
+      when: manual
+    # Build everything in scheduled pipelines
+    - if: *is-scheduled-pipeline
+      when: on_success
+    # Allow building everything in fork pipelines, but build nothing unless
+    # manually triggered
+    - when: manual
+
+
+# Repeat of the above but with `when: on_success` replaced with
+# `when: delayed` + `start_in:`, for build-only jobs.
+# Note: make sure the branches in this list are the same as in
+# `.build-rules` above.
+.build-only-delayed-rules:
+  rules:
+    - !reference [.common-rules, rules]
+    # Never run immediately after merging, as we just ran everything
+    - !reference [.never-post-merge-rules, rules]
+    # Build everything in merge pipelines
+    - if: *is-merge-attempt
+      when: delayed
+      start_in: &build-delay 5 minutes
+    # Same as above, but for pre-merge pipelines
+    - if: *is-merge-request
+      when: manual
+    # Build everything after someone bypassed the CI
+    - if: *is-direct-push
+      when: manual
+    # Build everything in scheduled pipelines
+    - if: *is-scheduled-pipeline
+      when: delayed
+      start_in: *build-delay
+    # Allow building everything in fork pipelines, but build nothing unless
+    # manually triggered
+    - when: manual
+
+
+.ci-deqp-artifacts:
+  artifacts:
+    name: "${CI_PROJECT_NAME}_${CI_JOB_NAME}"
+    when: always
+    untracked: false
+    paths:
+      # Watch out!  Artifacts are relative to the build dir.
+      # https://gitlab.com/gitlab-org/gitlab-ce/commit/8788fb925706cad594adf6917a6c5f6587dd1521
+      - artifacts
+      - _build/meson-logs/*.txt
+      - _build/meson-logs/strace
+
+
+# Git archive
+make-git-archive:
+  extends:
+    - .fdo.ci-fairy
+  stage: git-archive
+  rules:
+    - !reference [.scheduled_pipeline-rules, rules]
+  tags:
+    - $FDO_RUNNER_JOB_PRIORITY_TAG_X86_64
+  script:
+    # Remove media-ci files we just added
+    - rm -rf .gitlab-ci.*
+    - rm -rf ci
+
+    # Compactify the .git directory
+    - git gc --aggressive
+    # compress the current folder
+    - tar -cvzf ../$CI_PROJECT_NAME.tar.gz .
+
+    # Use id_tokens for JWT auth
+    - ci-fairy s3cp --token-file "${S3_JWT_FILE}" ../$CI_PROJECT_NAME.tar.gz https://$S3_HOST/${S3_GITCACHE_BUCKET}/$CI_PROJECT_NAMESPACE/$CI_PROJECT_NAME/$CI_PROJECT_NAME.tar.gz
+
+
+# Sanity checks of MR settings and commit logs
+sanity:
+  extends:
+    - .fdo.ci-fairy
+  stage: sanity
+  tags:
+    - $FDO_RUNNER_JOB_PRIORITY_TAG_X86_64
+  rules:
+    - if: *is-merge-request
+      when: on_success
+    - when: never
+  variables:
+    GIT_STRATEGY: none
+  script:
+    # ci-fairy check-commits --junit-xml=check-commits.xml
+    # - ci-fairy check-merge-request --require-allow-collaboration --junit-xml=check-merge-request.xml
+    - |
+      set -eu
+      image_tags=(
+        CONTAINER_TAG
+        DEBIAN_BASE_TAG
+        DEBIAN_BUILD_TAG
+        DEBIAN_PYUTILS_TAG
+        DEBIAN_TEST_VIDEO_TAG
+        KERNEL_TAG
+        PKG_REPO_REV
+      )
+      for var in "${image_tags[@]}"
+      do
+        if [ "$(echo -n "${!var}" | wc -c)" -gt 20 ]
+        then
+          echo "$var is too long; please make sure it is at most 20 chars."
+          exit 1
+        fi
+      done
+  artifacts:
+    when: on_failure
+    reports:
+      junit: check-*.xml
+
+
+mr-label-maker-test:
+  extends:
+    - .fdo.ci-fairy
+  stage: sanity
+  tags:
+    - $FDO_RUNNER_JOB_PRIORITY_TAG_X86_64
+  rules:
+    - !reference [.mr-label-maker-rules, rules]
+  variables:
+    GIT_STRATEGY: fetch
+  timeout: 10m
+  script:
+    - set -eu
+    - python3 -m venv .venv
+    - source .venv/bin/activate
+    - pip install git+https://gitlab.freedesktop.org/freedesktop/mr-label-maker
+    - mr-label-maker --dry-run --mr $CI_MERGE_REQUEST_IID
+
+
+# Jobs that need to pass before spending hardware resources on further testing
+.required-for-hardware-jobs:
+  needs:
+    - job: clang-format
+      optional: true
+    - job: rustfmt
+      optional: true
+    - job: toml-lint
+      optional: true
+
+
+
+mr-label-maker-test:
+   rules:
+    - when: never
diff --git a/drivers/media/ci/image-tags.yml b/drivers/media/ci/image-tags.yml
new file mode 100644
index 000000000000..da7a0ca6c510
--- /dev/null
+++ b/drivers/media/ci/image-tags.yml
@@ -0,0 +1,21 @@
+variables:
+   CONTAINER_TAG: "20261209-gst128-app"
+
+   # Mesa's x86 build image plus the arm64 cross toolchain
+   DEBIAN_BUILD_BASE_TAG: "20261126-xbuild"
+   DEBIAN_BUILD_TAG: "20261126-xbuild"
+
+   # Mesa's images, at the tags of the pinned Mesa commit
+   DEBIAN_TEST_BASE_TAG: "20261109-weston-race"
+   PKG_REPO_REV: "7415b871"
+   KERNEL_TAG: "v7.1-mesa-cb36"
+   KERNEL_REPO: "gfx-ci/linux"
+   ALPINE_X86_64_BUILD_TAG: "20261115-sccache"
+
+   DEBIAN_TEST_VIDEO_TAG: "${CONTAINER_TAG}"
+   FIRMWARE_TAG: "0cfe64f2"
+   FIRMWARE_REPO: "gfx-ci/firmware"
+
+   # fluster + suites + vectors overlay, see container/build-fluster.sh
+   FLUSTER_REVISION: "v0.8.0"
+   FLUSTER_TAG: "20261216-fluster11"
diff --git a/drivers/media/ci/lava-submit.sh b/drivers/media/ci/lava-submit.sh
new file mode 100755
index 000000000000..95d948f4b5bf
--- /dev/null
+++ b/drivers/media/ci/lava-submit.sh
@@ -0,0 +1,108 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: MIT
+# shellcheck disable=SC2086 # we want word splitting
+# shellcheck disable=SC1091 # paths only become valid at runtime
+
+# shellcheck disable=SC1090
+source "${FDO_CI_BASH_HELPERS}"
+
+fdo_log_section_start_collapsed prepare_rootfs "Preparing root filesystem"
+
+set -ex
+
+# If we run in the fork (not from mesa or Marge-bot), reuse mainline kernel and rootfs, if exist.
+ROOTFS_URL="$(fdo_find_s3_path "$LAVA_ROOTFS_PATH")" ||
+{
+	set +x
+	fdo_log_section_error "Sorry, I couldn't find a viable built path for ${LAVA_ROOTFS_PATH} in either mainline or a fork." >&2
+	echo "" >&2
+	echo "If you're working on CI, this probably means that you're missing a dependency:" >&2
+	echo "this job ran ahead of the job which was supposed to upload that artifact." >&2
+	echo "" >&2
+	echo "If you aren't working on CI, please ping @mesa/ci-helpers to see if we can help." >&2
+	echo "" >&2
+	echo "This job is going to fail, because I can't find the resources I need. Sorry." >&2
+	set -x
+	exit 1
+}
+
+rm -rf results
+mkdir results
+
+fdo_filter_env_vars > dut-env-vars.sh
+# Set SCRIPTS_DIR to point to the Mesa install we download for the DUT
+echo "export SCRIPTS_DIR='$CI_PROJECT_DIR/install'" >> dut-env-vars.sh
+
+fdo_log_section_end prepare_rootfs
+
+# Prepare env vars for upload.
+fdo_log_section_start_collapsed variables "Environment variables passed through to device:"
+cat dut-env-vars.sh
+fdo_log_section_end variables
+
+fdo_log_section_start_collapsed lava_submit "Submitting job for scheduling"
+
+touch results/lava.log
+tail -f results/lava.log &
+# Ensure that we are printing the commands that are being executed,
+# making it easier to debug the job in case it fails.
+set -x
+
+# List of optional overlays
+LAVA_EXTRA_OVERLAYS=()
+if [ -n "${LAVA_FIRMWARE:-}" ]; then
+    for fw in $LAVA_FIRMWARE; do
+        LAVA_EXTRA_OVERLAYS+=(
+            - append-overlay
+              --name=linux-firmware
+              --url="https://${S3_BASE_PATH}/${FIRMWARE_REPO}/${fw}-${FIRMWARE_TAG}.tar"
+              --path="/usr"
+              --format=tar
+        )
+    done
+fi
+if [ -n "${FLUSTER_TAG:-}" ]; then
+	LAVA_EXTRA_OVERLAYS+=(
+		- append-overlay
+		  --name=fluster
+		  --url="$(fdo_find_s3_path "${DATA_STORAGE_PATH}/fluster/${FLUSTER_TAG}/vectors.tar.zst")"
+		  --path="/"
+		  --format=tar
+		  --compression=zstd
+	)
+fi
+LAVA_EXTRA_OVERLAYS+=(
+    - append-overlay \
+      --name=kernel-build \
+      --url="${FDO_HTTP_CACHE_URI:-}https://${PIPELINE_ARTIFACTS_BASE}/${DEBIAN_ARCH}/kernel-files.tar.zst" \
+      --compression=zstd \
+      --path="${CI_PROJECT_DIR}" \
+      --format=tar \
+)
+
+lava-job-submitter \
+	--farm "${FARM}" \
+	--device-type "${DEVICE_TYPE}" \
+	--boot-method "${BOOT_METHOD}" \
+	--job-timeout-min $((CI_JOB_TIMEOUT/60 - 5)) \
+	--dump-yaml \
+	--pipeline-info "$CI_JOB_NAME: $CI_PIPELINE_URL on $CI_COMMIT_REF_NAME ${CI_NODE_INDEX}/${CI_NODE_TOTAL}" \
+	--rootfs-url "${ROOTFS_URL}" \
+	--kernel-url-prefix "https://${PIPELINE_ARTIFACTS_BASE}/${DEBIAN_ARCH}" \
+	--dtb-filename "${DTB}" \
+	--env-file dut-env-vars.sh \
+	--jwt-file "${S3_JWT_FILE}" \
+	--kernel-image-name "${KERNEL_IMAGE_NAME}" \
+	--kernel-image-type "${KERNEL_IMAGE_TYPE}" \
+	--visibility-group "${VISIBILITY_GROUP}" \
+	--lava-tags "${LAVA_TAGS}" \
+	--mesa-job-name "$CI_JOB_NAME" \
+	--structured-log-file "results/lava_job_detail.json" \
+	--ssh-client-image "${LAVA_SSH_CLIENT_IMAGE}" \
+	--project-dir "${CI_PROJECT_DIR}" \
+	--project-name "${CI_PROJECT_NAME}" \
+	--starting-section lava_submit \
+	--job-submitted-at "${CI_JOB_STARTED_AT}" \
+	"${LAVA_EXTRA_OVERLAYS[@]}" \
+	- submit \
+	>> results/lava.log
diff --git a/drivers/media/ci/test.yml b/drivers/media/ci/test.yml
new file mode 100644
index 000000000000..7ca16635aebc
--- /dev/null
+++ b/drivers/media/ci/test.yml
@@ -0,0 +1,45 @@
+.allow_failure_lockdep:
+  variables:
+    FF_USE_NEW_BASH_EVAL_STRATEGY: 'true'
+  allow_failure:
+    exit_codes:
+      - 101
+
+.lava-test:
+  extends:
+    - .build-rules
+    - .allow_failure_lockdep
+  timeout: "1h30m"
+  rules:
+    - !reference [.scheduled_pipeline-rules, rules]
+    - !reference [.collabora-farm-rules, rules]
+    - when: manual
+  before_script:
+    #  lava-submit.sh is a part of the archive, unlike Mesa CI
+    - eval "$S3_JWT_FILE_SCRIPT"
+  script:
+    # Note: Build dir (and thus install) may be dirty due to GIT_STRATEGY
+    - rm -rf install
+    - tar -xf artifacts/install.tar
+    - mv -n install/* artifacts/.
+    # Override it with our lava-submit.sh script
+    - ./artifacts/lava-submit.sh
+
+.lava-fluster:arm64:
+  extends:
+    - .use-debian/arm64_test-video
+    - .lava-arm64-test
+  variables:
+    HWCI_TEST_SCRIPT: "/install/fluster_runner.sh"
+    DEBIAN_ARCH: "arm64"
+    FARM: collabora
+  dependencies:
+    - testing:arm64
+  needs:
+    - debian/arm64_test-video
+    - testing:arm64
+    - fluster-vectors
+
+.ffmpeg:
+  variables:
+    FLUSTER_BACKEND: FFmpeg

-- 
2.47.3

