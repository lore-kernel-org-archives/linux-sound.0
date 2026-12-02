Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181461;
	b=YWlF6KpqGVpZssKBwQ8VdFWEVkgOurAc0ycDmm3+gFByktkgnIn++LLKRMEYImB5shRR
	 ZeszwixSRZhLjjrm2ZHFZxy82Z51jGWwekvFjDf42JDHGtYEiOUDTKtXxb1xd5tV03U4I
	 6m63BE0F+L3/ESrKgqHQTFFplpkfn0pMCbC5klOvbf2GR7m70nUT11cQatSY4RWkdowNz
	 88iWqUcvF4o4N9j71HH5uOY1zFWx7auUXhnn5TYVbNNogGVAR6jOXUxcLKvdTrzWG9T4V
	 hCgCjOVfeN06QwqlbYrKfVt4IWlYdGLLDggdyGoddg0vtYL+Yc6OtIriTb7If6iNIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
	b=VZ+p+ml2T011twdHYPn98ELznAf6wfgyowzXIOX/mvTN2mj+ZUiwlZF35MKjX0fnz5/v
	 msZhBKRpb1imz9LsPtsaC6B1Kj4fMuCiYN01MCQ1Oyn4nJ/ig6+iwa13KirpVuqytG4fi
	 tAbMepySWPy5iZ9Y2CScoWfoJhN1CVy2JvgN55q6d3h8VxnPspkLqziKhEIp21pkckoSv
	 r0LvqhEQ9iF/ORevzXh4ly46Mb3vqNJB/nHNdxMU5kokkJ6+AT1Gf8bZbhJVAi++7Kj/H
	 7xyo9eT6YvkcFDW7hfWD3D9TBtPuoeX8RaxmrBhm6xZdxZuL7yxdhHhVhpVGnp72d0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoPr1+n+;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1192060A261F
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 03:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1192060A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoPr1+n+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb606491faso64463125e9.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 19:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181459; x=1796786259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
        b=QoPr1+n+coV1qKdN63JCOZysbsI2lSN4Rwt7ONZ4B0TM1lSONFeeavg41b6jmJRtDV
         FuwawRJya0XVWOhsrrJMshMmBghwz6r51lPp2AJN1DSTd9pk32dE985/MeVp3Z8+KAL7
         bJCW0gp39NdxEWRJ1S3vUINLaNcAhsuR0TngIGBSTGv9IAAd9KZi/zzy5+WCjzzjcpRF
         J5GxqwvBRpQF9kVubjfCdijxkjI1951gqkbzB+wjFn6Q3z/w03WT2GKTfFXCiN2nLFh6
         YnCkZCsvsKEV+0m9OJ5cumV0qh5J9szSa3xx1UGhXHsP7miR1QbmNxuik67bvcXBbLNh
         G+lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181459; x=1796786259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
        b=Nv/AowbwVD7qchCt/lM4ivR/82lzSVOw01GFDcp04gF0mFThaRB1Lka/QEZAtr/nQ1
         f/sWj2DVcHVeYmufOFTdcCkKkt+8EWQzg6J8GlFcuuT0EazImjp0WZ+TqfWhA0Z4AEsQ
         HX128mvOdxP03KAK0MfgR2y9IHd2cwJxR4VHdtSVLqkBlKGws8MsAU8Pc3GcOvZN4PN3
         5R+UDxGGsQbX0C6xrSPPlXbA0WZTt5nKYDlUPK/c37os+++2ZrIva9xG8A3J29WymUct
         yOYGFLPj19RWyD186CYoYiNJF1GS/mGa4ONVVJSs5T1uvlU+PUmh7qau6fMmNV4MRvio
         Ga/A==
X-Forwarded-Encrypted: i=1; AL+hErEIumWcfRwCaQQdryXCHFUFHSxtoJ2g5zDcJo5caNAPL8CBL+ws1I7Y5G1wcLuDdixqHBrZ0szBjl5xUA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9BRiF4vUMXqmSU2ui8zgTx055DsUJ34TzG+eVaH/i5daKdPdEi
	2HonFyaPgbyDoPnH/9Su99HI+cAzjNrUwgKWF6GxtbDAE/koWtVb5Ns5
X-Gm-Gg: AZFdTZdM2ZFgxc0yeIELIvdXSgR/SQsPD/BtVWJwfxSojuRz/Pt94hkz2pQVq9khRku
	RePxgzizw5OiPCjsIe3S2rMSbzCaQzD11gwStPeqQMEfglZxmyF4Iirrh242CjwE3DI9Y+Ega08
	dyY/xLBfQKii3WKADmMla0Ib7Psu4mS4hn8Jgsc2F+pdBKT6npW8KD7s/5DrL05f+LOODrzxZXA
	5j202jHmcOj+hvujeo3MOVueVPfxYlEIxzGuVZjH7bCWaLsLj/Mbvm3k2hz7YH+h2ZUUGPoRcd1
	5HvL16ONf7rv6YnWh3yMY4qTXgqIf/UhPrRR6z6YebVyed2N2N95ErEy06jtkaDTNJ8AlD87ED3
	DhThH9TvskZjrMlcZIq6QeazyqpGku2+IHLA9D/vSzonjYSFHLMQkynP/v0cuC2lCZULjpTp55B
	P7ksXOycciY529rGtGynfI9cKGwiegV6LLapItLLTWtWT/W8Z9VbXg/XYM6CAm+GAVLVfsOZIaa
	mg0hmM8FFSHL5/8YSGRsLYEW9qsMXlsh6RSJUN3+cAtF8BECrzair8VCu10KfAeWA1Q3RsP1NnE
	L5BNBb2mxKYzwVkDQXpKjd1OfpD3DUjpeAOoSg==
X-Received: by 2002:a05:600c:4e87:b0:4a3:59c9:a758 with SMTP id 5b1f17b1804b1-4bb88922c81mr761159535e9.32.1796181459528;
        Tue, 01 Dec 2026 19:17:39 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1050648415e9.10.2026.12.01.19.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:39 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [RFC PATCH v2 2/3] ASoC: tegra: Initialise PCM hardware limits at boot for page size
Date: Wed,  2 Dec 2026 03:17:28 +0000
Message-ID: <20261202031733.1704898-3-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

tegra_pcm_hardware and tegra_dmaengine_pcm_config use PAGE_SIZE in their
initialisers, which is not a constant expression with arm64 boot-time
page size selection.

Define both with DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(), which keeps a
normal const initialiser for a fixed page size and otherwise fills them
in once the page size is known at boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 sound/soc/tegra/tegra_pcm.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/sound/soc/tegra/tegra_pcm.c b/sound/soc/tegra/tegra_pcm.c
index c490a9e66858..4fe019433f9a 100644
--- a/sound/soc/tegra/tegra_pcm.c
+++ b/sound/soc/tegra/tegra_pcm.c
@@ -24,7 +24,8 @@
 #include <sound/dmaengine_pcm.h>
 #include "tegra_pcm.h"
 
-static const struct snd_pcm_hardware tegra_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+						tegra_pcm_hardware, {
 	.info			= SNDRV_PCM_INFO_MMAP |
 				  SNDRV_PCM_INFO_MMAP_VALID |
 				  SNDRV_PCM_INFO_INTERLEAVED,
@@ -34,13 +35,14 @@ static const struct snd_pcm_hardware tegra_pcm_hardware = {
 	.periods_max		= 8,
 	.buffer_bytes_max	= PAGE_SIZE * 8,
 	.fifo_size		= 4,
-};
+});
 
-static const struct snd_dmaengine_pcm_config tegra_dmaengine_pcm_config = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_dmaengine_pcm_config,
+						tegra_dmaengine_pcm_config, {
 	.pcm_hardware = &tegra_pcm_hardware,
 	.prepare_slave_config = snd_dmaengine_pcm_prepare_slave_config,
 	.prealloc_buffer_size = PAGE_SIZE * 8,
-};
+});
 
 int tegra_pcm_platform_register(struct device *dev)
 {
