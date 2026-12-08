Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755392;
	b=ETYSKB45od2lAH51wMlMNa04Dv1e4ZhjgNnmWb/1NOLzSK3GFbNGhgjhwOWjPGEMfmYI
	 HBkiu2vKNHXAiCXmffHxKBbZxGkLFKlW5SzRQKc0Beai3h2CXjldCslnuTpvDCKtP5Sg5
	 SjWkZfZzmoBpoC3WFncrU4Zs5VpF+2g9RIRL65noHmgKYY30bZU1lcZ+CMJjI4MuJ+spU
	 7DhbF26g8iNm0rvArFxlZ8gu1v7TaZc3sYpVu7vJcemU8b0aqnR8V+dViEx5dFGOe44zK
	 NoZL9AWlG2wv+EoNd8PfMNK3c9W52GyjjfXc5Jk8CmU40lN9O8UnvV9FTFtGu48WN9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
	b=lqVT3moRqOhT6KmWa5Usl5W198TFu5e9DgIgCtUVUKFkDfJhM0laJJdBJyXGncJuKqvn
	 Kz6A3Ym4Uy4QvgcTKCEFRPDprG0f7Esj+cNIMsZjEezqm74SIMhw0LdyAVl4eIrIR2Rmm
	 BZLsHt6GF/xdNaqPyFVCxbgGxPgQIxQQurS5VSWj2xeUgC3n3mQF15UJJzdBhIHZzglro
	 PGlV/ipfM8iD+nROZ0JRm1cRUYtwoxUptvNjc+y0EtqUCgIiZBGCY2F8CsVoE591hzNUK
	 MRHmaG/1swzZwcP83updYDvavTvtB+QDwSwELQdbD4W0sRLWoWRY42mp3mW4h9+TYKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMbdbOGR;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634B6606A691
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 18:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634B6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMbdbOGR
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb549so144257f8f.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 10:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755390; x=1797360190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
        b=TMbdbOGRkYyI/RCkNun1xzinwxBuQow+nhxS932xrvzl6vbJ5wTa6Klb4rX3PvcITt
         V0NS9nMu1Kb6pblnkyeq6GxoZzRpTSQh0JOB42/y+WR9tXlZ/TSLefJ0i0HixQTCSIhc
         cRLqVf8N058MwKuxZ5JjoobX8HcFv58q7j5jXj2CmEd72jUt37QB5AJxqI+J9Zzp07x0
         v1T4y+mXImRKi7Cp4zrju4tCXSZiMTVspHzg9+DrrkgxFlP+OM9BU2p7+eTa9OSzhncQ
         niAAqj4a0yPZrtAE+dkHk9UbwJTb1jRJtjyQ9TvwIB2MqYoDV1GG4EvSK4jTpUudxjrS
         kVSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755390; x=1797360190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ed+z0gJbBAAEr+uJI2F4gOggOfk0t8C1Q/1rxUTBUTA=;
        b=xZLML1rvWPU6TF0AalzKtLtY6fs/iuwTaNhyPdPkxC6kMTv+qBZcpYNLoOoMfeWBhe
         Mp5JyDcQW5gyn6iDS3NJG6fCbsUFW05cGdNL63xIPYbR8HP3MAEZVOyigpWo3WbUQXUK
         3LPO8nlFrteN3gGoObt0srMdKJ8qfc23BnTDT/4Jkx/siK5gBugX5RWWcHQBjgHHdDOm
         X3v80MUGhXgOVajNwamGnxJV4FQgUd5mg26FHzj4mL+l+X11BfOfYXgheQ+OEDaJpKtv
         3zoxZovdSShrQHGVGtx8/2g5Ksq6ltXUjYJdrKEhnlxRFH32VSq0VW3yjcZao/anUAPo
         9k2Q==
X-Forwarded-Encrypted: i=1; AL+hErHNKCY7ENC8xBsfLpYcUa7nmCSaJYA56MCfR7mWN9jhQo3nAfUvS7m6jT8YNYxDVteuhmDqIuYQjSt7wg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKnKvl4Mak1fVN8JDCPg5CWzZFxfxKHoKC/MmGaDZ62y4fpFbP
	yWMjohk/ZK5MMulDXcjcL+2lAaZOC1UzbsZOa1Ga0RDRZx6vJJ6Mknxu
X-Gm-Gg: AZFdTZeH2DELHFP1Ozkbkh2wGQ9XSLmk9AMLKtHryqaVLOrrCBJSjHqxtOONmBHT60+
	JV/SpAIm1RVHlk+Fgq2GDmBHJsfpTD09jmBz9qc63JnfG1vTGIzolH8KIva+03R0mZDByoePErp
	2ulYmX4Bl/YGm67bIiMDuowF3hMhon80+HcGp3iLrfkiEtoPlRjFAWA+F8WM2Tj0vGVQmVFB3Ra
	5/PXzcqrzC1ZHtVqSCErQFw4yCrnu37MlF4ZH82zk+rrijAO32uBE6eod5Tm/k/o0J8GlJb40Hj
	2+9yBbRsODelTOW5oisIRD1vxUpo996wfWijVsxLP6CemkxRU2Eh5GedxZshPkQ7wdK5fUuFU3e
	H2hs19rWlpaRFYX32C1gNV5bufZsmnYm6vIy9dPB8LOhxo0JbkY8Y5XCJH8+HKI66Sj1VlK06Qj
	rMtB2Tq32NKnknNMUEHKcTWm64JvsKpzCkdl7kdFEwjEy2q3pg9Qt7QPKkh6SILrcSCNiV4R94Z
	XHQiTS2DzQ68U7huaUsSq11msIEeQtBMgE3erSPUOjvJoLbKe+AjyopQZ2eJfsZeWphKqH/+Mkh
	lLH3JEFKBNMjZL9Nr4vZZjZW+iuXaeIuL2uMZN5QdhH9XLXOzp0wCndGqAhgt6Gr9KLLxFi1xhF
	DeiNknpQ4z9a3PFcZtXCtsexb4u7+hkqb75JjtuNnR7Zn
X-Received: by 2002:adf:e014:0:10b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4e0427bda51mr426840f8f.2.1796755389583;
        Tue, 08 Dec 2026 10:43:09 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:09 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/7] media: iris: return pre-queued buffers as QUEUED when the instance is in error
Date: Tue,  8 Dec 2026 18:42:47 +0000
Message-ID: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

iris_vb2_buf_queue() completes the buffer with VB2_BUF_STATE_ERROR when the
instance is in the error state. For buffers queued before STREAMON that
happens from vb2_start_streaming(), where a buffer may only be given back
in the QUEUED state: the buffer lands on the done list while it stays on
the queued list, start_streaming() then fails with -EBUSY and vb2 warns:

  WARNING: drivers/media/common/videobuf2/videobuf2-core.c:1821 at vb2_start_streaming

The next STREAMON repeats it with the same buffer and list debugging
reports 'list_add double add' for its done_entry. A client that keeps
retrying STREAMON on a session in error produced 43807 such warnings in
two minutes on a Surface Pro 11 (X1E80100).

Give the buffer back as QUEUED when streaming has not been started.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Cc: stable@vger.kernel.org # 6.15
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 8faf709c26c1..f3be4cd35ad9 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -343,7 +343,13 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 exit:
 	if (ret) {
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
-		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
+		/*
+		 * Buffers queued before STREAMON are handed over from
+		 * vb2_start_streaming(): they have to go back in the QUEUED
+		 * state, or start_streaming() finds them on the done list.
+		 */
+		v4l2_m2m_buf_done(vbuf, vb2_start_streaming_called(vb2->vb2_queue) ?
+				  VB2_BUF_STATE_ERROR : VB2_BUF_STATE_QUEUED);
 	}
 	mutex_unlock(&inst->lock);
 }
-- 
2.43.0

