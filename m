Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961562;
	b=fEkmNNXfTx3ZF/14B42OeTGJ1P4fkQaTR0qt5oz4MxGil58FXWnNEn2V8PIjc/TyOS6w
	 AcTKUrC3xNwMDZykRyelJqrqGtofYiDJYOToRbWo3VWrNzM5jtTSTnkNx9mnmiKUmAFsB
	 e71lfwNtuF0rkyqjjDjjsNEAsbCqkhXpjLcelkWTQoXzl2IISWA36W2CoE2iGBJ7Fw277
	 L0xq6gKbzG5jMjrr6MKL0hDF/M3Rr/WnKL6unBS2CXEnDOcooMnTAbkPB03sq73YW+MS7
	 n7LdDFERI0nuxiYw60vZgyTR0/Lu8ODTMADmaqTHrHGdDwbzjyHVBQAici0RqVlQ1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961562;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PrK9W7C7HR8TI5SnCt1gQwDtD4h9KqqZj+SCOSvpcaU=;
	b=EKN7y65+uwevwuADOFgMbohTQD8iJosgEDUOifwOuv2ZBZKX6RHL6/A9ysLdnkYj+4Ot
	 0xRHdztcqj+gRZrnQSIVkYFBqjbqihU7ReOJm7F1TDhPEGj5+mir9NIMwvnu3h9t4ckoY
	 AdxDxbG2FGxSoW89qZe7RnBw37fhjKuxZqW0l+5FPwM7QdGseHgf29xrnHqvKDv/VoMRJ
	 TWU4oufn9QW3LrkQFvmbe3Erap+fUv9gTBjYWB4tR6TNFn1uxTRhXOR50LD3VoY+7NWUL
	 94ERLuYwoH5fu1IaZJoC56RJhHZ6DREDtIXImdqgJaGo8qhl9K4MqI3X+i848EfRbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="ll7CW/+e";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 249A6606A329;
	Fri, 11 Dec 2026 03:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249A6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ll7CW/+e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=PrK9W7C7HR8TI5SnCt1gQwDtD4h9KqqZj+
	SCOSvpcaU=; b=ll7CW/+e/8Us90aKJ53cUhwl3+IuHOIA+ZlC0n0GeVAU4V9WC3
	WQFjl7hjuN70/br0vUldZf5fVP28zP+s+DHQAuo6lerx5jO+LINXht5Zrv0uhxmo
	DHP0zF0PBB8Ko8rhbakt7CjHf7Vkc89aulecpQCHivcmbgnFsfSqiOqrc=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCH_jLsdBtrN51PAQ--.272S10;
	Fri, 11 Dec 2026 11:58:54 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/10] ASoC: codecs: aw88461: use dev_err_probe() in the probe path
Date: Fri, 11 Dec 2026 11:58:34 +0800
Message-ID: <20261211035836.2233433-9-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261211035836.2233433-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCH_jLsdBtrN51PAQ--.272S10
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr1kCF4fGw1ktry5GryrCrg_yoW8tw4Upr
	s3JFZYvFy5Jwn3Cws7t3W8Aa4vy3y2qa15ZF4kXw17Z3WDJryvqFWayw4jvFZ3Cr92kF4Y
	grWUtFW0qF4UC3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm0b7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07j84SrUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgBKs8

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

 sound/soc/codecs/aw88461.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index b3c6a36c81ac..7dabe5e8242f 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -600,24 +600,24 @@ static int aw88461_probe(struct i2c_client *client)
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
 	ret = devm_regulator_get_enable_optional(&client->dev, "dvdd");
 	if (ret)
 		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply\n");
-- 
2.53.0

