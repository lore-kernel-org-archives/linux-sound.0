Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942755;
	b=kcIN3eGlnf3xoadnrSXsHKkY6rCdNWwhZ9NJgNYms5cs+lYVVGQEJ2z2lKOSuaZ8wBbw
	 kpjcrPexhp6P5FaHLqw/p1NKSVJPVX+Orcl9UpgBqWQR+p2iQUMInDW1Ecwt8PESUe/XS
	 GzFjXrPUYPP7wA2QD7lB15eB/WthPI5euLZb7LQV5FzWta8SCxT7Lt0dnAtyUnAulwb0e
	 Prd+YmL5H/qTQKeIM+7s/+rxo/Wh/VUc7J45ImR88b9B11pQxTI7jP+tPe60uEG5b9sZw
	 CSvypSmXJT0SNrJAfG34OANL3nzJWN0Su07ofo/ncPtxyV8Xz6qbumyVkaeqNf2DeXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942755;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=824vcMuTb99gbe/5EwNETFYQn5IVaxMlgPCypxDK65Y=;
	b=xOjWeLZ0LkSUEgRNUuGG8MYjvs/t3VFDxwy61BodR2nCidIi5ZohCZfWGSTzgDlfYX/n
	 NKboAtVFmM49YxjPip8AxF673/nSzTqjfobWfWEFxnXgEUSkvFN/8C6nTsIsftQaC2zcR
	 /EhvPiTC1sgDR3yFzIX6y4XcVm+lvr+jMRmgrLuGJjYroZxJ3rHPyKTG2o9ptSI72DCu4
	 pB3Mdr2MD+/Zd0CpwtE5X0D0hfZRKL1NzSoF3f6Zz2jIFxArb1j/FR0DM+TFHPIvE7nPu
	 Sz0Kp1aia0dvwlPTHRHle0tT3QpSyZ+1bm346ffHBdoBOrlDcdhIc0P6eOX6E8qKHPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TVy0yzrW;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3CE7606A31A;
	Tue, 22 Dec 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3CE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TVy0yzrW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=824vcMuTb99gbe/5EwNETFYQn5IVaxMlgP
	CypxDK65Y=; b=TVy0yzrWs2+bH+CmAdyAU4VElk2UfDD/8LjZ+r9S1k6+LTcwVF
	sTMFcUoZnvPsy1mxdjLYRlTbn2R9F7txo8o3xi/3avZ0RqVstbFcuaWPCRMViWIs
	fKLVLeqn18VqYmFCs71Os5I+Eq2OFjrAMSE9f0t2spy1hgi6d1Vr+kEuo=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S10;
	Tue, 22 Dec 2026 20:32:20 +0800 (CST)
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
Subject: [PATCH v3 08/11] ASoC: codecs: aw88461: simplify the profile loader
Date: Tue, 22 Dec 2026 20:32:10 +0800
Message-ID: <20261222123213.1311302-9-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S10
X-Coremail-Antispam: 1UD129KBjvJXoWxCF4kKFyDXw45GFW5Xr1DZFb_yoWrCry8pF
	n3Ja98trWjgr15Crs5Xa1UA3ZYvryftay5urykAw1Syw1avr1I9Fy8Ar10gFWfCFykCFsx
	XFWjqFZ5CFsxuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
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
	nUUI43ZEXa7IU8qYLDUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAtsc

Use a scoped firmware reference so the release path and the release label
disappear, allocate the image with devm_kzalloc_flex(), and keep the
register section as a pointer into that copy instead of duplicating it.

The register-address whitelist had no source other than one ACF image, and
regmap already rejects writes past max_register, so drop it.  The section
still must encode unused registers as 0xff with a zero value; a non-zero
sentinel is no longer dropped silently but fails the register write.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 sound/soc/codecs/aw88461.c | 69 +++++++++++---------------------------
 1 file changed, 19 insertions(+), 50 deletions(-)

diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
index 6695098fa1b7..1ececf85a293 100644
--- a/sound/soc/codecs/aw88461.c
+++ b/sound/soc/codecs/aw88461.c
@@ -135,7 +135,7 @@ static int aw88461_apply_seq(struct aw88461 *amp)
 		address = get_unaligned_le16(amp->seq + i);
 		value = get_unaligned_le16(amp->seq + i + 2);
 		/* PID 2308 has no software VCALB register; ff is its sentinel. */
-		if (address == 0xff)
+		if (address == 0xff && !value)
 			continue;
 		if (address == AW88461_SYSINTM)
 			value = 0xffff;
@@ -381,12 +381,11 @@ static int aw88461_music_profile(struct aw_device *aw_dev, u32 hdr_version)
 static int aw88461_load_profile(struct aw88461 *amp)
 {
 	struct aw_device *aw_dev = &amp->aw_dev;
-	const struct firmware *fw;
+	const struct firmware *fw __free(firmware) = NULL;
 	struct aw_container *cfg;
 	struct aw_cfg_hdr *hdr;
-	struct aw_sec_data_desc *regs = NULL;
+	struct aw_sec_data_desc *regs;
 	const char *name;
-	unsigned int i, address, value;
 	int idx, ret;
 
 	ret = device_property_read_string(aw_dev->dev, "firmware-name", &name);
@@ -395,62 +394,32 @@ static int aw88461_load_profile(struct aw88461 *amp)
 	ret = request_firmware(&fw, name, aw_dev->dev);
 	if (ret)
 		return ret;
-	if (fw->size < sizeof(struct aw_cfg_hdr)) {
-		ret = -EINVAL;
-		goto release;
-	}
-	if (fw->size > INT_MAX) {
-		ret = -EFBIG;
-		goto release;
-	}
-	cfg = devm_kzalloc(aw_dev->dev, struct_size(cfg, data, fw->size), GFP_KERNEL);
-	if (!cfg) {
-		ret = -ENOMEM;
-		goto release;
-	}
+	if (fw->size < sizeof(struct aw_cfg_hdr))
+		return -EINVAL;
+	if (fw->size > INT_MAX)
+		return -EFBIG;
+	cfg = devm_kzalloc_flex(aw_dev->dev, *cfg, data, fw->size);
+	if (!cfg)
+		return -ENOMEM;
 	cfg->len = fw->size;
 	memcpy(cfg->data, fw->data, fw->size);
 	ret = aw88395_dev_load_acf_check(aw_dev, cfg);
 	if (ret)
-		goto release;
+		return ret;
 	ret = aw88395_dev_cfg_load(aw_dev, cfg);
 	if (ret)
-		goto release;
+		return ret;
 	hdr = (struct aw_cfg_hdr *)cfg->data;
 	idx = aw88461_music_profile(aw_dev, hdr->hdr_version);
-	if (idx < 0) {
-		ret = idx;
-		goto release;
-	}
+	if (idx < 0)
+		return idx;
 	regs = &aw_dev->prof_info.prof_desc[idx].sec_desc[AW88395_DATA_TYPE_REG];
-	if (!regs->len || regs->len % 4) {
-		ret = -EINVAL;
-		goto release;
-	}
-	/* Validate the entire section before writing any of its registers. */
-	for (i = 0; i < regs->len; i += 4) {
-		address = get_unaligned_le16(regs->data + i);
-		value = get_unaligned_le16(regs->data + i + 2);
-		if (address == 0xff && !value)
-			continue;
-		if (!((address >= 3 && address <= 0x1f) ||
-		      (address >= 0x30 && address <= 0x38) ||
-		      (address >= 0x3a && address <= 0x3f) ||
-		      (address >= 0x50 && address <= 0x6d))) {
-			ret = -EINVAL;
-			goto release;
-		}
-	}
-	amp->seq = devm_kmemdup(aw_dev->dev, regs->data, regs->len, GFP_KERNEL);
-	if (!amp->seq) {
-		ret = -ENOMEM;
-		goto release;
-	}
+	if (!regs->len || regs->len % 4)
+		return -EINVAL;
+	/* The section lives in the devres-managed copy of the image. */
+	amp->seq = regs->data;
 	amp->seq_len = regs->len;
-	ret = aw88461_apply_seq(amp);
-release:
-	release_firmware(fw);
-	return ret;
+	return aw88461_apply_seq(amp);
 }
 
 static int aw88461_hw_params(struct snd_pcm_substream *substream,
-- 
2.53.0

