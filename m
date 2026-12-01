Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158624;
	b=gwPiT5WUNegsTh+T6+6hdwR2ZAUvatHXt7yKK6wIe4+Q/DMYaeDYrohz48StPy2VCAlc
	 sP0NTgEYE2AZDua4SE9S4jr2MitM5M0XnoHmy5x8R1Upo5ze5yNuzqM6qFANZIGealPFd
	 It8SWOfvFOiEd1tRvkJpgGKKTk7Dld+vR5GGfRQzlQbrqVcOHmGcOvvD8ChI+FLQLObhj
	 23VSt1pWsmnD9ohbeTdIJ1csFQ9xrdB1P0dJetuheMI/gxAUpBXHSSHJNg+H4OSbNPYgi
	 e4eWxB7HXOI2hFdjke5ILDTvCSiak6mb1jvH5x3BkmGFsih5MHu8auv7MrwsEATmaOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rH6wBu1gy/DKvyPFN7UFjjM+fwCl3BThsj7JvRwOfN0=;
	b=3lXPg0fntlt2PRouxiLHSPHhFCBlZZFA3ZkVk5lCRphKq0X6Y0HmIO5YKNsDWfZiDbQT
	 29iRv7WgsI75jzLgeTs1RHs9bkdtwzk7OXJFvx0psWy3zWxP+keRZ4CRQsI+oZzdCaQ0p
	 6v9EphKROxHazl+ih9YGHe0gOurV5D/DxYUTeK2PGbPYol4xrW+OCFZikeE585Cvg5gL0
	 Wg/tiUYW1ilEQrfOTkOW3ZWXDTysSLF1kIig8ulKBnNi6lnSBLcQ5Wg4TJoMEl0kGSrIj
	 DCXW1Ypr0aquk4UY8m8Si66DIgxL3yo1knrYmvijFKUunHWkoraKIZeAxh90wL0q9YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMxH2c3W;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C072F606A32D
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 20:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C072F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMxH2c3W
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1f4d19so3160634eec.0
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 12:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158623; x=1796763423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rH6wBu1gy/DKvyPFN7UFjjM+fwCl3BThsj7JvRwOfN0=;
        b=BMxH2c3W5V9osxprBXXRAooyJpTc+7V60au1zl6X6DZ+RSTQjw221VPCE/4rWyqZux
         uZAEf6zeMHaeA64A6Y9d8CaFehRaOrF4ufzjZwM9vIZsG0PNBu3s4t2v2VhlDUykbKA6
         fLZu4F1NwF9QGOy+gJRUI7HZz7pTP1YCRXfEq5z9zCoBNzRdr+eWKJgx4SVZRFPFyHPv
         qp/3joQwe8RC6RiFIvef0DN/ymgLnUwZMvG+G/5Np5YZ6GwyUyVUo3SJZjXB5+/sz+Jg
         Y7WZmcnupL2KgP2UX8bQCbjbS2+MNZbLtzTur01PdBhpUmqPcacaGQJp4kx8JcfFhHhH
         mKYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158623; x=1796763423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rH6wBu1gy/DKvyPFN7UFjjM+fwCl3BThsj7JvRwOfN0=;
        b=DmZQ+sNSVUScvkur6Dq7GRqfPJYe+0AnNNQNpb6vQCszYVMWqg6zqteGOeMshEoFMG
         9xznXnGIuKZgMOckmljicpxyT7y7mUIcpetqsEvVvewbJ697zNRiRriLWtfxDuTwroAK
         LTZKr4Sa5iDDSunxprbDVdn46T1IwBNpr+tYGaBA8HXfj3WXjfD7ryReaZda2Cv21C7I
         RzmCoYeNoQdh0IN+hwCLemY2YnNAX8p6WiaeCATkoCPkoKUtjkC+dy3HhaFCCRS7XCfO
         go+XjSQRUcT/uxmT/v6JIZftLF7jd8QLEvJsbYLMD+HqaX4q+qgaHGeJVJ90mUVthqVf
         Xb3Q==
X-Forwarded-Encrypted: i=1; AL+hErE+oHgd0ndoIZ6Qt+zDVk7HazH879dsozuNClnKSYaNLsjPBtztZZJQE76MZJr7ZL7RYPgGsU46UXrnJA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VlObBDsFNDUwIaTOZ30EP2ZULl5tQwuLR44nqgKSaSHdMp+b8
	nY+KIVkiP+4AW7iC/LlKLNt6xx8cTBeKgKI3YJIbemq6y1kdP1s8sMAI
X-Gm-Gg: AZFdTZepqJK7Z9vHoYYknt+plpbhW7iL/cIHiMr6Ue8ITsoWnbUeMl0QE6HTCIQ9byV
	wYZTGLG1jAdrXhbjjXNN6pyqgIVd5nxjJYwcCZ1EoaCKNrmjH7jwCfLUJ7/V9PRoJFL3cKWbjC5
	8cxqYhMMzWgnY1i8gpksrFaRNMh7iWCZrqIhBXtTDUHlBMeQNkXqBJ2Ry17EIAmzq9y09ArOutu
	OANnsmIZ1TWdrU+KosshXhCi3/0IzQ0p5rxrEVH6/k2n+uxbccBlOd3sHQm8fmd8wAmlkoeT64y
	GTGzvB1PGw8zIJJk6Xx6tsTskyd2SUXyfPUBx6HWsKsT85AhGE53ZPNL4SIxNfSoX/WGpVRSeX4
	p/bROs4AkEO5qzBRAKenwSJPIuH4jgOrFeOd/T2EF+R1FKDLqVneTY4+LlZ6XxgzkociFivGb1X
	vGP/hbFpD1vy/5A8lW2x7rXg5gpRSIctWeEF/BR7hy23UdkpYA3Bx51cyPDmMP0+A+qDkblRjKq
	TZMibFHelUovkG4i/UAusTrXFWUR73npiujQbs6sJGOAL/YzEhkjmd5Zx9ZWN8mopU+47HNNosV
	PCa0AHsWyRRV4tLw5QATDR1piIJ73Ori9VrwNu5p8gtHi7QTvVn4paaDogDqiyugxNKxbQTnITb
	/bxWVJ9lkvhyFXKKjo1YVeC4ydLAeXr3R3SM7xtjdFw==
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr29015928c88.2.1796158622689;
        Tue, 01 Dec 2026 12:57:02 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm103208079c88.6.2026.12.01.12.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:57:02 -0800 (PST)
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
Subject: [PATCH v3 1/3] media: iris: reject packets that are smaller than the size field
Date: Tue,  1 Dec 2026 20:56:40 +0000
Message-ID: <20261201205642.32436-2-dennylin0707@gmail.com>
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

iris_hfi_queue_read() only rejects a packet size of zero. For a size of
1 to 3 it copies less than the size field, returns success and leaves
the read index where it was, because the index counts 32-bit words. The
gen1 response handler drops such a packet and reads the queue again, so
it gets the same entry again and again and the interrupt thread does not
return.

venus_read_queue() converts the size to words before it checks it for
zero. Reject a size that is smaller than one word here as well.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_hfi_queue.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.c b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
index bf6db23b53e2..12a7fd0982c5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
@@ -81,7 +81,7 @@ static int iris_hfi_queue_read(struct iris_iface_q_info *qinfo, void *packet)
 		return -ENODATA;
 
 	packet_size = *read_ptr;
-	if (!packet_size)
+	if (packet_size < sizeof(u32))
 		return -EINVAL;
 
 	new_read_idx = read_idx + packet_size;
-- 
2.43.0

