Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735966;
	b=tMNQqagV4sjfFQGdDsfo6suKp9RdT4yo/azsrPBZfTYEYFZRpzvjBTtYB1s4YY6z0M6b
	 xj0y8jjZn0RKt3I8s/ajTo50E9CDvBhjXPWKDYDKKMH5ah5yQqxf1XcOLoaxXRNmev+wF
	 9crp3xRvm9LXy+WRdg8dyQGoyaFQSe9khq4GAc6F3hGFisAckB5tHT7K2XHlcEC2SqKrE
	 Gw5I/HRpj2ETSjAIQJmQWsFQqRtFSUM8KP1EfboJpwoOPup8jCf2qj5SV8FgmYfAncwj0
	 66FobFNmac3QH6eKVwZeGQwOvvhI66UIArIBuTzWzLsosPLg9q/gNYRn5TPj4KX6ZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735966;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=h06wqrrLb6YP+IG2FLD6ljyxRhy07h424sG5heyi4nk=;
	b=P4yR4xppdsu9dvADHLRzgm3wOl4A+lIjryPw5tHHNjRkYfKNWvuxLcB5umwZj42v2vb2
	 wWMF8SzOL6ZpUQMV+Ff0rYukhGgB8iJLfjXScomsl6LNJYyYSIIOqS2n3ba1kxTVWNPgT
	 UKouj/mTUcprBtDfhMkTJfmaxRw5zDdl2Jp7kPMosh+EtpooRRg950cGK+ySgONlRxA13
	 uCJmI4f1K+eT6oNO94g1dY5JEA7GXd40aWgyOu9X2J1MQfaH4fw3OS9o2+x6k73gIpL/R
	 M2e2thB/VAwKb6m1vfA6vtqYqruD5gAlSonzdKeEIusW4kswHPT2r3ohr0RNi+2GrKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IJfXVlg7;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1C5B606A325;
	Sun, 20 Dec 2026 03:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C5B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=IJfXVlg7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=h06wqrrLb6YP+IG2FLD6ljyxRhy07h424s
	G5heyi4nk=; b=IJfXVlg7NrLjAgdYcjgPMdPu1iWZtowYuTLuMBKTR9GAYE55bQ
	O19dMiZolmG5/IaNVBtrgmp6RIhtQ5/xshLckypYZHGaUoPoI0zwq8md/hJ/ooYZ
	PL6vCIO3VryCJbGHorosXpgJ0lidQvMZuQL956RtTmiCQBNcJYPHBT0MQ=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S4;
	Sun, 20 Dec 2026 11:05:50 +0800 (CST)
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
Subject: [PATCH v2 02/11] ASoC: codecs: aw88461: fix the I2SCTRL1 field writes
Date: Sun, 20 Dec 2026 11:05:41 +0800
Message-ID: <20261220030550.1032198-3-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S4
X-Coremail-Antispam: 1UD129KBjvJXoWxuF15Aw4xXw15urW3Gw13twb_yoW5WFWDpF
	15KFyvgFs8KrsxCw1YgF1vqa4Syr1xGFZrKF1qqw4jv3Z8Aw48tFW8Cw17CF98CFn2gr15
	t398Ga4rCa43ZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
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
	43ZEXa7IU8sZ23UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAAEs5

hw_params() and recover() wrote GENMASK(9, 0) of I2SCTRL1, which clobbers
I2SMD and overwrites I2SSR, the field that carries the sample rate, with
whatever the driver computed for the other fields.

AW88461_I2SEN was worse: it pointed at BIT(3), which is the top bit of
I2SSR (0b1000 is the 48 kHz code), so a write of that bit selected a
sample rate and enabled nothing.  The module is enabled by the profile,
and the other Awinic drivers leave that bit alone, so drop the define.

Restrict the writes to the fields the driver computes and give each field
a name instead of a magic mask.

Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver")
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 13144a6b2d6f..c1a8cf14157e 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -33,9 +33,13 @@
 #define AW88461_AMPPD		BIT(1)
 #define AW88461_HMUTE		BIT(8)
 #define AW88461_TXEN		BIT(13)
-#define AW88461_I2SEN		BIT(3)
 #define AW88461_ULS_HMUTE	BIT(15)
 #define AW88461_VOLUME		GENMASK(9, 0)
+#define AW88461_I2SSR		GENMASK(3, 0)
+#define AW88461_I2SBCK		GENMASK(5, 4)
+#define AW88461_I2SFS		GENMASK(7, 6)
+#define AW88461_I2SCTRL1_MASK	(AW88461_I2SSR | AW88461_I2SBCK | AW88461_I2SFS)
+#define AW88461_I2SSR_48KHZ	8
 #define AW88461_NOISE_GATE	BIT(0)
 #define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
 #define AW88461_BOOST_READY	BIT(9)
@@ -159,7 +163,7 @@ static int aw88461_recover(struct aw88461 *amp, unsigned int status)
 		return -EIO;
 	if (amp->i2sctrl1)
 		regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
-				   GENMASK(9, 0), amp->i2sctrl1);
+				   AW88461_I2SCTRL1_MASK, amp->i2sctrl1);
 	return aw88461_down(amp, -EIO);
 }
 
@@ -421,11 +425,12 @@ static int aw88461_hw_params(struct snd_pcm_substream *substream,
 		return -EINVAL;
 	}
 	frame = params_physical_width(params) == 16 ? 0 : 2;
-	val = FIELD_PREP(GENMASK(7, 6), width) |
-	      FIELD_PREP(GENMASK(5, 4), frame) | AW88461_I2SEN;
+	val = FIELD_PREP(AW88461_I2SFS, width) |
+	      FIELD_PREP(AW88461_I2SBCK, frame) |
+	      FIELD_PREP(AW88461_I2SSR, AW88461_I2SSR_48KHZ);
 	guard(mutex)(&amp->lock);
 	ret = regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
-				 GENMASK(9, 0), val);
+				 AW88461_I2SCTRL1_MASK, val);
 	if (ret)
 		return aw88461_down(amp, ret);
 	amp->i2sctrl1 = val;
-- 
2.53.0

