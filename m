Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790601;
	b=wJZcfZH2pBa+f2m9G8CCDJca4NLaoKMTr8Onc4rTjT4aBfjGfH0H8bn371SlbCfdtw4Z
	 8ljIa54zwDh9Cdtpw12tKCToPENW0gLcTgTmOFwaQCEjgvRbn2f8pHrBvCYbSLCus2xci
	 3ssjOkU5FfNY4CNg1g52rA2uYqVroBrI/T747K879AzloA68baawLAN6qhrbvVfq+DgkT
	 LjIQgXacclvsLUHqV+9PxLKgfxFWT5L5euloFR/OJc98CO8vTL8sf6VrBYTYRXknuLdyE
	 x2P8BV+aUlLfygqtUvW4ewxm3nXIvtrWqQMB5r2uKmWzsT8OV5YSslYSbNHmqf+hChw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I1EZEp+7jyCtBehmTHhQ36jcyOjOVgvffFNAxI02ZCU=;
	b=nFrcte+JCDAonpiiERuq/OB+A+HWDH4bacQ8VvO2+kWKfMcN8vT12iv15dYC7Xn8yuIP
	 JFr8eCnIzeC3B69QOR35FpJbmzc6wE3lDZ1pl1wF3hFAGYUqPkQaFaQDW77t6xeW1ZK6v
	 tiBdjTPBwxRJvs4Sv46F/2JpC2IrJMR5qXHNGnL17Kn0uqxhGwAbEolSa4Vc9OVoTxw4L
	 tGoH9yYVarpFr8e4WS3fXLaSBko8Ez9Tuu/yzpOlgtvMIV4aGS2cEnC5JOTY5U2iMmeVE
	 APPzBUzfoLXZLLJYpnB07Q38dG4utLLvljZKZ7VU7Cvs1ZKChziQOe5IAbok0FiwqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h1eq/C4l";
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46285606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 08:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46285606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1eq/C4l
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3cf6c1f7a67so5546691fa.3
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 00:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790599; x=1799395399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1EZEp+7jyCtBehmTHhQ36jcyOjOVgvffFNAxI02ZCU=;
        b=h1eq/C4lp0rJ5bIIaHGjs8lX+lnmsAKpWlNRFtvCm7RAw5DKp781n5qMyIl7f7BUQe
         yVeU/i6g6j79ZusHFnL83aBQ4JzHTARkTqZSq+f95VGjWAWsnowPYaERadNA0WRn+Yx1
         xy/T7yKQtrH8YV0SeE9WBqPx3xFDfxgliVpbKGOo1Ilq+TF1Fhi5X1LJYZHp4g+eQuL+
         0Iik+MgZKtX4k99nmgydGe1NTOAnawAI1btZIgG2+yDEJXnVTNVoqNQbt3DPnKxFRQkC
         MU3Vd+15rw6OBBiRDcHZztood+36GWtbj+LD64kMaMHBrkfB7qfZ03pgxUIlzFbWZG8C
         SSXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790599; x=1799395399;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1EZEp+7jyCtBehmTHhQ36jcyOjOVgvffFNAxI02ZCU=;
        b=s9MgJvjDNpLfppZxwHWITQpK4Y2sbn4qafT453d7x3NLyzAuASMP3Uhy2LyE5pzsBd
         6D+dKe5flAgthhH3Z+ycXaTB8JWPCoahWu3PbsIowQefOxOV09ZP7GbKfjGgUBKzvpTs
         i4gnK7tYiPeMT69AZUHZ77xNZgrtvgi7SczEfucdLoJK6jSQ5yqZT8yIfEGBGA+Ke39K
         OKkNjw5l5CzCJspvVwbyCO3xruTSPxhBUk6Eb+Pmxjtva96eKT5z9MIrcaXnLkKE+l35
         ZbiMhDdzcNh4MULnB3V5smN6OTfU74/roh8Q0Oku0Jem3sorJSzzcbMNl2dmZaGyS/v2
         QNxQ==
X-Forwarded-Encrypted: i=1; AL+hErGJR0bmCS8cFGOBXyQLzx4u/OiWp2OX1zCXqF6saMInzjktYD7DjQdNKBaowdFB+kQPs1oDnhn9sETLKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQP8Bc5ZKpbmVUW7IzQy3t4d1EkRXXkd2uR4nmLZyktMS1OauP
	qQ5ufWfWSCbsM6oOReR1VXhwEc4hTBVFqYFcORhnyXhC1JWmK58u8XRf
X-Gm-Gg: AZFdTZcPIF0z0TQaPOI7MvVSlYiBdPLtfsIEJhJOBCFB6T1pnQ6nNvetR/MOb9KWyCo
	5rVPMfUymQVczsc8o6nGQuKthQ0rgilFTDRC1bHQ9Zpmzi7E0uvmlHYHvlf1qVtRmC1dy/ln/WK
	+Pp8viiDasyIL+9f9V0c/7IgrXDgwJTi6AqNzW6J9hHxI51vxqJmOQNOAkfjBIjRz9xW7GFm+XW
	yATPdreC8UJ1apJfW20eA2JCwqU/9ro6ZO6IjSwgZ9C91az3961k0K58CeUvIZrbUaspbt0An+P
	EM0wTVQYb8wsttPR0/TIgTSLPapAQKTEvi7ye8ZEvZ+9CiPxyUJJlBSqy1KFuqraXo7lLwQSYOS
	Mhx/M6XZIKDd/McM1rXH9++MjqTcRd3hr/AvgaV+qaUoMkD3RNnIq+qVLF0Tymv0OnZNFD1D8DX
	f2l1ZlrTeViBeZQAanmmKl5WSdDUMucGhI6zBNhlgU+YkShBdzrIMZ3p6K/TzMczeAUeQQDYuar
	KeBhMFxOIT+Xygg6R85W9TypwnAmjR/uet8mUnASfhYirVN6eWwnbWC5MvQcNNt5YsCVbj7kfRo
	+4jFmq7UdHOrPWKkzPuLByWMTWZv22spbamXqwja5BN2Dh/0Wi8=
X-Received: by 2002:a2e:a99c:0:b0:3b0:2257:511e with SMTP id 38308e7fff4ca-3c2550f4a63mr61485271fa.14.1798790599276;
        Fri, 01 Jan 2027 00:03:19 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:18 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: hverkuil@kernel.org,
	birenpandya@gmail.com,
	dickson.wu@certik.com,
	linux-media@vger.kernel.org
Subject: [PATCH 6.1.y v2] media: cec: disable delayed work before freeing an interrupted transmit
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.592-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
v2:
  Resend through git send-email after v1 arrived with wrapped
  patch lines. The diff and commit-message body are unchanged.
  The Dickson Wu and Sasha Levin sign-offs are the historical
  chain of 6.6.y commit 37c32a91cd09, whose diff is reused here.
v1: https://lore.kernel.org/r/nh-6927f715-bf89-41db-b141-1bc0ae82a919@google.com

Backport validation: A 6.1 QEMU test exercised the interrupted CEC
transmit timeout lifecycle before and after this change.

 drivers/media/cec/core/cec-adap.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/media/cec/core/cec-adap.c b/drivers/media/cec/core/cec-adap.c
index dbaa2b8e5f2c..75ddfe86e36c 100644
--- a/drivers/media/cec/core/cec-adap.c
+++ b/drivers/media/cec/core/cec-adap.c
@@ -919,7 +919,6 @@ int cec_transmit_msg_fh(struct cec_adapter *adap, struct cec_msg *msg,
 	 */
 	mutex_unlock(&adap->lock);
 	err = wait_for_completion_killable(&data->c);
-	cancel_delayed_work_sync(&data->work);
 	mutex_lock(&adap->lock);
 
 	if (err)
@@ -936,9 +935,12 @@ int cec_transmit_msg_fh(struct cec_adapter *adap, struct cec_msg *msg,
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

