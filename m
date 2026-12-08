Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755395;
	b=d2m1DOUzc+BIPzVP8rh3GUKVHvgIWh8uj64zUCVtBal2GUbrt9jRhM2zrTtTUCM2iQu3
	 SWi7hxgExdoHv9w/WY7OeQOImes68LNqflXDRcCMF6fS1wq0otFtRfsDimTBya/Za+yR2
	 7uSN1384BhbWAPdw+snFTnHG7WJmYSrOJ+NHU57bUuoN9JLzP0Pcr3at71+wakZ50gGG2
	 0BisMxIzHKTX2FirMudUpz3WluHOPYT6D4iqaeEeqSP0vOmbzadefZeAlE9cylvE6vmxq
	 w4biBgBpDW9XmIOzc1Qio558ty9neSJVLDZ2gCivKvujzE/fAQET/KVBEbz8jDbgd1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
	b=nZ1gAQT753q6r2VG6Aqf3AVJwI+m9GCV+G7Oo8GNm2xo2P/UDmQSHAbWsMnsMEecjeIl
	 zgTVQwuQwbCZk++lZfUIbp5niV4fE9x2YYGVygajzZOh4JnWEEq/U3T+NdZZjehrK7pPq
	 Bom+j2o+a3/SPKRlRJkF5RDJklLKAtAl4TVz4Fa6Gi2obkh0A+xcb1NpeTGxpHTm4XdRO
	 b8eWO5a8iwL6I3+VZCNODJjB7ZK+RKR5f09Vy6FACqL5fnoWeaSqILMOY+tdqD4+5xDhZ
	 9O8NaeZnBEjBPPRS7Th3SFbBS1G9JTBkqDD20lf4h8KRZvbzYfUNMJOB64eLtbix7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUhbovxx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06DA606A6A0
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 18:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06DA606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUhbovxx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so116051f8f.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 10:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755393; x=1797360193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
        b=xUhbovxxGUaxG7eUyUUM4FEpCOLCKJG0pyXt1MQoKdrGJuiVYt+hZGxTK+kUI/RTqv
         dowMBWhusN8kwOQ+g3BMjH7wjUGk+IPao0aooLztYp1lS+Wbf7vIMPYExLks0BpBWsZr
         epKx42XQZXkOjP/FDYnbAMcWYq4skay6zB/m/IMHw4E7NxO2zbQKQlojpKID0KGs5ktt
         2ejelv11cK7i2djl4rJksv4IY0cCHHPx/974VH2syqWlbsjwYUAoh9nK2i4KTUp04qR2
         rEhprrN+hbyNt1rQkcjZjnOqfkpy6bHhHRm4EtubcqBiVua4x5/32Ksv9lfS25pMLPtb
         i1UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755393; x=1797360193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
        b=ygLuYL/8bfk1pt0bqw3oo6d6jK4cm+FzKniGnw0wU/nd39Qv7Lj1LkUzC4k/28R8Mn
         29iNtYC8EqsV5ulfGvr6jY1yu7Updn5NDk0UHbtmh9CdQNXmvdNUBHQjM9r4k0hBt4D/
         /LQexzdMIYhzRVYlpOe5J7MaBYtXss2WrMUf3XseQXKeyWQAk1rsuX8RpzTdbW8VVeIO
         FrWjqAnQv5f67xXoMPL+OeppgiLBVHNHhhekhOqVJtlhAe76K334kKzth6W70w6cnyAQ
         hF34rD5QrS9aydKH//Yh/mVE6GRKhZ5E0ok8iOl21KE2IU0RfqV4ph8Mp7g5YpUxDQgX
         5CSg==
X-Forwarded-Encrypted: i=1; AL+hErFcZN9OmMLilM6y7lbkhJZKPzc++RpafHy4z0kzHuAft7g86rGTGkZuiahpCBIdIgt4r5Xchm49D570bQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuLXIEKLYYONR2Ecl9hqKFfSfz0VMp9imBLV8pMaz+0cu1Syw1
	a1Bz8+kynMQDEHW8kVd8CPbwmxTzbiFWPSb9wHQZiMgMPInjrYEgRC0W
X-Gm-Gg: AZFdTZcQdkXU3h6YLKARiFaRCHmqne2YNZZKadvHtAirK0vD9xVut4ygvAnKrvbRndn
	vji/HSldky2J1i0zfgFRLZsqX7RdAUPHfu3UF11HKsMuDIU9dxXYXIsdUEXT7V2XNfHFbclxuse
	f1Q2WZkEQ2KMutvYO4S9GWCilkaazpP+EorkLzsu8VOcdglkaCn3AJAp2Pexl0xgyOez0M8xYkL
	yZpzFRIqaJ6x8ZiRu4p6Ws4WcLM5DTPmKwEyne2QQZ70NZJ7UyqPEY6ceU+u9EHW/tEhFTtblLv
	Yw2Euxfbc6E1FdrC/X112OsDVSHniVgoEXAfDCyZIu/fxBm8KVj5n5pBTwC8knPslFUxGcv8DxQ
	+qOXdcqcoVzz2deEAvA3jYI5qB07XuDcEbaiOvbqYMFZOCkhoQGY7k3hn2H7EPc7Gbr7vWS4z+Z
	WChAqKTgxvc0S/z0RmMQDyBS8yCo4SBgF1iAwl4fcn6qZNric844B/ZcAo5XvuWO3rEW4OE2lPt
	m9nhl4L2DUIFVbSaDe+BIjE23b7cqyg5V08WF4eqhZaUoD1U+ezry0TAENgA19GxCWDfRz6XVJH
	lxzeOXHbm6PkmYTns7g4xgAEumtPvWg+AbihnVRgK0OeKhu1bH6hRiM9jNFQcOzUYGFjAy+G5dw
	QAYHC6cuKLMDoGKDq2l9l9VUQJhIAxoCr9ownTMzjSBk=
X-Received: by 2002:a05:6000:25c4:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4e047fedd24mr537288f8f.27.1796755392817;
        Tue, 08 Dec 2026 10:43:12 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:12 -0800 (PST)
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
Subject: [PATCH 2/7] media: iris: send V4L2_EVENT_EOS only at the end of a drain
Date: Tue,  8 Dec 2026 18:42:48 +0000
Message-ID: <20261208184253.3579777-3-ramonjesusmiranda@gmail.com>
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

The driver queues V4L2_EVENT_EOS with every capture buffer that carries
V4L2_BUF_FLAG_LAST, also with the one that closes a source change (for
instance the one the firmware signals again after a flush). Nothing has
reached its end there: decoding resumes with V4L2_DEC_CMD_START.

Clients that take the event as the end of the stream stop right after a
seek: FFmpeg's v4l2m2m decoders return AVERROR_EOF, mpv reports 'video EOF
reached' 13 ms after the seek and Firefox jumps to the end of the video.

Send the event only when a drain is in progress.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org # 6.15
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 4 +++-
 drivers/media/platform/qcom/iris/iris_vb2.c    | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..c1b0384e740b 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -916,7 +916,9 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 		if (!v4l2_m2m_has_stopped(m2m_ctx)) {
 			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
 
-			v4l2_event_queue_fh(&inst->fh, &ev);
+			/* only a drain ends the stream, a source change does not */
+			if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+				v4l2_event_queue_fh(&inst->fh, &ev);
 			v4l2_m2m_mark_stopped(m2m_ctx);
 		}
 		inst->last_buffer_dequeued = true;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index f3be4cd35ad9..0b0ffb666878 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -325,7 +325,9 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vb2_set_plane_payload(vb2, 0, 0);
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
 			if (!v4l2_m2m_has_stopped(m2m_ctx)) {
-				v4l2_event_queue_fh(&inst->fh, &eos);
+				/* only a drain ends the stream */
+				if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+					v4l2_event_queue_fh(&inst->fh, &eos);
 				v4l2_m2m_mark_stopped(m2m_ctx);
 			}
 			inst->last_buffer_dequeued = true;
-- 
2.43.0

