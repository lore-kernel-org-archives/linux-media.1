Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.89.151.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682670;
	b=kwmviJfbXghMmrNYDP5L2oUsVR659oS3oGrIXoxeqOes+yZNINNRJ7o9J68Ge9kTdrmE
	 jHdHeMy7G3fDt3vX7uCO0OyavKfWf7N172uxU4ox8RTZJsVXQRUYw+/1PQnRXIeC7fYnf
	 zikKA4Zabr9eiILwD5vPGVwgq2Xq3yk1YBoB9lr+c4wkO9xxsmbKduWnTaU2xvkM8gXiE
	 OaDKXZ5VVMIt+UPxWXVV6H6lOsyOc3qsfDJCn6rOPce/nn4/4nev6GUF+ksIf82JI1IBq
	 hpYy1e6TXUK+1ODXGe+POkyu5rfX+SVz/5mnZk2yUrw7NlslgdklYkohpcL0z+mUHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WZRjk41UCBJNM2Z0kzoSpXas0KD5Q2akk3+C2Hm4vTI=;
	b=HerbPuzb/AY+p/0x7VRTMid0moHXgbegEYAJdoBsNq3WbRJ18oU7scbNBrkPuCkXrkCj
	 lStd1vWrmuos+4hjhdsLTARm8lX5HjMmWn0eqvBIgWK+REJFZSnKtriohEzawiGQC1Pt4
	 fCVQLX1xceTfLbfM0RAL319OU1evaIaNHtpIU9dfHlZRfeJb1ZqSdZeAejsfeYH0iOU3x
	 mLCX1HQMStIhM1/Jq9j1tMmvpNUwrmcfRrdPsOpprLDKQjUO+IZpyVFmakfyU0f8XHPcR
	 +jU1mTt67xt4RWebGK3fNMSYmEvBMQtaNsQNzftO+FZ7Rk864AMozpUmFnHdGwzMEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=159.89.151.119
Received: from zg8tmtu5ljg5lje1ms4xmtka.icoremail.net (zg8tmtu5ljg5lje1ms4xmtka.icoremail.net [159.89.151.119])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B163606A333;
	Sat, 19 Dec 2026 12:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B163606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=WZRjk41UCB
	JNM2Z0kzoSpXas0KD5Q2akk3+C2Hm4vTI=; b=XTxytAtNrEIGAbUn+CwOTLK2LG
	unNzPLApUENdn/jg5N77CiFJyhNIBMRaBk7ZWiveCSIyyrelEHMIYt+D+AaHm7sn
	+uTsSnimdO1KlAKmukARpvBTMPZYR7Vnp/EkDhZy2jfopD0PxJkpdCoey9PqkZnz
	7V1F1HKLRCkM7ZTXI=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBWnyLfdSZrT6IFAA--.23114S2;
	Sat, 19 Dec 2026 20:17:35 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Bluecherry Maintainers <maintainers@bluecherrydvr.com>,
	Ismael Luceno <ismael@iodev.co.uk>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] media: solo6x10: return queued buffers on start_streaming failure
Date: Sat, 19 Dec 2026 20:17:34 +0800
Message-Id: <20261219121734.307747-1-26031212453@stu.xidian.edu.cn>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BLQMCkBWnyLfdSZrT6IFAA--.23114S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCw17KFyktF43KF1kAF4xWFg_yoW7Gr1xpF
	nY9rWSyFWjqa18ZrsrWwnxWF1Yyrn7X3s7CrW2k34furn8Jrs5X34qq34j9rs5AFWUZF17
	Zr98Gay7Cr48Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8CPfDUUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQUMBWslR4FktwAAsW

When vb2_ops.start_streaming() fails, the driver must return all buffers
already queued via buf_queue() back to videobuf2 with state
VB2_BUF_STATE_QUEUED.

In solo_start_streaming(), if solo_start_thread() fails (for example
when kthread_run() returns -EINTR), queued buffers remain on
solo_dev->vidq_active and trigger WARN_ON in vb2_start_streaming().
Likewise, in solo_enc_start_streaming(), if solo_enc_on() returns -EBUSY,
queued buffers remain on solo_enc->vidq_active.

Factor out buffer-return helpers for both the display and encoder queues
and return all queued buffers with VB2_BUF_STATE_QUEUED when
start_streaming() fails.

Found while testing with syzkaller in QEMU. Compile-tested on x86-64
with W=1 (no physical hardware).

Fixes: a4056c2fb4c4 ("[media] solo6x10: convert the display node to vb2")
Fixes: 382c31a94330 ("[media] solo6x10: convert encoder nodes to vb2")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 .../media/pci/solo6x10/solo6x10-v4l2-enc.c    | 33 +++++++++++++-----
 drivers/media/pci/solo6x10/solo6x10-v4l2.c    | 34 ++++++++++++-------
 2 files changed, 46 insertions(+), 21 deletions(-)

diff --git a/drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c b/drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c
index 91b5c4161..4efd5c88b 100644
--- a/drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c
+++ b/drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c
@@ -705,11 +705,33 @@ static void solo_ring_stop(struct solo_dev *solo_dev)
 	solo_irq_off(solo_dev, SOLO_IRQ_ENCODER);
 }
 
+static void solo_enc_return_all_buffers(struct solo_enc_dev *solo_enc,
+					enum vb2_buffer_state state)
+{
+	while (!list_empty(&solo_enc->vidq_active)) {
+		struct solo_vb2_buf *buf = list_entry(
+				solo_enc->vidq_active.next,
+				struct solo_vb2_buf, list);
+
+		list_del(&buf->list);
+		vb2_buffer_done(&buf->vb.vb2_buf, state);
+	}
+}
+
 static int solo_enc_start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	struct solo_enc_dev *solo_enc = vb2_get_drv_priv(q);
+	unsigned long flags;
+	int ret;
 
-	return solo_enc_on(solo_enc);
+	ret = solo_enc_on(solo_enc);
+	if (ret) {
+		spin_lock_irqsave(&solo_enc->av_lock, flags);
+		solo_enc_return_all_buffers(solo_enc, VB2_BUF_STATE_QUEUED);
+		spin_unlock_irqrestore(&solo_enc->av_lock, flags);
+	}
+
+	return ret;
 }
 
 static void solo_enc_stop_streaming(struct vb2_queue *q)
@@ -719,14 +741,7 @@ static void solo_enc_stop_streaming(struct vb2_queue *q)
 
 	spin_lock_irqsave(&solo_enc->av_lock, flags);
 	solo_enc_off(solo_enc);
-	while (!list_empty(&solo_enc->vidq_active)) {
-		struct solo_vb2_buf *buf = list_entry(
-				solo_enc->vidq_active.next,
-				struct solo_vb2_buf, list);
-
-		list_del(&buf->list);
-		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
-	}
+	solo_enc_return_all_buffers(solo_enc, VB2_BUF_STATE_ERROR);
 	spin_unlock_irqrestore(&solo_enc->av_lock, flags);
 }
 
diff --git a/drivers/media/pci/solo6x10/solo6x10-v4l2.c b/drivers/media/pci/solo6x10/solo6x10-v4l2.c
index 35715b21d..ecdfa6166 100644
--- a/drivers/media/pci/solo6x10/solo6x10-v4l2.c
+++ b/drivers/media/pci/solo6x10/solo6x10-v4l2.c
@@ -319,12 +319,32 @@ static int solo_queue_setup(struct vb2_queue *q,
 	return 0;
 }
 
+static void solo_return_all_buffers(struct solo_dev *solo_dev,
+				    enum vb2_buffer_state state)
+{
+	spin_lock(&solo_dev->slock);
+	while (!list_empty(&solo_dev->vidq_active)) {
+		struct solo_vb2_buf *buf = list_entry(
+				solo_dev->vidq_active.next,
+				struct solo_vb2_buf, list);
+
+		list_del(&buf->list);
+		vb2_buffer_done(&buf->vb.vb2_buf, state);
+	}
+	spin_unlock(&solo_dev->slock);
+}
+
 static int solo_start_streaming(struct vb2_queue *q, unsigned int count)
 {
 	struct solo_dev *solo_dev = vb2_get_drv_priv(q);
+	int ret;
 
 	solo_dev->sequence = 0;
-	return solo_start_thread(solo_dev);
+	ret = solo_start_thread(solo_dev);
+	if (ret)
+		solo_return_all_buffers(solo_dev, VB2_BUF_STATE_QUEUED);
+
+	return ret;
 }
 
 static void solo_stop_streaming(struct vb2_queue *q)
@@ -332,17 +352,7 @@ static void solo_stop_streaming(struct vb2_queue *q)
 	struct solo_dev *solo_dev = vb2_get_drv_priv(q);
 
 	solo_stop_thread(solo_dev);
-
-	spin_lock(&solo_dev->slock);
-	while (!list_empty(&solo_dev->vidq_active)) {
-		struct solo_vb2_buf *buf = list_entry(
-				solo_dev->vidq_active.next,
-				struct solo_vb2_buf, list);
-
-		list_del(&buf->list);
-		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
-	}
-	spin_unlock(&solo_dev->slock);
+	solo_return_all_buffers(solo_dev, VB2_BUF_STATE_ERROR);
 	INIT_LIST_HEAD(&solo_dev->vidq_active);
 }
 
-- 
2.34.1

