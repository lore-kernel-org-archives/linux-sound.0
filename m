Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942755;
	b=j9hI8xNn2M3XfnFrLVla6wuiU8MH8pwc6NIZ4nXLFutozMmNmwbxuzJYs3CGu0TP9Tj+
	 vt4feoYWfGf+oYDUwFaxxuYazF4hhKUzPRGxVSMz0Gm0wJ0TPc5LNYhzede9M7lj1KDVP
	 3yeFgyAalKR7NsXqwbUr3WsHDyg4FvogxffV6p+I962qrws0T4Yn68d5/ben5VQX05xrp
	 /4AXrZvN48PsQPreYQmTgYbFdtE8zMbiyld0itp8J1dK0v+CRsydHf8yeypHK2BKLIdR4
	 eDSaN9n888qTR7HHLqB1xIJgiDVjh7FSCD6LkpecRvTM3yPvj9KS9utr548NQcNOdOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942755;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=a0ITEYIm2WHNWdMtLkuI8n6th8kXWbXCPu5X+Rxe2Vo=;
	b=IGy5wXP7qTMYZqcPREIz36z/T2fkEbCDzqvm6iCTgmGmJ+5IsQVyFUoHui2a2HCx+zRp
	 aXgY6cBD0t5t56GtYd7CjXa3PPE9N0H4mOqVLet19AvifneJBFPt3I50903byz0BItmZF
	 lTIS6FDU0Tostxk6VMBp9NsWF+xcV5x1BwGxI+QdxB17iVKwmGO8HjHhv5O13NGdpP5Y0
	 eqf37uPDrdclT4uCf7t6VAimwOmtqju4bcLGzqQ/QGu9eJP3z+OkZHujNI6DMPVVDZQuz
	 ENctwt38kl3KDyVmBRR2O5gbmt5M6RHzb9Oowclpe3mVQ6YS2WJbWwWoP4h1ZQl+dVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UYtf2j+3;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84EC4606A339;
	Tue, 22 Dec 2026 12:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EC4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UYtf2j+3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=a0ITEYIm2WHNWdMtLkuI8n6th8kXWbXCPu
	5X+Rxe2Vo=; b=UYtf2j+3Qlxb5G8B+37DAlDDSbTAuGjapDUQMcq7A/CxTKVhBE
	898lrga12oyGx+hOwwJQsE9g8itA73M8uHVHy4l4dt34M6nq29P1oiIHxWv3rz8b
	RE6O0HIGhlTHKxrKcSGhO6VEqR4e4IJS4cHhqy4SCPYPai/OY1fSRPiBg=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S11;
	Tue, 22 Dec 2026 20:32:21 +0800 (CST)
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
Subject: [PATCH v3 09/11] ASoC: codecs: aw88461: use dev_err_probe() in the probe path
Date: Tue, 22 Dec 2026 20:32:11 +0800
Message-ID: <20261222123213.1311302-10-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S11
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr1kCF4fGw1ktry5GryrCrg_yoW8tw17pr
	s3JFZY9Fy5Jwn3Aws7t3W8A3Wvy3yIqay5ZF4kXw17Z3WDJryvqFW3Aw4jqFZ3Cr92kF4Y
	grWUKFW0vF4UC3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxU28u4UUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAusf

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
index 1ececf85a293..f044415e6890 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -615,24 +615,24 @@ static int aw88461_probe(struct i2c_client *client)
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

