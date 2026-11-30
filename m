Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011846;
	b=IDhHoSaQfrD8S1nWEggm9g4XlO/cEGWgAKMxogIEAs8wOG2UO2/JRWQzdSUpAS8k2i8v
	 IAXasYQG5xOqUsOsdH+TGHeMjtaB2vRXLpzfHnHLcL2jcscJVcG+d7MJUfDT7tq56plZo
	 XL1K8idwhGRjW91wJwFlumpj+9tLaD6hfx3TlgiK/LTvmLv6apTDvmttzjYEcVrHm+K4/
	 ZaoMCax40pgoGeNqq64SKdc3t8sPm4gqmwrC4pW8cYCfucmwCXL3KS2ln00ycxcqWPzgV
	 PQVLOoFFHzBwHJ+uUy5OB+CAjoZm9HsjsBUV4e1ClUWh6boT45XEr/ZZelPnBtoHMKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3hgexXXIxTOepM+dIQYPKez3yc1+ZJvsz//BflBDr/I=;
	b=ioJqrydbRo7A8DGmSv0yiWapxI1RSwoxI8I4WM6xH4NHfCOh5ecUgd1rC88Ms/88n2Yu
	 7n6xBNiZwVDl0LiUHhGmSZJ5PlzjmlwuVrjtdAehUWcTy5r0+EojzmlXg5FQ0NC20RQqU
	 gRLYdWu3Ph1fa/QftTntTg8DswWn0SB+xG2RypXODgpQ1ToeS8/OqqnMwjIi8CsnkYRod
	 CiFrQs9QH8kf27YlRdvjCyNLJLvM0ypim0HYp6oWy+0iazH4XWVd66EryocPyPl69a5yV
	 6smMLiMfz0H8kCDcuiqh6Xv6BEw4i3955ZYzBSRp+GFmGohOT5/NtSsn9yJPgCoiCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/ZifDss";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F99606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 04:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F99606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/ZifDss
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso16094319c88.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 20:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011845; x=1796616645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3hgexXXIxTOepM+dIQYPKez3yc1+ZJvsz//BflBDr/I=;
        b=C/ZifDss/sDgT11/A+9pRIe64CRBAZ7BjKepUae9u1Fmt/+nbtKPaHrLNP+M2wjvL/
         kg9aGbju/FWBI2ExtDDXz4tRgEppofX38GMUqTaDugYfFmTHDj53guv4LJckbIrbsjBA
         LC3v1tpYM3oGLxT8kmHXI0E8bCXVGlpZLpFWhr58Mrsa8wzVvY07MD34D+sbK3UNAC2y
         7iyy0hJok+apwAArdMdz0goBjyuKC+ZsTJXd76x4UpqD7n2zXJA6lV7ykfB2TuwJKhYF
         /7li7VGRhd/+uvcaOQPTUK8zfw31RbdLHK0MsoRmOYLdx1Z1U3bFdrVYYRMLL0i3sHr+
         /JBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011845; x=1796616645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hgexXXIxTOepM+dIQYPKez3yc1+ZJvsz//BflBDr/I=;
        b=m1ekHFr2Xixh95k89ZQ94wo9B9rxqm5AysLVvuIC/KS+0F4zzsj9d2aGZ5Mxzit8E9
         hYsjS/+q3y3AXOxpZ79/3YLhLqLB+tksNXL3bR3D00vS1146e9p78KXJ5aK7ndMldCPa
         m8PYPTso+MffTE1eoETQpzRUjjBXJliaQUZH9gWDuG8iQQMX3HhjNtoURw71Ta0GuOS7
         DCTKcl0nCniDvCmH+RPs4gltpRy0rAh5CWYVQlaiqxT+7Wi6U1CF3gs7YwRCcqMQZbdR
         GZJWjp1q0YIHJsmDDKe8vInUxl+FxnqNiupHly5Reo+QyHQakgs88bb22T8l0G8RYBxi
         gSFw==
X-Gm-Message-State: APuU4Z8HTuRm74DENXHgs6bgd5H9ybVCSjFn5bRiXUTh3q+O2i7fmA2W
	BsUgqHBHMXAt17qxrcmY6TpSUXAkBjqAqD4mIbkkAw0AVruvbL7GjARvDkZyzg==
X-Gm-Gg: AZFdTZeKnwUnrtP8EPASuhrWC/c0zEw8r5r5oflxbEj4VUcLk9x9InttJVeLpSYHkG+
	aPMusLvCUQFZGx6UGlxFV2m6D1by72LR51EzFrqT7RjTNqo1KvZfKJJxWbObrK5iM3WNga4Fao9
	ETgNBRntal+kKl+Sh98IFwZ9ladBMTfUu/0YcF/K7dhDTseZznrMdJ5RvkzgC9MUMLMJh3WvFjl
	lJpmd7udA5JUWlFWDi8AJGYzc8ZtWy81Dyipn8vjmqm8vTajg5YKyNp36P65skWAG6+g70CrtOz
	FzpQRIKXT5k605NEp413uWVSClISF6iAGSThhDNpB+at1PCr7fCR8AbE6tL7o7dj+YqktBeXttu
	AgCdpRYkx2oGfd0JLW/W6tSIJhun7S6CTAfDr0wnkskzp07Rrwc/wnBKDwBe7d6JE10459/K7JA
	cJlzq5JObihpawl6Iu0cnrDhIMicXN0S07Ei2srbW3Cx9Md9vvS3rVn0VA1OpnvLOfjoSJ+Bbjp
	MHrCKoF4X7IPR/NgXdbRxfMYROWvimbxnbv6/gT05pIb32B9sfutCv6FVKRIz3b0+dh1P0KeOI8
	WKYcGbPMd6NjzAGlxusugUVvw2oxKrsCjSgyzFHT21crzkekFFmtUwogyPL5RzqBUke7dNHQ35P
	yYw==
X-Received: by 2002:a05:701b:42c6:10b0:1ac:91b6:8dfd with SMTP id a92af1059eb24-1b55690919bmr35895658c88.31.1796011844573;
        Sun, 29 Nov 2026 20:10:44 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:c01a:8800:b3e7:6f39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm72255412c88.2.2026.11.29.20.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:10:44 -0800 (PST)
From: pg.radadia@gmail.com
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	Pragnesh Radadiya <pg.radadia@gmail.com>
Subject: [PATCH v2] media: cx25840: guard entity cleanup
Date: Mon, 30 Nov 2026 09:40:33 +0530
Message-ID: <20261130041033.13096-1-pg.radadia@gmail.com>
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

From: Pragnesh Radadiya <pg.radadia@gmail.com>

The media entity is initialized only when CONFIG_MEDIA_CONTROLLER is
enabled, but the probe error path and remove path always clean it up.
Guard both calls so the driver also builds without media-controller
support.

Tested:
- Build cx25840-core.o with CONFIG_MEDIA_CONTROLLER enabled and
  disabled on v7.3.3 and upstream HEAD.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222245

Signed-off-by: Pragnesh Radadiya <pg.radadia@gmail.com>
---
Changes in v2:
- Add a Link tag to the Bugzilla report.

 drivers/media/i2c/cx25840/cx25840-core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/i2c/cx25840/cx25840-core.c b/drivers/media/i2c/cx25840/cx25840-core.c
index 7066b2252..91794ec59 100644
--- a/drivers/media/i2c/cx25840/cx25840-core.c
+++ b/drivers/media/i2c/cx25840/cx25840-core.c
@@ -3961,7 +3961,9 @@ static int cx25840_probe(struct i2c_client *client)
 		int err = state->hdl.error;
 
 		v4l2_ctrl_handler_free(&state->hdl);
+#if defined(CONFIG_MEDIA_CONTROLLER)
 		media_entity_cleanup(&sd->entity);
+#endif
 		return err;
 	}
 	if (!is_cx2583x(state))
@@ -3986,7 +3988,9 @@ static void cx25840_remove(struct i2c_client *client)
 	cx25840_ir_remove(sd);
 	v4l2_device_unregister_subdev(sd);
 	v4l2_ctrl_handler_free(&state->hdl);
+#if defined(CONFIG_MEDIA_CONTROLLER)
 	media_entity_cleanup(&sd->entity);
+#endif
 }
 
 static const struct i2c_device_id cx25840_id[] = {
-- 
2.43.0

