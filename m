Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158624;
	b=ZSOl45jHYYLcGqtWamoDwey6uCJFQR1KI2PaG8dXSRx7K21qhmn2tolK8vt+VMMdSIgV
	 4BluHhUkvcG3F8OVr4LlUvoJ8VzFbnNNgjvZgYLeD8vXSlydn0x3A4YOcakeBp8Pi7ROP
	 3hxlRkktbxrWAAc+GpIEQkaSX//2EbqXE/XSlGEZyGjJsoIV50xZa5AVK827owlQcnfaf
	 0D9xozkifz+LCZgJ9fn1flyN8kCPF3mFv7enVYlkz74nI/WwB7Q/x0ZXV06O8kyEj1Q1X
	 Wzim4+0Gwb6xiMOzIQ5pBkIgv7pgg39jx0R3FDeioXoUB7X33O40DNRLfFWnlYNvu5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yj+FoiIJvfRAPJ9B/b+Ai/31jwfuYpb5sVYg50kg2tw=;
	b=5qhwFiN3coYfijtXOEbpBB3aXRQsJsBnWudQyGSn3nTGQ7uLHIpi5JAeugxDodCRzOHH
	 /bNegLgUwZAorWXJPk1wJgrEBvHSYBoLVsCRcyAj5Z8HzVZkOLm3z4EVW2TL8Wiv5wQ8n
	 +Tt+zeChUAI9wz4cbQmyh7QdnEUhiPQIyTW99O2vAzX0ThZ7G1MvbWCBVKWo3aeIp+A5m
	 AUFvWQvhr8FElUiBLluSBfAofivYr3AVdJ3Q/YwJwn/HtQi7f+k+D61RPNYYiH/MpspFt
	 ecVgjKtdPYoI+vsGw4wuwAyFxnsQKExDeo6IzIBrUOSRjnzdmcTkrwttHfPN5CLhK0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeNEWCyq;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A55F606A681
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 20:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A55F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeNEWCyq
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b563e5cbd0so1619602c88.0
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 12:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158624; x=1796763424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yj+FoiIJvfRAPJ9B/b+Ai/31jwfuYpb5sVYg50kg2tw=;
        b=WeNEWCyqR4fBbvWyhRhcIW14m+Ej9ZyQIoqkm0b02+LNhnpnZZ5cc4vSaPYYdDgvm+
         sXO1x/cTkGLbDcMo6gJR3sqj2G1IORx3+sBriw95Mh0kRfE/MLJ+8p6Jt6kinTVFKl8d
         O8vyR5vm065ieegJMH/NE8bNdDf7BVjCkQqKSZixCV3cPFocrStjBvzv3kVwKEFSgEHG
         nJFNy/zWcLAKjD/wm3Lg3eM92XW3tUbRsEpuqj3ujuYn71E3z0D+B/GpHDnPi28HW2M2
         C3xKJoTgTp0g+rIal0zys0ZZxHopmJ+4jcbU42QaOP950x6OEi+9jKYmIzye+nK2wZJw
         HjpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158624; x=1796763424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yj+FoiIJvfRAPJ9B/b+Ai/31jwfuYpb5sVYg50kg2tw=;
        b=b0ul5hXNvVZyGuITayIs0twzIP04rwR0pxL8Irw+tJKnN4VEEqDH68U8Hlc2iUiZVD
         jDdq3TSCP/CQMDP7/cQDZkUhNgByrTydMRjD40Cgw9+F5iwL9EYDO5vt7R4Q08npNXoC
         BCl9FAHI4KHhNlfHgl10TsTIHbjh/4YgIZLRiGRhe95F5xw1ua7seO9smUCkYm7ad1wU
         MKAOyqNTOPtqio5RbyW/6hnTveU6T5IzVa2QQuQRXxFyPtF3liRvLjNJLe6FoSX24qhm
         TCpMchKdVhuujErrbRHTyKByhzPkZLPDiSYRKJxbAv+8ew+OyBc0uLDQG8UmsoGMN+L2
         ubEw==
X-Forwarded-Encrypted: i=1; AL+hErHRK0Hz1bk05BSS/BxYBKZbRNnL0KzD/SFyodNVQw2yQ5D7Tuik5uirxdN1nVspVvQfJ0BFdH4H6OW4Sw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ktYiTZo/ur8lfAbTc2bQKpnaAlIYxemrwQTKuCn6gXG8/LIy1
	BDzoWtSFNp2QOQA4swCUexY1nNHJ24BsCGo6zvk9n7mV4fuHj7AgCgAs
X-Gm-Gg: AZFdTZcTo9/VbEfQiIuCLjw6Q2dwA/oIDXFFAIuL6FxNF9BuUNKbzTYEGdGRWZrDDVK
	vzL8GNRHST6FFkItkLV+bTG2QDJyXGt93s1EDkoF8zFMuKNdkSNGI+DgaoLE+4XrsbwPzjZHIH/
	K7I2dF5OsLCPQzMxXcZY489wtlj0WCmIlz+Kafbo8lo9jBd7cZTs1cQEd0WQnIdbGXrtFO71lnb
	a60VdO3S9g5EadwsZVysRKq65puLKUejJ8W8pC5uhyGbz6e30KzjNyFEUQHGtONVKvaKECggDiN
	KoCEB3HG0PXExMTP6pcP68bK8BqirQpGTLlzxYdpUzQ7snYI4T+y6rTEIATg8BN87/HnYBvulcV
	Gv/NuwoNU+W4ThoSlOVXpeAmfbEI2DxApB9SHM62hFTvYIGYGihSNKB453AfG6leCRNqI3+0ogf
	B9vZrtDvVk0FoiQ9DEd8kY9funS7sh0hOb2CtdE4VokTwu7yebuGW3SXEw+KSXi3l6/u07McoH7
	vH/OT1EVWWOX2wBR99kyxq1Yz+uq3oxOaOZeNahcDjrC/LJ+OfESR7tdFIUnkzutJa4gKsxjgz0
	fKZWnymeywPCAdoMMxtNss0I2wzRD3DCCYZIQqnjgw1t1jnADdQCwklKY7NaBRF6r4URp+Dn18p
	SwJgPnosm+uBR88LXFeaCW8eUsnYNShFJjgRbD0Fx0w==
X-Received: by 2002:a05:7022:3f0d:b0:1b5:3aca:8116 with SMTP id a92af1059eb24-1b55690bcfemr35420101c88.33.1796158623553;
        Tue, 01 Dec 2026 12:57:03 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm103208079c88.6.2026.12.01.12.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:57:03 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: vikash.garodia@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	mchehab@kernel.org,
	hverkuil@kernel.org,
	stefan.schmidt@linaro.org,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Subject: [PATCH v3 2/3] media: iris: check the packet size after reading from shared memory
Date: Tue,  1 Dec 2026 20:56:41 +0000
Message-ID: <20261201205642.32436-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201205642.32436-1-dennylin0707@gmail.com>
References: <20261201205642.32436-1-dennylin0707@gmail.com>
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

iris_hfi_queue_read() takes the size of a packet from the first word of
the packet in the shared queue and then copies that many bytes, including
that word, out of the queue. The firmware can change the word in between,
so the size field of the copy can be larger than what was copied. The
gen1 response handlers use that field as the length of the packet, for
example to walk the buffer requirements in
iris_hfi_gen1_session_property_info().

venus got the same check in commit 49befc830daa ("media: venus: Add a
check for packet size after reading from shared memory"). Compare the
size field of the copy with the size that was used for the copy and fail
the read if they differ.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_hfi_queue.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.c b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
index 12a7fd0982c5..55711f332a50 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
@@ -95,6 +95,8 @@ static int iris_hfi_queue_read(struct iris_iface_q_info *qinfo, void *packet)
 			       qinfo->kernel_vaddr, residue);
 			new_read_idx = residue;
 		}
+		if (*(u32 *)packet != packet_size)
+			return -EINVAL;
 	} else {
 		new_read_idx = write_idx;
 		ret = -EBADMSG;
-- 
2.43.0

