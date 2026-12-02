Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252617;
	b=zffF9WpAM8fP8ocuGh9zeyKxASE+i+iuA5L4IfvgerCwEOVahIpKGvRzUvaYSNLs1DS1
	 fk/4kZUU3JH31GlCkKIbeLoc2QVKBa0mkHKvZRfTTwjyQ4mb5NL+GQCP16ejbe0SOhSKv
	 Sg5ER25Frq1Q8Btuh0itcXJ3yXhzYhVidN7w1o2wGBna8xZ3B6slgFWIEz+fiRIXj0CYW
	 cfij5KINwOAaEBMXa4jREP6HkRFxhMnZrH5zgRRQyZU6jfczX21zob7ob1vb00SfuTyMV
	 yDKSd41Onn56sQd0R7aBfxKx3YOsZrgSSTQMrL6cVxDALK6TZlAB2tfW3cRc2yCuDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
	b=MkCkdqyZtbW22LyN/aU2wolqh8VGB4YNTybdQFcPlLBFWsUGDh15NDvsVixfa+zmMSHe
	 IzC72mrapwt64r69034J1DxvToU98Bk14ZXMuvSUZm9J9voqnAwZySNFs0ZSSTrCu41AJ
	 rKAh9fvp+fpeVQ2qTYFaWe4KT5ztyuREg81u9HoQCRMGkG57AJbSHdfbYqYQsQpRAth/7
	 TyVUd2zzjRewbWbdwdK4v9D+m9li0epwqqJqDyzgzZDa2lIhU1pcGR7LgCTxvSR5lVoE5
	 Yq3CN8jSrI9MXQlLGyb0B4531Ca2a7MkXM1lEyNMA/Wv32Yp853ZRkBZq/6kep32w2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mErs/IHi";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994FF606A334
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 23:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994FF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mErs/IHi
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dee593f18so13022969f8f.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 15:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252615; x=1796857415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
        b=mErs/IHixZZHMeEDEQuKXj9u3nSB/lMf5V/Py8MZibV51DZdHv/x5KbM28rtiAB7m7
         R2STcmcD7lXPWsdi9RfvL3P1SRRQz3xIMdqEOF0vxcGfD1/klG7CYg3TPVzlhhHPceYL
         tznC+F2tcW438XLNhnljomQbAWOFQitTyrgVUdOc8wzmbPnCTvlMfaCivcaIWn50LfGX
         8bE3EoFahRhg6dwb7izq6L91J49Z8u0xwnvT3lvQU9F00TWTKGL6KBS37nmH85ENNQAK
         UScZQx/zF/rF/ipBl+XkjGn2kdNvjZ2IALoiVAhCBSR1vzZ/rS2uchTVWDpZBJ/BXHe0
         0g9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252615; x=1796857415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
        b=eTJlV6fDj6tJ+yVQafCZs173ZzxG/MiTIM8/xD0gCFGAehSUYRgwZNFyrqgR0s9M+F
         ZAgKBX7m1zx5G2lmmy0sbUXScm+OW45CtztUmi3QDOSU7WnrXYjlQVaNKwZrAO4P7eiO
         HswSGppVyh+AYVtNBo8O93D1V7hGHfK6I0fewa8oWyNB5l5yq0EPGU4ATJL7d9qQG79r
         +qYPMl3XBM097AorBnU52uIzp57D/XaGEMlephMzFDPC7PiPO5CLMzWYr05EeJxJt/1h
         Nj490rR5UISbcBbcl6pEjsewg9mGihrfcKd2v5/67dAXAJgtv5UQLcBhBHE1ejNJkuin
         hwDA==
X-Gm-Message-State: APuU4Z9qzgeNx79LVCag3SntnFBssL/v5xqk2Kr++p6ZAPUCMQI4QW61
	g6JA4+5DvJFKtq3tEnY8nGZxfGPcKQWLA1CQWSjtEgacEyQi1SlEoFqa
X-Gm-Gg: AZFdTZdw0AT6Z2VzJMAkmKZzNMZnbEGoG+iWWb3sgJWQc+LUfB556bbjhD0DgajGfdZ
	tmBuvZByd2aNLtIaqjo99V7IS3rGsGpZXwNBR8PrLiZ9CdBSwE3BEHW+5oDxjkWykWMNyv6eolF
	A2fzqvzjHUS3sYqgVwumnUbJAeJ2oKfDQCMlYWTWm2C3OEZYt5PfiCV7Im/aRvINZg+CRgR7cp/
	2IhR/qum/+kbm+w5cjzoXgncGUitkC87KfCJniCV9qrGk6F7Rb7hr/IX8BEjPF7lfATHNiTsTqK
	wTkXrc8U01txFFsYz6WQMkdQXg5rCc41OGuF0K9VVowaIlhVUOLijGnEFMGsgP3LkqxiqgfJV9m
	znf8LEh8zsholQlt+2QgPg+r/2nENzE7fCcrWN6AH8erMmNqet49RLBieu+glQ7VFc5VM3RGYhj
	2uidBp/9PpFxpBPIGNr4zahE/yOEnZowQc0D1ry8NR1cVtuz95yGdZ0fBiP6mJ4Qz+V04t/ZJY8
	XJUYHm24W3Xt6mAm82DHKuY/5D7cwf9nT+KQhD8VnEgJ9Jyi33n5xA5pph2uQvi4fzW2gcZYdlZ
	ZngK6bVmPBsXAJKsMXmiJ1YnrGw/IxLO3V9jU0rR
X-Received: by 2002:a5d:5888:0:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4abb514607bmr79409062f8f.57.1796252614936;
        Wed, 02 Dec 2026 15:03:34 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:34 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 5/5] media: ccs: Apply rule-based manufacturer register blocks at stream start
Date: Thu,  3 Dec 2026 00:03:02 +0100
Message-ID: <6d953564d6a05776da4513e7fdbfdaf4132d06c9.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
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

The static data rule based blocks were parsed but never used. Before
streaming, write the base manufacturer register set again (undoing any
earlier rule) and then the manufacturer registers of each sensor and
module rule whose if-rules all match the current register values, e.g.
binning_mode, which is already written at that point. This lets one
static file carry settings that depend on the readout mode.

Tested on a Xiaomi Mi A2 (Sony IMX376) with a static file whose base set
is the 2x2 binned mode and whose rule on binning_mode 0 holds the full
resolution deltas: both 2592x1940 and 5184x3880 stream correctly from the
same file. Without the rule application full resolution output is corrupt.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index acea07d90..db98590c1 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -1620,6 +1620,72 @@ static int ccs_write_msr_regs(struct ccs_sensor *sensor)
 				   sensor->mdata.num_module_manufacturer_regs);
 }
 
+static int ccs_rule_matches(struct ccs_sensor *sensor,
+			    const struct ccs_rule *rule)
+{
+	for (unsigned int i = 0; i < rule->num_if_rules; i++) {
+		const struct ccs_if_rule *if_rule = &rule->if_rules[i];
+		u32 val;
+		int rval;
+
+		rval = ccs_read_addr_8only(sensor, CCI_REG8(if_rule->addr),
+					   &val);
+		if (rval)
+			return rval;
+
+		if ((val & if_rule->mask) != (if_rule->value & if_rule->mask))
+			return 0;
+	}
+
+	return 1;
+}
+
+static int ccs_apply_rule_list(struct ccs_sensor *sensor,
+			       const struct ccs_rule *rules, size_t num_rules)
+{
+	for (unsigned int i = 0; i < num_rules; i++) {
+		int rval = ccs_rule_matches(sensor, &rules[i]);
+
+		if (rval < 0)
+			return rval;
+		if (!rval)
+			continue;
+
+		rval = ccs_write_data_regs(sensor, rules[i].manufacturer_regs,
+					   rules[i].num_manufacturer_regs);
+		if (rval)
+			return rval;
+	}
+
+	return 0;
+}
+
+/*
+ * Apply the manufacturer-specific registers of the matching rule based
+ * blocks. The conditions refer to registers that are already set for this
+ * stream (e.g. binning_mode). The base set is written first, undoing what a
+ * previous stream's rules may have left in the sensor.
+ */
+static int ccs_apply_rules(struct ccs_sensor *sensor)
+{
+	int rval;
+
+	if (!sensor->sdata.num_sensor_rules && !sensor->mdata.num_module_rules)
+		return 0;
+
+	rval = ccs_write_msr_regs(sensor);
+	if (rval)
+		return rval;
+
+	rval = ccs_apply_rule_list(sensor, sensor->sdata.sensor_rules,
+				   sensor->sdata.num_sensor_rules);
+	if (rval)
+		return rval;
+
+	return ccs_apply_rule_list(sensor, sensor->mdata.module_rules,
+				   sensor->mdata.num_module_rules);
+}
+
 static int ccs_update_phy_ctrl(struct ccs_sensor *sensor)
 {
 	struct i2c_client *client = v4l2_get_subdevdata(&sensor->src->sd);
@@ -1993,6 +2059,12 @@ static int ccs_enable_streams(struct v4l2_subdev *subdev,
 			goto err_pm_put;
 	}
 
+	rval = ccs_apply_rules(sensor);
+	if (rval) {
+		dev_err(&client->dev, "applying rules failed (%d)\n", rval);
+		goto err_pm_put;
+	}
+
 	rval = ccs_call_quirk(sensor, pre_streamon);
 	if (rval) {
 		dev_err(&client->dev, "pre_streamon quirks failed\n");
-- 
2.56.1

