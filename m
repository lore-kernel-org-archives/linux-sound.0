Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290489;
	b=YZAUqZRX0CX9rUA6OZ+HMcK8ATkf+DtqSxluSGlupGUdQe+Twjw+pqYF38iEimlPed7W
	 govUvRK11Wm511bS5h4xNBgyzyKzPiHEwu/j7ezQ6lQoh27AAvbg0/G3bIli56igfqLeR
	 u/89rcPqfkBgNupgE8t8H3iTqk48V6/KqQPKbTFcmvTLMpTLzljc38kcv7/Bsn/6KNYYm
	 BxevZdgMiFkVkNMBTsHvxKwZdVqBJxmG/RWIb9KmJy6TuRZZsNCYxuE4sihJ/xF784a6r
	 /yUXPMi9Zr0zHsCs5jk1typ/lCpmhh495ZJldtzUhzBb+Bc8y+bco3gYxKxLkL9smBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7xw5weOPGENjmbRaZ9cvRfXkS+tOabRNmV5/U9LTGME=;
	b=LeKYO5qfHPx/IgyPqf5cfXNodEMQsA9fvQIJN560Jh45KvFo4dS0dxYy9o4cVM8mlNya
	 U4leL7rs4JA8j8P835Kmxp3B5iU26nvkbKx6YjdIHvVvayjtW/S2xyKwl2ax4iBzirdVc
	 gBvzt93TSSkAnKvrtnjunRMrOr2fqyhCNlQfoTnPJcqSEI0liEdPb8ZRIrMQHNMy9r3Un
	 60IawsNcBlWSLrhJq81K1hL3gI2xGPoMdp6GvmiEX/uQrFwdBYj+9kDxywjP92d4+WlZa
	 gLu5KyQwQZiRK7bSlVvUR414IReYcq1EiCrVnB6hc86FLD8B9JWfN5IgThbyPBTIpiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1Is+rIv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A11D606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A11D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1Is+rIv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so3197969f8f.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 05:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798290487; x=1798895287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7xw5weOPGENjmbRaZ9cvRfXkS+tOabRNmV5/U9LTGME=;
        b=T1Is+rIvpKcHxQW1EOQjPByWfq6+Wdj2DBBtqJ32Et5UilTaoutJ4Tke0KtLTj6GE4
         mhiffo7ZGDiRqU42AqDMZttbKrT1n+52mi3Ak/0rLBrYLBXKCBaCeKy2V8Ry7FDVy/OF
         OmQ3EFhfT3m8WOOP5KZbeKYgADh63i/x2Vh4KArypnVVl2v5G6SBwTIFb+cHCqajj7Up
         mRkNTDWMxBCyh47+KYMrNen5kz93io73yPE6pXrIgSb3CZ8eAoYJFb5/Rk5gVfpxuwfY
         HGc9ilESUBvxOJcS4WFNsWc4Hn9N6G42oXmnU0k3MuUn0ZkAEk0zsK3sawLyivE83YMl
         aORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290487; x=1798895287;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7xw5weOPGENjmbRaZ9cvRfXkS+tOabRNmV5/U9LTGME=;
        b=C57ih5leyNTuuUapI7/wj6gYFbwwN2ql8+coDmDz8ZvYNWmmVeXTbZi80Ujg49Apz+
         Mug5e4oB8mtCERBH/bucpHdYSfuzdXL2dLhOWZvMrrYtPYiM2Y+Fh7jmQamkAxwK2EgG
         oz112PnbtskBLkNIMrB5Q895SAAjtB1fYCivh550d42ZNeKIHCBD8BDGVmjqxu+FFxNc
         mIQJAS4GTwhCdJBMGTqNay7y+aCpBsWiIHsR11UcFOCuLKXNtkdwKN727v7LIxz1+Q7/
         ax7RWUfszKycCeQf/WLi/Ko/6jZDUbu0sWlE/hgfTcLovIRYDqVpD6izho8BR2IIowBt
         iY3w==
X-Forwarded-Encrypted: i=1; AL+hErHS6pOxuXZu1R40XBWaaqH98xbJE9djWvkfMVfI8YFhq1aks8T0TElcRlpI4z6MMHV0iCJOcPC/Cz0P7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtTKWOKxvKVJZR+zGX8KRfh2eaZwYodKn2pFluOSEpJG4wFAVn
	0W3jGJINmPzMwju8GptTezE0UMeLgFI8d7+wiTyl/84S5Q9AmjmqXgNTKTmDbnADv54=
X-Gm-Gg: AZFdTZfVeZbg/nNlsN3V2OuHWsU5jkNzw+0Wo98FEMYrD9e3VaTkQZoenkNu2/fyI8N
	BQhHgw9BeNVJHdUaTO5VrnUNRXYbe+MDr1J6vytCFB6jPsLKS3i1zioatd/vXkjI8jpVy8fWydf
	dIkwJYRyKkloZlnny1baPIIOiZeVsRg2dhcLz2v+0241CqHCQuwp+qOmX/cCVh9U2EZq7sASsve
	Vk/2BObgwHE64lzd4u1hmjifhpnv1BjEkLuJTbWL+x9V/MogdX9358VXGpJC7n2XZLmsMAlcj6A
	tlRCgJYZPbIZXOGSZZgRCr4FaC04iwnC6+Yu7/AVhzDIstajE2UP9/00OWMVJCmVrOXDMvXe1a9
	QF4BomY850tJgk034gdSEXyWcyU7K2CoHhieqmjwiUoFs34Q2xIvNYvmkgane3L8Bxt8RHQLgv5
	Ou1g4dVNfRmd3p64By/3jQStsM4L8K6w3X7gjYvuCnLxTi1C2oaPbQoevbWTLhVcY1gymON81vJ
	zSkE27OvmQjCnvkKhrE3O5NzJ6eg1b0iX/zslwn4UulhwQi+vrXr8dKiANvbMw2eEgyub1hCRMJ
	H8EEtQWK0TFHocM+j3NWxP6u35Ma7qCkTi0EG4ajIH2U4LLPOVihCAVYBCqLfHTa2R10kfiFQgH
	1u2M=
X-Received: by 2002:a5d:64c3:0:b0:4ed:8e9c:3788 with SMTP id ffacd0b85a97d-4f00def1e9dmr22608334f8f.53.1798290487210;
        Sat, 26 Dec 2026 05:08:07 -0800 (PST)
Received: from andev-BOM-WXX9 ([88.230.84.42])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm45120128f8f.58.2026.12.26.05.08.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:06 -0800 (PST)
From: =?UTF-8?q?Bahad=C4=B1r=20Hamza=20=C3=96zt=C3=BCrk?= <bahadirhamza2@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com,
	Vijendar.Mukunda@amd.com
Cc: venkataprasad.potturu@amd.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	=?UTF-8?q?Bahad=C4=B1r=20Hamza=20=C3=96zt=C3=BCrk?= <bahadirhamza2@gmail.com>
Subject: [PATCH v3] ASoC: amd: acp: add DMIC capture switch for Renoir
Date: Sat, 26 Dec 2026 16:07:34 +0300
Message-ID: <20261226130734.22061-1-bahadirhamza2@gmail.com>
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

On Renoir machines using the ACP PDM microphone, e.g. Huawei MateBook
D15 AMD with the acp3x-es83xx machine driver, the internal digital
microphone has no capture switch. User space can only mute it in
software, so the mic mute LED (platform::micmute from huawei-wmi)
cannot follow the mute state.

The ACP PDM block has no documented mute. Experiments on a MateBook D15
(BOM-WXX9, Renoir):
 - the gain field in ACP_WOV_MISC_CTRL[4:3] only attenuates (~19 dB)
 - clearing ACP_WOV_PDM_ENABLE stalls the DMA and the stream
 - ACP_WOV_MISC_CTRL bit 5 gates the PDM data input: no microphone data
   reaches memory and the stream keeps running, but the decimator then
   outputs a constant full-scale negative value instead of silence

Add a "DMIC Capture Switch" control. While it is off, gate the PDM data
input with bit 5 and clear the data captured since the last position
read before user space is told about it, which turns the gated constant
into silence. Data reported before that is left alone.

When the gate opens, the decimator produces a full-scale step of about
1 ms, so go on clearing for 10 ms after unmuting. Reset the clearing
state in prepare and on resume, where the byte count starts again and
the gate has to be set again. When the byte count restarts on resume or
after a pause, the PCM core also reports the rest of the old lap of the
ring buffer, so clear that part too.

Only register the control on Renoir, the only revision on which the
effect of bit 5 has been verified.

The control does not set SNDRV_CTL_ELEM_ACCESS_MIC_LED: on systems
where the PDM microphone is a second card next to HDA, an always
unmuted LED control would keep the mic mute LED off. Machines that
want the LED to follow the switch can attach it from UCM.

The mute state is kept in the platform data, which is valid from probe
on, rather than in the PCI drvdata, which is only set after the machine
driver may already have probed.

The code and this changelog were written with the help of an AI coding
assistant (Claude). I reviewed the change and tested it on the hardware
above.

Signed-off-by: Bahadır Hamza Öztürk <bahadirhamza2@gmail.com>
---
Changes in v3 (the first three from Mark Brown's review):
- Reset the clearing state in prepare and on resume.
- Only clear the data captured since the last position read instead of
  the whole buffer. Audio reported before the mute is kept.
- Only register the control on Renoir, and only if the PDM controller
  is present.
- When the byte count restarts on resume or after a pause, also clear
  the rest of the old lap of the ring buffer, which the PCM core reports
  as new data. This is needed now that the whole buffer is no longer
  cleared on each position read.
- Do not read ACP_WOV_MISC_CTRL on each position read while muted
  (Sashiko).
- State in the commit message that an AI assistant was used. This was
  also the case for v1 and v2, where I failed to mention it.

Tested on a MateBook D15 with the patch applied to the 7.0 Ubuntu
kernel: mute and unmute while recording, starting and restarting the
stream while muted and 1 to 50 ms after unmuting, pausing before and
after muting, suspend/resume while muted, and the mic mute key with its
LED attached from UCM. Build tested only on for-next.

AMD folks: the question from v2 is still open. Bit 5 of
ACP_WOV_MISC_CTRL is not documented in the driver, I only know its
effect from tests on this laptop. Is there a proper name for it, or a
better way to mute the PDM input?

v2: https://lore.kernel.org/linux-sound/20261204211751.13825-1-bahadirhamza2@gmail.com/
v1: https://lore.kernel.org/linux-sound/20261204200115.10636-1-bahadirhamza2@gmail.com/

 sound/soc/amd/acp/acp-legacy-common.c |   2 +
 sound/soc/amd/acp/acp-pdm.c           |   1 +
 sound/soc/amd/acp/acp-platform.c      | 124 +++++++++++++++++++++++++-
 sound/soc/amd/acp/amd.h               |  77 ++++++++++++++++
 4 files changed, 203 insertions(+), 1 deletion(-)

diff --git a/sound/soc/amd/acp/acp-legacy-common.c b/sound/soc/amd/acp/acp-legacy-common.c
index 9c0528a7d..e48cf6f9c 100644
--- a/sound/soc/amd/acp/acp-legacy-common.c
+++ b/sound/soc/amd/acp/acp-legacy-common.c
@@ -178,6 +178,8 @@ static void set_acp_pdm_clk(struct snd_pcm_substream *substream,
 	pdm_ctrl = readl(chip->base + ACP_WOV_MISC_CTRL);
 	pdm_ctrl |= PDM_MISC_CTRL_MASK;
 	writel(pdm_ctrl, chip->base + ACP_WOV_MISC_CTRL);
+	/* The gate is lost over suspend, set it again before the stream resumes */
+	acp_dmic_reset_mute(chip, substream->runtime);
 	set_acp_pdm_ring_buffer(substream, dai);
 }
 
diff --git a/sound/soc/amd/acp/acp-pdm.c b/sound/soc/amd/acp/acp-pdm.c
index 1bfc34c2a..d9ee5e6fb 100644
--- a/sound/soc/amd/acp/acp-pdm.c
+++ b/sound/soc/amd/acp/acp-pdm.c
@@ -40,6 +40,7 @@ static int acp_dmic_prepare(struct snd_pcm_substream *substream,
 	dmic_ctrl = readl(chip->base + ACP_WOV_MISC_CTRL);
 	dmic_ctrl |= PDM_MISC_CTRL_MASK;
 	writel(dmic_ctrl, chip->base + ACP_WOV_MISC_CTRL);
+	acp_dmic_reset_mute(chip, substream->runtime);
 
 	period_bytes = frames_to_bytes(substream->runtime,
 			substream->runtime->period_size);
diff --git a/sound/soc/amd/acp/acp-platform.c b/sound/soc/amd/acp/acp-platform.c
index f2c885377..7928b3701 100644
--- a/sound/soc/amd/acp/acp-platform.c
+++ b/sound/soc/amd/acp/acp-platform.c
@@ -272,6 +272,74 @@ static int acp_dma_hw_params(struct snd_soc_component *component,
 	return 0;
 }
 
+/*
+ * Mute for the PDM microphone. The ACP PDM block has no mute control.
+ * The PDM data input can be gated, which keeps microphone data out of
+ * memory, but the decimator then outputs a constant full-scale value
+ * instead of silence. So while muted the data captured since the last
+ * position read is also cleared, before user space is told about it.
+ * After unmuting, clearing goes on for ACP_DMIC_SETTLE_MS, which drops the
+ * full-scale step the decimator produces when the gate opens.
+ *
+ * The mute state lives in the platform data, which is valid from probe on.
+ */
+#define ACP_DMIC_SETTLE_MS	10
+
+/* Clear the part of the ring buffer between two byte counts */
+static void acp_dmic_clear(struct snd_pcm_runtime *runtime, u64 from, u64 to,
+			   u32 buffersize)
+{
+	u32 start, size, chunk;
+
+	size = min_t(u64, to - from, buffersize);
+	start = do_div(from, buffersize);
+	chunk = min(size, buffersize - start);
+
+	memset(runtime->dma_area + start, 0, chunk);
+	memset(runtime->dma_area, 0, size - chunk);
+}
+
+static void acp_dmic_mute_update(struct acp_chip_info *pdata,
+				 struct snd_pcm_runtime *runtime,
+				 struct acp_stream *stream, u64 total,
+				 u32 buffersize)
+{
+	bool mute = READ_ONCE(pdata->dmic_mute);
+	u64 from = stream->dmic_last_pos;
+	u64 to = total;
+	u64 settled;
+
+	stream->dmic_last_pos = total;
+	acp_dmic_update_gate(pdata, mute);
+
+	/* The byte count started again from zero, e.g. after a pause */
+	if (total < from) {
+		if (mute || stream->dmic_clearing)
+			acp_dmic_clear_old_lap(runtime, from);
+		from = 0;
+		stream->dmic_open_pos = U64_MAX;
+	}
+
+	if (mute) {
+		stream->dmic_clearing = true;
+		stream->dmic_open_pos = U64_MAX;
+	} else if (!stream->dmic_clearing) {
+		return;
+	} else if (stream->dmic_open_pos == U64_MAX) {
+		stream->dmic_open_pos = total;
+	} else {
+		settled = stream->dmic_open_pos +
+			  frames_to_bytes(runtime, runtime->rate / 1000 *
+					  ACP_DMIC_SETTLE_MS);
+		if (total >= settled) {
+			stream->dmic_clearing = false;
+			to = settled;
+		}
+	}
+
+	acp_dmic_clear(runtime, from, to, buffersize);
+}
+
 static snd_pcm_uframes_t acp_dma_pointer(struct snd_soc_component *component,
 					 struct snd_pcm_substream *substream)
 {
@@ -279,7 +347,7 @@ static snd_pcm_uframes_t acp_dma_pointer(struct snd_soc_component *component,
 	struct acp_chip_info *chip = dev_get_drvdata(dev->parent);
 	struct acp_stream *stream = substream->runtime->private_data;
 	u32 pos, buffersize;
-	u64 bytescount;
+	u64 bytescount, total;
 
 	buffersize = frames_to_bytes(substream->runtime,
 				     substream->runtime->buffer_size);
@@ -289,8 +357,14 @@ static snd_pcm_uframes_t acp_dma_pointer(struct snd_soc_component *component,
 	if (bytescount > stream->bytescount)
 		bytescount -= stream->bytescount;
 
+	total = bytescount;
 	pos = do_div(bytescount, buffersize);
 
+	if (stream->dai_id == DMIC_INSTANCE &&
+	    substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		acp_dmic_mute_update(dev_get_platdata(dev), substream->runtime,
+				     stream, total, buffersize);
+
 	return bytes_to_frames(substream->runtime, pos);
 }
 
@@ -320,8 +394,56 @@ static int acp_dma_close(struct snd_soc_component *component,
 	return 0;
 }
 
+static int acp_dmic_switch_get(struct snd_kcontrol *kcontrol,
+			       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct acp_chip_info *pdata = dev_get_platdata(component->dev);
+
+	ucontrol->value.integer.value[0] = !READ_ONCE(pdata->dmic_mute);
+	return 0;
+}
+
+static int acp_dmic_switch_put(struct snd_kcontrol *kcontrol,
+			       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct acp_chip_info *pdata = dev_get_platdata(component->dev);
+	bool mute = !ucontrol->value.integer.value[0];
+
+	if (mute == READ_ONCE(pdata->dmic_mute))
+		return 0;
+
+	/* Applied by the next prepare or position read */
+	WRITE_ONCE(pdata->dmic_mute, mute);
+	return 1;
+}
+
+static const struct snd_kcontrol_new acp_dmic_controls[] = {
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "DMIC Capture Switch",
+		.info	= snd_ctl_boolean_mono_info,
+		.get	= acp_dmic_switch_get,
+		.put	= acp_dmic_switch_put,
+	},
+};
+
+static int acp_pcm_probe(struct snd_soc_component *component)
+{
+	struct acp_chip_info *pdata = dev_get_platdata(component->dev);
+
+	/* The PDM data gate has only been verified on Renoir */
+	if (pdata->acp_rev != ACP_RN_PCI_ID || !pdata->is_pdm_dev)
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
index 73a028e67..5dc8b85a1 100644
--- a/sound/soc/amd/acp/amd.h
+++ b/sound/soc/amd/acp/amd.h
@@ -131,6 +131,11 @@
 #define PDM_DEC_64              0x2
 #define PDM_CLK_FREQ_MASK       0x07
 #define PDM_MISC_CTRL_MASK      0x18
+/*
+ * Not documented: with this bit set the PDM data input is gated and the
+ * decimator outputs a constant value instead of microphone data.
+ */
+#define PDM_MISC_DATA_GATE      BIT(5)
 #define PDM_ENABLE              0x01
 #define PDM_DISABLE             0x00
 #define DMA_EN_MASK             0x02
@@ -170,6 +175,8 @@ struct acp_chip_info {
 	bool is_pdm_config;	/* flag set to true when PDM configuration is selected from BIOS */
 	bool is_i2s_config;	/* flag set to true when I2S configuration is selected from BIOS */
 	bool tdm_mode;
+	bool dmic_mute;		/* "DMIC Capture Switch" is off */
+	bool dmic_gated;	/* PDM_MISC_DATA_GATE was set by the driver */
 };
 
 struct acp_stream {
@@ -183,6 +190,9 @@ struct acp_stream {
 	u32 reg_offset;
 	u32 pte_offset;
 	u32 fifo_offset;
+	bool dmic_clearing;	/* new DMIC data is being cleared */
+	u64 dmic_open_pos;	/* byte count when the gate was opened */
+	u64 dmic_last_pos;	/* byte count at the last position read */
 };
 
 struct acp_resource {
@@ -362,4 +372,71 @@ static inline u64 acp_get_byte_count(struct acp_chip_info *chip, int dai_id, int
 POINTER_RETURN_BYTES:
 	return byte_count;
 }
+
+/*
+ * Gate the PDM data input while the DMIC is muted. Only Renoir offers the
+ * mute control, so dmic_mute is never set on other revisions. The bit is
+ * only cleared again if the driver set it. The mute state is passed in, so
+ * a caller that also acts on it uses the same state as the gate.
+ */
+static inline void acp_dmic_update_gate(struct acp_chip_info *pdata, bool mute)
+{
+	u32 ctrl, val;
+
+	if (mute == pdata->dmic_gated)
+		return;
+
+	ctrl = readl(pdata->base + ACP_WOV_MISC_CTRL);
+	val = mute ? ctrl | PDM_MISC_DATA_GATE : ctrl & ~PDM_MISC_DATA_GATE;
+	if (val != ctrl)
+		writel(val, pdata->base + ACP_WOV_MISC_CTRL);
+	pdata->dmic_gated = mute;
+}
+
+/*
+ * When the DMA starts again at the beginning of the ring buffer without a
+ * prepare, the PCM core takes that for a wraparound and also reports the
+ * rest of the old lap. That part may hold data captured after the last
+ * position read, so it has to be cleared as well.
+ */
+static inline void acp_dmic_clear_old_lap(struct snd_pcm_runtime *runtime,
+					  u64 last_pos)
+{
+	u32 buffersize = frames_to_bytes(runtime, runtime->buffer_size);
+	u32 pos;
+
+	/* On resume the stream may be open without a buffer */
+	if (!runtime->dma_area || !buffersize)
+		return;
+
+	pos = do_div(last_pos, buffersize);
+	memset(runtime->dma_area + pos, 0, buffersize - pos);
+}
+
+/*
+ * Bring the gate and the clearing state in sync before a stream is started
+ * or resumed. If the gate was closed until now, the data captured first has
+ * to be cleared even when the DMIC is no longer muted.
+ */
+static inline void acp_dmic_reset_mute(struct acp_chip_info *pdata,
+				       struct snd_pcm_runtime *runtime)
+{
+	struct acp_stream *stream = runtime->private_data;
+	bool mute = READ_ONCE(pdata->dmic_mute);
+
+	if (mute || pdata->dmic_gated)
+		stream->dmic_clearing = true;
+
+	if (stream->dmic_clearing)
+		acp_dmic_clear_old_lap(runtime, stream->dmic_last_pos);
+
+	stream->dmic_open_pos = U64_MAX;
+	stream->dmic_last_pos = 0;
+
+	/* The bit may have been lost over suspend, set it in any case */
+	if (mute)
+		pdata->dmic_gated = false;
+	acp_dmic_update_gate(pdata, mute);
+}
+
 #endif
-- 
2.53.0

