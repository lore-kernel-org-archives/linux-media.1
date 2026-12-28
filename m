Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477252;
	b=xTIL6SGTNiP2aFzZmDmPc+MWWdbGOA4uG5DGRO+NzSTm3d6pZba+kda6/zRukzEq+3Vl
	 CqqRqiNwI/dm/g99d1I+8cZ5sh1IoMYXkxBa93qsXoIG/mflVHqiGdDy0vACtU0Le3EH6
	 DfDNtjQkOJwAtTxzHTkaFSQeeRf27HGH4n+1qvvnrVW27OceRn2AK0pzE/UEliVVm2kkE
	 N6WuJHhe5/9DGdLluW1YM8hMTUJRm7gaA2Z/aPSuh43eVl9VLbvKs/IjcNWu69ii40JTW
	 ZrKm1ktqtKWCJUSVUWJrv/WMGIZJkyrfBx/oq4vkrUtjuKY3w3BddCFN3W7JIUu2Umw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:Received:From:
	 X-Google-Nh-Sender:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Z/PfGo9Og6UCLWnjXUm+vxYMOEEJCUuNK21ud3j3VBU=;
	b=pmRXX2+US5IJJtSFnGNzBIVjXURw/prIGk/9xaejPPHADgBcd8pV26CJPmRGcZ67tZrb
	 gcl0DZ7M79YUT3cyUoS+xBB5vGJYYVzxI/DnswZRNZGzRAWUhNmJVBoT9p/XyqDXYYWUQ
	 MKXlKxpmhaUaC4b5SRxdPiZQiYY9G4/CqoI7ILpEfVPJoM3GxOR6r0YWLmVRVij6ZDe6Z
	 Zvjg6ZrXp2r1cacPGIQMv/ZkghIPz1ayThet1R6hBmV9XBY79MVrZREdc4Jk1keJfFAjv
	 APGwYGSu59RX77hCx8Kuws4Y8TUndi/aVxBDWl4M/11tGdTSwtdJDugjuxiXvimp8qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHGn4a0Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED2C606A335
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 17:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED2C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHGn4a0Y
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9528b562a48so651000585a.1
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 09:00:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477251; cv=none;
        d=google.com; s=arc-20260327;
        b=d1HZJz384hb9qi/a57Z38mNlW5bp1n1kQh3IC5CuzzOpqH9hSXDJmynbPRfzGjrEBZ
         AD5x4eN/g8TMiZjk6pY44KOYI7jDJbCU9jPXprNXcfzQqp79aiOl3t7no6HqMGcjYl1z
         QpMlL8o6suNcErJFfgV1msDUkg0jSROr4nNxxuqZOQmiuNE7/g3U01e/2XQ4vLy0d/eR
         JH1spfn9g0MgRLsMM6U0Novxm6H6Iqp4EbqhsjEar/3Eb1q8VZ84E/D/6AFNm6iQHe+8
         iLJsRG9cnaDciNSrp59a1ocwbIhyP8kG8PToKbYS++nB6UK9ctsbN3U3fneDeJUV8eBA
         GJjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Z/PfGo9Og6UCLWnjXUm+vxYMOEEJCUuNK21ud3j3VBU=;
        fh=DU4I8MiVF8dpzM1CxzjxBhh4nC1/JuVIRcwmaLuhido=;
        b=FDo8/Ku5V5tfjvkFefP+85Gwpzq08rZ/909Ts4XiE28Sq3sBlGzthkPJA6dZ0qgEds
         Vn32HKKC+Z51Cvim1x/q5cAU9LpNdhZwNICoIQ73rKtivINCENNFrtI2UZnPMyqXzgY6
         9kOc3bNSrC0L8L+gijKWVaxubg5CoUskvhh059zfaG2I8VwX1QtjdIegm2XFsMZY7TFd
         AVrI8JRoDwb+ByoaLstgwSsjmou+7pQO+//hsB0tLOepdqftgWam3jLT/1WGVIW1xG++
         GUcVgwlmpx2I05QH9qmL45wEf49gEw3AhGOdj36c3DoBls1uCoaOUW2olEdEp1+9Ex1G
         TvEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477251; x=1799082051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z/PfGo9Og6UCLWnjXUm+vxYMOEEJCUuNK21ud3j3VBU=;
        b=WHGn4a0YmEu3I/k9dW7RkY3GaT3mKZGUbjiJdY4vlQpq0VjovCUpb/hGAXkthFai8b
         UAqar9ocVwC2XfE0mh4XP69XyAx4WSWE/4bmKvy117FM/r9IuyJJiAKtvZ3fEDVyO1hy
         XwqfFkbNqp9UeUuDG2grNd6A4rtuZmMJ+YkRj0kWd8Hy6jTrtPYZe92LvdOAuSldyfVI
         cXou+w6ZH31Evp3bAgpTyvxJTbPy/VlrQAxjvHqkNTjUAaMc8tZMNM1Z6/gTeUByicU2
         NpInjPDcM2Jf5GocLVD1/nULAesN6IK6npBGAEsLv9u99jEDsGNxMaxMJqMoo1sFF1lg
         KHeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477251; x=1799082051;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z/PfGo9Og6UCLWnjXUm+vxYMOEEJCUuNK21ud3j3VBU=;
        b=u4AyLHrR0Y/Upqx/gh7Eg8p+wm5dka+2q+4OVO0RcmuuDfHKqQGBKgw7dIM3lhrewn
         tYDkPBhTftp7yCK26GsnDnvkihQ/GAU/7ScZnpXEJ+mU+NBdz79Aitr+npl6UyeWbWtt
         S/aeAhMCFH3l754W/L4dp8ZqixJonRlHCymiGlTvtAdkoAopJ0fmS6qyX6oRhqOymreI
         Ji+fVB92tkKcKvHhgk0v8fFbrd9eW5JroGdm6A96lO826XQn2tg+dfy9HdhiIH03f7A7
         lkIR/m257yrVrdxDae6z0Jcllwi3H6xnQ/eabBQ+RaQR/62gZdS9BjDhowOJPg5I9qOd
         z5Cg==
X-Forwarded-Encrypted: i=1; AL+hErEftFwTxZfPNlh7wkjBQVsclfxeCgLf919QrlkCrgMVD4ZE1WzH3246plvhsy90KQ4FOV0RfuW3no1qOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7P8yGUhKR0T+jjF2aboo8gWcrGIcRozNE59Ync/C88Kx/QlSh
	TrDx1VnNCg0iJJOJcobQcYIb9Rv8g8vP+imDG3JmTHvGkOHXANIzi2NbYoB4mxS88+AOdpTRaCg
	tme9SgyqDCuG2hgF0OwmY4gk3M/PlyYw=
X-Gm-Gg: AZFdTZd+TTngJACECtEwRlr//0jHyJFQdYr5WT7ZnJVQaCNcOt6B61chofT7MSeN5jM
	rRrv/BSN4Z+A/8dxKMfCus53K3bZQOs7HWZwBtx1NmG/mtjRrG2qyx2xRe7JPl075nQamkUofSY
	9c4enUcV04wrtymDCe2er1ijjPG3LD1sZH6Sw519/fQrdAJ/quT1G8rA4Q7Og8zV5yrbaNU2ESn
	B3rYjSMss52fjK9veq/x3KfNZ6BG5jlo6WwSUW+QjqneZo4qQseBV1zMdKlcO8JKUJcBqVSfiVF
	65tLCivC4lbAqS+iHQBJGBCDCXFW94goOBXiC5nILW9jMcV67t+2htkKjeYUvv1Ut165zUOkG8W
	ns0oYg1fZRXRubM/aiDJIGRZh9+bvmTXWAEQU1ExnWqAbRSuWxq/hRqOnOg==
X-Received: by 2002:a05:620a:318a:b0:94b:c678:2882 with SMTP id
 af79cd13be357-9562c5d1e65mr3574861185a.73.1798477251134; Mon, 28 Dec 2026
 09:00:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:00:50 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:01 -0500
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:44:22 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:12 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:19:13 -0500
From: Jiawen Liu <liu1298662399@gmail.com>
X-Google-Nh-Sender: AW_J_Ur7__6u4oOmYHh3nzNMD4fnNzDZD0tY3CJv2XHIAgvPqSUl4i7E9wBHJJILeW3gGBhwSfErWinYFOnvZ5kuLtNdKMPhtC7noB441I5KhfVQ_7FgYV5yBmZwX7AlG9TTmZRfZlogvPTyD14BusHEc8CwC7S9gXMoUgac78dS33PzBklJPaWNBG91Vzm8FGfgoRTeMXFt6UNz8jKOAAngfJ-NRDsq70dj9IUnldclA4lqit1eA-4IAXvuZFHslwhw2w
Date: Mon, 28 Dec 2026 12:00:50 -0500
X-Gm-Features: Aa3M54qOobp2fPBc_phLfp2noaYau2XsG0L3DkGrlz6IrU3O0TmtUQCLEqcI5wI
Message-ID: <nh-6927f715-bf89-41db-b141-1bc0ae82a919@google.com>
Subject: [PATCH 6.1.y] media: cec: disable delayed work before freeing an
 interrupted transmit
To: stable@vger.kernel.org
Cc: hverkuil@kernel.org, biren pandya <birenpandya@gmail.com>, dickson.wu@certik.com, 
	linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Biren Pandya <birenpandya@gmail.com>

[ Upstream commit 0fbd5c2327020858c45b2d1c65775d64cdeca523 ]

cec_transmit_msg_fh() drops adap->lock to wait for a blocking transmit in
wait_for_completion_killable(). If that wait is interrupted by a signal,
cancel_delayed_work_sync() can run before the CEC kthread arms the reply
timeout via schedule_delayed_work(&data->work) in cec_transmit_done_ts().
The work is then armed after the cancel, and the data is freed with its
delayed_work still pending:

  ODEBUG: free active (active state 0) object: ... hint: cec_wait_timeout

Use disable_delayed_work_sync(): it cancels the work and disables it, so
the later schedule_delayed_work() becomes a no-op and the work cannot be
re-armed. The data is freed right after, so it need not be re-enabled.

Fixes: 490d84f6d73c ("media: cec: forgot to cancel delayed work")
Reported-by: syzbot+051024d603432b4ab395@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=051024d603432b4ab395
Suggested-by: Hillf Danton <hdanton@sina.com>
Cc: stable@vger.kernel.org
Signed-off-by: Biren Pandya <birenpandya@gmail.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
[ adapted to 6.6.y: detach blocked transmit before draining timeout ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
[ jiawen: 6.1 lacks disable_delayed_work_sync(); use the 6.6.y
  detach-and-drain backport from commit 37c32a91cd09. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.1 QEMU test exercised the interrupted CEC
transmit timeout lifecycle before and after this change.

 drivers/media/cec/core/cec-adap.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/media/cec/core/cec-adap.c
b/drivers/media/cec/core/cec-adap.c
index dbaa2b8e5f2c..75ddfe86e36c 100644
--- a/drivers/media/cec/core/cec-adap.c
+++ b/drivers/media/cec/core/cec-adap.c
@@ -919,7 +919,6 @@ int cec_transmit_msg_fh(struct cec_adapter *adap,
struct cec_msg *msg,
 	 */
 	mutex_unlock(&adap->lock);
 	err = wait_for_completion_killable(&data->c);
-	cancel_delayed_work_sync(&data->work);
 	mutex_lock(&adap->lock);

 	if (err)
@@ -936,9 +935,12 @@ int cec_transmit_msg_fh(struct cec_adapter *adap,
struct cec_msg *msg,
 	/* The transmit completed (possibly with an error) */
 	*msg = data->msg;
 	if (WARN_ON(!list_empty(&data->list)))
-		list_del(&data->list);
+		list_del_init(&data->list);
 	if (WARN_ON(!list_empty(&data->xfer_list)))
-		list_del(&data->xfer_list);
+		list_del_init(&data->xfer_list);
+	mutex_unlock(&adap->lock);
+	cancel_delayed_work_sync(&data->work);
+	mutex_lock(&adap->lock);
 	kfree(data);
 	return 0;
 }
@@ -1208,7 +1210,7 @@ void cec_received_msg_ts(struct cec_adapter *adap,
 			list_del_init(&data->list);

 			/* Cancel the pending timeout work */
-			if (!cancel_delayed_work(&data->work)) {
+			if (!cancel_delayed_work(&data->work) && !data->blocking) {
 				mutex_unlock(&adap->lock);
 				cancel_delayed_work_sync(&data->work);
 				mutex_lock(&adap->lock);
