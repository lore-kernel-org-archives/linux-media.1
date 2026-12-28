Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436306;
	b=M8buRQUFpWDTzM6UP530IvCidZSdpsqau9q2J0EKbj/tkC6tSiKPDcGQM8KjfeSwQhVT
	 21k/kqcRG8Xbi9WKbzCH/B0SnmFJplDdfPQYRqp6dxm325i8H+kJ0paz9BjsWMspR8ZfS
	 +PO5bJ+gbYAB2TTnJ9G3hA5J52zkyDQqa7B/R04dKuuStWnmY634Ontnq0LNh0Mztv757
	 8lzHDXfQIe4Sq68shLblf/iTMin5ww+DAmpjMTed3Mzg20pd8+TaMFec12Ye1GovcaY9l
	 e3FB2pxn/C2Tjc7C5c4X9ePgPhxVjEL0oA+QBTPXby0ejST9cW2+fIhrWOs8qdkvUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QTKIgQunyvN0kfBFiRhIZHYvok93fGfmFMhw+0UoP/w=;
	b=PMmVqNPpR5KTpArZ9T7T8TM9wD80m7WCNkLR8OnW0YX6NJYJqK7m0CpDDNGXnmt6CppC
	 TyZjPA3jMk6eHGGUV2r7V25k/qj8tBljptfNbEtEKHt9n9zJrGjYlxpHHTSREb88UPseG
	 6qD0BY/YFGgP/Ozmv7opzkji7Ko63hRxIoKHf+pBUdmro+M0N3STaa/l4Jb8UKLT/Yl4m
	 IXIKs0vJ7YtOvUaQMdBMPt1gheUxuLWA939lrdJ625uc0lUFxLdmQZTgBgkTAxa81yEtm
	 1xwflkn7GKjij2q7r5h455us4iQ7rnKRALJWT2qWbgE9zR4eI1P7iFkNC+rceNQgEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TycW4M21;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UMTvHhvE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF31606A686
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF31606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TycW4M21;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UMTvHhvE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pKYY3817569
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QTKIgQunyvN0kfBFiRhIZHYvok93fGfmFMhw+0UoP/w=; b=TycW4M21/x4Bm4qz
	r4AVX6y75krMzPZsCrKMZ2rRJEjZ0zWkQKSTCU4GD450/UfPBt3QzAWfwLpGa+pb
	QIBJscRgyKYwvPo2H+b1yFcSm6W5f8i0p0l7HobyIKwey3fnjJHIseObPiEFoBaa
	3Dnau7iG7/p8txD8vPEKzMBRQO3HayFnGyhX9K3JVzyRCDyQkgTrFvImsJ5sPM6x
	dnmc4JD5VUF94zvyAvGWFJGxBFqdO981iW09vK0lbDUK/lFMuOm7eHDtMX+aR9qG
	e17fS7Jf8nMtOuCkCeZcqGwATt3YRJgqkCt4r6DSsv+wLwpPJTwvblqlJj6ye2J6
	LNox6Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym1sj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:38:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso6407814a91.1
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436303; x=1799041103; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QTKIgQunyvN0kfBFiRhIZHYvok93fGfmFMhw+0UoP/w=;
        b=UMTvHhvEBQdObZyWV6PgU5Cso1AQVGYyrOq/mGggZQ+XrGPxxxLzB8Zqk6vyuqFkZN
         q5J8aXp5IYefo+3w60uIjawDbqKlc2YewO3D/tP+sC5jwNEg1uup/atAwsJkm4uvmpdW
         1IFmYyemJVwzbMbPyDfJHP+4ZA2TesNmYRUxEGd438EMLRjf0HNPuu+SEOcX9SaWfZ0f
         bi5aCktXR/QT1Y+/q4r8llFfSyXSktmJDRm7SSX8HLAS8l4nY0GlGb0H1tgV+CfAuUsP
         3AVDAA7HPSWw4Je9MnhhxIz1LLcQFaZIgMwEFSjcLSqWn32Rf/2SzqxHM7KRAnJSGlh3
         OMXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436303; x=1799041103;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QTKIgQunyvN0kfBFiRhIZHYvok93fGfmFMhw+0UoP/w=;
        b=LGHegeWlpWzJJO6CURb7D0T27jua6n/YY9qoHEeKDw5rM7WdAEtpDCB0NyTeOPC06V
         uy89eAkxmgnKgIqF4ihneyLJ/dWBx376+QHos1JqcR/aiBvnLO9dll9IhSxm7SKcmg0C
         3eek0Rkci9DO3XNULb8k9oDNYh1hoA33qfVF4oJW7cQKQJtQUfRBXubqsND/P3nw++hj
         sp3TX663lLW/L3QiuNN7tPW5GlYLJz5x4ygORGN9tfKNG9qI7wTz0oL/iWZA07TVorKU
         S40M0hXrvzLeY0Wo0ba1VszyjWBeEJCA56hBsESh/3LgmDhE8ABaR2OVc5RuYMV6AEur
         /gRA==
X-Forwarded-Encrypted: i=1; AL+hErHQQfHbDFnXPRrBIY9uDfHG4dZVy/W4Y+CqRfX0Ml0mR8VEGCvIMg5YEFMLRo2APSaSAf+GVED1BdbleA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFekLw3lyIkv04vm5P11QI/ALApAPrCJoVcRmMpci4vLjDQjlQn
	0EES0pR1fS+NUbV2vHbEJj8ji8wOpA/YhCVJgj3OXNoqHtdMEZWAGEev8icJh6bkBDAIcehzr8t
	KMdD70Nt2Ixkv9qosouAvpLy1l6yLDGU30F8jXbi7TMPcbbXlpvI3bJ/WDsf4hbt4yg==
X-Gm-Gg: AZFdTZcDR6iMKcRnx558evZ+R0pEEnNUZ+g9XgT7ZgaeXrpjkjFuGXKP3sBzKetidJG
	n6klue4FwfklVImulo4467puaR/Hl8nnJZMRN+i9MU2FRiaOOONpR3AzJDdmzYv8z8NQA1C6aQx
	hSiIs1pon5JI/DMef4OF4XwvMeNcS3NdEAvWsbhn9NgVvHm30IXLNgu5BiPOpUbqLy7WojIxfJs
	89tM3VvD5gtJYVDCvAWlIZeTwbhOUJlpratLlaEhrE0enAgKUbojatIUeG8CCzGzvSQIjX9R3Ck
	zaOOQDo2sj/D5GLGKeFU8EOb4OTHCDz6Tf/Ci9Qt4IA7Kg4C5L56eS+W++b7yK3j3n2KQHw+IVD
	T/EhlGvmrjhdOyKsiJMexA8U9at9GaagepsJfR5LeqjnlRic9rrjcdRuc6bOrp1FKUDk9MLyGb/
	n2g+QKwo9Cw6FK3Sg=
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr14479935a91.67.1798436302457;
        Sun, 27 Dec 2026 21:38:22 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr14479917a91.67.1798436301808;
        Sun, 27 Dec 2026 21:38:21 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:38:21 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:48 +0530
Subject: [PATCH v5 17/26] accel/qda: Add remote memory mapping to the DSP
 address space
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
Message-Id: <20261228-qda-v2-v5-17-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=25578;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=DFDN89sEI8z7zUOt2V1EeTd9Qp+tqLo1uNMnhB2mJv4=;
 b=2cSXO8ZJ4YCvUT1TXmIuJZpQvZykKYzCJnllZeI1h/5xA6/vxR8ZKzMVmkco3QR/wytiyADf0
 AfgL/UeL80CDUNQPd8+uYMHVmC2uA4LaedZuy5O0R9rZ4NyccbUgjg3
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX07/q7bkywFER
 NfX7BzIGO4GHDP+88q1n7HEZYQ4Z3sfOTsn6cD4IvYTOyQ4v/nkktv09KIY2bWsbW4usvUuou2b
 aPzcC9afkdiCkb+dgdIKZwaqLsJxLsM=
X-Proofpoint-ORIG-GUID: QGOSSza2tzI307F-55nEt3J9Jh5FE327
X-Proofpoint-GUID: QGOSSza2tzI307F-55nEt3J9Jh5FE327
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b31f5cf cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=s72--giTTQaOIhx8OcEA:9 a=Co9Y5cDsxTsnzRCE:21
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX67qGllrrlQNj
 5jfVtvFK13phDAi/HeGKlrNDRaZDGdwBzmw0Hgc9NA9OYrGWYD2rD9FM+cY2QeyjP4/JVzEGsVf
 D6rqWR6Oja1ffSG8SLVFyS0EUJm+D6yr6+m8+7YlxDQN3c1VQmZ6LxavGa8DXQ5ckWAhWssBmO6
 7TlvEz+/1bYx+6rzMsOT0R/rayuKzAlbCFGb0LHAgOfVsKGJFLHhNgj5BAk1IZpaE5+jflaq7WI
 2Q5e3FlxOJriMbA8g2F45YlZA182EAxTyezbEw4SsKEag680SfNPaGVhOsn7DAZGV8T82pXqWqu
 iaHRcjRENf5yLK0/mHaG0ll4GViivKZp5m1N5AQD1/2BZFf0sP1PTTh2Vf3pAawIORKRc2iyXmH
 L3guDa/7J/BJHCDGoQI42gkWZix3r3vJS9wN1+Jqgh2Wox8ULG2Soa7ZEQ/mPR/HOvIChoSy8LT
 j2lDd8HM1WClPLYbWQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

The DSP can only touch memory it has been told about, so user space
needs a way to make a buffer visible to it ahead of time rather than
only per call.

Add an ioctl that maps a buffer, named by handle, into the DSP's address
space of the calling session and returns the address the DSP will use.
There are two flavours, selected by the request: a plain mapping of the
whole buffer, optionally at an address the caller suggests, and a
mapping of a region of it with caller-chosen attributes and a buffer
identifier the DSP tracks.

The length of the mapping is checked against the size of the buffer, so
a mapping cannot be described as larger than what backs it. Buffers are
looked up in the calling session's own handle table.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     | 102 +++++++++++++++++++++
 drivers/accel/qda/qda_drv.h     |  34 +++++++
 drivers/accel/qda/qda_fastrpc.c | 198 +++++++++++++++++++++++++++++++++++++++-
 drivers/accel/qda/qda_fastrpc.h |  53 +++++++++++
 drivers/accel/qda/qda_ioctl.c   |  40 ++++++++
 drivers/accel/qda/qda_ioctl.h   |   1 +
 include/uapi/drm/qda_accel.h    |  46 ++++++++++
 7 files changed, 473 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index c747774fdc5c..f6be74323206 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -41,6 +41,8 @@ struct qda_session *qda_session_alloc(struct qda_dev *qdev)
 	session->remote_session_id = atomic_inc_return(&qdev->session_id_seq);
 	INIT_LIST_HEAD(&session->msg_buf_pool);
 	mutex_init(&session->msg_buf_pool_lock);
+	/* ALLOC1 so handle 0 is never issued and names no mapping */
+	xa_init_flags(&session->mappings, XA_FLAGS_ALLOC1);
 	kref_init(&session->ref);
 
 	return session;
@@ -72,6 +74,7 @@ static void qda_session_release(struct kref *ref)
 	struct qda_session *session = container_of(ref, struct qda_session, ref);
 
 	qda_session_msg_buf_pool_destroy(session);
+	qda_session_mappings_destroy(session);
 
 	if (session->init_mem_gem_obj)
 		drm_gem_object_put(&session->init_mem_gem_obj->base);
@@ -103,6 +106,104 @@ void qda_session_put(struct qda_session *session)
 }
 EXPORT_SYMBOL_FOR_MODULES(qda_session_put, "qda_fastrpc_shim");
 
+/**
+ * qda_session_mapping_add() - Record a mapping the DSP has made
+ * @session: Session the mapping belongs to
+ * @obj: Buffer that was mapped
+ * @request: QDA_REQUEST_* the mapping was made with
+ * @dsp_handle: Identifier the DSP tracks the buffer by, for MEM_MAP
+ * @vaddr: Address the DSP reported it mapped the buffer at
+ * @size: Length the DSP was told to map
+ * @handle: Returned handle naming the mapping
+ *
+ * Takes a reference on @obj, so the buffer outlives the GEM handle it was
+ * named by and the DSP cannot be left using memory that has been freed. The
+ * reference is dropped by qda_session_mapping_free().
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_session_mapping_add(struct qda_session *session, struct drm_gem_object *obj,
+			    u32 request, s32 dsp_handle, u64 vaddr, u64 size, u32 *handle)
+{
+	struct qda_mapping *mapping;
+	u32 id;
+	int ret;
+
+	mapping = kzalloc_obj(*mapping);
+	if (!mapping)
+		return -ENOMEM;
+
+	mapping->request = request;
+	mapping->dsp_handle = dsp_handle;
+	mapping->vaddr = vaddr;
+	mapping->size = size;
+
+	ret = xa_alloc(&session->mappings, &id, mapping, xa_limit_32b, GFP_KERNEL);
+	if (ret) {
+		kfree(mapping);
+		return ret;
+	}
+
+	drm_gem_object_get(obj);
+	mapping->obj = obj;
+	*handle = id;
+
+	return 0;
+}
+
+/**
+ * qda_session_mapping_take() - Remove a mapping from the session and return it
+ * @session: Session the mapping belongs to
+ * @handle: Handle the map ioctl returned
+ *
+ * The mapping leaves the table before the DSP is asked to unmap it, so a
+ * second unmap of the same handle finds nothing rather than racing the first.
+ * The caller owns the returned mapping and either frees it with
+ * qda_session_mapping_free() once the DSP has dropped it, or puts it back if
+ * the DSP refused.
+ *
+ * Return: The mapping, or NULL if @handle names none
+ */
+struct qda_mapping *qda_session_mapping_take(struct qda_session *session, u32 handle)
+{
+	return xa_erase(&session->mappings, handle);
+}
+
+/**
+ * qda_session_mapping_free() - Release a mapping and the buffer it held
+ * @mapping: Mapping previously removed with qda_session_mapping_take()
+ *
+ * Only call this once the DSP is known not to be using the mapping any more,
+ * since it drops the reference that keeps the buffer alive.
+ */
+void qda_session_mapping_free(struct qda_mapping *mapping)
+{
+	drm_gem_object_put(mapping->obj);
+	kfree(mapping);
+}
+
+/**
+ * qda_session_mappings_destroy() - Release every mapping a session still has
+ * @session: Session being torn down
+ *
+ * Runs with the session's last reference gone, so nothing can add a mapping
+ * while the table is emptied. Only the buffer references are released here:
+ * releasing the session's process has already made the DSP drop every
+ * mapping it held for it.
+ */
+void qda_session_mappings_destroy(struct qda_session *session)
+{
+	struct qda_mapping *mapping;
+	unsigned long id;
+
+	xa_for_each(&session->mappings, id, mapping) {
+		xa_erase(&session->mappings, id);
+		qda_session_mapping_free(mapping);
+	}
+
+	xa_destroy(&session->mappings);
+}
+
 static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct qda_session *session = file->driver_priv;
@@ -130,6 +231,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_CREATE, qda_ioctl_init_create, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MMAP, qda_ioctl_mmap, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index ba9d9f59e282..9bf8affc3081 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -53,6 +53,27 @@ enum qda_domain {
 	QDA_DOMAIN_GDSP,
 };
 
+/**
+ * struct qda_mapping - One buffer mapped into a DSP's address space
+ *
+ * A mapping is an object with its own lifetime rather than something looked
+ * up by the address and length it was made with. It holds a reference on the
+ * buffer it maps, so the DSP cannot be left using memory that has been
+ * freed, however the GEM handle it was named by is disposed of.
+ */
+struct qda_mapping {
+	/** @obj: The mapped buffer, referenced for as long as the mapping lives */
+	struct drm_gem_object *obj;
+	/** @vaddr: Address the DSP mapped it at, as the DSP reported */
+	u64 vaddr;
+	/** @size: Length of the mapping in bytes, as the DSP was told */
+	u64 size;
+	/** @dsp_handle: Identifier the DSP tracks the buffer by, for MEM_MAP */
+	s32 dsp_handle;
+	/** @request: QDA_REQUEST_* the mapping was made with, which the unmap must match */
+	u32 request;
+};
+
 /**
  * struct qda_session - One user of a DSP
  *
@@ -95,6 +116,12 @@ struct qda_session {
 	int msg_buf_pool_count;
 	/** @msg_buf_pool_lock: Protects @msg_buf_pool and @msg_buf_pool_count */
 	struct mutex msg_buf_pool_lock;
+	/**
+	 * @mappings: Buffers this session has mapped into the DSP, keyed by
+	 * the handle the map ioctl returned. ID 0 is never handed out, so a
+	 * zeroed handle names nothing.
+	 */
+	struct xarray mappings;
 	/** @ref: Dropped by the owner of the session and by every invocation */
 	struct kref ref;
 };
@@ -181,4 +208,11 @@ void qda_session_put(struct qda_session *session);
 /* DSP process management */
 int qda_release_dsp_process(struct qda_session *session);
 
+/* DSP address space mappings */
+int qda_session_mapping_add(struct qda_session *session, struct drm_gem_object *obj,
+			    u32 request, s32 dsp_handle, u64 vaddr, u64 size, u32 *handle);
+struct qda_mapping *qda_session_mapping_take(struct qda_session *session, u32 handle);
+void qda_session_mapping_free(struct qda_mapping *mapping);
+void qda_session_mappings_destroy(struct qda_session *session);
+
 #endif /* __QDA_DRV_H__ */
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 390a40dd33f3..a7fd7acf14c7 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -259,6 +259,9 @@ void qda_fastrpc_context_free(struct kref *ref)
 	if (ctx->init_mem_gem_obj)
 		drm_gem_object_put(&ctx->init_mem_gem_obj->base);
 
+	if (ctx->map_obj)
+		drm_gem_object_put(ctx->map_obj);
+
 	if (ctx->session)
 		qda_session_put(ctx->session);
 
@@ -414,7 +417,10 @@ static struct qda_gem_obj *alloc_kernel_gem(struct qda_fastrpc_invoke_ctx *ctx,
 	return to_qda_gem_obj(gem_obj);
 }
 
-/* The context releases whatever has been allocated here if a later step fails */
+/*
+ * The context releases whatever has been allocated here if a later step
+ * fails, which needs @nscalars to cover every slot that may hold a reference.
+ */
 static int alloc_kernel_args(struct qda_fastrpc_invoke_ctx *ctx, u32 nargs)
 {
 	ctx->args = kzalloc_objs(*ctx->args, nargs);
@@ -425,6 +431,8 @@ static int alloc_kernel_args(struct qda_fastrpc_invoke_ctx *ctx, u32 nargs)
 	if (!ctx->gem_objs)
 		return -ENOMEM;
 
+	ctx->nscalars = nargs;
+
 	return 0;
 }
 
@@ -776,6 +784,41 @@ void qda_fastrpc_flush_pending(struct qda_dev *qdev)
 	} while (true);
 }
 
+/**
+ * qda_fastrpc_return_result() - Copy what a request returns into the ioctl data
+ * @ctx: Invocation that completed successfully
+ * @argp: Kernel-side ioctl argument buffer owned by the DRM core
+ *
+ * Buffer arguments are written by the DSP straight into memory the caller can
+ * see, so only the mapping requests have a value to surface, which the DSP
+ * wrote into the response slot the driver built for it.
+ *
+ * Only call this once the request has succeeded: the response slot is
+ * uninitialised otherwise, and @ctx->gem_objs may not have been populated at
+ * all if preparing the arguments failed.
+ */
+void qda_fastrpc_return_result(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct drm_qda_mem_map *margs = argp;
+	struct qda_fastrpc_map_rsp_msg *rsp;
+	int idx;
+
+	switch (ctx->type) {
+	case QDA_FASTRPC_RMID_INIT_MMAP:
+		idx = 2;
+		break;
+	case QDA_FASTRPC_RMID_INIT_MEM_MAP:
+		idx = 3;
+		break;
+	default:
+		return;
+	}
+
+	rsp = (struct qda_fastrpc_map_rsp_msg *)
+	      ((u8 *)to_qda_gem_obj(ctx->gem_objs[idx])->virt + ctx->args[idx].offset);
+	margs->vaddrout = rsp->vaddrout;
+}
+
 /**
  * qda_fastrpc_invoke_common() - Shared tail of a FastRPC invocation
  * @qdev: Device to invoke on
@@ -1078,6 +1121,153 @@ static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *c
 	return err;
 }
 
+/*
+ * Find the buffer a mapping request names and describe it to the DSP. The
+ * buffer is held by the context until the request is done, so that closing its
+ * handle meanwhile cannot free memory the DSP is being told to map. The
+ * region must fit in the buffer, as the DSP would otherwise map past its end.
+ */
+static int setup_mmap_pages(struct qda_fastrpc_invoke_ctx *ctx, struct drm_qda_mem_map *margs,
+			    struct qda_phy_page *pages)
+{
+	struct qda_gem_obj *qda_gem_obj;
+	int err;
+
+	if (!margs->handle)
+		return -EINVAL;
+
+	err = get_gem_obj_from_handle(ctx, margs->handle, &ctx->map_obj);
+	if (err)
+		return err;
+
+	qda_gem_obj = to_qda_gem_obj(ctx->map_obj);
+	if (margs->size > qda_gem_obj->size)
+		return -EINVAL;
+
+	/* The DSP needs the stream ID folded in; see qda_gem_dsp_addr() */
+	pages->addr = qda_gem_dsp_addr(qda_gem_obj);
+	pages->size = margs->size ? margs->size : qda_gem_obj->size;
+
+	return 0;
+}
+
+/*
+ * INIT_MMAP packed layout:
+ *   [0] req	sizeof(qda_fastrpc_map_req_msg)		IN
+ *   [1] pages	sizeof(qda_phy_page)			IN
+ *   [2] rsp	sizeof(qda_fastrpc_map_rsp_msg)		OUT
+ */
+static int qda_fastrpc_prepare_args_map(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct drm_qda_mem_map *margs = argp;
+	struct qda_fastrpc_map_req_msg *req;
+	struct qda_gem_obj *kernel_gem;
+	u8 *gv;
+	int err;
+
+	const size_t off_req = 0;
+	const size_t off_pages = off_req + sizeof(*req);
+	const size_t off_rsp = off_pages + sizeof(struct qda_phy_page);
+	const size_t total_size = off_rsp + sizeof(struct qda_fastrpc_map_rsp_msg);
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_MMAP, 2, 1);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 3);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+	gv = kernel_gem->virt;
+
+	req = (struct qda_fastrpc_map_req_msg *)(gv + off_req);
+	req->remote_session_id = ctx->session->remote_session_id;
+	req->flags = margs->flags;
+	req->vaddr = margs->vaddrin;
+	req->num = sizeof(struct qda_phy_page);
+
+	err = setup_mmap_pages(ctx, margs, (struct qda_phy_page *)(gv + off_pages));
+	if (err)
+		goto out_put;
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, gv + off_req, sizeof(*req));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_pages, sizeof(struct qda_phy_page));
+	assign_kernel_gem_arg(ctx, 2, kernel_gem, gv + off_rsp,
+			      sizeof(struct qda_fastrpc_map_rsp_msg));
+
+out_put:
+	drm_gem_object_put(&kernel_gem->base);
+
+	return err;
+}
+
+/*
+ * INIT_MEM_MAP packed layout:
+ *   [0] req	sizeof(qda_fastrpc_mem_map_req_msg)	IN
+ *   [1] pages	sizeof(qda_phy_page)			IN
+ *   [2] empty	0 bytes, which the DSP requires		IN
+ *   [3] rsp	sizeof(qda_fastrpc_map_rsp_msg)		OUT
+ */
+static int qda_fastrpc_prepare_args_mem_map(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct drm_qda_mem_map *margs = argp;
+	struct qda_fastrpc_mem_map_req_msg *req;
+	struct qda_gem_obj *kernel_gem;
+	u8 *gv;
+	int err;
+
+	const size_t off_req = 0;
+	const size_t off_pages = off_req + sizeof(*req);
+	const size_t off_rsp = off_pages + sizeof(struct qda_phy_page);
+	const size_t total_size = off_rsp + sizeof(struct qda_fastrpc_map_rsp_msg);
+
+	/*
+	 * @offset is 64-bit in the UAPI but the DSP takes it in a signed
+	 * 32-bit field, so reject anything that would not survive the
+	 * narrowing; setup_mmap_pages() checks it against the buffer's size.
+	 */
+	if (margs->offset > S32_MAX)
+		return -EINVAL;
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_MEM_MAP, 3, 1);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 4);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+	gv = kernel_gem->virt;
+
+	req = (struct qda_fastrpc_mem_map_req_msg *)(gv + off_req);
+	req->remote_session_id = ctx->session->remote_session_id;
+	req->handle = margs->dsp_handle;
+	req->offset = margs->offset;
+	req->flags = margs->flags;
+	req->vaddrin = margs->vaddrin;
+	req->num = sizeof(struct qda_phy_page);
+	req->data_len = 0;
+
+	err = setup_mmap_pages(ctx, margs, (struct qda_phy_page *)(gv + off_pages));
+	if (err)
+		goto out_put;
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, gv + off_req, sizeof(*req));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_pages, sizeof(struct qda_phy_page));
+	assign_kernel_gem_arg(ctx, 2, kernel_gem, gv + off_pages, 0);
+	assign_kernel_gem_arg(ctx, 3, kernel_gem, gv + off_rsp,
+			      sizeof(struct qda_fastrpc_map_rsp_msg));
+
+out_put:
+	drm_gem_object_put(&kernel_gem->base);
+
+	return err;
+}
+
 /*
  * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
  * is also responsible for having imported every buffer to a GEM handle.
@@ -1157,6 +1347,12 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 		ctx->pd = QDA_USER_PD;
 		err = qda_fastrpc_prepare_args_init_create(ctx, argp);
 		break;
+	case QDA_FASTRPC_RMID_INIT_MMAP:
+		err = qda_fastrpc_prepare_args_map(ctx, argp);
+		break;
+	case QDA_FASTRPC_RMID_INIT_MEM_MAP:
+		err = qda_fastrpc_prepare_args_mem_map(ctx, argp);
+		break;
 	case QDA_FASTRPC_RMID_INVOKE_DYNAMIC:
 		err = qda_fastrpc_prepare_args_invoke(ctx, argp);
 		break;
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index 0bfca2374a97..8ab955ba3718 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -45,8 +45,10 @@ struct qda_session;
 
 /* Methods of the initialisation handle */
 #define QDA_FASTRPC_RMID_INIT_RELEASE		1
+#define QDA_FASTRPC_RMID_INIT_MMAP		4
 #define QDA_FASTRPC_RMID_INIT_CREATE		6
 #define QDA_FASTRPC_RMID_INIT_CREATE_ATTR	7
+#define QDA_FASTRPC_RMID_INIT_MEM_MAP		10
 #define QDA_FASTRPC_RMID_INVOKE_DYNAMIC		0xFFFFFFFFU
 
 /*
@@ -160,6 +162,54 @@ struct qda_fastrpc_create_process_inbuf {
 	u32 siglen;
 };
 
+/**
+ * struct qda_fastrpc_map_req_msg - Request to map a whole buffer
+ *
+ * Layout the DSP firmware parses; do not reorder or widen. A wider UAPI field
+ * is narrowed at pack time instead.
+ */
+struct qda_fastrpc_map_req_msg {
+	/** @remote_session_id: Session the mapping belongs to */
+	s32 remote_session_id;
+	/** @flags: Mapping flags (cache attributes, permissions) */
+	u32 flags;
+	/** @vaddr: Address the DSP should map the buffer at, if it can */
+	u64 vaddr;
+	/** @num: Size of the physical page descriptor in bytes */
+	s32 num;
+};
+
+/**
+ * struct qda_fastrpc_mem_map_req_msg - Request to map a region with attributes
+ *
+ * Layout the DSP firmware parses; do not reorder or widen. A wider UAPI field
+ * is narrowed at pack time instead.
+ */
+struct qda_fastrpc_mem_map_req_msg {
+	/** @remote_session_id: Session the mapping belongs to */
+	s32 remote_session_id;
+	/** @handle: Identifier the DSP tracks the buffer by */
+	s32 handle;
+	/** @offset: Offset within the buffer */
+	s32 offset;
+	/** @flags: Mapping flags (cache attributes, permissions) */
+	u32 flags;
+	/** @vaddrin: Address the DSP should map the buffer at, if it can */
+	u64 vaddrin;
+	/** @num: Size of the physical page descriptor in bytes */
+	s32 num;
+	/** @data_len: Length of additional inline data */
+	s32 data_len;
+};
+
+/**
+ * struct qda_fastrpc_map_rsp_msg - The DSP's answer to a map request
+ */
+struct qda_fastrpc_map_rsp_msg {
+	/** @vaddrout: Address the DSP mapped the buffer at */
+	u64 vaddrout;
+};
+
 /**
  * struct qda_fastrpc_msg - FastRPC wire message for remote invocations
  *
@@ -243,6 +293,8 @@ struct qda_fastrpc_invoke_ctx {
 	struct qda_gem_obj *msg_gem_obj;
 	/** @init_mem_gem_obj: Memory the DSP loads a new process into */
 	struct qda_gem_obj *init_mem_gem_obj;
+	/** @map_obj: Buffer being mapped into the DSP, held until the request is done */
+	struct drm_gem_object *map_obj;
 	/** @pages: Array of physical page descriptors inside the payload */
 	struct qda_phy_page *pages;
 	/** @work: Completed once the DSP has answered */
@@ -320,6 +372,7 @@ void qda_session_msg_buf_pool_destroy(struct qda_session *session);
 int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 			     struct qda_session *session, void *argp);
 int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *msg);
+void qda_fastrpc_return_result(struct qda_fastrpc_invoke_ctx *ctx, void *argp);
 int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx);
 void qda_fastrpc_flush_pending(struct qda_dev *qdev);
 int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *session,
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index a6dfacb6e588..701456518e31 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -114,6 +114,8 @@ static int qda_fastrpc_invoke(u32 type, void *data, struct qda_session *session)
 		goto out_put;
 
 	err = qda_fastrpc_invoke_common(qdev, ctx);
+	if (!err)
+		qda_fastrpc_return_result(ctx, data);
 
 	/*
 	 * The init memory is the process heap: the DSP keeps using it for as
@@ -191,3 +193,41 @@ int qda_release_dsp_process(struct qda_session *session)
 {
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, NULL, session);
 }
+
+/**
+ * qda_ioctl_mmap() - Map a buffer into the DSP's address space
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_mem_map)
+ * @file_priv: DRM file private data
+ *
+ * Fields a request type does not use must be zero, so that a field given a
+ * meaning later cannot already carry a value an older caller left in it.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct drm_qda_mem_map *map_req = data;
+
+	/* Output only; the unmap ioctl takes the handle this returns */
+	if (map_req->map_handle)
+		return -EINVAL;
+
+	switch (map_req->request) {
+	case QDA_REQUEST_MMAP:
+		/*
+		 * A plain mapping has no region attributes, offset or
+		 * DSP-side identifier, so a caller that set them asked for
+		 * something this request does not do.
+		 */
+		if (map_req->attrs || map_req->offset || map_req->dsp_handle)
+			return -EINVAL;
+
+		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MMAP, data, file_priv->driver_priv);
+	case QDA_REQUEST_MEM_MAP:
+		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MEM_MAP, data,
+					  file_priv->driver_priv);
+	default:
+		return -EINVAL;
+	}
+}
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index b2c7bd25b138..afb3ed0e132e 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -15,6 +15,7 @@ int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *fi
 int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 7152d3d62b46..6880a141c897 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -17,6 +17,7 @@ extern "C" {
 #define DRM_QDA_GEM_MMAP_OFFSET		0x02
 #define DRM_QDA_REMOTE_INVOKE		0x03
 #define DRM_QDA_REMOTE_SESSION_CREATE	0x04
+#define DRM_QDA_REMOTE_MMAP		0x05
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -29,6 +30,12 @@ extern "C" {
 #define DRM_IOCTL_QDA_REMOTE_SESSION_CREATE					\
 	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_SESSION_CREATE,		\
 		 struct drm_qda_init_create)
+#define DRM_IOCTL_QDA_REMOTE_MMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_MMAP, \
+					 struct drm_qda_mem_map)
+
+/* Request types for drm_qda_mem_map.request */
+#define QDA_REQUEST_MMAP	1	/* Map a whole buffer */
+#define QDA_REQUEST_MEM_MAP	2	/* Map a region of a buffer, with attributes */
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1
@@ -174,6 +181,45 @@ struct drm_qda_init_create {
 	__u64 file;
 };
 
+/**
+ * struct drm_qda_mem_map - Parameters for mapping a buffer into the DSP
+ * @request: QDA_REQUEST_MMAP or QDA_REQUEST_MEM_MAP
+ * @flags: Mapping flags for the DSP (cache attributes, permissions)
+ * @handle: Handle of the buffer to map
+ * @attrs: Mapping attributes (QDA_REQUEST_MEM_MAP)
+ * @dsp_handle: Identifier the DSP tracks the buffer by (QDA_REQUEST_MEM_MAP)
+ * @map_handle: Handle naming this mapping, for the unmap ioctl (output)
+ * @offset: Offset within the buffer (QDA_REQUEST_MEM_MAP)
+ * @vaddrin: Address the DSP should map the buffer at, if it can (input)
+ * @size: Length of the region to map in bytes, or 0 for the whole buffer
+ * @vaddrout: Address the DSP mapped the buffer at (output)
+ *
+ * Makes a buffer visible to the DSP of this file ahead of the calls that use
+ * it. QDA_REQUEST_MMAP maps a whole buffer and uses @handle, @flags,
+ * @vaddrin, @size and @vaddrout. QDA_REQUEST_MEM_MAP maps a region of it with
+ * caller-chosen attributes and uses every field.
+ *
+ * A mapping is an object in its own right, named by @map_handle, which is
+ * what DRM_IOCTL_QDA_REMOTE_MUNMAP takes: the driver already knows the
+ * address and length it mapped, so it does not have to trust a caller to
+ * describe them again. The mapping holds a reference on the buffer it maps,
+ * so the GEM handle may be closed while the mapping exists; the memory is
+ * released once the mapping is removed, at the latest when the file is
+ * closed.
+ */
+struct drm_qda_mem_map {
+	__u32 request;
+	__u32 flags;
+	__u32 handle;
+	__u32 attrs;
+	__s32 dsp_handle;
+	__u32 map_handle;
+	__u64 offset;
+	__u64 vaddrin;
+	__u64 size;
+	__u64 vaddrout;
+};
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.34.1

