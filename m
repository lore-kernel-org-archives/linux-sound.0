Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414548;
	b=5HskUXgchhUGZ4cwi8IbsXOIsn51nxjilB5qKtrEXZzgGw5V9lKh0vAoYUY5+Bjgytib
	 oBlHMLZo7qQVb4fuJga+ZpRrGyNprhZ3F1cuEfu3t4AVosQy/wnC5FITsNKmdNoY6SHqu
	 bq6fOYfNx3a4tEW12WJwz9C25TVx8XVxgfSokeeu+n0d3MKv16m1sT3UCfWFAJre4Zt9P
	 hVA5rYD/SomZnnVTPLGQk7lEd+PYiLanZaJ0qQdWoG5tOkiMceYNl9bdhcMOgj4gWr4dn
	 4kJTww0KeHrjzzxNK/cVyb4kAdKta0zISJAezPQWOyLMgby67se5/SgVqWEmOzyUc2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8fJf3qj8PC2zogHmK99gLgrJjq6RERSCL4etSlqg+nI=;
	b=SUDS+8x+WSO1t5Am7Vgu6rJvixI6bApQaCCHjkpMONCJMtpOxZihzEIkUV51KQFRkjor
	 CHDvfI/j0b+0XKGJCchXYkcYdiiDq7x1LCF4+8CHWV/Hf6HXekkZ43lflPB9oUZ17DRc4
	 LNSFsmLiEepjZi4z/FCUPLIjffue1dfje7+RJKLojnTSf99F7jdrBC2S5HTNrdvYOD7Z/
	 yx7NakbD1tDBcI2pj6Xw1idIq57kyGfRZK5s1XEes4zKI2HfOp4R7tVdyPNRcr+6HCp+C
	 JBbUqhS3xI4si9+WO07bmaUA+82eU5P+0N6QsVZmr1zLDPTzsPQeEQUlDEkTRD2VX8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvKVTBbU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E680F606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 20:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E680F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvKVTBbU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so793985f8f.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 12:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414546; x=1797019346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8fJf3qj8PC2zogHmK99gLgrJjq6RERSCL4etSlqg+nI=;
        b=bvKVTBbU/iYDN6tETvoZkppdYNo542N5bYi+ZBffNy4wZYwvKl26MP62vBZv8Z0/JT
         hIOjPBlBQ9/is2sD2cNhGDz94ZvGEfPrkw1DTVcWjq6Vqc2ei/7EyHmZfUS3WmNGkOzt
         YkidoS4fdb3zvoRpokAsM+xLkYvqGQeBZvgXQkPmCwq+ED5Hf5hWprnoWmDc3Kdj+h9p
         5TicxeukSgnSRvcijMPU/3ZIwRiO5757GswKdGYC+LQv06Y8GO4eCAjuDm88gaesRCbq
         tP2ASAnCPnPmsVp+HY8v16iyBUkqX4XVjXkCmWQhYPHTvxW8SAMggr/t3wdHmIa3laUx
         R/6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414546; x=1797019346;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8fJf3qj8PC2zogHmK99gLgrJjq6RERSCL4etSlqg+nI=;
        b=n/XdbWOuIpYlOmwyhSVIlXUBpjlIgqXo+7pbtmGqtXRB62sB3ior+ERcCVcorvc8ns
         xnrmYcXlLkleK40JLCdRG2xZog2zHZHgjVAAGJi3v/h4L+G0j/dPYmstaWddafk6eT/Y
         rIbFCfn9qAqRhpb1H8h9HEb5u2TGRz+M9iDuNCLHFAv5+6lS1W8mRnqIim+T3TVd3Hce
         9unwy4t7iJR17K86D2Y2d+OH870ihgZLxNkIKaNN5ApF91wJpasK6YVRwvzMrBLYhgHn
         l/eI60Y7UVS6Acnr79Q8HaWI7A83VK1cO1/IrOG9eosbEigTjw0xHEr8oSNqDP5l7Joz
         b1BQ==
X-Forwarded-Encrypted: i=1; AL+hErG2dcBexq2J5tyUxmeqF19T548ja+jubxvD4pVXiLAechYkF8bNZ4GucnOc+HjFrTnhWSmUOn54IrNHXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2l3CUAOWJhdEgCjkGL1BzUlG4eODSlOhzhdrJmcSO/K3DrklK
	R+uMridB8wNAqrNF9y1bZ6OImcx+WDrLZFV+hS9eTdhtOo9aqALm+2k8
X-Gm-Gg: AZFdTZfi6cKo1Xsrp7s+wY7NF5/WNBMeTldp3zCJAMUN6LH0KbAbFLY7oovDnK02mIE
	2OuB6UGQbh5JcrYquGSYwFS7cfX9c64RLXc9Exst4MYCQJ+Xc3gMFTAEn80XUnZivxoJvYzw0LN
	sUTmCU3t+10ATY7Cvt3J0n4ILmKLMej5Eu9k4rlfb/wTpkhrw7ckKeklhp63sWZZ5aq+gcp4IxW
	wBwWzP6hgm7yxcANZC9v2hpq1fkIOKV0tR6SsybX4mQ6bwTPexEQAjXCUiFcgdBYeXGKgRRqHNA
	UaKVyGCnmnumHOwZdc4ydYoZWKW0fzBTIOCy7UlyO+FDFGYOTgttD0KvFXat+p0/VlHD3/zAm+5
	hKOasU4LZ42zRjVbXuzFreR1WrYSxc7y8VdevSLNIurCT8UKKVrcuJGCnT7hKjJFDwhP5QtZUES
	rBfND3UK/QAizXy/T10tlJRKgKtF0WNQ8Ht6QedUbTngVRHm+9gsq758CQh70nhT5S7FjpBEGx1
	fewJw8x/aQM+kT6gfFNR1d2iCPpG9in7xzvkD241iQblX9wOzd+U5ChqU/XTz2DjrHtDmEzu+2r
	ZEgwkKG7gVyfyNt7nj7WP69Tk2Wt4CtHIrozMgdYIPL15QZNnB7mtc3/p3p4Xiy/c6OxVp4V79o
	L3/8=
X-Received: by 2002:a05:6000:4501:b0:4b4:2ce4:6dc1 with SMTP id ffacd0b85a97d-4d1ea4b3fb9mr4958194f8f.44.1796414546163;
        Fri, 04 Dec 2026 12:02:26 -0800 (PST)
Received: from andev-BOM-WXX9 ([88.230.183.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm7087188f8f.56.2026.12.04.12.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:02:25 -0800 (PST)
From: =?UTF-8?q?Bahad=C4=B1r=20Hamza=20=C3=96zt=C3=BCrk?= <bahadirhamza2@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	=?UTF-8?q?Bahad=C4=B1r=20Hamza=20=C3=96zt=C3=BCrk?= <bahadirhamza2@gmail.com>
Subject: [PATCH] ASoC: amd: acp: add DMIC capture switch with mic mute LED support
Date: Fri,  4 Dec 2026 23:01:15 +0300
Message-ID: <20261204200115.10636-1-bahadirhamza2@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On ACP platforms using the legacy PDM path (e.g. Huawei MateBook
D15/D16/14 AMD with the acp3x-es83xx machine driver), the internal
digital microphone has no capture switch. User space can only mute it
in software, so the ctl-led layer never sees a mute and the mic mute
LED (exposed as platform::micmute by huawei-wmi) never lights up.

Register-level experiments on a MateBook D15 (BOM-WXX9, Renoir)
found no usable hardware mute in the ACP PDM block:
 - the gain field in ACP_WOV_MISC_CTRL[4:3] only attenuates (~19 dB)
 - clearing ACP_WOV_PDM_ENABLE stalls the DMA and the stream
 - ACP_WOV_MISC_CTRL bit 5 gates the PDM data, but the decimator then
   outputs a constant full-scale negative DC value instead of silence

Add a "DMIC Capture Switch" control with SNDRV_CTL_ELEM_ACCESS_MIC_LED
and implement the mute in software: while the switch is off, captured
data between the last handled position and the current hardware
position is cleared in the .pointer callback, before the hw_ptr is
updated, so neither period-based nor mmap readers can observe it.

The control is only added when the ACP PDM controller is present.

Tested on Huawei MateBook D15 (BOM-WXX9): with the switch off the
recording is digital silence, the stream keeps running and the mic
mute LED follows the switch.

Signed-off-by: Bahadır Hamza Öztürk <bahadirhamza2@gmail.com>
---
 sound/soc/amd/acp/acp-platform.c | 78 ++++++++++++++++++++++++++++++++
 sound/soc/amd/acp/amd.h          |  2 +
 2 files changed, 80 insertions(+)

diff --git a/sound/soc/amd/acp/acp-platform.c b/sound/soc/amd/acp/acp-platform.c
index f2c885377..2163e233e 100644
--- a/sound/soc/amd/acp/acp-platform.c
+++ b/sound/soc/amd/acp/acp-platform.c
@@ -268,10 +268,33 @@ static int acp_dma_hw_params(struct snd_soc_component *component,
 	/* Configure ACP DMA block with params */
 	config_pte_for_stream(chip, stream);
 	config_acp_dma(chip, stream, size);
+	stream->mute_pos = 0;
 
 	return 0;
 }
 
+/*
+ * The ACP PDM block has no mute control, so mute the DMIC in software:
+ * every captured byte between the last handled position and the
+ * current hardware position is cleared before user space can see it.
+ * This is called from the .pointer callback, which runs before any
+ * hw_ptr update, so it covers both period interrupts and mmap readers
+ * that query the position in between.
+ */
+static void acp_dmic_soft_mute(struct snd_pcm_substream *substream,
+			       struct acp_stream *stream, u32 pos, u32 buffersize)
+{
+	unsigned char *area = substream->runtime->dma_area;
+	u32 start = stream->mute_pos;
+
+	if (start <= pos) {
+		memset(area + start, 0, pos - start);
+	} else {
+		memset(area + start, 0, buffersize - start);
+		memset(area, 0, pos);
+	}
+}
+
 static snd_pcm_uframes_t acp_dma_pointer(struct snd_soc_component *component,
 					 struct snd_pcm_substream *substream)
 {
@@ -291,6 +314,13 @@ static snd_pcm_uframes_t acp_dma_pointer(struct snd_soc_component *component,
 
 	pos = do_div(bytescount, buffersize);
 
+	if (stream->dai_id == DMIC_INSTANCE &&
+	    substream->stream == SNDRV_PCM_STREAM_CAPTURE) {
+		if (READ_ONCE(chip->dmic_mute))
+			acp_dmic_soft_mute(substream, stream, pos, buffersize);
+		stream->mute_pos = pos;
+	}
+
 	return bytes_to_frames(substream->runtime, pos);
 }
 
@@ -320,8 +350,56 @@ static int acp_dma_close(struct snd_soc_component *component,
 	return 0;
 }
 
+static int acp_dmic_switch_get(struct snd_kcontrol *kcontrol,
+			       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct acp_chip_info *chip = dev_get_drvdata(component->dev->parent);
+
+	ucontrol->value.integer.value[0] = !READ_ONCE(chip->dmic_mute);
+	return 0;
+}
+
+static int acp_dmic_switch_put(struct snd_kcontrol *kcontrol,
+			       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct acp_chip_info *chip = dev_get_drvdata(component->dev->parent);
+	bool mute = !ucontrol->value.integer.value[0];
+
+	if (mute == READ_ONCE(chip->dmic_mute))
+		return 0;
+
+	WRITE_ONCE(chip->dmic_mute, mute);
+	return 1;
+}
+
+static const struct snd_kcontrol_new acp_dmic_controls[] = {
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "DMIC Capture Switch",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READWRITE |
+			  SNDRV_CTL_ELEM_ACCESS_MIC_LED,
+		.info	= snd_ctl_boolean_mono_info,
+		.get	= acp_dmic_switch_get,
+		.put	= acp_dmic_switch_put,
+	},
+};
+
+static int acp_pcm_probe(struct snd_soc_component *component)
+{
+	struct acp_chip_info *chip = dev_get_drvdata(component->dev->parent);
+
+	if (!chip->is_pdm_dev)
+		return 0;
+
+	return snd_soc_add_component_controls(component, acp_dmic_controls,
+					      ARRAY_SIZE(acp_dmic_controls));
+}
+
 static const struct snd_soc_component_driver acp_pcm_component = {
 	.name			= DRV_NAME,
+	.probe			= acp_pcm_probe,
 	.open			= acp_dma_open,
 	.close			= acp_dma_close,
 	.hw_params		= acp_dma_hw_params,
diff --git a/sound/soc/amd/acp/amd.h b/sound/soc/amd/acp/amd.h
index 73a028e67..4fc7b85f9 100644
--- a/sound/soc/amd/acp/amd.h
+++ b/sound/soc/amd/acp/amd.h
@@ -170,6 +170,7 @@ struct acp_chip_info {
 	bool is_pdm_config;	/* flag set to true when PDM configuration is selected from BIOS */
 	bool is_i2s_config;	/* flag set to true when I2S configuration is selected from BIOS */
 	bool tdm_mode;
+	bool dmic_mute;		/* set when the "DMIC Capture Switch" is off */
 };
 
 struct acp_stream {
@@ -183,6 +184,7 @@ struct acp_stream {
 	u32 reg_offset;
 	u32 pte_offset;
 	u32 fifo_offset;
+	u32 mute_pos;		/* DMIC: buffer offset already handled by soft mute */
 };
 
 struct acp_resource {
-- 
2.53.0

