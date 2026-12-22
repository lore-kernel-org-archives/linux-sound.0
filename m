Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942755;
	b=XscXUuwd4WqtUGLbdptbOPpXc9CQxEpnhp+6Lnqut2LWAjiH40x0BNRLT/cmn0DIcWWJ
	 hO3AdMURz6q/ZoPJc6mVFnzHZda1gO2n6GzZ9/WfdLQKTNpQIaoEvB2JAhKTPyCsr+y4E
	 tMD1ubEYYTM1kQtELxic8XCcN+h5EP8y0b7+EUuvjxJ1ekQlRvqee1P1bA7c09Jze1QcF
	 yjdcOYfjrtFKypH6IA5BvLvBLU62uxbpn+ec/7S7hPEH4UTISnHUwIwkiqqgMXulMnQhi
	 ZR/Qn96An9xfUUqopIjXNeI5JO3cBKDFoX0jg9rg8d+2Ys/iQxYruBt5Q20i3BUNRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942755;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=WmlPVdLFxwPd3BuQxMFT3hL9rRvpNUB4hFHSl/KbtZw=;
	b=iOGgRNCQbjHuryveeaHIV2FTqak80pw4lI6oRBsbifcqzDruC08XwWmBmzqK3+4Yeqhj
	 N9h9ufmALL4N47Eaq2zUF2FllzQ62acnN6cv+H8dCJUtfSnJmnAkjcevTTnM1KhH3luEK
	 BHQ5p2/wsy4pbhLO20Zk7T5g5P4MJDBKzUB5LJoqtQQdjB2J8hBsaJLYOC8H0fukYbxAR
	 ZBgwRIX65o0l8ZKHPe9yJo4V3dEwhjAVjv8F9EPP+vsPdceTA8K2DMsdu30MHM8ecdbG9
	 wzX6Mhpv2Q4LtswX1yYnx+NUmoP1S+1nWGpsfKleHA0hlP9IyQrdISANvCwHhmmhu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PwO2PIO5;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3E90606A337;
	Tue, 22 Dec 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E90606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PwO2PIO5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=WmlPVdLFxwPd3BuQxMFT3hL9rRvpNUB4hF
	HSl/KbtZw=; b=PwO2PIO5tqmL/IT2vSefbxlCgcYefiuco7GDFU/WktQ1aCfSSC
	WqjkRALlXUtbl8dF1q/pr4n06uKP71FYVQCqIT11nQ+zBaPPn/99wNFdo8KxwJap
	RUWBdaP8U3b8ZfI8E8WLsUty2aBdt0vn2Bv0v4HDdQ9wQS2FKRan5Yvxo=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S7;
	Tue, 22 Dec 2026 20:32:18 +0800 (CST)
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
Subject: [PATCH v3 05/11] ASoC: codecs: aw88461: enable the DVDD supply
Date: Tue, 22 Dec 2026 20:32:07 +0800
Message-ID: <20261222123213.1311302-6-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S7
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr4xKFW8Ar43Wry7Aw4fKrg_yoW8AF15pr
	s8CFs8Ka98Gry8A3sFy3WxA3Za93y7XF17Aa45Ww12ywn8tFn2qanakw4YyF97ZrWv9Fn8
	KrW2grWrZrW5uw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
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
	I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU82FAJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAqsb

The part has a DVDD pin.  Turn the supply on in probe() so that a board
which describes the regulator gets it enabled, using the same call as
aw88261: the non-optional form hands out a dummy regulator when the DT
does not describe the rail, so boards written before this property
existed keep probing.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 731925f0db86..82d1cedd2bb9 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -12,6 +12,7 @@
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
 #include <linux/workqueue.h>
@@ -623,6 +624,9 @@ static int aw88461_probe(struct i2c_client *client)
 	amp->aw_dev.regmap = devm_regmap_init_i2c(client, &aw88461_regmap_config);
 	if (IS_ERR(amp->aw_dev.regmap))
 		return PTR_ERR(amp->aw_dev.regmap);
+	ret = devm_regulator_get_enable(&client->dev, "dvdd");
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "failed to enable the DVDD supply\n");
 	/* RSTN can be tied high on a board, so the line is optional. */
 	amp->reset = devm_gpiod_get_optional(&client->dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(amp->reset))
-- 
2.53.0

