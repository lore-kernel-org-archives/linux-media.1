Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269072;
	b=FsLRnjSx9Hix+h5KRcHUMTqSgsC6/lCNUbaUo8Qh0bH+HZECrmsrJoIPgEu8ogmrRuWX
	 /4dLxMn0Emvk27myD1Rv/exTObzeCB20PaYqilez1d4h8VZexuc89JEfI1huZVmPOtbTz
	 teFzdhNEd3RZaE27Te9LJompotzzB1TAqR8NLUuDPDpGb4ZrlDYiKDLaMVqhwVlsrVpw8
	 FM2vJ9X/HSrVaDBJQk8wFuEKcl29ViDnGcWnHpKbAqkiiZa0sKYuPFQDcGg56m9iBpm66
	 UOWBbHR0JdyDyAGdMNJWDtwNxZy43lj1DkBfw8VHc78cWWQTJKR+UwgZD7uodk8P1nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269072;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=LVf1IOwoiBM6UVA1LxKVgWdoimP15/n+CIvlH8p73+c=;
	b=MZ9o6AQSn9Y7Hgr0Ad+ew/JFJ9+ZrQsh2Ek/N9/28RcY9wz80687FZQ5I7W04y6GBfgg
	 pqRv7Fp8tRRjkun1DBUj66/nvWYE3LjKHwzqsgsUQhn5gvprX0IrfLmIrGYBmaTSQXR3v
	 De1cAGt2XVY9aUrdFaT9Uha+ZIZuE8kmIYJKhJ+K9peFz387RcRfVB36Lnccl7toNw/PW
	 gMasv4/rmiyytLnPjWo6FZO8YrTSQSoQfk+tJFDbUueKn8wUsyqra0a1p7ycG+t11HkGt
	 rsiK108J+SHc3X289JBRaXt9vEUelDb3RL7OYVL7oTuiRvKRlxaZgKKvu+p0I5ULyyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9F7606A684;
	Thu,  3 Dec 2026 03:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9F7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAB3iJkM5BBrm6FFAg--.18343S2;
	Thu, 03 Dec 2026 11:37:48 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: ov7670: propagate clock enable failures
Date: Thu,  3 Dec 2026 11:37:46 +0800
Message-ID: <20261203033746.59774-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAB3iJkM5BBrm6FFAg--.18343S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJw13Xr4ftF18Zw1fGFWxZwb_yoW5GFy3pa
	98Ka4Yyr4Fqa4Sga92yF48AF15G3yfCFy7GFWxJ34xZwsxtrnFqF48tFyYvFsxKryxC3Wa
	yr40qr4rCrW3uaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkE14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_
	Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUxcT
	PUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

ov7670_power_on() sets the powered state even when clk_prepare_enable()
fails. Return the error before toggling GPIOs or setting info->on, and
stop probe and the subdevice power operation if the clock could not be
enabled.

The issue was identified via static analysis and manually reviewed.

Fixes: 030f9f682e66 ("media: ov7670: control clock along with power")
Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v1:
Keep the existing power-state checks, scope ret to the power-on block in
s_power(), and leave runtime PM conversion out of this fix.
Previous version: https://lore.kernel.org/r/20260828091506.6732-1-pengpeng@iscas.ac.cn

The v1 mail recorded LLM assistance without identifying the model.
I can't identify that version from the submission record.
Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/media/i2c/ov7670.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/ov7670.c b/drivers/media/i2c/ov7670.c
index 5a553d50f3a367de1b7d7d7e299181b7b4b78d79..c6ebc0abf71e15b6c924054b421df42401770d06 100644
--- a/drivers/media/i2c/ov7670.c
+++ b/drivers/media/i2c/ov7670.c
@@ -1648,14 +1648,17 @@ static int ov7670_s_register(struct v4l2_subdev *sd, const struct v4l2_dbg_regis
 }
 #endif
 
-static void ov7670_power_on(struct v4l2_subdev *sd)
+static int ov7670_power_on(struct v4l2_subdev *sd)
 {
 	struct ov7670_info *info = to_state(sd);
+	int ret;
 
 	if (info->on)
-		return;
+		return 0;
 
-	clk_prepare_enable(info->clk);
+	ret = clk_prepare_enable(info->clk);
+	if (ret)
+		return ret;
 
 	if (info->pwdn_gpio)
 		gpiod_set_value(info->pwdn_gpio, 0);
@@ -1668,6 +1671,8 @@ static void ov7670_power_on(struct v4l2_subdev *sd)
 		usleep_range(3000, 5000);
 
 	info->on = true;
+
+	return 0;
 }
 
 static void ov7670_power_off(struct v4l2_subdev *sd)
@@ -1693,7 +1698,10 @@ static int ov7670_s_power(struct v4l2_subdev *sd, int on)
 		return 0;
 
 	if (on) {
-		ov7670_power_on(sd);
+		int ret = ov7670_power_on(sd);
+
+		if (ret)
+			return ret;
 		ov7670_init(sd, 0);
 		ov7670_apply_fmt(sd);
 		ov7675_apply_framerate(sd);
@@ -1873,7 +1881,9 @@ static int ov7670_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	ov7670_power_on(sd);
+	ret = ov7670_power_on(sd);
+	if (ret)
+		return ret;
 
 	if (info->clk) {
 		info->clock_speed = clk_get_rate(info->clk) / 1000000;

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe

