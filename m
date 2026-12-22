Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942756;
	b=MQcyyUHdlK/sv2EAilk2bk9OOE7io/JQ7Fib09PXY1Gx5P4EYkgE+abKU9pBG2yz8jVp
	 4bCPvrvlpYvT574Pn9dwlAFB0hjBgsYhQfEdgPP56CoJjZn9H1S5iPdOOtoC846sVcYJ1
	 XrAYIkWv+bPd3SvLN0iCrAglll9CYk/cxqo6eytXxCJ/22kSEFsV4tUPjgCqw/w212e4g
	 6frJzkyjts9yp/jqCLitzltoFvCyY2CC0KrvZeL6TeS9LnBd9R6lWobQb0Y6Ti7QwlyJ6
	 04P8b8r0gHJuGBZv5dYS9m0MbYmLBdQ49cux9bLxudTboNh5wdGV17D7xgArqUfSEkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942756;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zw/wIkjhDzYPEgNSp20EHx5Sy7nFVOzzkEVWkGyrCdk=;
	b=J1gfzQBtGm780yueY90ipeXkhcnliwaXgKJFNOfmiROFarpbL5PJM7LtrDQFVd+N+WXh
	 yfr0wRSzhZ5tkWZ2UdiwGWwnYSdMD+fhgxg/CjqT5Ia9a1+mJyHE8xp9rcoFQS9u3mx0R
	 I4YxWRcUlR5TSk/TD5y4B97NLPvShDqVYTqJnO7OHGuKrfYJY0RH2uuc0emDFv2vSB8pR
	 01FFJ92K+HeczIH0THLwJP8D6sUwAg249qQ2CMZ8dI+CqJTFwtcSEmxkqMrzRMhERqLsu
	 xIWF/mxR0H6c5sXtPmCFEAScir+sxBrp1C85Th6Jo895E95xO4g4/O89HPRSKYYgprA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Udsy771y;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6393606A33C;
	Tue, 22 Dec 2026 12:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6393606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Udsy771y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=zw/wIkjhDzYPEgNSp20EHx5Sy7nFVOzzkE
	VWkGyrCdk=; b=Udsy771yvWyi3cO2QKoPyNNdq0smdxnjexqhEFO7DUNMv/BRxc
	+AR1bB5+pRsjPormGQFb8KeYFoCo/HsyKu4Q6bq/hqwDpofrZoourbE2SPI2YJba
	EwEWvjdQp6j8udSSwN6kl4VxOENfZTys0v1M2ylQYY7NzqgmMEh7fjqs4=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S6;
	Tue, 22 Dec 2026 20:32:17 +0800 (CST)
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
Subject: [PATCH v3 04/11] ASoC: codecs: aw88461: fall back to a default ACF file name
Date: Tue, 22 Dec 2026 20:32:06 +0800
Message-ID: <20261222123213.1311302-5-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S6
X-Coremail-Antispam: 1UD129KBjvJXoW7tw15Xry7Cr48trW7Zry8AFb_yoW8Gw1xpF
	s8GFWqqayqgrs5C3yFqF1UAa4xu3y7JFsrW3Wjv34vy3Z5Xr4SvF4UGF45Wa1YgF9Ykw43
	XrW7G34rZa15JwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU82FAJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQApsY

The ACF image the device needs has a well known name, so a board does not
have to spell it out.  Use it when firmware-name is absent, as aw88261
does.

Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver")
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 92d5e13351f1..731925f0db86 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -28,6 +28,7 @@
 #define AW88461_I2SCTRL1		0x06
 #define AW88461_NGCTRL3		0x5e
 #define AW88461_CHIP_ID		0x2308
+#define AW88461_ACF_FILE	"aw88461_acf.bin"
 #define AW88461_SOFT_RESET	0x55aa
 #define AW88461_PWDN		BIT(0)
 #define AW88461_AMPPD		BIT(1)
@@ -353,7 +354,7 @@ static int aw88461_load_profile(struct aw88461 *amp)
 
 	ret = device_property_read_string(aw_dev->dev, "firmware-name", &name);
 	if (ret)
-		return ret;
+		name = AW88461_ACF_FILE;
 	ret = request_firmware(&fw, name, aw_dev->dev);
 	if (ret)
 		return ret;
-- 
2.53.0

