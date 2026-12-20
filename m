Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735965;
	b=EEmjLRlcPFSlt+6qJP5M1C5XexeyhmWlK9llyD4kpKAWA5vt5kWqBtyBM7EeZli3XlRE
	 vlCu8C5dBZCsZrfvUjLtHSzVTeMIQhMKEK0DHeFp94lhvkshsOU/wyoKBfK2JwJYyCrBQ
	 UpRCwNrujsLhLKXmK/n3LytVqeMedpDV1yFDFHqWz/G1dLlz3kLNI9gKwynSw4hFRVcSI
	 b48MPZXEbwlXqfXKYS1vzwatPmQkZx+eaNtLMxL7antv0i8G/nG6+rDCA4HOZBbToUgcW
	 6dSAwZZZynZ6rKnPq8mryT5x0Tr6LDT6mwuuBYpO/B31VA++LLzpM2Y8ucRdg4Isrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735965;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bC2npLS8stbJ/9Wm9op6AGKoa82hKlFov/FT21kVQ38=;
	b=tUagkDdO8S2VXD7751kWTcu0SghzsPPPYboykmvdYqjTHkbVkPOI+eNHCfynUm4qEL/V
	 CkUXj41YCsap5Pd6JGSw843c/ExRu4U4pFxLyfe23WdBSNAq3P/DRTpcpuqy/Jgi3AMO0
	 IRcu9jcztVEPJTbMhSz00ePg5rBOF7IVOEIDF7GsdBHymR9WVYQsjAcir7HY3AMG0NWaH
	 s4qg4Sr1r6LWkftBRYJot1CNgK0E5n/rgA80PHn0XtNu4fHXSKezQufCKkRxqRkcpIn81
	 Y8jX2ZCepywqys0UEvieQ8ktFkNHZM3AJaEWwIAPwyupz5smkLzXf6v22XIL1ZS2ETg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AGyZft6k;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1CD9606A333;
	Sun, 20 Dec 2026 03:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CD9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AGyZft6k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=bC2npLS8stbJ/9Wm9op6AGKoa82hKlFov/
	FT21kVQ38=; b=AGyZft6k80YA7aUH8vsb2b3ghD1zJeOBuYaQLauUiqlDKJ6/dm
	cNhY2FRzvq+FXQPBafcpFI1BPBvY9MF7ch+X4yVOLaNwuJf98RWQvxZZK+lU25m2
	kfp6I8D3kLTHvUHovGYyEt3wT1tLKWTAwlD6rjHjVDe5ydralfGIBZyQg=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S6;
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
Subject: [PATCH v2 04/11] ASoC: codecs: aw88461: fall back to a default ACF file name
Date: Sun, 20 Dec 2026 11:05:43 +0800
Message-ID: <20261220030550.1032198-5-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S6
X-Coremail-Antispam: 1UD129KBjvJXoW7tw15Xry7Cr48trW7Zry8AFb_yoW8Gw1xpF
	s8GFWqqayqgrZxC3yrt3WUAa4xurW7JFsrW3Wjv34vy3Z8Xw4IvF4UGF45WF4YgF9Ykw43
	XrW7G34rZa15AwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm0b7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E
	87Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04
	v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07j84SrUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAAGs7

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
index be685616ece3..381cf5d9b5cc 100644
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
@@ -343,7 +344,7 @@ static int aw88461_load_profile(struct aw88461 *amp)
 
 	ret = device_property_read_string(aw_dev->dev, "firmware-name", &name);
 	if (ret)
-		return ret;
+		name = AW88461_ACF_FILE;
 	ret = request_firmware(&fw, name, aw_dev->dev);
 	if (ret)
 		return ret;
-- 
2.53.0

