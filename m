Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735969;
	b=YDsvoFBlrgpbgaEifLTxpcIC3Badq4uL3TiJZIvhg5AfYlEvYCMN733YvnQ5NnYCTFu5
	 fK7LbukIiq7vrsu+XOHgggdlhXWVkVlAFo7CFQdqK6+q4djZXY73FybAU434jZUpf8RhP
	 23nEwDPzYgy7pxhb0+ax+uqeWxiJRlDQV/9TKOUTIRH206sJBHOyAhjV5PPkKAjtH31Et
	 Z/0QELU5FyMqlflccecicoGbRjzDZ+DcA3i/7SP3murh9aAxSm6fqFRf6nHNFTqyUvaAc
	 AYZX9+r2CLXr9MrgdNrb/0Ee76ft1frl+npO0dViSF7veLmTNkfDu+Sd75CmE6oasVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735969;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OCGKBR5kpUQQ2WOYNIJqGwaFiD+ICATqsD2uvmMT2Tc=;
	b=XbmbDDSoYcTRQtBT5BBUX2OBnMdoWD8iTWFyTcmnWkL2LB1OWFfCyUb+cl9tnE9MFviX
	 Lk1cM6sPIXzjfgjVpJaNKMnZNgZdUZ+aKa8klH/Jgf43e9oFEj5pzJcox+ZveLBNqYtn1
	 NhZPSnKej6nXgrfBW3CDJ9G/vJ3+VjQkpJJaqdmpPgUqpFcwqAqYwgYCx3Pi+5HuFQ/Dr
	 2B97vKCMjnO99KEb7R9D4JxxkqAfqDZkMvvlCOXamSYtOzmSJ0gF574aj3JnFopnVGTNR
	 SZ/u2iE3ncSJHSb/XiTQN9bfbYCemIeVvGsfyDuR0nkzp6TduCmGv2MhgUOgvLHXGIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bT4EeCyv;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCB1060A260B;
	Sun, 20 Dec 2026 03:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB1060A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bT4EeCyv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=OCGKBR5kpUQQ2WOYNIJqGwaFiD+ICATqsD
	2uvmMT2Tc=; b=bT4EeCyvWc82bKsFBqoWTiRrgNtbcIrh9yaZ6558ozD80wn5nR
	NKrsrfU+nmTMomoBDbMELmftuc6SYjgiotmV+DRYoT8xZX7RdIAu5Kdwz10/852g
	rR8VY7mWQCRVLa9210Hp1rk1Sj6daJN/xUY6jw4ZtzNeGy/LraL48iZd4=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S5;
	Sun, 20 Dec 2026 11:05:51 +0800 (CST)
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
Subject: [PATCH v2 03/11] ASoC: codecs: aw88461: support boards without an RSTN line
Date: Sun, 20 Dec 2026 11:05:42 +0800
Message-ID: <20261220030550.1032198-4-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S5
X-Coremail-Antispam: 1UD129KBjvJXoWxurWxKF4UKF47tF48Wr4xXrb_yoW5ZF47pr
	s3GFn0kF4qgr43Z3yUJr4UAa4Skr1ftFs8ua4kWw1UA3Z8XryYkFZ8Kw4UZFW3Gr929Fya
	qr42g395uF45tw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv
	6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzV
	Aqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7Mx
	kF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4U
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8xWrJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAAFs4

RSTN can be tied high on a board, in which case there is no reset GPIO to
request.  The fault bits of SYSST are sticky and only a reset clears them,
so a fault cannot be recovered from when the line is absent: take the GPIO
as optional, and park the amplifier in that case instead of replaying a
reset that cannot happen.

The same applies at shutdown: with a reset line the amplifier is held in
reset, but without one that call is a no-op and the transmitter and the
class-D stage would be left running across a reboot.  Run the stop
sequence instead, which is the only path that disables them in order.

Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver")
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index c1a8cf14157e..be685616ece3 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -147,13 +147,16 @@ static int aw88461_down(struct aw88461 *amp, int error)
 }
 
 /*
- * The fault bits of SYSST are sticky in the chip, so a hardware fault needs a
- * reset; the ACF register sequence and the I2S format computed in hw_params()
- * are replayed afterwards because the reset also drops them.
+ * The fault bits of SYSST are sticky in the chip and only a reset clears them.
+ * Without RSTN there is no way to recover, so park the amplifier instead.  After
+ * a reset the ACF register sequence and the I2S format computed in hw_params()
+ * are replayed because the reset also drops them.
  */
 static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 {
 	dev_err(amp->aw_dev.dev, "amplifier fault, status %#x\n", status);
+	if (!amp->reset)
+		return aw88461_down(amp, -EIO);
 	aw88461_reset(amp);
 	usleep_range(1000, 1200);
 	gpiod_set_value_cansleep(amp->reset, 0);
@@ -609,7 +612,8 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.regmap = devm_regmap_init_i2c(client, &aw88461_regmap_config);
 	if (IS_ERR(amp->aw_dev.regmap))
 		return PTR_ERR(amp->aw_dev.regmap);
-	amp->reset = devm_gpiod_get(&client->dev, "reset", GPIOD_OUT_HIGH);
+	/* RSTN can be tied high on a board, so the line is optional. */
+	amp->reset = devm_gpiod_get_optional(&client->dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(amp->reset))
 		return dev_err_probe(&client->dev, PTR_ERR(amp->reset), "reset GPIO unavailable\n");
 	ret = devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
@@ -639,7 +643,10 @@ static void aw88461_shutdown(struct i2c_client *client)
 
 	aw88461_cancel_work(amp);
 	guard(mutex)(&amp->lock);
-	aw88461_reset(amp);
+	if (amp->reset)
+		aw88461_reset(amp);
+	else
+		aw88461_stop(amp);
 }
 
 static const struct of_device_id aw88461_of_match[] = {
-- 
2.53.0

