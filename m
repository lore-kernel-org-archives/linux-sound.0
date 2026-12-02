Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181460;
	b=pVXiUd9D+F6HLBkL7CwSFGeDP3ovnODVZVTZXHKRkPybywQpB7bxNrYD1oSIlf5A67D6
	 bROCNTma5DlYSAHMTp+5/0C374zgS5dvij3VJ+OYif6v/+iDRp/Iaf4iRuH1qmrdBVvjK
	 7DeqeOgJ9eroLQ6ymaU+OviyBCpn0ogK1fdclCMe935h01nJ5SML56hALUYGdmQe7f4S7
	 4906pa3SIPycC2ScdQSpO3QbtFMzRXzdZfIn8nVyBdQfFF8TaR5wMJdfArfxqp4BZdwiz
	 SNIYfEpgen7/B2fd+BSeTa+a24IqkCgoExo02BpLD5Zt4ACQG5/pbjaUZnOgZTxkOfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TNhzfz6El9lGBdCU9kzS05JDijAhGU5Sz/wWO0u7ehU=;
	b=mwBpIgt5ydVSQFJC4x8FO4chFfLPCPUJ0pPAglpB8Nr6jqMx7kXuHyqaQM4S5bHT3TUP
	 W6DqKEGBXira7L4FNL/ZvHmIJGDJLyYU9G/FvW5GBYTEthRItmj5Y8YeasM0TPWZiJlPs
	 lStg4A7EnP5s/u8N55gNHZifzP21e12AdlqjHqvwqkbwwSdZvEZIIt87mmkHJAaXR1miM
	 ODPuArjwiNxSc+uck+hRLhyEt/QwCwcOJ4q27wI5m5TP+jrW+AExHmcCPkEqRlbmKtUu9
	 VBYRnMf4HMv9ZZWrXk8By5KXH8/oVbb+X08+FX/9GtrCU2oJtsPr4kkiEv88Dz6uZ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcxS2dnv;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05066606A6BC
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 03:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05066606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcxS2dnv
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so63532745e9.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 19:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181457; x=1796786257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNhzfz6El9lGBdCU9kzS05JDijAhGU5Sz/wWO0u7ehU=;
        b=jcxS2dnv90pUVP5810MVFhM4cjUL+rlZwcBGahGnXEUPxud3eFnWC+PZxynI1zJ2kF
         nAJep1WOBny88uoRuctcBXgqtKoTMPHPtegSLwMJdKswcfubcd5RtMHUKI++r8rac8u0
         KDGysK7f60hmZuV366E5vRORQAn8nwr5kKH5Mw4H/179Z7WpoP5fgp9RBS3MAwMFlmXp
         fTpsCYeEOLxkk9GWdX3H+6Ta2Rc5aXv2oHw5gUUHhGawqjmNrXOLqgv+Jh9HmR6X5qn5
         bjGLhP99iKM62+g0nbD9AFyT3FLICEhvmWoe+sU7sY3Bd57aqSw56x1bm3XqVomA4oO6
         xJUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181457; x=1796786257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TNhzfz6El9lGBdCU9kzS05JDijAhGU5Sz/wWO0u7ehU=;
        b=uqf2F75SIYPvW7pO/6pkaLS+1wZ2TyNerHRJKWyd8LSmXlsh3aRP+Blp+sJm+505T0
         JE9xUwwYfartYxIG8luTq4p/NbkiE6ZcsQ0Jum1xd8Kt+L9s4A6u/AmcuEYkPqRFkoRD
         oRJxHpmqpdFjBv6ubrUW0Eoue8smdEQKShXXdk9rv1v/VuwNJ8Ye56RyIhLCA5I5bMVf
         ATZoLHPfptzjVCW12zaDmq4KHujKKdNvQutN6cHakPGh/io7P72fMkYoj7vAWDa/CNd7
         rq2Ksc1dZwQc1EUjlCllCCXqII3Da2UQzwcB9syWMJl+XR189YBAdfVPlBbXgK9hXZwJ
         +YkQ==
X-Forwarded-Encrypted: i=1; AL+hErGuibo1uAMOREv27mzJTN8RyhLO/KVufuVATHDos4MqM1sKFcY5VJlvI3wEGLDs4BpgNqq4+En6HcFsfg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/he35eEutw+K6bKMcRUC+aHOtQUo+OxNZvuSJ5eXh91mlkgRke
	asVd0FZR5Vm+oCkF7gelbmtleOjNAVFUzjgU85mDm8YSeLgwJNNflVzg
X-Gm-Gg: AZFdTZecmt2JGJshweLLzE7dhC2+QvZAEqqtA9plD2jKgGMdvyIlm0q1qC2W5R5QP01
	vyKdGRaDyr0aIwI87n10dOfs0lmXP4PgIgzZWZ9HcJxFFxaz77wajMe6NnCGr8yt8r/YJpn/cMs
	b4Ko6V+lX4x6/caPC572DhVReai+/KtKkLY5r59L8/Ha6WwxH/XaO/sp6KCLUaqYMkSAqkwF7AA
	MVHdudVCcgX65PRuEEJ4LC7lcydXlrBaWDHWYr4yvaSq+AYRvuob3dAymK3KqS2ZUCxHTAnVaZ+
	LM6eKd+cRHKMg1L38ZD42Ou3Wmz7mPH/LMwpKbxz0ssTO9EYYeY0YEaEz6egQB4gUuUV3WJ23A8
	uTn9Y7rbMo9xkM2t3OX5ZYduWzZeW9USbAwnnTy3Qg0bOXoyVes2hmWz+v1L7cbyG/1scLUdJSW
	01QgBk3OBt6xOuez5kSbRukiKj+BW2CrE+H7nyx+NQXaB4iSUtMTz7j1sYOa35L+5kngrlHKvfG
	+zvfCTctgGXKZ/5M7F7xMRORCXaHqqZjRbyUppIKnlz9/FD9yvpDNf2n3hAYN4P5t/Q2WuolX5H
	rLLlc2GKiSW924Nu0GbU5iI8HSvmIZGITirpUQ==
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bb88807c0fmr777470425e9.6.1796181457401;
        Tue, 01 Dec 2026 19:17:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1050648415e9.10.2026.12.01.19.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:36 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Olivier Moysan <olivier.moysan@foss.st.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Clemens Ladisch <clemens@ladisch.de>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 1/3] ALSA: Handle run-time PAGE_SIZE in PCM hardware tables and #if checks
Date: Wed,  2 Dec 2026 03:17:27 +0000
Message-ID: <20261202031733.1704898-2-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031733.1704898-1-ericcurtin17@gmail.com>
References: <20261202031733.1704898-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in #if, in static const initialisers, or
to initialise module parameter defaults.

- seq_midi: define output_buffer_size and input_buffer_size with
  DEFINE_GLOBAL_PAGE_SIZE_VAR(), so the module parameters default to the
  run-time page size.
- Define the static snd_pcm_hardware tables in riptide, bcm63xx,
  rt5677-spi, sprd, stm32 i2s, sai and spdifrx and adfsdm, and the
  snd_dmaengine_pcm_config in stm32_i2s, with
  DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST().
- echoaudio: test PAGE_SIZE_MIN in the page size #if.
- emu10k1 and trident: select the fixed-page-size fast paths only if
  PAGE_SIZE_MIN and PAGE_SIZE_MAX both match the hardware page size.
- ua101: use PAGE_SIZE_MIN in MAX_MEMORY_BUFFERS, since the smallest
  page needs the most buffers.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 sound/core/seq/seq_midi.c            |  4 ++--
 sound/pci/echoaudio/echoaudio_dsp.c  |  2 +-
 sound/pci/emu10k1/memory.c           |  3 ++-
 sound/pci/riptide/riptide.c          | 10 ++++++----
 sound/pci/trident/trident_memory.c   |  4 ++--
 sound/soc/bcm/bcm63xx-pcm-whistler.c |  5 +++--
 sound/soc/codecs/rt5677-spi.c        |  5 +++--
 sound/soc/sprd/sprd-pcm-dma.c        |  5 +++--
 sound/soc/stm/stm32_adfsdm.c         |  5 +++--
 sound/soc/stm/stm32_i2s.c            | 10 ++++++----
 sound/soc/stm/stm32_sai_sub.c        | 10 ++++++----
 sound/soc/stm/stm32_spdifrx.c        |  5 +++--
 sound/usb/misc/ua101.c               |  2 +-
 13 files changed, 41 insertions(+), 29 deletions(-)

diff --git a/sound/core/seq/seq_midi.c b/sound/core/seq/seq_midi.c
index a16a5debf339..7e03e55392d6 100644
--- a/sound/core/seq/seq_midi.c
+++ b/sound/core/seq/seq_midi.c
@@ -29,10 +29,10 @@ Possible options for midisynth module:
 MODULE_AUTHOR("Frank van de Pol <fvdpol@coil.demon.nl>, Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("Advanced Linux Sound Architecture sequencer MIDI synth.");
 MODULE_LICENSE("GPL");
-static int output_buffer_size = PAGE_SIZE;
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(int, output_buffer_size, PAGE_SIZE);
 module_param(output_buffer_size, int, 0644);
 MODULE_PARM_DESC(output_buffer_size, "Output buffer size in bytes.");
-static int input_buffer_size = PAGE_SIZE;
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(int, input_buffer_size, PAGE_SIZE);
 module_param(input_buffer_size, int, 0644);
 MODULE_PARM_DESC(input_buffer_size, "Input buffer size in bytes.");
 
diff --git a/sound/pci/echoaudio/echoaudio_dsp.c b/sound/pci/echoaudio/echoaudio_dsp.c
index 4dd494508c9b..4ccf4e7de564 100644
--- a/sound/pci/echoaudio/echoaudio_dsp.c
+++ b/sound/pci/echoaudio/echoaudio_dsp.c
@@ -13,7 +13,7 @@
 
 ****************************************************************************/
 
-#if PAGE_SIZE < 4096
+#if PAGE_SIZE_MIN < 4096
 #error PAGE_SIZE is < 4k
 #endif
 
diff --git a/sound/pci/emu10k1/memory.c b/sound/pci/emu10k1/memory.c
index be889a4ccf9a..37b2053aad5f 100644
--- a/sound/pci/emu10k1/memory.c
+++ b/sound/pci/emu10k1/memory.c
@@ -32,7 +32,8 @@
 /* get offset address from aligned page */
 #define aligned_page_offset(page)	((page) << PAGE_SHIFT)
 
-#if PAGE_SIZE == EMUPAGESIZE && !IS_ENABLED(CONFIG_DYNAMIC_DEBUG)
+#if PAGE_SIZE_MIN == EMUPAGESIZE && PAGE_SIZE_MAX == EMUPAGESIZE && \
+    !IS_ENABLED(CONFIG_DYNAMIC_DEBUG)
 /* fill PTB entrie(s) corresponding to page with addr */
 #define set_ptb_entry(emu,page,addr)	__set_ptb_entry(emu,page,addr)
 /* fill PTB entrie(s) corresponding to page with silence pointer */
diff --git a/sound/pci/riptide/riptide.c b/sound/pci/riptide/riptide.c
index 0d9110558ce4..aa10b70d789c 100644
--- a/sound/pci/riptide/riptide.c
+++ b/sound/pci/riptide/riptide.c
@@ -1301,7 +1301,8 @@ static int riptide_reset(struct cmdif *cif, struct snd_riptide *chip)
 	return 0;
 }
 
-static const struct snd_pcm_hardware snd_riptide_playback = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					snd_riptide_playback, {
 	.info = (SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_INTERLEAVED |
 		 SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_MMAP_VALID),
@@ -1319,8 +1320,9 @@ static const struct snd_pcm_hardware snd_riptide_playback = {
 	.periods_min = 2,
 	.periods_max = 64,
 	.fifo_size = 0,
-};
-static const struct snd_pcm_hardware snd_riptide_capture = {
+});
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					snd_riptide_capture, {
 	.info = (SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_INTERLEAVED |
 		 SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_MMAP_VALID),
@@ -1338,7 +1340,7 @@ static const struct snd_pcm_hardware snd_riptide_capture = {
 	.periods_min = 2,
 	.periods_max = 64,
 	.fifo_size = 0,
-};
+});
 
 static snd_pcm_uframes_t snd_riptide_pointer(struct snd_pcm_substream
 					     *substream)
diff --git a/sound/pci/trident/trident_memory.c b/sound/pci/trident/trident_memory.c
index 4ed0e7d68322..9460e9471e74 100644
--- a/sound/pci/trident/trident_memory.c
+++ b/sound/pci/trident/trident_memory.c
@@ -24,7 +24,7 @@
 #define __tlb_to_addr(trident,page) \
 	(dma_addr_t)le32_to_cpu((trident->tlb.entries[page]) & ~(SNDRV_TRIDENT_PAGE_SIZE - 1))
 
-#if PAGE_SIZE == 4096
+#if PAGE_SIZE_MIN == 4096 && PAGE_SIZE_MAX == 4096
 /* page size == SNDRV_TRIDENT_PAGE_SIZE */
 #define ALIGN_PAGE_SIZE		PAGE_SIZE	/* minimum page size for allocation */
 #define MAX_ALIGN_PAGES		SNDRV_TRIDENT_MAX_PAGES	/* maximum aligned pages */
@@ -39,7 +39,7 @@
 /* get PCI physical address from aligned page */
 #define page_to_addr(trident,page)	__tlb_to_addr(trident, page)
 
-#elif PAGE_SIZE == 8192
+#elif PAGE_SIZE_MIN == 8192 && PAGE_SIZE_MAX == 8192
 /* page size == SNDRV_TRIDENT_PAGE_SIZE x 2*/
 #define ALIGN_PAGE_SIZE		PAGE_SIZE
 #define MAX_ALIGN_PAGES		(SNDRV_TRIDENT_MAX_PAGES / 2)
diff --git a/sound/soc/bcm/bcm63xx-pcm-whistler.c b/sound/soc/bcm/bcm63xx-pcm-whistler.c
index a40f6bed69c6..94dcf2bf0402 100644
--- a/sound/soc/bcm/bcm63xx-pcm-whistler.c
+++ b/sound/soc/bcm/bcm63xx-pcm-whistler.c
@@ -27,7 +27,8 @@ struct bcm63xx_runtime_data {
 	dma_addr_t dma_addr_next;
 };
 
-static const struct snd_pcm_hardware bcm63xx_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					bcm63xx_pcm_hardware, {
 	.info = SNDRV_PCM_INFO_MMAP |
 		SNDRV_PCM_INFO_MMAP_VALID |
 		SNDRV_PCM_INFO_INTERLEAVED |
@@ -39,7 +40,7 @@ static const struct snd_pcm_hardware bcm63xx_pcm_hardware = {
 	.periods_max = PAGE_SIZE/sizeof(struct i2s_dma_desc),
 	.buffer_bytes_max = 128 * 1024,
 	.fifo_size = 32,
-};
+});
 
 static int bcm63xx_pcm_hw_params(struct snd_soc_component *component,
 				 struct snd_pcm_substream *substream,
diff --git a/sound/soc/codecs/rt5677-spi.c b/sound/soc/codecs/rt5677-spi.c
index 0b2166082437..ebeab9ef6104 100644
--- a/sound/soc/codecs/rt5677-spi.c
+++ b/sound/soc/codecs/rt5677-spi.c
@@ -72,7 +72,8 @@ struct rt5677_dsp {
 	bool new_hotword;	/* a new hotword is fired */
 };
 
-static const struct snd_pcm_hardware rt5677_spi_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					rt5677_spi_pcm_hardware, {
 	.info			= SNDRV_PCM_INFO_MMAP |
 				  SNDRV_PCM_INFO_MMAP_VALID |
 				  SNDRV_PCM_INFO_INTERLEAVED,
@@ -84,7 +85,7 @@ static const struct snd_pcm_hardware rt5677_spi_pcm_hardware = {
 	.channels_min		= 1,
 	.channels_max		= 1,
 	.buffer_bytes_max	= RT5677_BUF_BYTES_TOTAL,
-};
+});
 
 static struct snd_soc_dai_driver rt5677_spi_dai = {
 	/* The DAI name "rt5677-dsp-cpu-dai" is not used. The actual DAI name
diff --git a/sound/soc/sprd/sprd-pcm-dma.c b/sound/soc/sprd/sprd-pcm-dma.c
index 9bc1fe956c89..e8164d312689 100644
--- a/sound/soc/sprd/sprd-pcm-dma.c
+++ b/sound/soc/sprd/sprd-pcm-dma.c
@@ -34,7 +34,8 @@ struct sprd_pcm_dma_private {
 	int dma_addr_offset;
 };
 
-static const struct snd_pcm_hardware sprd_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					sprd_pcm_hardware, {
 	.info = SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_MMAP_VALID |
 		SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_PAUSE |
 		SNDRV_PCM_INFO_RESUME | SNDRV_PCM_INFO_NO_PERIOD_WAKEUP,
@@ -44,7 +45,7 @@ static const struct snd_pcm_hardware sprd_pcm_hardware = {
 	.periods_min = 1,
 	.periods_max = PAGE_SIZE / SPRD_PCM_DMA_LINKLIST_SIZE,
 	.buffer_bytes_max = 64 * 1024,
-};
+});
 
 static int sprd_pcm_open(struct snd_soc_component *component,
 			 struct snd_pcm_substream *substream)
diff --git a/sound/soc/stm/stm32_adfsdm.c b/sound/soc/stm/stm32_adfsdm.c
index a9917475e969..442f226542b9 100644
--- a/sound/soc/stm/stm32_adfsdm.c
+++ b/sound/soc/stm/stm32_adfsdm.c
@@ -42,7 +42,8 @@ struct stm32_adfsdm_priv {
 	struct mutex lock; /* protect against race condition on iio state */
 };
 
-static const struct snd_pcm_hardware stm32_adfsdm_pcm_hw = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					 stm32_adfsdm_pcm_hw, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_PAUSE,
 	.formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S32_LE,
@@ -55,7 +56,7 @@ static const struct snd_pcm_hardware stm32_adfsdm_pcm_hw = {
 
 	.period_bytes_max = DFSDM_MAX_PERIOD_SIZE,
 	.buffer_bytes_max = DFSDM_MAX_PERIODS * DFSDM_MAX_PERIOD_SIZE
-};
+});
 
 static void stm32_adfsdm_shutdown(struct snd_pcm_substream *substream,
 				  struct snd_soc_dai *dai)
diff --git a/sound/soc/stm/stm32_i2s.c b/sound/soc/stm/stm32_i2s.c
index 79465be82cb8..41fdb9fcd1b4 100644
--- a/sound/soc/stm/stm32_i2s.c
+++ b/sound/soc/stm/stm32_i2s.c
@@ -1111,20 +1111,22 @@ static const struct snd_soc_dai_ops stm32_i2s_pcm_dai_ops = {
 	.num_auto_selectable_formats	= 1,
 };
 
-static const struct snd_pcm_hardware stm32_i2s_pcm_hw = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					stm32_i2s_pcm_hw, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_MMAP,
 	.buffer_bytes_max = 8 * PAGE_SIZE,
 	.period_bytes_min = 1024,
 	.period_bytes_max = 4 * PAGE_SIZE,
 	.periods_min = 2,
 	.periods_max = 8,
-};
+});
 
-static const struct snd_dmaengine_pcm_config stm32_i2s_pcm_config = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_dmaengine_pcm_config,
+					stm32_i2s_pcm_config, {
 	.pcm_hardware	= &stm32_i2s_pcm_hw,
 	.prepare_slave_config = snd_dmaengine_pcm_prepare_slave_config,
 	.prealloc_buffer_size = PAGE_SIZE * 8,
-};
+});
 
 static const struct snd_soc_component_driver stm32_i2s_component = {
 	.name = "stm32-i2s",
diff --git a/sound/soc/stm/stm32_sai_sub.c b/sound/soc/stm/stm32_sai_sub.c
index 5d88507b4d0f..0f34f27041cb 100644
--- a/sound/soc/stm/stm32_sai_sub.c
+++ b/sound/soc/stm/stm32_sai_sub.c
@@ -1433,23 +1433,25 @@ static int stm32_sai_pcm_process_spdif(struct snd_pcm_substream *substream,
 }
 
 /* No support of mmap in S/PDIF mode */
-static const struct snd_pcm_hardware stm32_sai_pcm_hw_spdif = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					stm32_sai_pcm_hw_spdif, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED,
 	.buffer_bytes_max = 8 * PAGE_SIZE,
 	.period_bytes_min = 1024,
 	.period_bytes_max = PAGE_SIZE,
 	.periods_min = 2,
 	.periods_max = 8,
-};
+});
 
-static const struct snd_pcm_hardware stm32_sai_pcm_hw = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					stm32_sai_pcm_hw, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_MMAP,
 	.buffer_bytes_max = 8 * PAGE_SIZE,
 	.period_bytes_min = 1024, /* 5ms at 48kHz */
 	.period_bytes_max = PAGE_SIZE,
 	.periods_min = 2,
 	.periods_max = 8,
-};
+});
 
 static struct snd_soc_dai_driver stm32_sai_playback_dai = {
 		.id = 1, /* avoid call to fmt_single_name() */
diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index a743bf06fa54..8ee6bfb46d97 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -864,14 +864,15 @@ static struct snd_soc_dai_driver stm32_spdifrx_dai[] = {
 	}
 };
 
-static const struct snd_pcm_hardware stm32_spdifrx_pcm_hw = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					stm32_spdifrx_pcm_hw, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_MMAP,
 	.buffer_bytes_max = 8 * PAGE_SIZE,
 	.period_bytes_min = 1024,
 	.period_bytes_max = 4 * PAGE_SIZE,
 	.periods_min = 2,
 	.periods_max = 8,
-};
+});
 
 static const struct snd_soc_component_driver stm32_spdifrx_component = {
 	.name = "stm32-spdifrx",
diff --git a/sound/usb/misc/ua101.c b/sound/usb/misc/ua101.c
index bd8e0ed0ba5d..56eb1881d0bb 100644
--- a/sound/usb/misc/ua101.c
+++ b/sound/usb/misc/ua101.c
@@ -37,7 +37,7 @@ MODULE_LICENSE("GPL v2");
 
 #define MAX_PACKET_SIZE		672 /* hardware specific */
 #define MAX_MEMORY_BUFFERS	DIV_ROUND_UP(MAX_QUEUE_LENGTH, \
-					     PAGE_SIZE / MAX_PACKET_SIZE)
+					     PAGE_SIZE_MIN / MAX_PACKET_SIZE)
 
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;
