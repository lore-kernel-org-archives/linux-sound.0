Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575393;
	b=wmo7hSxCC7suBzhYS70T7n8FAwDG3SPPP8pvh1IiRzaTbMjfCMjSVKVvv4Z3z0eghuyP
	 njvHSxeiWiFzSj5JlhZI7G3lmwrq+5L5qbstvuSLTInjU4MqIiy/L6ZEGzNY1ywaYThcW
	 2ptAFffKccUDFJnzIKYH1J43SrVyXL5VO8EZrzfRkUj6yDwrhSiX/O3ZYMCFz4vCi9Tgf
	 VKU/4LrYxcAlVMvKAhR6EFR9/fm4MZRpH5w/ZZ+uM1Q1D2vcWAaDOn9M1c86YxnVkMrId
	 vkDzrguQcm2Vh8Uys/pdxYi/w5uVB8BHSlFrJONlgfU1oTGYz8k1Je3aHTKmKuRbbUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UJUd+BQFu816R/VrSv+hwAJAvVZpuU87+uGo4JnNklM=;
	b=23v8smE/NA2UnfVaNhqH76bxWdMM/uQytt/US4VbHzrsdbcQ7xiZMQz/ZFN/QSOG4Ktc
	 KoJtBDIdtqtXdtxbmU4wEaCaxhLmtG+nhwBzK8tPFClmT91cwTtI5Qlalp9SH3/N1P6pK
	 J1MPNPK7WR7dUHXG5cHxk/dzHRXycKXhFVL+PluwapG/i4xoUmXIyTXN3lbjtI8mh5t7z
	 8QYwY0D6s+L/Jydu7wdN5vHZYHbkigeAeJtGjb14U+OG9BA/7AWo8jMvt/CH+XuflpY+J
	 jql7NPAowBPnbXBrEXGuvYAm/83TQkgWzbyUFEf+5cvhBjOtGySfjFwe22p7QpvBWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CvGFcml;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E065E606A31D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 06:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E065E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CvGFcml
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f226242cd5so80101b3a.3
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 22:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797575392; x=1798180192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJUd+BQFu816R/VrSv+hwAJAvVZpuU87+uGo4JnNklM=;
        b=0CvGFcmltm9jy8tl2BDnlE85/Zys2Sk8tDOmQkzXYPoTeZwuCSiY7KaJKOxb2H5s6d
         dlXCkftRuHi9zm/cFiZszrkP6cPmJHXcUepx64k+8HZUiKZerPQDV/BgFIIUjqs5tQpM
         ZgQsNvrjYa/54NXJ+xD8KlsPAxkIPcGU1akXgSCWg/szqj06a/0u4p6tI1dnKroYaRcW
         QI+Ad1HbxcG3ejsYrDh9mg4nLNNpV0hTk9A6AlyfeKkPX68fw3asavGhTOpM8+5JYT4V
         jlbaHgVN+nocPCkSjsgK6MoWc8AFAQY6ZyffFcC3IUloR70lnnCkQ51w6eY6JpY7wOoc
         DPAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575392; x=1798180192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UJUd+BQFu816R/VrSv+hwAJAvVZpuU87+uGo4JnNklM=;
        b=mrX4BF/ojwV3XOUdwVS9w0n2dcKMoxGvdjWE47iBpcxQL9fHLqhMTp6xdP6NjuBLNP
         pfQAj/johVEKgZ496NgNgQf/awS+ZTahWEKA+9t5sWNkBOgSz9LWWpV53wDTspdr7dZe
         RYXUKb0R5GaKQCI5YOxvig7EsOZCrC7ITT9VZR1Q0ltrH3hXuYvR3Gi4zbVl/7hHedA2
         uVwpYn1+cvMBid2ZljZ0gKsYgX23f/bdtto8QgyHQKzz41L/+naU/nnZrEXvZOhNhQxh
         BEt7tGZUBlwy6/MJk+6q58ifS/sZcDy7x7eNPSUWJXLQlH8IcYkKOI6X8vWIfHUkY/4j
         N2zQ==
X-Gm-Message-State: AB4q+uEU0Vsn0Y5qke/jh+wDBCqzl2lMinhcjfV1vOD1kf0H2hMWiFay
	yAmlunOADkeYCHiTtBiM/TPD5kXNUF0bGSKNvo5ouNGK9nRvCgt0OKx3
X-Gm-Gg: AZFdTZdzcR07bf6GqGJr5Xe9efpk5JvfwbPEwxrk1k1WlrXfY8t9jUF1+mlA1quZFDh
	Cu9nKKHyRShMEuMXy15jhU0SrqZc9LTa0dXCf0gfhFgzBADBVwg4T/oY7T+d0Fq12tmi13s29yf
	MZmvwJy7E7iGf6XjOo16gXygRcCymrkLj8X89qhfCLdWY+QQXu8I06v4e5w2dSjWnpV/KwFlNS4
	e1FKfrXUiINglsYEB/GNPdBt4eOZ94/zqJjHlmcNqVGOuEawtiDLzWstGtDOpFncNRjxEp7zCEc
	JsaGzaF0x5y15RetCB+Zx7G3SgjprBJhsnzgBB02Raa+FTuALehpPeCPvLwQdgCLEQer/scLr9f
	Tvdgi3s6WUu2yWdGC0EnIEEKM4hl/a3XReNVkJmu5UxqPj6OF65m9ZYNp5eAlr2JjHX7bHdAHEY
	1hfb9kBcKXaGRQTlwpd13P78URAILU5ixLaS+JKAIthE/w4BQZ98RrXd4ptIg2yjvY4WAzKd8ba
	+OBp7Wa5WRTrGadsct9jkaAHzGD0lQYVCD4ixJ5J9UZXTkU+HnyEjmJruP9gNSOsVKAI941Hb0y
	VhR+Cbk8PQsVAllPfx2A5xWa+xMZ+cz6tujMGQvD7OFsIstIhE6GgtLlsy4AWH3txRb0V5jBSQT
	szDFVtqYE395lABczhCJxZdyk5/FNA/M1UXdpUIF6PdABbn6TOtP97XS/
X-Received: by 2002:a05:6a00:660c:b0:8a0:8282:6462 with SMTP id d2e1a72fcca58-8f210630fc3mr4044686b3a.3.1797575392065;
        Thu, 17 Dec 2026 22:29:52 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f235d4015csm522540b3a.36.2026.12.17.22.29.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:29:51 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: pcm: Don't start a linked stream alone at drain
Date: Fri, 18 Dec 2026 15:29:37 +0900
Message-ID: <20261218062937.142935-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261218034534.135592-1-z2ad0nam@gmail.com>
References: <20261218034534.135592-1-z2ad0nam@gmail.com>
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

snd_pcm_do_drain_init() starts a playback stream that is still
PREPARED and has data queued. It calls snd_pcm_do_start() for that
stream only, also when the stream is linked.

Drivers that support the synchronized start, such as HD-audio, walk
the whole group in their trigger callback and start every linked
stream of the card. The core moves only the drained stream to
DRAINING, so a linked capture stream stays PREPARED while its hardware
runs, and once it is unlinked the stop at the end of the drain no
longer reaches it. The core then allows on that stream what is only
safe on a stopped one: a hw_params call with a bigger buffer can
free the DMA buffer while the stream is running.

Start a stream from drain only when every stream in its group is a
playback stream that ends up draining: one that is running, already
draining, or prepared with data queued. Otherwise handle it like a
prepared stream without data. Linked playback-only groups, such as
the ones the alsa-lib multi plugin sets up, are drained as before. A
group with a capture stream or an empty playback stream is no longer
started by drain, and its queued data is dropped.

I reproduced the problem in QEMU with the emulated intel-hda device and
no IOMMU: the device kept writing into the freed pages. I can share the
reproducer privately. With this patch the drain does not start the
controller and nothing is overwritten.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
v2: still start linked playback-only groups from drain when all their
    streams end up draining, so their queued data is played as before
    (Sashiko review)
v1: https://lore.kernel.org/linux-sound/20261218034534.135592-1-z2ad0nam@gmail.com/

 sound/core/pcm_native.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 50239b76960..5f7ad3a2801 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2173,6 +2173,32 @@ static int snd_pcm_pre_drain_init(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+/*
+ * Drivers supporting the synchronized start may start all linked streams
+ * at once, so start from drain only when all of them end up draining.
+ */
+static bool snd_pcm_drain_can_start(struct snd_pcm_substream *substream)
+{
+	struct snd_pcm_substream *s;
+
+	snd_pcm_group_for_each_entry(s, substream) {
+		if (s->stream != SNDRV_PCM_STREAM_PLAYBACK)
+			return false;
+		switch (s->runtime->state) {
+		case SNDRV_PCM_STATE_PREPARED:
+			if (snd_pcm_playback_empty(s))
+				return false;
+			break;
+		case SNDRV_PCM_STATE_RUNNING:
+		case SNDRV_PCM_STATE_DRAINING:
+			break;
+		default:
+			return false;
+		}
+	}
+	return true;
+}
+
 static int snd_pcm_do_drain_init(struct snd_pcm_substream *substream,
 				 snd_pcm_state_t state)
 {
@@ -2181,7 +2207,7 @@ static int snd_pcm_do_drain_init(struct snd_pcm_substream *substream,
 		switch (runtime->state) {
 		case SNDRV_PCM_STATE_PREPARED:
 			/* start playback stream if possible */
-			if (! snd_pcm_playback_empty(substream)) {
+			if (snd_pcm_drain_can_start(substream)) {
 				snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
 				snd_pcm_post_start(substream, SNDRV_PCM_STATE_DRAINING);
 			} else {
-- 
2.47.3

