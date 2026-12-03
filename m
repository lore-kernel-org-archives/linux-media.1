Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287632;
	b=oVLcIJVrseAlglMy2/ab/brUoCiCYo7eGDiHKaaIpRMgQJrG1NARP1gJSw76rPBua0km
	 e3XceKVDXukSNCp7U7oYJRBofhOCOwiWB08P4/sbuNnpmLEBAMfcAOgGaKTPkoKTfLBMd
	 GOqwGCCqwlubRRG30XvlbWWe1/lksA7JhWk6BB0PADyKs+XYz6JtHuE/VzJmGjhY71Zx6
	 /Id9ScD82bZCyisIYXoG5//kUVsE1yZbJScM5GJuynCyAr7hhRadSb5p/Bv3T3z2cJz4y
	 fICRozLk/gioJepOkInWbN6rZ8Y/2vCYR96ogtX+3SNESU2EIi3gZaoNMuNtSzVXHYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=movYQitoPYckP3eIri1TDf9av0Zk5bcPtj9C2J9zxro=;
	b=TTtOUX4UhI405iB/+XFDRhxrblMOcxi/14zDj3GHXKBQaAVMDkI1YJG++rw0zsvOxpiL
	 2eSHJBDiaj/6MDBBdtg1EclhHdUmNcxG1/Hi45kGqro3in2eDnYcd1zYXtJKNljuCUFVS
	 CSepkYdvZHd3Mb6R+kDauJf4vn/iGTsHVUOjDBSAMEwHm40OwwXspAa5jGdJ88R5oTadD
	 nVrLfckx8pPyhSEARPek+9wSTQDBL2ylBOlsUVo4Mirf6YjEdd1CqI7u5GIo4aX24Bz93
	 j9BCBU4ueLTG0WKpTPXQgUkaAKq/6LWSH1dEmPH8jx//BnhJ2BJiwsso4ku6oB6b7Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyDlShuE;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF5E606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyDlShuE
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386cf1041cdso15776622eec.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287631; x=1796892431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=movYQitoPYckP3eIri1TDf9av0Zk5bcPtj9C2J9zxro=;
        b=WyDlShuExu6FBK0JCmlHwLJSR8CyP0QMN2kxLoa2P24uQla5gW3ycu6/uRwq5SPcoO
         1RA57DtPO265RtnA5YE+ehMvjdD6Sx7p3MhvshD+9tD9v6BACPTxxJ2dQjDjuwiA59f2
         fXg3KtLPe6UHImhlQ0lbvPZCe71BubVqctsr0n7h2jZ8O72yDW9ByLvuxBV5Y/mJ+bn0
         Pm+ZfysQVRp5OPEM41pnyxF1tUMxkWkg8d/HK4p9JzEzZLyZXaUBbZ/QHvMs2hnYgZwa
         XsGGvh4audPrzjrUfbwt6w6wGbRG4XRoQBeqLGS/zeCsacJAOzFS6OW0WXNTlAqOJ3ve
         1Qtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287631; x=1796892431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=movYQitoPYckP3eIri1TDf9av0Zk5bcPtj9C2J9zxro=;
        b=BTaJUhzS6e9Ztet0gOmVk4L1PDJzeMItCNo1z1ZcVoyuy6CxE36AGInO1K9lMjkguX
         d22hT5GPkNK7V26n/o05idsrYZ2R3KRJ4kaPeDMBrhnvnCwLnt6CmrzhQvK7skzZIs5+
         LNfnlYboUtWJocwUpvIqXOGzjogfjZrkt2d2Zn1+gsCLIXLmfEFK8QQFPFWuDuKW3rsx
         7r8hxLjNMpjrUzQaMmftVDQKHSh8oNoxRSOAsmjaWezzagbdRwhplHytGF3N5Q7uNbQm
         rndiP8iL72YSzVxaXiKLLwPDo8RSMPeh2Z4pdY/JmVTdTO1AmY0T6CICrDm+E+LU3URx
         b9cA==
X-Forwarded-Encrypted: i=1; AL+hErEN/CDnx4fo1QveTnj7NxoCgVPaq0Dv5RI9yKceCObBrDAg+Ay+QCFxtz05Cl5If+O51+6cvSuudcJZQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9pOY+wZ3JFCecWIuq67/KkcTvT4ot69Nm6wvDzX9SzG4YAqWZ
	Jc7FQ8wr5FWPoqyuuY7QKEJhiDl2HWcpmSm3TwKJQXOWP3aGGlJgnFDh
X-Gm-Gg: AZFdTZfjMcg6OFHyjbPPSQGJs38zqSSFYhO08W91CN9mNKPV65AHxs68GlYZEMQaV8J
	Z1jGboNno8SSsZ4yDNH9xQBCTNFJZlKMmNARJQlpj6rQgWVKuXcoywwBnBhuJQdUWmoTFTHLzzT
	jQeA4RiH2ewIc86rBuIhSD00EBRX8Nw0HZzpONXt+Uvi1x/ZssjCMiUKZ2G1tYm9v0e2cI0gHit
	FwagkcN54qcy5A/46/OP+/Hm4F17QP5TrqXqjUH0dBQP9zBi8Xjg8WvNiUI/uTUKiXn1JaowSi9
	xJplBu0bYB/kHNgFyG7faDITC5rJ8CP6+6YCWKNJYystgL5k2gSsimagPlhuj5BFiNK5F2p64Qu
	dmwT4ds4qLM59Q0xKL/4msACLb2bYexfgs3Fpf14CXTMfCPqm3SHLTajOVoZCtnkelifa0jKL7l
	uCKCeLsZscbfAzFnmvXbv2OitSqlyJvcXwJChyKmzpqJNy3biNpuidR7ondeV8T/wOsuC0c05P8
	PHDJK6nUCxgZfZqqamKzG6gsNHpHu67qx084dd/YP6Xj7d4Rf4ev90CaYAjOzqn2IuJibEpba88
	EjngtwkpmUqTa+EqsbRwdYxjLoXhtzP2ft6Glc26yGNjRE3ngBLc0xI=
X-Received: by 2002:a05:693c:87d6:20b0:386:bc19:6a30 with SMTP id 5a478bee46e88-386bc196d10mr32179026eec.20.1796287631454;
        Thu, 03 Dec 2026 00:47:11 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm124300261eec.15.2026.12.03.00.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:11 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ming Qian <ming.qian@nxp.com>,
	Zhou Peng <eagle.zhou@nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 2/2] media: amphion: reject encoded frames larger than the stream buffer
Date: Thu,  3 Dec 2026 16:47:04 +0800
Message-Id: <20261203084704.1181994-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203084704.1181994-1-maoyixie.tju@gmail.com>
References: <20261203084704.1181994-1-maoyixie.tju@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

venc_get_one_encoded_frame() checks the frame size from the encoder
firmware only against the capture buffer, which can be 8 MB. The stream
buffer is 3 MB by default. A larger size can make
vpu_helper_copy_from_stream_buffer() copy memory from beyond the stream
buffer into the capture buffer.

Also reject a frame that is larger than the stream buffer.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 0401e659c1f9 ("media: amphion: add v4l2 m2m vpu encoder stateful driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/media/platform/amphion/venc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/amphion/venc.c b/drivers/media/platform/amphion/venc.c
index 2ba4ae20f829..3d8d46872bc5 100644
--- a/drivers/media/platform/amphion/venc.c
+++ b/drivers/media/platform/amphion/venc.c
@@ -797,7 +797,8 @@ static int venc_get_one_encoded_frame(struct vpu_inst *inst,
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
 		return 0;
 	}
-	if (frame->bytesused > vbuf->vb2_buf.planes[0].length) {
+	if (frame->bytesused > vbuf->vb2_buf.planes[0].length ||
+	    frame->bytesused > inst->stream_buffer.length) {
 		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
 		return -ENOMEM;
 	}
-- 
2.34.1

