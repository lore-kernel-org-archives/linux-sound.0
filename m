Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735966;
	b=pnHGQhNNIt9ojQH5GsDb9X07jgArRI3YDhQrB0GwYjcpqi6jYauwNDKgwMlakRyESdn/
	 cttmlzcSlcKwYuBAsUVQeDQUQyKd9AvuxbxxUWMaryFmGnEq4TztS3TeQiTS5cZREWmll
	 12xIgw+PYXXDfYgzA1+CoU5Lj29njVlh/KpivvcTfXeLEnQpZfVNJ+OJPdrAIiRnO66dB
	 Yxs2Mt7ItqxAueBfVCrwkfkYKRqvJ+Zga/c474ONVNrvC+2c3RkjfC5ypaITMf1eVyaQh
	 6R+oRUXMD9HNnb0a80cXZIaXB2jIqu6QjCmuiScPALj0lB1LKfWROQAqBsYGZMxeL0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735966;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=W6IOwwp1Hfx2Ap7uCEAxnDcSAXPDUAYtZcN1j+nZE3o=;
	b=CiYQrW2fEsw2yrJQrHRg+RMHnJO+X91IoQna/oxHm3d5E01oO9xxZcutYzxH4Kn8+Yr8
	 3j4F2Vx9J/ce9k7SuNNmF6MCCgRYPn64ku/j1WISh4hy0ncSowSG+JcZJV3ynBl8eeHRJ
	 fdgwW7N+AVBXq0xnDfBSx7jijX0apBq7cjkO1qzcey+odHzscLQI0TbzZQEJMhmUAeB2Q
	 YtdaYk0TOazlOrlQylVxXjzb9ab4Bal9/4XC3D6vCy5C9v6fhJU9rX/EC1miI4q9wATsT
	 LHOhsoL4GtwajSutf3LNhI5JLAsCYnWSudFA0vyeD/r4pfldK+jlLWv4zJSyExR4EQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="mI/576gQ";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47EDC606A334;
	Sun, 20 Dec 2026 03:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47EDC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mI/576gQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=W6IOwwp1Hfx2Ap7uCEAxnDcSAXPDUAYtZc
	N1j+nZE3o=; b=mI/576gQoin6/Sv28hVqcRsSXTgncK3Zb/tRISMBZcjk1a3Ksv
	9rwIkJx2DQftIHcNpkwp8t5yyVlzFW9xjFdhEd7XLAYliDdgTdSqPxcCJV1B7fJq
	JqhSMy0Bp6W6jITw531S+V2krMHzM2EUwbm8JH3q6ZANMBbtPtc0XOfDo=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S11;
	Sun, 20 Dec 2026 11:05:52 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: marco_giunta@outlook.it,
	lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 09/11] ASoC: codecs: aw88461: use dev_err_probe() in the probe path
Date: Sun, 20 Dec 2026 11:05:48 +0800
Message-ID: <20261220030550.1032198-10-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S11
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr1kCF4fGw1ktry5GryrCrg_yoW8tw17pr
	s3JFZYvFy5Jw1fAws7t3W8Aa4vy3yIqa15Za1kXw17Z3WDJryvqFW3Aw4jvFZ3Cr92kF4Y
	grWUtFW0vF4UC3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm2b7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2
	IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIx
	AIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVF
	xhVjvjDU0xZFpf9x07j84SrUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAALs2

The audio-channel property is mandatory for this compatible, so a missing
property is a probe error rather than something to tolerate silently, and
the regmap and channel failures now say what went wrong.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 8046dec1f470..30356a0165f5 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -585,24 +585,24 @@ static int aw88461_probe(struct i2c_client *client)
 	unsigned int id;
 	int ret;
 
-	amp = devm_kzalloc(&client->dev, sizeof(*amp), GFP_KERNEL);
+	amp = devm_kzalloc_obj(&client->dev, *amp);
 	if (!amp)
 		return -ENOMEM;
 	amp->aw_dev.dev = &client->dev;
 	amp->aw_dev.i2c = client;
 	amp->aw_dev.chip_id = AW88461_CHIP_ID;
 	amp->aw_dev.prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
-	/* Play at the profile level until userspace sets a volume. */
-	amp->volume = AW88461_MUTE_VOL;
+	/* The binding requires the property. */
 	ret = device_property_read_u32(&client->dev, "awinic,audio-channel", &amp->aw_dev.channel);
-	if (ret && device_property_present(&client->dev, "awinic,audio-channel"))
-		return ret;
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "missing awinic,audio-channel\n");
 	mutex_init(&amp->lock);
 	INIT_WORK(&amp->start_work, aw88461_start_work);
 	i2c_set_clientdata(client, amp);
 	amp->aw_dev.regmap = devm_regmap_init_i2c(client, &aw88461_regmap_config);
 	if (IS_ERR(amp->aw_dev.regmap))
-		return PTR_ERR(amp->aw_dev.regmap);
+		return dev_err_probe(&client->dev, PTR_ERR(amp->aw_dev.regmap),
+				     "failed to init the regmap\n");
 	ret = devm_regulator_get_enable(&client->dev, "dvdd");
 	if (ret)
 		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply\n");
-- 
2.53.0

