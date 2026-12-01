Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158623;
	b=jgV6L+XbmAwRYd0/4A/oTkJdWnyidCM8VIP8PHPNqN2cVnie8vSW7XXb0qncDrtUroyz
	 kiEiVd4UVXpN/51b9fkOtdqzbBKF7z61IMJTsBRx5eCxM1NWcn10H1xz6pVq3S5PrQq5b
	 FAg49fXO0P+K1yicsDCYdHCI7B+Ki/OwhYVi0VQxWHks5MfD/iI6UkcSuHJMfYqKfxx0Q
	 fM3Ot3sbQx5BuBjIwU5s/xB2nNrXnGNimukyGas90TP22Dv9uCA2SE0ZyYwHvxUzQadCX
	 J0Q68n7bAgcA95PGUQWQmrgD6/mI0CWJPCjsEVC/L96+RJ54b+fjocOfvAzuzvX8jJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
	b=uF/wj2GhpjoyVQ/bTb8QAtnnutWFDlDzQmxOoy/v6KLgl71OAscUpcIJrPcwLr+T/8G8
	 Ho/PHVXuDOlsKneBS2l0BFY8m8zplT0YKYGxRdPMYFWoxpo/hAKiVczOPTqrbReeGQO8w
	 2a0JyRfD1MBgg3BqH6TiG0+vv8gJK0/xzd+6HeT3e6VPsysZTRiJLEOrs3wSzkH74MdED
	 Kjo3NUxq2/0T2jam8ZyJ/GsNS6Avh+9q066v1OWsoGltK4qCRNkGgOzRk4mYD4JbGcERm
	 YirB2rAs21O7VPVB/OxU5v63c7tPPfEFg6xOOVWFWr3LqdBfzxe80JE97Nyu/XGjPIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3krEvu;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF969606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF969606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3krEvu
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso10442191eec.0
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 12:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158622; x=1796763422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
        b=Yk3krEvum1LIEVeLVzVksE/JvlK7OCJ2mqhtEe2uHVnJwE4jOuRWRW673C3UgpDcDs
         hb9/Pdwzwun0VPKy2Y4s/bjfJqHHxFMIqwaRjGDTu7+YJSFCw7IUCCn3v8lmy2hI9C5b
         UP0bSQsFsZ8gPq4yMDO/ireUI7U657LQDDpxzn4YiRuZU6eRTZLlaXyTMe3QhjJslE/n
         HR4tQK06ZhcZx9QXNTfkddEFXWp4Tbb6bB8sNoZ+gkp9ndfFN3fmBknGwS5q+k2GyMgM
         2YiQd1CZ2un9AQcMLuFjtP+IkZzwaSZ3YisJ5ivIo3Cs6TXlo4vR4YpTOO047C2ndwZP
         ASQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158622; x=1796763422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
        b=ppawcedKjCfvSt7x05bY1uD90lpO9Vh391SBaa84Pb8E+jJ7686nI9+W8NUDf3xAkv
         S0Lox7l80S6vV0+FGWGWDF2rFW2R/o9zeI2V2o/wxrg6zA0E0WoLTAmMq9dMXYgDTcTo
         h0mMF21f1jDF3OarJgQHoZI6FOERtuSe1Hu2QoUOHLNGF2+F5jJTKSzHLCqu3pfBJEsU
         P1JLSNhnaV7TklSr+sFatrv3sTn4Co4WJt3ST+LVZIuj277N2gIadxqF1MTNdjiUr2Gg
         FrRcvvtXYC8i9J7ICb5XchBBJNeWaP49jtQhGkFvwgtclnQyTF3z0WHzDG+IKfH4I8tp
         2LeA==
X-Forwarded-Encrypted: i=1; AL+hErHYr+hK8xHmuyI62CZ6xL4KlA8mc1W79L5mqrmxHraFwII+E1/Y0chaHmw1WbxjABVGhW/eIpSHDqLGhQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NfRXx9kXZCk4Dcgx4RTXVKMmY28wkKrnriaCW99Rp4qQS4DQx
	aNF0B9l0DzX/VIdrussMJ7HXpbgCQ82tnwZKw/haZP9LnBHwrRTGfTCo
X-Gm-Gg: AZFdTZfTfLi+9mlNGpIob+J4G934rIH4x5MUO4OALAU4wUeiWaG/6dioyYCZWhHLE8o
	jJsJhmSaIs/NNSYcBlP83XlLqL9LOOzMj6v1xxEiHd3i9j35S/682npkU0FNaQahBXL5/a76Mo4
	U9+rYdoCKhlYSYtY53Sq8q8DnTOobFcKG/XkyLUvKvsFkpTr7ZOj8wMT5fNRKxUVasiNBz960ZF
	4YIUapR/Vu/SyOGrGVon28PK+VNMldQ5Dq8t78xBN6NyI2kFXOHyEynek+qAkG6zvpYPztOmqTH
	VlSEDlaKb3b3T0oPIZg3g8ITxSvoAIS7eI3BK5fG2BokJx9LYC07MJOC4A8Tbb5cwkN76qNS0MO
	h0QG2NIeyj5jpvNBW3HgqnkqvP5nhu4A9v7/JzzeeMe/hQebU+XIiMNLeh9jLaW4MElZLenI1w8
	0dXIug/C2sEwDr0HEukUv0O+qmdrlWWTxFsIM/R328alKuTFwhT8qwpj6Nk0MG+MFbF9a2WP1Sc
	DwjM1RgpacDgpIQ4TL/QQBOfQCA/J/0oylkP11pYaETZ4qDhUpArwxP1QikfKRs/XT4/G0xF72U
	w4Xi2lH2/r5CE9RfY0pHD/jxmMfkOtnwBY5yl0anLeR/b44amCkGDLFZieBQ2An3XD0NNUD5K7A
	227EKHZEVF7ys7NE+fKSYeFQ+nh3Trk/7AEKUHB5zUU4=
X-Received: by 2002:a05:7022:f509:b0:1b3:ad88:b9c5 with SMTP id a92af1059eb24-1b5568b7e07mr38739107c88.24.1796158621706;
        Tue, 01 Dec 2026 12:57:01 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm103208079c88.6.2026.12.01.12.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:57:01 -0800 (PST)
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
	dennylin0707@gmail.com
Subject: [PATCH v3 0/3] media: iris: add missing packet size checks
Date: Tue,  1 Dec 2026 20:56:39 +0000
Message-ID: <20261201205642.32436-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

venus got two fixes in May 2025 for packets that the firmware sends
through the shared queues:

  49befc830daa ("media: venus: Add a check for packet size after reading from shared memory")
  06d6770ff0d8 ("media: venus: Fix OOB read due to missing payload bound check")

The iris gen1 code has the same logic and has neither of them.

Patch 1 rejects a packet size that is smaller than the size field itself.
Patch 2 makes sure that the size field of a packet did not change while
the packet was copied out of the shared queue. Patch 3 uses that size to
bound the walk over the properties of a sequence change event.

Changes in v3:
- Patch 3: end the walk at a property type that is not known instead of
  reading its payload as the next property type (Bryan)
- Pick up Reviewed-by tags
- Link to v2: https://lore.kernel.org/r/20261126212904.27207-1-dennylin0707@gmail.com

Changes in v2:
- Add patch 1. A packet size of 1 to 3 was accepted, so the check in
  patch 2 could compare bytes that were not copied (Konrad)
- Link to v1: https://lore.kernel.org/r/20261117204946.21359-1-dennylin0707@gmail.com

Hungyu Lin (3):
  media: iris: reject packets that are smaller than the size field
  media: iris: check the packet size after reading from shared memory
  media: iris: fix out-of-bounds read in gen1 sequence change event

 .../qcom/iris/iris_hfi_gen1_response.c        | 75 ++++++++++++++-----
 .../media/platform/qcom/iris/iris_hfi_queue.c |  4 +-
 2 files changed, 58 insertions(+), 21 deletions(-)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

