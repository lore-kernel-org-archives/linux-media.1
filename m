Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436274;
	b=2KtCe+TDugnI5H1pSAcaW66VP8buJzDR9jglSFglh0ZLo11lmUoomD4bCuQGUqqm90/l
	 MaLsx7AYarJvCCVIIpmDJG/GXxltPA0H4l/faHbOvBTMZC7L9xqemDpWlko1KTJD+UuWo
	 TpFgQQv0q7wiTn6pHcF/0iFsaPDoPfz7tde4FFuvcFMYQMNHd849fToLG+6XVvUX3eLwD
	 ZB4JdEhu6xdNceQ9342c8DabuCYMkxIKjPvoO6PALV5Q5DepqGgdFKarie72W4nhtsAmR
	 aeDqPO2SHaEOpgObx39HtkqEsj3ZRF1sSsy0iOFYv3/KjNG230mijsjHNVTKtvY0iNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J9bSWhihTDMbwX22Wun2Bd0/z90iLNYC/eqhGYYs2Jg=;
	b=g8+8XNcu3LS85c9ePdwscgtS2Vy2AOnjMjcNvKc+UZXVXVVolbdQMyydIrdN58mQb+7f
	 9L71RDSTQq1xkchtOAkvslh+/+lR3BlqOvsojTiSYSR31LALTpGMAE+Z056zDCR4PH/xs
	 PHUSnsh+3g7RfSnkn9Zizejh09B+JoKvWWbDymseveCPKtmuiAFH5qlRw4tJUVkxPbR04
	 zzQdPTp71jnpuA++eh8PUgueDLFdE7o8z6de5y+30iDPa7RqR/F/QRmAPLLO8GCx6bRAe
	 z09rdiMQ3wuJsxL2ci7wnwVuOWxAvgTQgsB1IGHMPNdlAXHsIvZOHn6Wr5JVd/f2IGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+rSyzZP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L4anCzaw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A6B606A683
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A6B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+rSyzZP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L4anCzaw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p7mv3223482
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J9bSWhihTDMbwX22Wun2Bd0/z90iLNYC/eqhGYYs2Jg=; b=a+rSyzZP9AamOdCL
	kD/eJXF3Brfms1cClRkpi6wsiHnWBmQlNu2HTValDjf++mZdONYUjle1V3Wzix7z
	xihtJVub62YBgTXTRnAg9adrGfjhv5zjS44z+fgNce0t5TvoXUAfLEOcZtlVD6/8
	47OuVN8BDlMDOSjc885AY5Ka/kV5los1ov1632UnKZu/QMsq3OZdJTh6cExYIwJ3
	U+86GzCMLy4tQKXjFtpyUUBtpxeyOjpYG4icKsBxolcxXUJ2b0Sh4MpmqqWMqPid
	HOF4v/9NGPTrioRA3mISuYf6Fgf8E52eMd2ueouQybH7PAe1Y7fxWEDb/jDjCoNH
	mUTU7Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh425d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so4977350a91.3
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436272; x=1799041072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9bSWhihTDMbwX22Wun2Bd0/z90iLNYC/eqhGYYs2Jg=;
        b=L4anCzawEH/sSR3cDpVSMQN9ppp5tkcEVwOYgH/+Tcdxwkn1FVOT9O0ctfSMYuGk1v
         cBLPTGp/4JwPRcO0CMWGciyB5WvZGJ6fHv51Cn1qNgm+wRXotFMjrx0xY3WtIAgv24Jc
         b8hZd/tKShHgMjzngnP4kMnKSS9r8tmSQraUk8q0TKc7p+uO89Plhbams1Zj8xB2mBR1
         YwlClWo2Yl3KW2jCONp37r3yb7lcX2TWocPqsdCzU5zYqBZOLqRMuktlL1rWcL/TEiW4
         9Z6/rmeri1uQgnON3av7FFAiEayKvfzaawn45cLxsYsYFHTjAbQ7pS4b+qC502AXdpc1
         2Krw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436272; x=1799041072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9bSWhihTDMbwX22Wun2Bd0/z90iLNYC/eqhGYYs2Jg=;
        b=x4Ok6JlDxzpt3/ja1p17sThigJVclqDPhh0DddO8o+YhqzusvU+NQHdHupuURmfqlj
         EJ+KaeRUsV/q2+bF/Jsl8h6RQtvHCU+hQolpT+0p5VVI9d4m0Ob1dkkWoRIE64b8K5iU
         L3COvg5boFbltPdIOC74th3+VGVZXXQxwyRsVj5i+ZYXfcresa0JKNpVo1kxWewpnjiG
         REMcHBFowFaW6vz6yHwzyi/QxetMIUA6UuUu6SqHHr+mrnobVNHZV+xazWEGhCq6nDPs
         XggTuuibP92Mgivix9h9HUzksJutW7PZPxb4NURkd+IKgSaFF6VvcR8YcAVcO7uyuXB2
         eqDg==
X-Forwarded-Encrypted: i=1; AL+hErFpHO0+aoc71e7a8sGhUVsA/b48AYUr1KmlDHhWXADogjc6OeuoBdOAOxmxxkW165LWPDzPKR0mO9Uj2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjiAN5FhTRzQHyNtkzdUOreLWBUUzHYi8P23U+678LKCqCOMUD
	sPM3lcrCooL38ejDkce3EMNL102zp6k2K0P42MNk7B/njAVqq8V7a7CaH2WAGcILM7bwzkLy4mM
	54p/Ji9TYR4b13le5G/8Yzf4SciF/AIwlaNwB5Ic81zYCb7nkO63n9h3FBvnMDfkddg==
X-Gm-Gg: AZFdTZcxW/0+O6FyskMwChZaX5+TwOw4a/kGklV8elCPcnoiTqOjHBzdxSWJ3Ul1A/R
	r1L3kDyoLYz9kKr50UimFBpgqq6Ub9JnflUpVaX38WDVg6owmPmwriNdfANCjLY12qFGiO4EULk
	GVIbdYGOvxqQMVULKX4QFufHgybCI56DTCYjJX3nm199L9NKycLBCI7UQbFY/2Ycy/AEdtvekmz
	KPX1nkgS6MwHuhDD28hedW6/KTGVQbYOUYwalJY9sNuBzfl8+kndnVE0dUnn48ApSuYbSR85n9n
	YudN4D084gQEtumSxvoIscwVaoSjAxoj4IoL9xpgAg1HfM5WnfYpLBuXYsa37Ds/YCfE6i1IYY4
	FGQrz1gTCXnySDBAyAf9iz3c9a8ERU1YKNuItmB/50IjeucGVXvklLzfkbrjiplQQRD6wrgNbiJ
	YSsxRc0t9eDArn/7c=
X-Received: by 2002:a17:90a:6c89:b0:3bc:4d10:fbde with SMTP id 98e67ed59e1d1-3bc4d10fc3bmr3567079a91.5.1798436271260;
        Sun, 27 Dec 2026 21:37:51 -0800 (PST)
X-Received: by 2002:a17:90a:6c89:b0:3bc:4d10:fbde with SMTP id 98e67ed59e1d1-3bc4d10fc3bmr3567063a91.5.1798436270692;
        Sun, 27 Dec 2026 21:37:50 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:37:50 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:45 +0530
Subject: [PATCH v5 14/26] accel/qda: Add invocation through the legacy
 FastRPC shim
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
Message-Id: <20261228-qda-v2-v5-14-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=17567;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=8JNsBtikjExZ9fuO/V2E3xO/eR1sOXKOXPaIBk/ETeI=;
 b=otRgViuydIxaUgh2PJ1KIqZdDtUqEnxRs3f3cCLQ2Lb+5UaGBKoxPOZnT45kq5GskpxLt8Rjl
 q4pCAyDbXDRDkrtr5r5YhHRoh227Qt9L5tqUwMIPybqRXKTL2ixxFr/
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX/ql3sgNHrb9r
 BDHrbgNSBijciaMEeuG0f7R/BnAK7f9SiEWobaGPgxrk+stGAkyTBZmRIzcRQtZZffAPkB2h9sQ
 rEFmzL80o2EZmTm1V+q3aOidE6xlIhnFnsAMvqW7ROL3V1m3itYjG5+pA1DrvASMx9UCUFWNLlt
 EmbXunbTGbxLNZDK3frWZ1pwCyNAgyiOuP747R+OS9Jwx8Vzd1EGakIzj6IQcLw8TgpluHmujR+
 yMJn8Cq8Z1mxR0DVIMYuJFGU/uYRvtv63A2L+X5IS6oLXmcgB8cHwOfz8eOmSohujTLacUsLVck
 wrCVQNhpehB74lCXqbn/2GAIazuA2eqmPiPWpadjPP+IbVomRdhskkVDKD359CTfUj2wAVSpzFt
 IoSlYc5f5RgwXYEqIcL6zlxB7LtEI+tEwRUdFAXJthvJi4MmJhmplX+J4lKdkmrgylnUrd8DuUW
 QGLbkCcgXgt/rXwT2yw==
X-Proofpoint-ORIG-GUID: weUaIEAu86nokEF08t4BzZ75Zc4B4mMW
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b31f5b0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=YHKgh8zXLPvVeEyGA_wA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX3hxNdrkXEVAj
 A5DX59UgaCkvpXbktXA1eowt+NIfyPZYn3/3xoE+3wnUa04ftbkzjjdEhqVzaTCdEexUGQBvS/g
 C7jJGe6uN9lt8ruKIXC3DS9kMdFpSPQ=
X-Proofpoint-GUID: weUaIEAu86nokEF08t4BzZ75Zc4B4mMW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Let applications written for the /dev/fastrpc-* interface run methods
on the DSP, by converting their arguments into what the invocation code
takes and handing them over.

A legacy argument is a user pointer, a length and a file descriptor for
the buffer it lives in. The shim imports each descriptor into the
session's context bank, so the DSP can reach the buffer, and passes the
resulting objects along with the pointers and lengths. A session the
shim created has no handle table, so these arguments cannot be named by
handle the way the accel interface does; the invocation takes the
already-resolved objects instead. Ownership of each object moves into
the invocation, so the shim drops its references itself only if
importing a later argument fails.

The pointer a legacy caller passes is an address in its own mapping of
the buffer, and the interface predates GEM handles and cannot change, so
the offset into the buffer is recovered from that mapping. Unlike
handle-named arguments, these are not checked against the size of the
buffer they name.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc.c      | 183 ++++++++++++++++++++++++++++++++---
 drivers/accel/qda/qda_fastrpc.h      |  19 ++++
 drivers/accel/qda/qda_fastrpc_shim.c |  87 +++++++++++++++++
 drivers/accel/qda/qda_legacy_ops.c   |   8 ++
 drivers/accel/qda/qda_legacy_ops.h   |   4 +
 5 files changed, 286 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index b460aa5c7985..cc7c02f6b5f3 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -58,6 +58,27 @@ static void setup_pages_from_gem_obj(struct qda_gem_obj *qda_gem_obj,
 	pages->size = qda_gem_obj->size;
 }
 
+/*
+ * Translate an address in the caller's own mapping of a buffer into an offset
+ * within that buffer. The in-page bits are kept, since the DSP takes the
+ * in-page offset from the low bits of the address it is given.
+ */
+static int calculate_vma_offset(u64 user_ptr, u64 *offset)
+{
+	struct vm_area_struct *vma;
+	int ret = -EFAULT;
+
+	mmap_read_lock(current->mm);
+	vma = vma_lookup(current->mm, user_ptr);
+	if (vma) {
+		*offset = user_ptr - vma->vm_start;
+		ret = 0;
+	}
+	mmap_read_unlock(current->mm);
+
+	return ret;
+}
+
 static u64 calculate_page_aligned_size(u64 addr, u64 len)
 {
 	u64 pg_start = (addr & PAGE_MASK) >> PAGE_SHIFT;
@@ -375,37 +396,41 @@ struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev)
  * else is mapped in the same context bank.
  *
  * Every argument that names a buffer goes through here, whichever form it
- * takes on the wire, so none of them can skip the check. The handle is looked
- * up in the calling session's own table, so a session cannot name another's
- * buffer, and an argument with no handle at all is rejected rather than
- * passed through: the DSP would otherwise be handed a region with nothing
- * backing it.
+ * takes on the wire, so none of them can skip the check. @offset is the
+ * offset within the buffer; the caller has already translated it from
+ * whichever form its ABI uses, since the legacy ABI predates GEM handles and
+ * names a region by an address in the caller's own mapping instead.
+ *
+ * The buffer is either one the legacy shim resolved from an fd into
+ * @ctx->gem_objs[i], or a GEM handle looked up in the calling session's own
+ * table, so a session cannot name another's buffer. An argument with neither
+ * is rejected rather than passed through: the DSP would otherwise be handed a
+ * region with nothing backing it.
  *
  * On success @ctx->gem_objs[i] owns a reference, released when the invocation
  * is freed.
  */
 static int resolve_arg_buffer(struct qda_fastrpc_invoke_ctx *ctx, int i,
-			      struct qda_gem_obj **out)
+			      u64 offset, struct qda_gem_obj **out)
 {
 	u64 len = ctx->args[i].length;
-	struct qda_gem_obj *qda_gem_obj;
 	struct drm_gem_object *gem_obj;
+	struct qda_gem_obj *qda_gem_obj;
 	int err;
 
-	if (!ctx->args[i].handle)
-		return -EINVAL;
-
 	if (ctx->gem_objs[i]) {
 		gem_obj = ctx->gem_objs[i];
 	} else {
+		if (!ctx->args[i].handle)
+			return -EINVAL;
+
 		err = get_gem_obj_from_handle(ctx, ctx->args[i].handle, &gem_obj);
 		if (err)
 			return err;
 	}
 
 	qda_gem_obj = to_qda_gem_obj(gem_obj);
-	if (ctx->args[i].offset > qda_gem_obj->size ||
-	    len > qda_gem_obj->size - ctx->args[i].offset) {
+	if (offset > qda_gem_obj->size || len > qda_gem_obj->size - offset) {
 		drm_dbg_driver(&ctx->qdev->drm_dev,
 			       "Argument %d is out of bounds of its buffer\n", i);
 		if (!ctx->gem_objs[i])
@@ -423,6 +448,13 @@ static int resolve_arg_buffer(struct qda_fastrpc_invoke_ctx *ctx, int i,
  * Resolve the address of an in/out buffer argument. The buffer, and the
  * region of it this argument describes, are validated by
  * resolve_arg_buffer().
+ *
+ * The two ABIs describe that region differently. The accel UAPI names an
+ * offset within the buffer directly. The legacy ABI predates GEM handles and
+ * names an address in the caller's own mapping of the buffer, or 0 for the
+ * start of it, so that address is first translated into an offset within the
+ * buffer; only then is it checked, so the legacy form cannot skip the bounds
+ * check the accel form gets.
  */
 static int process_msg_buffer(struct qda_fastrpc_invoke_ctx *ctx, int i,
 			      union qda_remote_arg *rpra,
@@ -431,9 +463,21 @@ static int process_msg_buffer(struct qda_fastrpc_invoke_ctx *ctx, int i,
 	u64 len = ctx->args[i].length;
 	struct qda_gem_obj *qda_gem_obj;
 	u64 unaligned_addr;
+	u64 offset;
 	int err;
 
-	err = resolve_arg_buffer(ctx, i, &qda_gem_obj);
+	if (ctx->gem_objs[i]) {
+		offset = 0;
+		if (ctx->args[i].offset) {
+			err = calculate_vma_offset(ctx->args[i].offset, &offset);
+			if (err)
+				return err;
+		}
+	} else {
+		offset = ctx->args[i].offset;
+	}
+
+	err = resolve_arg_buffer(ctx, i, offset, &qda_gem_obj);
 	if (err)
 		return err;
 
@@ -443,7 +487,7 @@ static int process_msg_buffer(struct qda_fastrpc_invoke_ctx *ctx, int i,
 	 * replaces was. The stream ID sits far above the page mask, so masking
 	 * for the page descriptor leaves it in place.
 	 */
-	unaligned_addr = qda_gem_dsp_addr(qda_gem_obj) + ctx->args[i].offset;
+	unaligned_addr = qda_gem_dsp_addr(qda_gem_obj) + offset;
 	rpra[i].buf.addr = unaligned_addr;
 	pages[i].addr = unaligned_addr & PAGE_MASK;
 	pages[i].size = calculate_page_aligned_size(unaligned_addr, len);
@@ -470,7 +514,7 @@ static int process_dma_handle(struct qda_fastrpc_invoke_ctx *ctx, int i,
 	struct qda_gem_obj *qda_gem_obj;
 	int err;
 
-	err = resolve_arg_buffer(ctx, i, &qda_gem_obj);
+	err = resolve_arg_buffer(ctx, i, ctx->args[i].offset, &qda_gem_obj);
 	if (err)
 		return err;
 
@@ -714,6 +758,115 @@ int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ct
 	return 0;
 }
 
+/**
+ * qda_fastrpc_invoke_legacy() - Perform a dynamic invocation on behalf of the legacy shim
+ * @qdev: Device to invoke on
+ * @session: Legacy session (no backing drm_file)
+ * @handle: Remote handle to invoke on the DSP
+ * @sc: FastRPC scalars value encoding the number of in/out buffers
+ * @legacy_args: Kernel-side argument array, one entry per QDA_REMOTE_SCALARS_LENGTH(sc)
+ *
+ * Unlike the accel UAPI path, the argument descriptors and any backing GEM
+ * objects already live in kernel memory: the shim has already resolved
+ * every fd-backed argument via its own import path, since a legacy session
+ * has no GEM handle table to resolve a handle-based argument against.
+ * Ownership of each @legacy_args[i].obj reference transfers to this function,
+ * on failure as well as on success.
+ *
+ * Return: 0 on success, -EPERM for an invocation on the reserved handle,
+ * negative error code on failure
+ */
+int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *session,
+			      u32 handle, u32 sc, struct qda_legacy_invoke_arg *legacy_args)
+{
+	struct qda_fastrpc_invoke_ctx *ctx;
+	struct drm_qda_fastrpc_invoke_args *args;
+	u32 nscalars;
+	int err;
+	int i;
+
+	nscalars = QDA_REMOTE_SCALARS_LENGTH(sc);
+
+	/*
+	 * Handle 1 is the kernel's own, as on the accel path: both interfaces
+	 * reach the same process and protection domain management calls.
+	 */
+	if (handle == QDA_FASTRPC_INIT_HANDLE) {
+		err = -EPERM;
+		goto err_put_legacy_objs;
+	}
+
+	/*
+	 * An fd naming a buffer another session exported resolves to the
+	 * original object, still mapped in that session's context bank, so
+	 * the same check as for a handle applies.
+	 */
+	for (i = 0; i < nscalars; ++i) {
+		if (legacy_args[i].obj &&
+		    to_qda_gem_obj(legacy_args[i].obj)->iommu_dev != session->assigned_iommu_dev) {
+			err = -EACCES;
+			goto err_put_legacy_objs;
+		}
+	}
+
+	ctx = qda_fastrpc_context_alloc(qdev);
+	if (IS_ERR(ctx)) {
+		err = PTR_ERR(ctx);
+		goto err_put_legacy_objs;
+	}
+
+	/* Dropped by qda_fastrpc_context_free(), as for the accel UAPI path */
+	qda_session_get(session);
+	ctx->session = session;
+	ctx->handle = handle;
+	ctx->sc = sc;
+
+	ctx->nbufs = QDA_REMOTE_SCALARS_INBUFS(sc) + QDA_REMOTE_SCALARS_OUTBUFS(sc);
+	if (nscalars) {
+		args = kzalloc_objs(*args, nscalars);
+		if (!args) {
+			err = -ENOMEM;
+			goto err_put_legacy_objs_ctx;
+		}
+
+		ctx->gem_objs = kzalloc_objs(*ctx->gem_objs, nscalars);
+		if (!ctx->gem_objs) {
+			kfree(args);
+			err = -ENOMEM;
+			goto err_put_legacy_objs_ctx;
+		}
+
+		for (i = 0; i < nscalars; ++i) {
+			args[i].offset = legacy_args[i].ptr;
+			args[i].length = legacy_args[i].length;
+			/* process_dma_handle() skips handle args whose handle is 0 */
+			args[i].handle = (i >= ctx->nbufs && legacy_args[i].obj) ?
+					 (u32)legacy_args[i].fd : 0;
+			ctx->gem_objs[i] = legacy_args[i].obj;
+		}
+
+		ctx->args = args;
+	}
+
+	ctx->nscalars = nscalars;
+
+	err = qda_fastrpc_invoke_common(qdev, ctx);
+
+	kref_put(&ctx->refcount, qda_fastrpc_context_free);
+
+	return err;
+
+err_put_legacy_objs_ctx:
+	kref_put(&ctx->refcount, qda_fastrpc_context_free);
+err_put_legacy_objs:
+	/* The context never took the objects, so release them here */
+	for (i = 0; i < nscalars; ++i)
+		if (legacy_args[i].obj)
+			drm_gem_object_put(legacy_args[i].obj);
+
+	return err;
+}
+
 /*
  * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
  * is also responsible for having imported every buffer to a GEM handle.
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index 3f612510f5be..952d6323b1b7 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -221,6 +221,23 @@ struct qda_fastrpc_invoke_ctx {
 	struct work_struct put_work;
 };
 
+/**
+ * struct qda_legacy_invoke_arg - Kernel-side invoke argument for the legacy shim
+ *
+ * Built by the FastRPC compatibility shim from a legacy fastrpc_invoke_args
+ * entry; @obj is NULL for an argument with no backing fd.
+ */
+struct qda_legacy_invoke_arg {
+	/** @ptr: Argument pointer (user virtual address) */
+	u64 ptr;
+	/** @length: Length of the argument data in bytes */
+	u64 length;
+	/** @obj: Pre-resolved GEM object for an fd-backed argument, or NULL */
+	struct drm_gem_object *obj;
+	/** @fd: Legacy fd, forwarded as the DSP-visible handle for handle arguments */
+	s32 fd;
+};
+
 struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
 void qda_fastrpc_context_free(struct kref *ref);
 bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx);
@@ -232,5 +249,7 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *msg);
 int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx);
 void qda_fastrpc_flush_pending(struct qda_dev *qdev);
+int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *session,
+			      u32 handle, u32 sc, struct qda_legacy_invoke_arg *legacy_args);
 
 #endif /* __QDA_FASTRPC_H__ */
diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index 61ced41107d8..fde9dcf7940b 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -13,8 +13,10 @@
 #include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <drm/drm_drv.h>
+#include <drm/drm_gem.h>
 #include <uapi/misc/fastrpc.h>
 #include "qda_drv.h"
+#include "qda_fastrpc.h"
 #include "qda_legacy_ops.h"
 
 /* State of one open /dev/fastrpc-* file */
@@ -54,6 +56,25 @@ struct qda_shim_dev {
 
 static const struct file_operations qda_shim_fops;
 
+/* A negative @fd means the argument has no buffer, which is not an error */
+static struct drm_gem_object *shim_import_fd(struct qda_session *session, s32 fd)
+{
+	struct drm_gem_object *obj;
+	struct dma_buf *dmabuf;
+
+	if (fd < 0)
+		return NULL;
+
+	dmabuf = dma_buf_get(fd);
+	if (IS_ERR(dmabuf))
+		return ERR_CAST(dmabuf);
+
+	obj = qda_legacy_ops_table.import_dmabuf(session, dmabuf);
+	dma_buf_put(dmabuf);
+
+	return obj;
+}
+
 static int qda_shim_open(struct inode *inode, struct file *file)
 {
 	struct qda_shim_node *snode = container_of(file->private_data, struct qda_shim_node,
@@ -120,11 +141,77 @@ static long qda_shim_alloc_dma_buf(struct qda_shim_file *sf, void __user *argp)
 	return 0;
 }
 
+static long qda_shim_invoke(struct qda_shim_file *sf, void __user *argp)
+{
+	struct qda_legacy_invoke_arg *largs;
+	struct fastrpc_invoke_args *uargs;
+	struct fastrpc_invoke args;
+	u32 nargs;
+	int err;
+	int i;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	nargs = QDA_REMOTE_SCALARS_LENGTH(args.sc);
+	if (!nargs)
+		return qda_legacy_ops_table.invoke(sf->session, args.handle, args.sc, NULL);
+
+	uargs = kcalloc(nargs, sizeof(*uargs), GFP_KERNEL);
+	if (!uargs)
+		return -ENOMEM;
+
+	if (copy_from_user(uargs, u64_to_user_ptr(args.args), nargs * sizeof(*uargs))) {
+		kfree(uargs);
+		return -EFAULT;
+	}
+
+	largs = kcalloc(nargs, sizeof(*largs), GFP_KERNEL);
+	if (!largs) {
+		kfree(uargs);
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < nargs; ++i) {
+		struct drm_gem_object *obj;
+
+		largs[i].ptr = uargs[i].ptr;
+		largs[i].length = uargs[i].length;
+		largs[i].fd = uargs[i].fd;
+
+		obj = shim_import_fd(sf->session, uargs[i].fd);
+		if (IS_ERR(obj)) {
+			err = PTR_ERR(obj);
+			goto err_put_objs;
+		}
+		largs[i].obj = obj;
+	}
+
+	kfree(uargs);
+
+	/* Takes ownership of every largs[i].obj, whether or not it succeeds */
+	err = qda_legacy_ops_table.invoke(sf->session, args.handle, args.sc, largs);
+	kfree(largs);
+
+	return err;
+
+err_put_objs:
+	while (i-- > 0)
+		if (largs[i].obj)
+			drm_gem_object_put(largs[i].obj);
+	kfree(largs);
+	kfree(uargs);
+
+	return err;
+}
+
 static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void __user *argp)
 {
 	switch (cmd) {
 	case FASTRPC_IOCTL_ALLOC_DMA_BUFF:
 		return qda_shim_alloc_dma_buf(sf, argp);
+	case FASTRPC_IOCTL_INVOKE:
+		return qda_shim_invoke(sf, argp);
 	default:
 		/*
 		 * Includes FASTRPC_IOCTL_FREE_DMA_BUFF, which the driver this
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 9639ea84b200..74ee4995350e 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -8,6 +8,7 @@
 #include <drm/drm_gem.h>
 #include <drm/drm_prime.h>
 #include "qda_drv.h"
+#include "qda_fastrpc.h"
 #include "qda_gem.h"
 #include "qda_legacy_ops.h"
 #include "qda_prime.h"
@@ -71,10 +72,17 @@ static struct drm_gem_object *legacy_import_dmabuf(struct qda_session *session,
 	return qda_prime_import_dmabuf(&session->qda_dev->drm_dev, session, dmabuf);
 }
 
+static int legacy_invoke(struct qda_session *session, u32 handle, u32 sc,
+			 struct qda_legacy_invoke_arg *args)
+{
+	return qda_fastrpc_invoke_legacy(session->qda_dev, session, handle, sc, args);
+}
+
 const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_create = legacy_session_create,
 	.session_destroy = legacy_session_destroy,
 	.alloc_dmabuf = legacy_alloc_dmabuf,
 	.import_dmabuf = legacy_import_dmabuf,
+	.invoke = legacy_invoke,
 };
 EXPORT_SYMBOL_FOR_MODULES(qda_legacy_ops_table, "qda_fastrpc_shim");
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index 76b80dc87a4b..ba1ce3c0a22b 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -11,6 +11,7 @@
 struct dma_buf;
 struct drm_gem_object;
 struct qda_dev;
+struct qda_legacy_invoke_arg;
 struct qda_session;
 
 /**
@@ -34,6 +35,9 @@ struct qda_legacy_ops {
 	/** @import_dmabuf: Map a DMA-BUF into a session's context bank */
 	struct drm_gem_object *(*import_dmabuf)(struct qda_session *session,
 						struct dma_buf *dmabuf);
+	/** @invoke: Run a method on the DSP; takes ownership of each @args[i].obj */
+	int (*invoke)(struct qda_session *session, u32 handle, u32 sc,
+		      struct qda_legacy_invoke_arg *args);
 };
 
 extern const struct qda_legacy_ops qda_legacy_ops_table;

-- 
2.34.1

