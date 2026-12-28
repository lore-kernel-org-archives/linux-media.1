Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436367;
	b=pwLCQ/SnCurPD0AsDG/9RKp/yDb6DvZSCHaoQsdFGQud7JGCB/mmBI/K5JUcDVZ1VHWw
	 p6RifPCZ4SJSMy0XfFqo6d+YwSMWlfeYlOr8oESgpSwSXAq7ZVti8ibF9qRDJNN0oHoPf
	 WmaKPLWigr5px/Cg+spvYllSGaPSqJ8FcQhshx7AqVudk9kIcYXIJywl/mXKfSK72Q2JF
	 Km3CcOiJcHP5kytE7fRmFVaahArYl6DHLkscmM8HwS26U1Y5fqwLPABaHg7uVRN/EOxEH
	 KPiy6VGnGurc/8zRf9ctWQAD0envDp2SrIaSbDaamygccnCaVssOctYt934VY28Df3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436367;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=56EMEYlOp6EsLKzIJ/lBS2g+55EfWR3gjI+FKsCytBI=;
	b=qj3A9M93S+6QYpvtpT8X6YYbqXtKI5EPOjo2C5E8oyBgx427LSfb9vYc7DhTUN/oZJxJ
	 2Tf7JhVCDuzL38Yo+fI1jhJQItiJi78kpwtKNrR/P/ZyPEhsIjRY5BE5H5uerJbRoVyxy
	 eFst9BrdutKMqiOrMdOL7OgGcdOAba8wTBn0YjzBgdyuQXBoHitAZpbupQOOZKDzSYJQ3
	 CCeOFDPvKpuchouWnya+17W3zoktRCQcmexDJH9rGJkr4QIObzyLs/7PVwVKJKhuj6fJa
	 rtqXRZgulXPFViM6D9oogchmwTRWhLmZvd+guikXtuitzD3eRq33D0zKSLY5mRwVoog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYmoXWgi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SK2VE4X+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C460606A682
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C460606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYmoXWgi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SK2VE4X+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3ouj82711652
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	56EMEYlOp6EsLKzIJ/lBS2g+55EfWR3gjI+FKsCytBI=; b=fYmoXWgi/QsH7TRI
	WG5wfgdem7RQ3MrepO5poyJ23tx8iK4k+0zZ54uR9DAr05c0sWO8UcdKqTnn4/Vc
	caulMseaYesaoBcrOgaUt+ulcWUTkowirLhL163N86dHM7EbAtOUXZn8uAXzBATu
	DOHV6TmQIB268rXTFfNztIcTTxL3L3E5JSjxyctsWm/8QLRhazest1jQkrjGVRgq
	zujUldhuPebUm5RgSBh474qMZGkqUngNEozi+5y11qVNlLBJL0UpCNEtVGa2xyLx
	rf+GmcJXwJWWsfBhzAtjptDccPwwHawT3aHStElCNAlJeU4RGmHPgWgx9h7fBgTd
	DufAAw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrm5b8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f731a544d6so76991115ad.2
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436365; x=1799041165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=56EMEYlOp6EsLKzIJ/lBS2g+55EfWR3gjI+FKsCytBI=;
        b=SK2VE4X+A0aFy17eOLqAvdWpgCXYOn+hHRWjIpdarbXawrKLb67490U58QFDSE+dUw
         LLvinwzzZD8Puwfc8ZeVqaGtr12ZYNIQL61PTg0fs0KIJl4GpFghkMUyF54G+CxBDK6c
         SkWk+VwjF9lk4mRTomQLhllGE+6txXrJwNsfk5HeJMbAs7ygztZ+jCwVwn+QdS9IqJqI
         qzd4h+/5TEBKrUABNhwEAA4DiVZmd2oK7r8S8fgRxo9feYkzhoO1CMGHGEmqaW/MOMl0
         5HRdwc4JFhA6LsMCu/1u4g5HPKvBjHTj/fLhkHF7jqbUDdeiHO/JVt0GfeBzVNa8VO+K
         pQSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436365; x=1799041165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56EMEYlOp6EsLKzIJ/lBS2g+55EfWR3gjI+FKsCytBI=;
        b=dIQ1Inx6NwylaR10lmETtgPLOqOEpHsRgtNxthWkYkWVPfolCrEkDPYxJSqCjkAL2m
         Vz0fY2BfCTkzVbmNKWEsc+9nzwNxPU9YfiOgq7pzojM1Rh1i0AGwYL9B4RWCtLURFyo+
         IY3FuMSWfZ1xg6s2pUfF1QQlJkCGXbx26VwmUjvvvH3G4z0nhCp3O13y8vW5zCuYTBJB
         i6N+m38TJZjIlV+YQca7cLg253nrbs9/frZESvbSUdvCzNSI8ZZSzeXPR7m/mg8rnh8a
         NKbKVGWjKpn6XnNxl8s2O9leo01VHXDS+3Bzfq4XU3pXp5jRhSlxkS3nayG0ppzeTeYc
         BnFg==
X-Forwarded-Encrypted: i=1; AL+hErFYQwvlcK5tYo4rXC4fy9b1R3RoQwaF4c9bBkAiZz7G0FqywB7Pwp4W6GGsrkMyGBwN6uToMLw/OtBrDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE32q7S1I77s5X78OrqQ9XAOSq/+THNe6cqRn6E55IylilDIAmB
	4Y3+c7nUobsiSsFXQWZAs5OYR+snNr4w3R4NluN59iyYM9W1camCfCeTGzE0I0lKl4zMVvpJscM
	zViFFDzg+LV0tvcpaNyLGbd5S7q1VqQMtjkAkS8HdPT/DD5VkoQQIIYaPhlXsCllJ1Q==
X-Gm-Gg: AZFdTZdBfCXNh2Fw+1Bvq3GNZ/4GXxYoDIhFPr/9XFKJhUb+s7oDrKlykvbxkQuX/NP
	L/0O/8Vknfs/CgN9Dyd4zdgmNNkbM0UPt58UFxCixGykuBLUnaqCZmi0IQ8gi/JNeYMNXgrN34I
	6Pk+8NpYfDvdVZjV+Ix76CsHwdNpWgJQ3S+DsoXuEXG0Jmf5mxEqJvc7vxWqGziaU3DLvH/RzqW
	EDt9icnQG68nTrcuLxNk8ENTCBu1k4EmGSH63yluUXEfWMQzUSAgA21WJWUJR6enyd6H4sYeON4
	30t1BrgS6d/zv6eNxdl4ASVrqfonmJplH9Lv4PH0dvdzmqy2gacLyVtq1LJbyNX4XbN5PiRQ2Uh
	ezF+gp7pxHX2JfQZzZf4adxflxG0exKFeF2kYxIWG2ky61T32wNCXzTA0lMDLVIukjBzwuY1iQk
	vpEIspzpOVal37O/E=
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr14870300a91.20.1798436365046;
        Sun, 27 Dec 2026 21:39:25 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr14870274a91.20.1798436364474;
        Sun, 27 Dec 2026 21:39:24 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:39:24 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:54 +0530
Subject: [PATCH v5 23/26] accel/qda: Add DSP capability query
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
Message-Id: <20261228-qda-v2-v5-23-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=12498;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=bI8tzgn4+hYmH6C65uu602kcvUPzVc0WPVt7ysQ+h2M=;
 b=1+8hem6d6lDrkjqibz+gpDpRv90V3AWoDc73UO/SUm5TiJFX+Zc10OWzFW7kY9tPSLVF7AUF0
 zRo41K3OcZ1CckYyYzg7eZFzPDZHx/00jJXXI6unBVh6Wn5m8Qaja2o
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b31f60d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=jCTkvYzvtLQ-SfVfoygA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: BWFpy6yyp80yc3vvAtPtBmWPmQnz7oOc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX/72lx1Kn/Vsh
 EbN6T1JRFpa/w4KRXNb9CxsxCRe63l5/9/t0P6pNzGhJkKfqQwgMJeb8uy7drJOQ3cAg9CWgbxZ
 OY43CxwSU0lgeJOG6x+7qi6D4B6dY10=
X-Proofpoint-ORIG-GUID: BWFpy6yyp80yc3vvAtPtBmWPmQnz7oOc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX5Ag4CLcSXdps
 AzPukcbIOzuG+IzmDO3u4HK3oTV+irOT7v+omcWuBFU5Q0v4ga38irRFJ8EjkkTkc1MYzBHyTob
 atimODtMYPeT3P2yB50fe3whSt775qKika4lcFetjaLRIaNLjrL1WSwofgBbfZCza+UmKpNaZwR
 UttruWiHqe2xmBoDmkcJ/omnyaWktLBZLcAyv8GfjNedDMg410ADnGanFxJv9X09rmeB9CINZh+
 rOQj7EMkauN3Bq8E58CluVh1n5gYFoCTkQQU39owdDT3i3LFWWVy1W+KeDsKYwe39H7Fk8rOQgO
 akPnnQS2aUFEWeDN05qEUT9D8A85OfJWCWrqElo9Z8ojWiN3+Ytk5JPtzkUkPWi3GFHwP1HJXq7
 9a1rRjsWij40Js0bHVpKSe/spJTrXbW6RGpRmCG+2GQjL4sgWmXiAm8jF6tCGLzSnIOU2X7nB5g
 m+gh/pw2Ov+U8DbVLjw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Add a DRM_IOCTL_QDA_QUERY query type that returns a DSP capability
attribute, such as async support, unsigned PD offload or VTCM size, so
user space can ask the DSP what it supports without a separate ioctl.

The attributes are fetched from the DSP through its stateless utilities
handle, which needs no process context, and cached on the device the
first time any session queries them. Later queries from any session are
served from the cache. Index 0 of the attribute array is reserved for a
value the DSP does not provide, so only the attributes above it are
exchanged with it. A DSP without capability support makes the query
fail with -EOPNOTSUPP.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     |  2 ++
 drivers/accel/qda/qda_drv.h     |  9 +++++++
 drivers/accel/qda/qda_fastrpc.c | 52 ++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h | 13 +++++++++
 drivers/accel/qda/qda_ioctl.c   | 59 ++++++++++++++++++++++++++++++++++++++---
 drivers/accel/qda/qda_ioctl.h   |  2 ++
 include/uapi/drm/qda_accel.h    | 12 +++++++++
 7 files changed, 145 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index 7d787db631b4..d06c4b615345 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -268,6 +268,7 @@ struct qda_dev *qda_alloc_device(struct device *dev)
 	INIT_LIST_HEAD(&qdev->cb_devs);
 	mutex_init(&qdev->import_lock);
 	mutex_init(&qdev->remote_heap_lock);
+	mutex_init(&qdev->attr_lock);
 	xa_init_flags(&qdev->ctx_xa, XA_FLAGS_ALLOC1);
 	qdev->ctx_next = 1;
 	atomic64_set(&qdev->ctx_seq, 0);
@@ -295,6 +296,7 @@ void qda_deinit_device(struct qda_dev *qdev)
 {
 	qda_memory_manager_exit(qdev->iommu_mgr);
 	xa_destroy(&qdev->ctx_xa);
+	mutex_destroy(&qdev->attr_lock);
 	mutex_destroy(&qdev->remote_heap_lock);
 	mutex_destroy(&qdev->import_lock);
 }
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index fa4cf242b607..6b2e394ca85b 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -35,6 +35,9 @@
 /* Upper bound on the "qcom,vmids" DT property */
 #define QDA_MAX_VMIDS	16
 
+/* Size of the cached DSP attribute array; index 0 is reserved */
+#define QDA_MAX_DSP_ATTRIBUTES	256
+
 /**
  * enum qda_domain - DSP domain an rpmsg channel reaches
  * @QDA_DOMAIN_ADSP: Audio DSP
@@ -188,6 +191,12 @@ struct qda_dev {
 	 * to, or NULL if it could not be created
 	 */
 	struct auxiliary_device *legacy_auxdev;
+	/** @attr_lock: Serialises the DSP capability query and protects the cache below */
+	struct mutex attr_lock;
+	/** @valid_attributes: True once @dsp_attributes has been queried from the DSP */
+	bool valid_attributes;
+	/** @dsp_attributes: Cached DSP capability attributes */
+	u32 dsp_attributes[QDA_MAX_DSP_ATTRIBUTES];
 	/** @vmperms: VMs the remote heap is shared with, from qcom,vmids */
 	struct qcom_scm_vmperm vmperms[QDA_MAX_VMIDS];
 	/** @vmcount: Number of valid entries in @vmperms */
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 9067456f8fd5..7f4eeda3984d 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -804,6 +804,13 @@ void qda_fastrpc_return_result(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
 	int idx;
 
 	switch (ctx->type) {
+	case QDA_FASTRPC_TYPE_GET_DSP_INFO:
+		/* @argp is the attribute array; entry 0 is reserved */
+		((u32 *)argp)[0] = 0;
+		memcpy((u32 *)argp + 1,
+		       (u8 *)to_qda_gem_obj(ctx->gem_objs[1])->virt + ctx->args[1].offset,
+		       ctx->args[1].length);
+		return;
 	case QDA_FASTRPC_RMID_INIT_MMAP:
 		idx = 2;
 		break;
@@ -1171,6 +1178,48 @@ static int qda_fastrpc_prepare_args_create_static(struct qda_fastrpc_invoke_ctx
 	return 0;
 }
 
+/*
+ * DSP capability query packed layout:
+ *   [0] count	sizeof(u32), the capacity of the array below	IN
+ *   [1] attrs	(QDA_MAX_DSP_ATTRIBUTES - 1) * sizeof(u32)	OUT
+ *
+ * Index 0 of the cached array is reserved, so only the rest is exchanged.
+ */
+static int qda_fastrpc_prepare_args_get_dsp_info(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	const u32 attr_count = QDA_MAX_DSP_ATTRIBUTES - 1;
+	struct qda_gem_obj *kernel_gem;
+	int err;
+
+	const size_t off_attrs = sizeof(u32);
+	const size_t total_size = off_attrs + attr_count * sizeof(u32);
+
+	ctx->sc = QDA_FASTRPC_SCALARS(0, 1, 1);
+	ctx->handle = QDA_FASTRPC_DSP_UTILITIES_HANDLE;
+
+	err = alloc_kernel_args(ctx, 2);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+
+	*(u32 *)kernel_gem->virt = attr_count;
+
+	/*
+	 * The DSP writes the attributes into argument 1, which is why the
+	 * reply is read back from the payload rather than returned: the
+	 * cached array is filled by qda_fastrpc_return_result().
+	 */
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, kernel_gem->virt, sizeof(u32));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, (u8 *)kernel_gem->virt + off_attrs,
+			      attr_count * sizeof(u32));
+	drm_gem_object_put(&kernel_gem->base);
+
+	return 0;
+}
+
 /*
  * Find the buffer a mapping request names and describe it to the DSP. The
  * buffer is held by the context until the request is done, so that closing its
@@ -1494,6 +1543,9 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 		ctx->pd = QDA_USER_PD;
 		err = qda_fastrpc_prepare_args_create_static(ctx, argp);
 		break;
+	case QDA_FASTRPC_TYPE_GET_DSP_INFO:
+		err = qda_fastrpc_prepare_args_get_dsp_info(ctx);
+		break;
 	case QDA_FASTRPC_RMID_INIT_MMAP:
 		err = qda_fastrpc_prepare_args_map(ctx, argp);
 		break;
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index e633eedde64e..1404f2a5a0fc 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -62,6 +62,19 @@ struct qda_session;
  */
 #define QDA_FASTRPC_INIT_HANDLE		1
 
+/*
+ * ctx->type tag for the DSP capability query. Not a wire method ID: the query
+ * is addressed by QDA_FASTRPC_DSP_UTILITIES_HANDLE, method 0.
+ */
+#define QDA_FASTRPC_TYPE_GET_DSP_INFO		0xFFFFFFFEU
+
+
+/* Handle of the DSP's utility calls, which include the capability query */
+#define QDA_FASTRPC_DSP_UTILITIES_HANDLE	0x2
+
+/* Status the DSP returns when it does not support the capability query */
+#define QDA_FASTRPC_DSP_UNSUPPORTED_API		0x80000414U
+
 /* Protection domains a request can be directed at */
 #define QDA_ROOT_PD			0
 #define QDA_USER_PD			1
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 9775f2d724a6..14d5c05ea0ea 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -19,7 +19,9 @@
  * @file_priv: DRM file private data
  *
  * The payload a query type does not use must be zero, so that a field given a
- * meaning later cannot already carry a value an older caller left in it.
+ * meaning later cannot already carry a value an older caller left in it. The
+ * check is therefore per type: the bytes a type defines are its own, and only
+ * the rest have to be zero.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -27,15 +29,25 @@ int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_pr
 {
 	struct qda_dev *qdev = qda_dev_from_drm(dev);
 	struct drm_qda_query *args = data;
-
-	if (!mem_is_zero(args->payload.reserved, sizeof(args->payload.reserved)))
-		return -EINVAL;
+	u8 *payload = args->payload.reserved;
 
 	switch (args->query_type) {
 	case QDA_QUERY_DSP_NAME:
+		/* Takes no input, so the whole payload must be zero */
+		if (!mem_is_zero(payload, sizeof(args->payload.reserved)))
+			return -EINVAL;
+
 		strscpy(args->payload.dsp_name, qdev->dsp_name,
 			sizeof(args->payload.dsp_name));
 		return 0;
+	case QDA_QUERY_DSP_CAPABILITIES:
+		if (!mem_is_zero(payload + sizeof(args->payload.cap),
+				 sizeof(args->payload.reserved) - sizeof(args->payload.cap)))
+			return -EINVAL;
+
+		return qda_get_dsp_capability(qdev, file_priv->driver_priv,
+					      args->payload.cap.attribute_id,
+					      &args->payload.cap.capability);
 	default:
 		return -EINVAL;
 	}
@@ -220,6 +232,45 @@ int qda_session_init_create(struct qda_session *session, struct qda_init_create_
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, create, session);
 }
 
+/**
+ * qda_get_dsp_capability() - Read one DSP capability attribute
+ * @qdev: Device whose DSP to query
+ * @session: Session the query is issued on if the cache is still empty
+ * @attribute_id: Attribute to read
+ * @capability: Receives the value of the attribute
+ *
+ * The attributes are fetched from the DSP once per device and served from the
+ * cache afterwards, to every session. The cache is only written by a query
+ * that succeeded.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_get_dsp_capability(struct qda_dev *qdev, struct qda_session *session,
+			   u32 attribute_id, u32 *capability)
+{
+	int err;
+
+	if (attribute_id >= QDA_MAX_DSP_ATTRIBUTES)
+		return -EOVERFLOW;
+
+	guard(mutex)(&qdev->attr_lock);
+
+	if (!qdev->valid_attributes) {
+		err = qda_fastrpc_invoke(QDA_FASTRPC_TYPE_GET_DSP_INFO, qdev->dsp_attributes,
+					 session);
+		if (err == (int)QDA_FASTRPC_DSP_UNSUPPORTED_API)
+			return -EOPNOTSUPP;
+		if (err)
+			return err;
+
+		qdev->valid_attributes = true;
+	}
+
+	*capability = qdev->dsp_attributes[attribute_id];
+
+	return 0;
+}
+
 /**
  * qda_release_dsp_process() - Tear down a session's DSP process
  * @session: Session whose process is released
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index 4204b275e0a3..3cd678195b5b 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -22,6 +22,8 @@ int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_p
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 int qda_session_attach(struct qda_session *session, u32 pd_type, const char *name,
 		       u32 namelen);
+int qda_get_dsp_capability(struct qda_dev *qdev, struct qda_session *session,
+			   u32 attribute_id, u32 *capability);
 int qda_session_mem_map(struct qda_session *session, struct qda_mem_map_args *args);
 int qda_session_mem_unmap(struct qda_session *session, u32 map_handle);
 int qda_session_unmap(struct qda_session *session, struct qda_mapping *mapping);
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 31a642689852..eca30615635f 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -46,6 +46,7 @@ extern "C" {
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1
+#define QDA_QUERY_DSP_CAPABILITIES	2
 
 /**
  * struct drm_qda_query - Device information query structure
@@ -55,6 +56,10 @@ extern "C" {
  *                    one of the domain names the fastrpc devicetree binding
  *                    enumerates, for example "cdsp"
  *                    (output, QDA_QUERY_DSP_NAME)
+ * @payload.cap: DSP capability attribute (QDA_QUERY_DSP_CAPABILITIES)
+ * @payload.cap.attribute_id: Index of the attribute to read, as the DSP defines it
+ *                    (input)
+ * @payload.cap.capability: Value of that attribute (output)
  * @payload.reserved: Fixes the size of @payload; must be zero on input
  *
  * Used with DRM_IOCTL_QDA_QUERY to query a property of the device. One query
@@ -63,6 +68,9 @@ extern "C" {
  *
  * - QDA_QUERY_DSP_NAME: no input beyond @query_type, returns
  *   @payload.dsp_name.
+ * - QDA_QUERY_DSP_CAPABILITIES: takes @payload.cap.attribute_id, returns
+ *   @payload.cap.capability. Fails with -EOVERFLOW if the attribute is out of range,
+ *   and with -EOPNOTSUPP if the DSP does not support capability queries.
  *
  * The whole of @payload must be zero on input for every query type defined so
  * far; a query type added later may take input in its own member, but never in
@@ -76,6 +84,10 @@ struct drm_qda_query {
 	__u32 query_type;
 	union {
 		__u8 dsp_name[16];
+		struct {
+			__u32 attribute_id;
+			__u32 capability;
+		} cap;
 		__u8 reserved[28];
 	} payload;
 };

-- 
2.34.1

