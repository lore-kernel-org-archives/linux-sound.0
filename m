Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590110;
	b=5R8edaxcHc8Lcb1xli/J9fHuCFcepPEevMl5Ufw2uOF7N9fe5zvo1Cq+pS0RtXdk4RHo
	 srJ7+NbS+GcoQbS81XH/zJvYWu8DKjqxwSQgisdSUpFKNuPjbeeB9b304DcnEjltVY0KU
	 1pjiVWY2woRPGfG4t7qjr7dhzs/hutOz7gY4U/O8YSAMUu3lwseqBNOwD16zSrVCFCPr9
	 6FUq8APxnTKfztNcJrE4yFJVtLii5Moy1R50C0vg5pnXxAXmrNpsPYXZliAsEJ/rUXFcn
	 39dvEdSIQ1JN/j838OKehVVLEb43FvPkJFYGkGYrJ7/oGWJjyL3raoLq8ONpPHJLPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590110;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DS1Q8dmsQLzQafcH8GLVmefbRuku+8iqn05U61rMhdc=;
	b=ka6zXr7bCvF5KwVB7+ZkogoXaUQT1H7iC8e2VfYIMRae+EGeoPqDwTtGuRAG4Ywj2JwT
	 Z0cKIp6nU5g3lDxYd9St/6dv9d6w/MYMHBeRibAKNny4GcPV1XaqN9BnVvrHUt5tmgY1E
	 lL388s1G7jb1bCSpyzKp7S+rvi5FQSvbSgGT/UHBHvyFdShkAuwRaRH8HDsfwGwDMKKTA
	 NuP9Hr/M2yIj4Zco1CmBhLELKdsli9oQQHAKptXY8U0tG5tzzaJto4Odg2nJUGllCIR0s
	 K0nuR1VfvlA/pUzTJx8QSGopOR+U7NMM+FJYoVX9IEVF2GdrTKWPtq7kaKvaUOkHs1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwEqVjhL;
	arc=none smtp.remote-ip=95.215.58.130
Received: from out-130.mta1.migadu.com (out-130.mta1.migadu.com [95.215.58.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1A9606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 00:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1A9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwEqVjhL
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1EbS55Z3F1K7SC/0uoyhilPuFhV5oWWTa1NIM25MIX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798590107; v=1; x=1799194907;
 b=wwEqVjhLRmqZn4FS2cc5prIqHTs6zmBZpvwLYL/s4sIcseEkUluKleM1Zz8EK2dctj1YGOrf
 VJXfVFhacTvIejB8oI67FDrWaJxj7Oxpt2EiJhg3arDsFNrxTS+qpyQCSThxle4TAjxfSUijDTP
 gA0osBFHm8+quSDLxXyORHV0=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6d0f15f98772f336;
	Wed, 30 Dec 2026 00:21:46 +0000
X-Mizu-Trace-ID: 6d0f15f98772f336
X-Migadu-Flow: FLOW_OUT
From: Marco Giunta <marco.giunta@linux.dev>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Tao Xiao <guanlan@awinic.com>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Marco Giunta <marco.giunta@linux.dev>,
	linux-sound@vger.kernel.org
Subject: [PATCH 1/5] ASoC: aw88395: use the generic DSP accessors in aw_dev_check_sram()
Date: Wed, 30 Dec 2026 01:21:29 +0100
Message-ID: <20261230002133.21595-2-marco.giunta@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230002133.21595-1-marco.giunta@linux.dev>
References: <20261230002133.21595-1-marco.giunta@linux.dev>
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

aw_dev_check_sram() holds dsp_lock for its whole duration, and calls
aw_dev_dsp_write_16bit() and aw_dev_dsp_read_16bit() directly, since
aw_dev_dsp_write() and aw_dev_dsp_read() would take the lock again.
As a result, the DSP chip select state is not cleared afterwards.

Hold dsp_lock only around the direct accesses to the DSP memory address
register, and use the generic accessors with AW_DSP_16_DATA for the DSP
memory tests, as the other DSP Awinic codecs (aw88166, aw88399) and the
vendor Android driver (aw883xx) do. This also allows the 16-bit helpers
to become private to the DSP access code.

While at it, add the missing newlines to the function's log messages, and
fix the inconsistent tab spacing.

Signed-off-by: Marco Giunta <marco.giunta@linux.dev>
---
Compile-tested only, as I only own an aw88399-powered device.

 sound/soc/codecs/aw88395/aw88395_device.c | 47 ++++++++++++-----------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/sound/soc/codecs/aw88395/aw88395_device.c b/sound/soc/codecs/aw88395/aw88395_device.c
index 2dd0b3b7de0d..782243f7c69f 100644
--- a/sound/soc/codecs/aw88395/aw88395_device.c
+++ b/sound/soc/codecs/aw88395/aw88395_device.c
@@ -1224,40 +1224,43 @@ static int aw_dev_check_sram(struct aw_device *aw_dev)
 {
 	unsigned int reg_val;
 
-	guard(mutex)(&aw_dev->dsp_lock);
-	/* check the odd bits of reg 0x40 */
-	regmap_write(aw_dev->regmap, AW88395_DSPMADD_REG, AW88395_DSP_ODD_NUM_BIT_TEST);
-	regmap_read(aw_dev->regmap, AW88395_DSPMADD_REG, &reg_val);
-	if (reg_val != AW88395_DSP_ODD_NUM_BIT_TEST) {
-		dev_err(aw_dev->dev, "check reg 0x40 odd bit failed, read[0x%x] != write[0x%x]",
+	scoped_guard(mutex, &aw_dev->dsp_lock) {
+		/* check the odd bits of reg 0x40 */
+		regmap_write(aw_dev->regmap, AW88395_DSPMADD_REG, AW88395_DSP_ODD_NUM_BIT_TEST);
+		regmap_read(aw_dev->regmap, AW88395_DSPMADD_REG, &reg_val);
+		if (reg_val != AW88395_DSP_ODD_NUM_BIT_TEST) {
+			dev_err(aw_dev->dev, "check reg 0x40 odd bit failed, read[0x%x] != write[0x%x]\n",
 				reg_val, AW88395_DSP_ODD_NUM_BIT_TEST);
-		return -EPERM;
-	}
+			return -EPERM;
+		}
 
-	/* check the even bits of reg 0x40 */
-	regmap_write(aw_dev->regmap, AW88395_DSPMADD_REG, AW88395_DSP_EVEN_NUM_BIT_TEST);
-	regmap_read(aw_dev->regmap, AW88395_DSPMADD_REG, &reg_val);
-	if (reg_val != AW88395_DSP_EVEN_NUM_BIT_TEST) {
-		dev_err(aw_dev->dev, "check reg 0x40 even bit failed, read[0x%x] != write[0x%x]",
+		/* check the even bits of reg 0x40 */
+		regmap_write(aw_dev->regmap, AW88395_DSPMADD_REG, AW88395_DSP_EVEN_NUM_BIT_TEST);
+		regmap_read(aw_dev->regmap, AW88395_DSPMADD_REG, &reg_val);
+		if (reg_val != AW88395_DSP_EVEN_NUM_BIT_TEST) {
+			dev_err(aw_dev->dev, "check reg 0x40 even bit failed, read[0x%x] != write[0x%x]\n",
 				reg_val, AW88395_DSP_EVEN_NUM_BIT_TEST);
-		return -EPERM;
+			return -EPERM;
+		}
 	}
 
 	/* check dsp_fw_base_addr */
-	aw_dev_dsp_write_16bit(aw_dev, AW88395_DSP_FW_ADDR,	AW88395_DSP_EVEN_NUM_BIT_TEST);
-	aw_dev_dsp_read_16bit(aw_dev, AW88395_DSP_FW_ADDR, &reg_val);
+	aw_dev_dsp_write(aw_dev, AW88395_DSP_FW_ADDR,
+			 AW88395_DSP_EVEN_NUM_BIT_TEST, AW_DSP_16_DATA);
+	aw_dev_dsp_read(aw_dev, AW88395_DSP_FW_ADDR, &reg_val, AW_DSP_16_DATA);
 	if (reg_val != AW88395_DSP_EVEN_NUM_BIT_TEST) {
-		dev_err(aw_dev->dev, "check dsp fw addr failed, read[0x%x] != write[0x%x]",
-						reg_val, AW88395_DSP_EVEN_NUM_BIT_TEST);
+		dev_err(aw_dev->dev, "check dsp fw addr failed, read[0x%x] != write[0x%x]\n",
+			reg_val, AW88395_DSP_EVEN_NUM_BIT_TEST);
 		return -EPERM;
 	}
 
 	/* check dsp_cfg_base_addr */
-	aw_dev_dsp_write_16bit(aw_dev, AW88395_DSP_CFG_ADDR, AW88395_DSP_ODD_NUM_BIT_TEST);
-	aw_dev_dsp_read_16bit(aw_dev, AW88395_DSP_CFG_ADDR, &reg_val);
+	aw_dev_dsp_write(aw_dev, AW88395_DSP_CFG_ADDR,
+			 AW88395_DSP_ODD_NUM_BIT_TEST, AW_DSP_16_DATA);
+	aw_dev_dsp_read(aw_dev, AW88395_DSP_CFG_ADDR, &reg_val, AW_DSP_16_DATA);
 	if (reg_val != AW88395_DSP_ODD_NUM_BIT_TEST) {
-		dev_err(aw_dev->dev, "check dsp cfg failed, read[0x%x] != write[0x%x]",
-						reg_val, AW88395_DSP_ODD_NUM_BIT_TEST);
+		dev_err(aw_dev->dev, "check dsp cfg failed, read[0x%x] != write[0x%x]\n",
+			reg_val, AW88395_DSP_ODD_NUM_BIT_TEST);
 		return -EPERM;
 	}
 
-- 
2.98.0

