Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478803;
	b=2SgrIdi/ToG4SLwGtUwdHeCCcHDnNsFwekGZFOH8DFfwJIbtrL/a3XNWsGveGigUbJyg
	 Y+N7IgvInQ6yAdbx4WMqZqCXDowEpOu4cDA9Omtu+DB9CFpw/eo5Zvm0wWgbE+Pp0oRyL
	 agq5oaQe40seVyoiPt8nkJ7f16wTPjmp1enacQLjeRBwtPzPvOGn7V1pH+XZIhfPXgdkw
	 nSn7XPwPfv0ZJhCpGbSeLSCgfcgVngGyJgjOmD6Ycs/3OBc1dChdbRdUMI9sWvuz4S4yF
	 COzvgj0PCkEDPGDw4vmtjnUdksj7gpua2Gu8I40Njw3705QSBe93cGY1PyISPcKNrgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
	b=TnHgsh0So/deTtdRtBOKKo3zgMMPaGPsWkN4Jxr2C21+g4/3WFcN+0E5Fnhrvr5U1MDG
	 JKwTLbQJftvfpCIy2XEmibF4IVY6w5mK5wjnN7v2ISGIgQKfqDrqNibYnrFPGLmwmfI+F
	 TwGnRbmtnU8oF44ofhlIULVp4bB5UvvcqKp9mEdx5AvbWCNG/DKlashnx1M0rcc291HL2
	 c5m5aSTUCgdxk+LeKfEs09w+yeQMmP1irk7Hop5gP0YfhRsq6AXamF25rwe6maGCTfcd0
	 p85uLtVvWZj+0myP6ebp5umcu9M8Q5+w5aFUZR4k2DtH8mphLEdpex5UXDsteAXY9gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGpHQtWB;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A625E606A684
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 17:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A625E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGpHQtWB
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1d46385cc5aso809404c88.0
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 09:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478802; x=1799083602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
        b=yGpHQtWBfuC4UJIVNMEfN+lgK2XXSWqxOXbA9SSttGvn8tS2pRE+48QHiQohuCZtrR
         2KOGIjpDxzeUhCAqs1NNrtEwhipiB13H8YnwRnl2GeTjAOWRdvaiUQcwzZphLbcb/Zma
         0YRrvm6Yns1QEXpBu2lV31+uezEy7WmUgd5DIIoKacPh05D+TZIYdlnJjaOIuX1jAq0W
         VPYTtuJqr5hbYA/qJZO4v1eY0Csp3KL/ehD5b6Xw9e2LEgV3vJJEyLXiQ/0+js+WeES3
         j90Udh2w2g2LPWEl5bQICv5gQi1gn02gPn6PTHd6HDudKeskqppGui8biwcod7Up6w9D
         afOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478802; x=1799083602;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFY0B/XJ4YG7/A38qXzLyElEIJbSTv+kWfftsQrvNsw=;
        b=T+fwdm/zf9nUkJeQNMlF2m+D911CtR/eGVkUV5fHgx9m1qnfjgvEYUJ9rdPyl9lGQj
         UeBMiB6oHyAoYeDTUKsy43qus+m+c0F2BQJVr7D93JwMOWXg3B/bZw+cXJE77B8CK1ie
         BZbChVs5HGhNcypFj2MATgg4C3WqEJLFtyVUlT1fNfSAAt1Lp/BOqrRiC4zoL6aue+At
         PGMhTYVPk391qT8Sb/2+pSU7cPdqFUEqEAFAeKgdwxyT8nA3opOTRaqYfJOa469729Pm
         bcrLofM0iY9kEYPtLnr04mXyMCR2BGpvBxQNkB7u4VzmKmbxKm0ApY5pdG32UhmkD56A
         D1lw==
X-Forwarded-Encrypted: i=1; AL+hErEb52OMQ+jA10FNm+FTwuGqEBRvWtUawujU5LtCYeWTaNiDnX7CWOGqBQDhW5mvoVCLq7xtMm51O7Waaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhJIVtjRCX3xRRtlAcTq5J/l4MNgP5nd98HB2Ez58A+cO0UGJu
	P+PdKwBl9ItlJd6oLlrFWkMZOy0+uhEenos6PtwF38bZjNKtwwS7+y5a
X-Gm-Gg: AZFdTZeFP47RbtYQiUPZYChBx+UTrrWwCKqW7CTc3pklIfEvHVVK5rTM3r1fDI/42tg
	PruVXkq+fHHW/dI8apJrbrCfqy65vNZ3b61ZQ2H8oDjSl+6ftZV01eVIjd7xmwTURS6JeSVBCzT
	gQOi3kiWYL4bftcokjY4vItTospMusmiAc2Om1MsuRrUzj5UPpEmopGpFucIYw3USZJ4jcKg3QC
	e5ed5IPYmCopDauz8zC6O+ojcN8YSr6hhwTLXgDg5cClmcosVx20yYGjwHSaj05Zdrmw+luP+Mk
	7ySsjllry3IsRY9Z2PmOfJdtDlWgJzQ4adYOEO3c4fuzbYQsD3hXqIxa2qoB1JSMpmcfcHB0ZDr
	5HYEiqAyXDArLPWwKlGd2u6zhtP2q5YPGCfppxyws6VBOh7ffqUAKkmbhhsOTkjdyqvR0tQyZnv
	V8FszHzUXogvu8UVuDZJQ8gAa7snZnLoFGfD/OHKjxUpIbldmrH7QDsYt03M4uUL4/fqSqNBfLe
	ooGxCe30Uc1sTW3l7BBFxRtI2rQuHLb5O70U5r1FQfpo5JxvLTjDFMuycJQUhfrP/Vbu306pnHd
	nPt/9Isfjeoe+bKC5XBC6+x8XtWWYncQ3U4szENgtHjzZ0t7GrZn7sk3y7gJ7EqojpTXM+j8apq
	nJKiGg3mrEl4I15qKDrnanCQ=
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr17849390c88.29.1798478801540;
        Mon, 28 Dec 2026 09:26:41 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm84163430c88.7.2026.12.28.09.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:26:40 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+705c4b84e2357b9d@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
Date: Mon, 28 Dec 2026 09:26:00 -0800
Message-ID: <20261228172556.1463887-5-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
channel map's hda_fn_nid. When a device reports at least one PCM
substream on one functional group node ID and a channel map on another
node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
entry with zero substreams.

The first loop of virtsnd_pcm_build_devs() skips entries with no
substreams and leaves vpcm->pcm NULL, but the final loop lacks that
check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
a NULL pointer dereference in preallocate_pages_for_all() during
virtsnd_probe():

  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404)
  Call Trace:
   virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
   virtsnd_probe (sound/virtio/virtio_card.c:244)
   virtio_dev_probe (drivers/virtio/virtio.c:349)
   really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)

Skip entries with a NULL vpcm->pcm in the final loop of
virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().

Found with an LLM-assisted code review and reproduced in QEMU; fix and
changelog drafted with AI assistance and build-tested.

Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream hardware descriptors")
Cc: stable@vger.kernel.org
Reported-by: <co+705c4b84e2357b9d@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Fix malformed Signed-off-by trailer missing closing '>' (Sashiko)
v1: https://lore.kernel.org/linux-sound/20261227171446.1873479-3-bestswngs@gmail.com/

 sound/virtio/virtio_pcm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/virtio/virtio_pcm.c b/sound/virtio/virtio_pcm.c
index ec2a0a883b2b..629104d7072c 100644
--- a/sound/virtio/virtio_pcm.c
+++ b/sound/virtio/virtio_pcm.c
@@ -472,6 +472,9 @@ int virtsnd_pcm_build_devs(struct virtio_snd *snd)
 	}
 
 	list_for_each_entry(vpcm, &snd->pcm_list, list) {
+		if (!vpcm->pcm)
+			continue;
+
 		for (i = 0; i < ARRAY_SIZE(vpcm->streams); ++i) {
 			struct virtio_pcm_stream *vs = &vpcm->streams[i];
 			struct snd_pcm_str *ks = &vpcm->pcm->streams[i];

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

