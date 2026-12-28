Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436243;
	b=oIS5BT/wCbPt7IzZoo6ijiJ/4vws7bSn4fv2qF3CeHk4/RrSmLh6+mBcihlRO+MeCLdy
	 dQkXuvIL1D71VswFLwkn59mKoLIjJ/qIhTEOtg6iq/lr1ViBcdfaJLEiagsnMRcYOEFT9
	 K3INKidjksFPAdRSgfXwdNcdzXG1UyLnhWKYfUkYhjwIngFxQnjPZyYmiT9zz6Xi5kIAb
	 eVrA3CZMvTWt5BkFfDlDrXjE0cILGUI4YOpzY6ciFPBUB1Yg50JFwW2XAHb80CM1PrrYs
	 L3ePcX5q5WD/pUIlS+7hwo2zrFsKprPcVfYjKxEMPKu1AWQad2I/3OMVo84lEyLuAJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T6bbpFdyKpVkEwPAS2c5wxet/B00v+xR3/Uwet6L2bo=;
	b=HuPNlv6uL0cx+mhPQCbnnE3NBlohrGdr0cbVTWC2lP4NvlEXGTxzfCU0lJrg4TCgrYMW
	 SQ+tz0QG17rRwShIO7iCjNtrBhg/QkFa8B7lsIbKCf8nKETRHPv97fOvFBgvho4gCcjOq
	 9NmfsSQ+wab3oMo7J/+sBnr+f0jZk0m0PoM23n7NKCKx1p5A7BHqEYg47NC+FhnokeC++
	 lFv6iTiTNfjTKBHDY2SPzVN+JSY2zVvpqIxO5s9WQYCAE+FxwLAHKxadvli6ROLsz29Nf
	 vF40HoIydOx7S5XdEYFX6Yb+r8HDZSG9HrSD3x/jB50B23kH3gALaii5wCzF5vCi/kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pCB7/h6B";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IiFzMInF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0AD606A683
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0AD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pCB7/h6B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IiFzMInF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pGs23223930
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T6bbpFdyKpVkEwPAS2c5wxet/B00v+xR3/Uwet6L2bo=; b=pCB7/h6BbFE34rhd
	0/dkGpcNrUxLfPHugOhXYWvlfwhWmWwPk62zZ+umJtyanQgWOXryXIf50jwlOp2T
	m5Ut0iF4WICqLrpYDp26qZiN9Ni9K/pQXR6O/F/NhhfxAHjrF/Fe9mmDnw2aZhdF
	Q62xMyDQ8PZXTEgxk2vH1Ry16AHmk/b5Oj5sr1BAuAU7B5n3yCiEFiKDM0zXCk0W
	B80DpC/fnMGf+RkYKPRKtVNSwJiSzHWsL0Pucvuow1jDFrYmUefX7LASGazv8ns+
	6mkY/HrDiSirCSPdd3+ihWXNr20Q29RCMBA4nOpkqLt2RYF3OyvtucDL4e8UYAE9
	+VaGnw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh4239-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so3564667a91.1
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436240; x=1799041040; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6bbpFdyKpVkEwPAS2c5wxet/B00v+xR3/Uwet6L2bo=;
        b=IiFzMInF1pVjoBer4klwTXOSV/ljbu/zKpAWdUHPEsTduhs9CUUvdT+38AmNfvQXZX
         gbGTobIfgErxWETI2wjcGPmFVzqmqMDKcEkagZqKkjxppP2yXo9REAJ/4oBPVtqblJG8
         8xhNy/9XmLo3I9T+o0kJIy9jhEdsFLW+OqWoAyIk9SAK40NZuj1Lt8Fs0g6p4rxGlMi+
         50VaOuLHqrATt21moKFauIede8Xyi1o3wIgn1/rMZw0p9B3DNNxyL9jARA6S0pLKRyps
         IYXJiQdzvI8vJqoFeaVDXRBo5feHR4BaQQvf22dPeIedog5skUKYFJXYKSRNPxCWNA9e
         qo2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436240; x=1799041040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6bbpFdyKpVkEwPAS2c5wxet/B00v+xR3/Uwet6L2bo=;
        b=YXvhgXqCvxPcWdrx6Eu2bTOFBke/J3eLut2wIHGZCH9RjYp1BZaPgEw2MS1IMZpU4Y
         XCiXXfULuuKrmQf6LI2Qc8ZljCpGSgdfeBh1/hwG8Il3GQdzZE4YqcX5NkNOxEDoHqUS
         dvEN/tz/aG2DDXxpgE6PzqBOljG+kmAFKaCN79gMqKox+iRu2SDTrpkUXiBD4B2PhvYn
         0Dg/qTmtpy41aZfgUoPKuGy88dadiKb1Eu116nFeRjfcz7l2sAyy55kCk3IV39NHGw7E
         h5GgcOoyJ7+ELO5qDMDA9EZ6RdLmOhX1Fuwfb5Cr/a1eD8ZPGE3uxcVT0pUZ3t5YjitF
         qx0Q==
X-Forwarded-Encrypted: i=1; AL+hErGiVhScRFanpFwIBvMRBQFTOEN2T64ApU9HIru7EMhlO+cLx8MgIoy63Tkv1dMyEircU2GTUixZTLUtcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzKS8XqaRpLaiMUQSJWd2S/3zmAIIz6uX1jgUmlZRnhSovRs+v
	YrAp4R2/44+Jig3XRzz5xIfK/R+M7YCYCNXhvjPDD/2te8FicdEmtjq0PzeU2Al4flXRffhYYL7
	MaKSaHa1Gws/5DDJxTEGOsvce0PDfOdqLdk+5HR0kX4XrHA2xIbz2cZMUPUpQWVhSSg==
X-Gm-Gg: AZFdTZfhNFtLMDHTJsQc0vXNzZWAr3e5uTXpeA2NYm3wudbX5Rrno274r+96TtBDXZQ
	lRAwzSiI5i8wzdTEugRnPhhtMlox+XvvIVFiFrneSrvIFlazNRf8cCdQ/6kkFt8JD149WqHjbp5
	4aBV0WWeEbUwKlUFI5AT80uaqxcbrGVVhufIIgc7YY0nCjE2wzMR025P7pezzhwnDr8rbRlhlah
	nSIP5929BCd6vKwiMGHdPIVtfzQgD5F6unuvcf2TdIwEzWGei3zQYfBctv1PLahG9qUsrePC9IG
	ArKgFK2PXod4Bty1P3U5mmQ6d1j+9APwvNQi3ppgVe4da5rvS2u1x+qcpkX1T+C0qBVhJPHwZwb
	apUxux2hHKNGCbiCfFotJH3/ovmKoYE6rlilxAjGZtDWdCY27DugqzJLb3yWWJLvz1gHrE1g44E
	5NWqn2giiHhG4A5uE=
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:428 with SMTP id 98e67ed59e1d1-3bc0bb7075dmr8799099a91.28.1798436240103;
        Sun, 27 Dec 2026 21:37:20 -0800 (PST)
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:428 with SMTP id 98e67ed59e1d1-3bc0bb7075dmr8799056a91.28.1798436239444;
        Sun, 27 Dec 2026 21:37:19 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:37:18 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:42 +0530
Subject: [PATCH v5 11/26] accel/qda: Add RPMsg send and response dispatch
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
Message-Id: <20261228-qda-v2-v5-11-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=13387;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=u8Q/vS5acNMgwMXbNofz/gUNomZ9rU6qFbEtGItczPk=;
 b=mxLUUVod6zZuTct66/RDIk+7+1EiJ8RDDHg/T40MoMAxzCr8FgbCmq1CBhnFNbDEMmWBbmfkF
 te4ERRysj3vA0qrlFAsMKz454p3TRaAJHd9fS5PDYhzEIwrculMsT3r
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX9rImyKcydi3I
 L1zsQrUhjZv2XdsMVrIRX111YmGj6G48Z+JmhdmHGj2UFVXbw9mCIQu+veDyMb6kc4tdRxI77N1
 s1flnyWekJwS9qlOUjrQ1oo2ir7TF4WZW9qJQZ+2Tdmt8duAvmCwAtbf4o7ZS9UAGxP1Ne2ZqkI
 pccK1u7O0inSzDXSBFDXHSR0eXuZwraj9QK3AuR0EUuJ/r5MFmMojTLic8JXEkxgYTfeSvsnfek
 KLVA4xIBJKIN33erkqkYTmI2eabhy9BLRYsubDk02sO/VqRxhY/dAK3HyEXJcr1+JyORz2KyZ4J
 Voc1hf63WIyW+Dt8wsnFq6iCk/QDbYI20zLADnpG8vnRpj+8Cr/L0e1PI6lVvHWnyv+k89c4hyG
 2Bwu8qYKX9QBct1tuPGK/OTRAKODLs9jUZJ8VqEJeOKx17CWq6imlSVe62Kq8EV6Shgga64fT0m
 suL0WWTdNaGcZ4VTVuQ==
X-Proofpoint-ORIG-GUID: Frn1UOnDcEUsVz3W3eB1LlsoVI22kc-x
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b31f591 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ALPdIX-_3cNiGYxYiwMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX5eDY/XfT83hN
 maJXqbIp8714n70xXq1sUeG9RJfPnfiz6YQ9+EFJAx1kiKD4+FHrJNjOmPEr0x/QaCNK3HRgf+P
 1ucLI7B6nmAxVT302oFy64Eb0WyZe5k=
X-Proofpoint-GUID: Frn1UOnDcEUsVz3W3eB1LlsoVI22kc-x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

An invocation reaches the DSP as an rpmsg message, and the DSP answers
with a second message naming the invocation. Add both directions, along
with the wire message itself and the kernel-side bookkeeping that is
carried alongside it.

Sending takes a reference on the invocation for the response handler, so
the invocation stays alive even if its caller stops waiting for the
answer. If the send fails, that reference is dropped again here, because
no response will come to drop it.

A response is data the DSP wrote, so the handler checks that the whole
message is there before reading any of it, then looks the invocation up
by the context ID the DSP echoed. Context IDs are narrow and get reused,
so a late or duplicate response can name an ID that now belongs to a
newer invocation. The handler compares the sequence number as well and
drops a response that does not match, rather than completing the wrong
invocation early.

The handler runs in atomic context, and dropping the last reference
frees the context's DMA buffers, so that reference is dropped from a
worker instead.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc.c |  79 +++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h |  51 +++++++++++++++++-
 drivers/accel/qda/qda_rpmsg.c   | 115 +++++++++++++++++++++++++++++++++++++---
 drivers/accel/qda/qda_rpmsg.h   |  26 +++++++++
 4 files changed, 263 insertions(+), 8 deletions(-)

diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 5b1bf6a226fa..cc8f4c374e8c 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -22,6 +22,84 @@ void qda_fastrpc_context_free(struct kref *ref)
 	kfree(ctx);
 }
 
+static void qda_fastrpc_context_put_wq(struct work_struct *work)
+{
+	struct qda_fastrpc_invoke_ctx *ctx =
+		container_of(work, struct qda_fastrpc_invoke_ctx, put_work);
+
+	kref_put(&ctx->refcount, qda_fastrpc_context_free);
+}
+
+/**
+ * qda_fastrpc_claim_send_ref() - Take over the send path's reference
+ * @ctx: Invocation to claim the reference on
+ *
+ * The send path takes a reference on behalf of whoever finishes the
+ * invocation, and exactly one of the response callback and the teardown that
+ * fails outstanding invocations may drop it. Both call this: it clears
+ * @send_ref_held under the xarray lock and tells the caller whether it is the
+ * one that cleared it, so only that caller drops the reference.
+ *
+ * Return: %true if the caller now owns the send path's reference
+ */
+bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	bool claimed;
+
+	guard(spinlock_irqsave)(&ctx->qdev->ctx_xa.xa_lock);
+
+	claimed = ctx->send_ref_held;
+	ctx->send_ref_held = false;
+
+	return claimed;
+}
+
+/**
+ * qda_fastrpc_claim_response() - Find the invocation a response names
+ * @qdev: Device the response arrived on
+ * @wire_ctx: Context value the DSP echoed back
+ *
+ * Looks the invocation up, checks that the response is not a stale one for a
+ * recycled ID, and claims the send path's reference, all under the xarray
+ * lock. Doing the three together is what makes the lookup safe: the entry is
+ * erased only when the last reference goes, which also takes that lock, so an
+ * invocation found here cannot be freed before its reference is claimed.
+ *
+ * Return: The invocation, with the send path's reference now owned by the
+ * caller, or %NULL if there is nothing to complete
+ */
+struct qda_fastrpc_invoke_ctx *qda_fastrpc_claim_response(struct qda_dev *qdev, u64 wire_ctx)
+{
+	struct qda_fastrpc_invoke_ctx *ctx;
+
+	guard(spinlock_irqsave)(&qdev->ctx_xa.xa_lock);
+
+	ctx = xa_load(&qdev->ctx_xa, FIELD_GET(QDA_FASTRPC_CTXID_MASK, wire_ctx));
+	if (!ctx)
+		return NULL;
+
+	/*
+	 * Context IDs are only 8 bits wide and are recycled once an invocation
+	 * is freed, so a late or duplicate response may name an ID that now
+	 * belongs to a newer one. The sequence number tells the two apart.
+	 */
+	if (FIELD_GET(QDA_FASTRPC_CTXID_SEQ_MASK, wire_ctx) !=
+	    FIELD_GET(QDA_FASTRPC_CTXID_SEQ_MASK, ctx->ctxid))
+		return NULL;
+
+	/*
+	 * A duplicate response, or one that raced the teardown of outstanding
+	 * invocations, finds the reference already claimed and must neither
+	 * complete the invocation again nor drop a reference it does not own.
+	 */
+	if (!ctx->send_ref_held)
+		return NULL;
+
+	ctx->send_ref_held = false;
+
+	return ctx;
+}
+
 /**
  * qda_fastrpc_context_alloc() - Allocate an invocation and give it an ID
  * @qdev: Device the invocation is issued on
@@ -48,6 +126,7 @@ struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev)
 		return ERR_PTR(-ENOMEM);
 
 	init_completion(&ctx->work);
+	INIT_WORK(&ctx->put_work, qda_fastrpc_context_put_wq);
 	kref_init(&ctx->refcount);
 	ctx->qdev = qdev;
 	/* Anything but a status the DSP could send, until it answers */
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index b6daf5b44149..3d42d1d68b6c 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -10,6 +10,7 @@
 #include <linux/completion.h>
 #include <linux/kref.h>
 #include <linux/types.h>
+#include <linux/workqueue.h>
 
 struct qda_dev;
 
@@ -28,6 +29,43 @@ struct qda_dev;
 #define QDA_FASTRPC_CTXID_SEQ_MASK	GENMASK_ULL(63, 16)
 #define QDA_FASTRPC_CTXID_MAX		(QDA_FASTRPC_CTXID_MASK >> 8)
 
+/**
+ * struct qda_fastrpc_msg - FastRPC wire message for remote invocations
+ *
+ * Sent to the remote processor via RPMsg. This is the exact layout
+ * the DSP expects; do not reorder or add fields without DSP firmware
+ * coordination.
+ */
+struct qda_fastrpc_msg {
+	/** @remote_session_id: Session identifier on the remote processor */
+	int remote_session_id;
+	/** @tid: Thread ID of the invoking thread */
+	int tid;
+	/** @ctx: Context identifier for matching request/response */
+	u64 ctx;
+	/** @handle: Handle of the remote method to invoke */
+	u32 handle;
+	/** @sc: Scalars value encoding in/out buffer counts */
+	u32 sc;
+	/** @addr: Physical address of the message payload buffer */
+	u64 addr;
+	/** @size: Size of the message payload in bytes */
+	u64 size;
+} __packed;
+
+/**
+ * struct qda_msg - FastRPC message with kernel-internal bookkeeping
+ */
+struct qda_msg {
+	/**
+	 * @fastrpc: Wire-format message sent to the DSP via RPMsg.
+	 * Must be the first member.
+	 */
+	struct qda_fastrpc_msg fastrpc;
+	/** @fastrpc_ctx: Back-pointer to the owning invocation context */
+	struct qda_fastrpc_invoke_ctx *fastrpc_ctx;
+};
+
 /**
  * struct qda_fastrpc_invoke_ctx - One invocation in flight
  */
@@ -56,12 +94,23 @@ struct qda_fastrpc_invoke_ctx {
 	 * outstanding invocations have to drop that second reference, and
 	 * exactly one of them may do so. Each test-and-clears this flag under
 	 * the xarray lock, so whichever gets there first owns the drop and
-	 * the other leaves it alone.
+	 * the other leaves it alone. Holding that particular lock is what also
+	 * makes a lookup safe to pair with the claim: the invocation leaves
+	 * the table only when its last reference goes, which takes the same
+	 * lock.
 	 */
 	bool send_ref_held;
+	/**
+	 * @put_work: Drops the response callback's reference from process
+	 * context, since the callback runs in atomic context and the final
+	 * put frees DMA memory.
+	 */
+	struct work_struct put_work;
 };
 
 struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
 void qda_fastrpc_context_free(struct kref *ref);
+bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx);
+struct qda_fastrpc_invoke_ctx *qda_fastrpc_claim_response(struct qda_dev *qdev, u64 wire_ctx);
 
 #endif /* __QDA_FASTRPC_H__ */
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index 7f08da391742..a99ca8fc28e7 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -1,14 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 #include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/completion.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/rpmsg.h>
-#include <linux/string.h>
+#include <linux/wait.h>
 #include <drm/drm_print.h>
 
 #include "qda_cb.h"
 #include "qda_drv.h"
+#include "qda_fastrpc.h"
+#include "qda_rpmsg.h"
 #include "qda_soc.h"
 
 static const struct of_device_id qda_rpmsg_of_match[] = {
@@ -62,16 +66,113 @@ static struct qda_dev *qda_rpmsg_alloc_and_init_qdev(struct rpmsg_device *rpdev)
 	return qdev;
 }
 
-/*
- * Registering a callback is what makes the rpmsg core create the endpoint
- * for this channel in rpmsg_dev_probe(), which the driver needs in order to
- * reach the DSP at all, so the callback is registered from the start and
- * drops the messages it has no use for.
+/**
+ * qda_rpmsg_send_msg() - Send a packed invocation to the remote processor
+ * @qdev: QDA device structure
+ * @msg: Packed message to send
+ *
+ * Takes a reference on the invocation context on behalf of whoever finishes
+ * the invocation, which keeps the context alive until the DSP has replied.
+ *
+ * The reference is recorded in @send_ref_held under the xarray lock before
+ * the message goes out, so a response that arrives while this function is
+ * still running already finds it set. Only one of the response callback and
+ * the teardown that fails outstanding invocations can then claim it, and a
+ * failed send claims it back the same way rather than assuming it is still
+ * the owner.
+ *
+ * Return: 0 on success, negative error code on failure
  */
+int qda_rpmsg_send_msg(struct qda_dev *qdev, struct qda_msg *msg)
+{
+	struct qda_fastrpc_invoke_ctx *ctx = msg->fastrpc_ctx;
+	int ret, idx;
+
+	if (!drm_dev_enter(&qdev->drm_dev, &idx))
+		return -ENODEV;
+
+	if (!qdev->rpdev) {
+		ret = -ENODEV;
+		goto out_exit;
+	}
+
+	kref_get(&ctx->refcount);
+	scoped_guard(spinlock_irqsave, &qdev->ctx_xa.xa_lock)
+		ctx->send_ref_held = true;
+
+	ret = rpmsg_send(qdev->rpdev->ept, &msg->fastrpc, sizeof(msg->fastrpc));
+	if (ret) {
+		drm_err_ratelimited(&qdev->drm_dev, "Failed to send rpmsg: %d\n", ret);
+		if (qda_fastrpc_claim_send_ref(ctx))
+			kref_put(&ctx->refcount, qda_fastrpc_context_free);
+	}
+
+out_exit:
+	drm_dev_exit(idx);
+
+	return ret;
+}
+
+/**
+ * qda_rpmsg_wait_for_rsp() - Wait for the DSP to answer an invocation
+ * @ctx: FastRPC invocation context
+ *
+ * Return: 0 once the response arrived, or -ERESTARTSYS if a signal
+ * interrupted the wait
+ */
+int qda_rpmsg_wait_for_rsp(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	return wait_for_completion_interruptible(&ctx->work);
+}
+
 static int qda_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
 			void *priv, u32 src)
 {
-	return 0;
+	struct qda_dev *qdev = dev_get_drvdata(&rpdev->dev);
+	struct qda_invoke_rsp *resp_msg = data;
+	struct qda_fastrpc_invoke_ctx *ctx;
+	int ret = 0, idx;
+
+	if (!qdev)
+		return -ENODEV;
+
+	if (!drm_dev_enter(&qdev->drm_dev, &idx))
+		return -ENODEV;
+
+	if (len < sizeof(*resp_msg)) {
+		ret = -EINVAL;
+		goto out_exit;
+	}
+
+	/*
+	 * The lookup, the stale-response check and taking the send path's
+	 * reference all happen under the xarray lock, so the invocation cannot
+	 * be freed between being found and being claimed. Anything the response
+	 * does not match, or that something else has already finished, leaves
+	 * nothing to do here.
+	 */
+	ctx = qda_fastrpc_claim_response(qdev, resp_msg->ctx);
+	if (!ctx) {
+		drm_dbg_driver(&qdev->drm_dev, "Nothing to complete for response 0x%llx\n",
+			       resp_msg->ctx);
+		ret = -ENOENT;
+		goto out_exit;
+	}
+
+	ctx->retval = resp_msg->retval;
+	complete(&ctx->work);
+
+	/*
+	 * Release the reference just claimed. This callback runs in atomic
+	 * context, and if it drops the last reference the context's DMA
+	 * buffers are freed, which must not happen here.
+	 */
+	schedule_work(&ctx->put_work);
+
+out_exit:
+	drm_dev_exit(idx);
+
+	return ret;
 }
 
 static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
diff --git a/drivers/accel/qda/qda_rpmsg.h b/drivers/accel/qda/qda_rpmsg.h
new file mode 100644
index 000000000000..a70f4a80808d
--- /dev/null
+++ b/drivers/accel/qda/qda_rpmsg.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QDA_RPMSG_H__
+#define __QDA_RPMSG_H__
+
+#include "qda_drv.h"
+#include "qda_fastrpc.h"
+
+/**
+ * struct qda_invoke_rsp - Response structure for FastRPC invocations
+ */
+struct qda_invoke_rsp {
+	/** @ctx: Invoke caller context for matching request/response */
+	u64 ctx;
+	/** @retval: Return value from the remote invocation */
+	int retval;
+};
+
+/* RPMsg transport layer functions */
+int qda_rpmsg_send_msg(struct qda_dev *qdev, struct qda_msg *msg);
+int qda_rpmsg_wait_for_rsp(struct qda_fastrpc_invoke_ctx *ctx);
+
+#endif /* __QDA_RPMSG_H__ */

-- 
2.34.1

