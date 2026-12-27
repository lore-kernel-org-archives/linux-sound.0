Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391712;
	b=fY5nCEBS/7VkKNQ5QB8bqRkXCCPim0nvHgmKi/5YH8VdDDQc7hXD85Wx2yfxVnHZb/dh
	 OhjtkeX45Or1HB2VhOVSwCgqtIXtQCXOR79mJUWLb0/s6fo6JbWLTj4YJuhGjakxjS4V8
	 Db/povaM2mJvAFjOuOgb2+h9dAjrTpJm6KoeDF7/ZgCfKW94lfdCmOhpa8KtGzxWNCUn6
	 78rmb8Z/ccVN1HorUKFOQU5r1FLXJLReX3Wa8VYoTAieOaZQu/3paanWtfkSi9ufGpEoW
	 22vNPcA94NDX/oc/LWj0QbJi51Mv7SBZW2q8r8HdHQMF6YbAqAeBeTquCKC9TOjQDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
	b=dWJUZAmE4StSwkMqXrvA32oLQpgjNV98rWGfF0YjrsImSrtLDxU7OQ5Pi+49cTQFmg/+
	 qVWVfNPMpphFkVukcq/Ki2Y3DoihH30jSAVEGw1LLuer/jWsBxrWQc9QIB1Qh7QPcyH9d
	 sZthgI9x0TpAWsjU81+VzLHDy9Sj4s0BUoc/rRPaH35sR5AypsI3A7+KwauBxuhTOLfP4
	 0DxyRtDw3vWqjXKntlN+2gGn2Y6L+/Eheno5w7e6ANKsuCp73kli06WweuRnrdKlbiZ4a
	 RSfbJ8feC+a1ezo/xIlBu8nGWXeCo3r2JBucyCR9Ds183phEb6vTMCIp7LZ3jPhk4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=au87j2dZ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599EF606A320
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 17:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 599EF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=au87j2dZ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so8038659eec.1
        for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391711; x=1798996511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
        b=au87j2dZPfa2DFxDB5iweo0kkw2ROepZSRJMjb0073d/19sngfdWflFv8T4PEuW7Gl
         vTh0OPd76t63ke+KlDggZnxL2er/yjkvykr6O1EGQdbMtRc09wBA8yqR50syCj8dEXGM
         4KFzoJJjkjdPDHWB6bHttAkIk0ctQ4TVv+6NXWvOmnyT3EeCqRK8inCXzPrDpRZklcXy
         m2S1C2F9UY9S1j9rufZFUvFHl6MVfqe9Cjf0k69j/nwtbg0fOmWM81SxjWx/BEevH8u2
         +ecKGlzg8OBlxAAwLDa2dfy2pBbuvbXX8buMXt8NnmmLnpjeGNCmB72lqG9dOLUUzBXp
         ZMAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391711; x=1798996511;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLWaoTGsltu9uxXykHbvOFnHtiygaciA57Wrml671U4=;
        b=BNAwP4K0PywlqOI4fFwaR1fMw0OFj+pVPxe6aHlnFczp6HVl46iFvavNx1FVCZeOcM
         jtm3sfUEzGs2mhAXx19ZpFBBGyTmyBL7kwzxfQyjfjy7CzrahE3lbsSIVUe3HvyWsRWt
         X7rpNslskXq7rlk4XaUoWQDWm6Kv8ALstBUWd/7ZPLfawJHo4ZVFzrjzRtZ10KxZzxCY
         eKXQMf5bewk02/V2Ol3nq8kNGUsJtORgZAvRVcpncdiLpjEDLh2rrA+hKGj1wVWutVo3
         fMam8P9aCvw9JUnIkFU6WmPZLsJecJM46ltfzo3ariHga6ccGL/vnyq813upK/6qrixH
         pSMw==
X-Forwarded-Encrypted: i=1; AL+hErGEn+t0eoN51RmRLSYhkyVDZQmCct270WIEOqJ2Mk+19EJiXRcQcfEQWmd8DbXSvG+WUODajEDAvzjhPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGERehR2QHE+d1D2slsT0+UiL6hcJ6T8Ql1vIsWFAnKY9RcdUoy
	YZ3ypYSNMjk98rtzFCLyFnFWbcFN4TnjfteyMcVnAikNGxPDz+YDos5T
X-Gm-Gg: AZFdTZfwW6p3nTjBVN2pi02bKuqUwY1t+Ng6+SFfKxOdubxxf59oW+rY0Jo002CCTJT
	uNGhl1MlMGub4u3wbDFa2Es7MaQaIqfJ3xWj1hct1xMcXXhgFeOmFTev8xYGh3PuJTtBHQeppox
	lAUP1/iaPN7O4tCXVsyPnNSzUuy9XP4eCa1PtuGPGJ+NiXOw7GsmI6OmDsgPg5JK9bF5xyP8Kr3
	mZ5h6pmVE/b7A3vaSaOpP6FLC4tXqYBrXiFBtzyMIxfHTVIQVVbcsAevJAwdDLs3Jt5sDNOLHZu
	/LRQ3yU/2TR76adVjVyBu7kWeDsyN3Fpc9n+nFJ0SLO7BvV+N0zmy5z8fRGcapu5vF0nHwpjVB+
	4rPFgJOCUev0ic5S+NqjL6m0BXS2laDZru8KjJ8VPCcy3gOmV2g7vOQtQmsvD+vZeLHla2Lw0fo
	JTIxo9wSPnvrxLxehmRpCdk2tO0htF3bGtxBNMXYAJ5AL5+8FXf/0+Iq5oDCJ7zDD3AUltccIgT
	bmvPMZ0zAVJVx9ouc+D7jNfmZQo6qvyZ3cU5kwTojUDDsC51sCQ1bMvtibrpTUE5PGtDd6kEHMt
	yAUDYWGLSnRbaNwR9Gz6H7eGg/kQxLZo5n7YqeeBowe3EOv1/TvFIr/hRwxuwdKrb0XXU2gm89U
	toURsZoXSdIU5eD6AFEXqcf8=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr26968641eec.14.1798391711458;
        Sun, 27 Dec 2026 09:15:11 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm35329603eec.11.2026.12.27.09.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:11 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+705c4b84e2357b9d@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
Date: Sun, 27 Dec 2026 09:14:48 -0800
Message-ID: <20261227171446.1873479-3-bestswngs@gmail.com>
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
Signed-off-by: Weiming Shi <bestswngs@gmail.com
---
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

