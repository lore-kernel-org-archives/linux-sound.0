Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142387;
	b=0IuBxO4Mcg5ON0SOw5YBnB0ZN4aU91IKiDzam3ke8GfJEXl4xPnN6bBlvDSo6a/URIAh
	 qczztAVWm8cfAc9S5QPHE4g2DYBiK1TEV8sGsnQyVRRF6Lx2Sup/e2BeHjs4qmgWn6JFS
	 TQ8pb/rMzoboCTBf1ToZdwxbvyP7BQLX/t+Uinksuu1jBJjY9xlql1/iLHybn79Go7oFg
	 YHhGlRPdeFa5M4/4X9pp6GeLibB0l81L1yYwZYZUvZUX4TqyIiAKo6bEoRcs9dI5gPSkz
	 mFi311TmU/Ex2GykPoAxeWzEx3VxedZUIuLdEsK/BlxIDypQuuIXHO+S6cioqi2IsRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8xtBfZD/E1O2LWxBLOqUT8+3snghzYj0X099kg7OJyI=;
	b=NDqww0jvLnwi2LK0Q4ndknKNMpd3TPCvUROFP1nA5ZINwzG+eB0iCqeG6qclZTRUXSPg
	 ntnA7QQOmSQvEfIGHJDrH5hY8EXBaTWF498fxcDf9Sw3d8m9lzXFE8qC+YOcsoBrjdtqR
	 Uu+yVPMY1czS+8cJGyvHBldfOW2rhusknxkipnzJaJ9apOn6ujbQD2o8cDWO+hitaJguM
	 jTU306B+RSzsxYJ/u8QZpZq4aEBV6oCf4KbYUdMK8yTuIG2wAzvUzoJZrTUwQGR4crI9o
	 LVYP4S6ec6zSnRRvqvTxJY2j/XW4mINsP7kdNTy2XLgCokrZRDV9YHuoNS8cdBaME3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6VKhtAV;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6133A606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6133A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6VKhtAV
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389b2887035so2428736eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142386; x=1797747186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8xtBfZD/E1O2LWxBLOqUT8+3snghzYj0X099kg7OJyI=;
        b=F6VKhtAVj9pk7vFWTpfIrkf1V+wfavpD6+ZM0Mes1J/12V5EigOgJmrfUWTNlTV2pD
         BkPfQFyLo9yPochANON1W8Low8rd+y6L+sF6RKy9k0k2P5rzyIPAWjrOPeRO3wtj4OCP
         Eniesnzt3ZclmRWM/E6Cl2uC57d4hx5bsDP2hmgS/50D0L3qnk82/J+LkgoamQL8AUoC
         4bUp/lnxp0CE1n0qM6fnHBzk368TsRS0WimN7vpTvp8OFH+Vl/41UbTt2bVIg6F677gP
         SroBgPOQp/k1DGgJQFNX08e1a251X6yiY2wFyG5IULlPY6br5O3JptynGx6LhOkhnkbZ
         KCHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142386; x=1797747186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xtBfZD/E1O2LWxBLOqUT8+3snghzYj0X099kg7OJyI=;
        b=DymOrodsVM3PCVOI7L14WHttR1qPE0tA8cKKrE+4wrP1Cb7oqjI7jhZ3+GJghQZkSu
         VwwUzhNBK/cP1YkqSCmBNlL5fNfoH7RnIa+KRl6JoXeY4CZNxqOwpZXOOUXVEn6587+w
         VQIw3OnqYKhALdarCGB2lAAy7k0Z/zNzFlT/xtcKG4PVSgNAYwC4ToA61PMJG5jJ6eg/
         ikEVXvZXytzULVUxqSMHvBoE8cFRK3GegW5y2oARfq7sbjORBb37YA9SKc8fB5T1p81g
         MuQbJ5ketv2kbRKn2GljxxOKzybCOKRcbpSsMJUUnpgZIo/BBcoO0fLXOL5AcDE/V0dF
         LfnA==
X-Forwarded-Encrypted: i=1; AL+hErHJmN2slonwyUfQpl+tJB/YCbEFbra6kDf9Qq3kaQp8MfS95atICu41IxrUVcbCeDB1iARz+3UaYeZLVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/u5l2+taSTCVeRLJnivGCbXT7CVECmh0wyT8forDvHQ3WjowK
	MaA3RgKX9BElpU/rFUmTC//4BA+jr47RYqRDEacfyPl/pcgZY4rsAcoH
X-Gm-Gg: AZFdTZfolI2Xk6/1C9nn/6NfpkKYgAeKed/wj/U1ivHvQ86WPR1DJTHuIwJSC6doQFW
	qc8QeZY6p0dqx+by6XVpDA5iiwfX9OJKsoQrzupGdBclYowf9RlNYT7ATQqw5yqOtSnnYXqFPph
	tzsq1+6q2poXPMBZn0Sq7joHOVPskrNGrW5WKOkd3ehaiGptmPZW7xdaYYuya0RCCsqrfdkUjig
	Se9LAnXb1pP7g+pIg50MTDfaDu9AhsqqHlO0jxiiod7EyEE8A9/KQV0SZpVtGxg/EJYCW9jhQwh
	jDDFvAVnRMP/lTY7JV4/1BlExMiNqmxeHXamIxENOTLvG9u/d4cgrNoQ7roTD7PDgs3kF2xki5Z
	XRLxdxQRl51X5EjAR1z777F5mTLJUwJpLGAOuG6KyKoCj1ClAJCIAXCacFMGaU/OT8znFYwbvjI
	eWWuHKyMFGuArEvP+/ZkZ9Si6S3+GDXLbhM9M8i0TuEtVSkKU554i0i6DFsLY46YYn5+ZHEtuk3
	jbtPiQdqCAycL3JahDyH/wqLRif5ycQnjzEOm4HbNa/CxSqJwFepyynmfkGUEisZze1Mm3x8Jkx
	ful6hLi0lruXeXjn8abjhphrHOAPuJgmSdcjg8gFnl0TTE1hMTqfpzj8EXtBfNMqtIM3UJzvoOj
	TW6ajrnRSjyNOBptB2o6TUogyf8sHQHHY30ARLtPPxh82dU/gcCr6eCfVnVWSjRjvHZhTEldaAs
	SrAxyOjUY=
X-Received: by 2002:a05:7300:3b06:b0:386:d917:8d8a with SMTP id 5a478bee46e88-389fc9626eamr3008108eec.27.1797142386419;
        Sat, 12 Dec 2026 22:13:06 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm25990058eec.14.2026.12.12.22.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:13:05 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: ckeepax@opensource.cirrus.com,
	mstrozek@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] ASoC: ops-test: Test snd_soc_limit_volume()
Date: Sun, 13 Dec 2026 15:13:00 +0900
Message-ID: <20261213061300.41505-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Nothing tests snd_soc_limit_volume(), and three of its bugs were fixed
without a test. Commit fb9ad2448508 ("ASoC: ops: add correct range
check for limiting volume") let a control whose range starts below zero
take a limit up to max - min. Commit 8ebc1c130e9e ("ASoC: ops: Fix
volume limit for SX controls") made it check SX limits against max, the
number of steps above min. Commit 223ec2a93bec ("ASoC: ops: Fix return
value in snd_soc_limit_volume()") made it return 0 again after it lowers
the value. The asoc_sdw_cs35l56_volume_limit() helper treats any
non-zero return as an error.

Add two tests. Each sets a control above the limit, applies the limit
and checks the return value, platform_max and the register. One uses a
control with a negative min. The other uses an SX control with the
range and the limit of the cs42l43 headphone volume on the ASUS
UX5406AA. Reverting any of the three fixes makes at least one of them
fail.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
Run with kunit.py on UML: all 183 soc-ops tests pass. With any of the
three fixes undone, only the tests that cover it fail.

Prepared with Claude Code (Claude Opus 5.5).

 sound/soc/soc-ops-test.c | 125 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)

diff --git a/sound/soc/soc-ops-test.c b/sound/soc/soc-ops-test.c
index 664dea870fb84..37f79e022bc50 100644
--- a/sound/soc/soc-ops-test.c
+++ b/sound/soc/soc-ops-test.c
@@ -574,6 +574,129 @@ static void soc_ops_test_fields(struct kunit *test)
 	}
 }
 
+KUNIT_DEFINE_ACTION_WRAPPER(soc_ops_test_card_free, snd_card_free,
+			    struct snd_card *);
+
+/*
+ * Add the control to a card that is never registered, so userspace
+ * cannot reach it, and clear its register
+ */
+static struct snd_soc_card *soc_ops_test_limit_card(struct kunit *test,
+						    const struct snd_kcontrol_new *template)
+{
+	struct soc_ops_test_priv *priv = test->priv;
+	struct snd_soc_card *card;
+	struct device *dev;
+	int ret;
+
+	dev = kunit_device_register(test, "soc_ops_test_card");
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	card = kunit_kzalloc(test, sizeof(*card), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, card);
+	card->dev = dev;
+
+	ret = snd_card_new(dev, -1, NULL, THIS_MODULE, 0, &card->snd_card);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = kunit_add_action_or_reset(test, soc_ops_test_card_free, card->snd_card);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = snd_ctl_add(card->snd_card,
+			  snd_soc_cnew(template, &priv->component, NULL, NULL));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = regmap_write(priv->component.regmap, 0x0, 0x0);
+	KUNIT_ASSERT_FALSE(test, ret);
+
+	return card;
+}
+
+/*
+ * Limit a control whose range starts below zero to a value above its
+ * max, while it is set higher than the limit
+ */
+static void soc_ops_test_limit_volume(struct kunit *test)
+{
+	struct soc_ops_test_priv *priv = test->priv;
+	struct snd_kcontrol_new template = {
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "Test Volume",
+		.info = snd_soc_info_volsw,
+		.get = snd_soc_get_volsw,
+		.put = snd_soc_put_volsw,
+	};
+	struct snd_ctl_elem_value *uctl;
+	struct soc_mixer_control *mc;
+	struct snd_kcontrol *kctl;
+	struct snd_soc_card *card;
+	unsigned int val;
+	int ret;
+
+	mc = kunit_kzalloc(test, sizeof(*mc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, mc);
+	mc->min = -10;
+	mc->max = 10;
+	mc->sign_bit = 4;
+	template.private_value = (unsigned long)mc;
+
+	card = soc_ops_test_limit_card(test, &template);
+	kctl = snd_soc_card_get_kcontrol(card, "Test Volume");
+	KUNIT_ASSERT_NOT_NULL(test, kctl);
+
+	uctl = kunit_kzalloc(test, sizeof(*uctl), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, uctl);
+	uctl->value.integer.value[0] = 18;
+	ret = snd_soc_put_volsw(kctl, uctl);
+	KUNIT_ASSERT_EQ(test, ret, 1);
+
+	ret = snd_soc_limit_volume(card, "Test Volume", 15);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, mc->platform_max, 15);
+
+	/* 15 is 0x05 in the register, as the control starts at -10 */
+	ret = regmap_read(priv->component.regmap, 0x0, &val);
+	KUNIT_ASSERT_FALSE(test, ret);
+	KUNIT_EXPECT_EQ(test, val, 0x05);
+}
+
+/*
+ * Limit an SX control, whose max is a number of steps above min, while
+ * it is at its top step. The range and the limit are those of the
+ * cs42l43 headphone volume on the ASUS UX5406AA
+ */
+static void soc_ops_test_limit_volume_sx(struct kunit *test)
+{
+	struct soc_ops_test_priv *priv = test->priv;
+	struct snd_kcontrol_new template = {
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "Test Volume",
+		.info = snd_soc_info_volsw_sx,
+		.get = snd_soc_get_volsw_sx,
+		.put = snd_soc_put_volsw_sx,
+	};
+	struct soc_mixer_control *mc;
+	struct snd_soc_card *card;
+	unsigned int val;
+	int ret;
+
+	mc = kunit_kzalloc(test, sizeof(*mc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, mc);
+	mc->min = 0x11B;
+	mc->max = 229;
+	template.private_value = (unsigned long)mc;
+
+	/* 0x11B + 229 wraps to 0x000 in 9 bits, so 0x000 is the top step */
+	card = soc_ops_test_limit_card(test, &template);
+
+	ret = snd_soc_limit_volume(card, "Test Volume", 224);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, mc->platform_max, 224);
+
+	/* Step 224 is 0x11B + 224 */
+	ret = regmap_read(priv->component.regmap, 0x0, &val);
+	KUNIT_ASSERT_FALSE(test, ret);
+	KUNIT_EXPECT_EQ(test, val, 0x1FB);
+}
+
 KUNIT_ARRAY_PARAM(all_info_tests, all_info_test_params, info_test_desc);
 KUNIT_ARRAY_PARAM(all_access_tests, all_access_test_params, access_test_desc);
 
@@ -581,6 +704,8 @@ static struct kunit_case soc_ops_test_cases[] = {
 	KUNIT_CASE_PARAM(soc_ops_test_info, all_info_tests_gen_params),
 	KUNIT_CASE_PARAM(soc_ops_test_access, all_access_tests_gen_params),
 	KUNIT_CASE(soc_ops_test_fields),
+	KUNIT_CASE(soc_ops_test_limit_volume),
+	KUNIT_CASE(soc_ops_test_limit_volume_sx),
 	{}
 };
 
-- 
2.43.0

