Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220093;
	b=u9n0LRn5eEscd0RcP9TrGdOhCn67AzUBEZKs2L4vmwCzNtjqf7W4iuNaEnnO2qHpIwg/
	 R/MMbG8eRYy9q1N1H4Z4yB8CELkvRz7STbPG7ejViYHxemsCZe05WOwwEHV4sNUAz5A30
	 ve3HqmUMTOXjriA90m94Ic+rZJc01Dp5tfiVoXTAshrb749Y3nfiNhcyj8YqgUqribOlk
	 QS8q5SwsaofSVXGGz9L4gToiN9hSqfLSMwyjbI8dz0pno7vFSyVWZQJ7F/NWp+iWSk12I
	 UQUHUGVRMaGloV1IO3PKStkvucdzOnz5dsSAZmye3oSonhRhH7T7HMlW8teAuAZIZPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
	b=jr77+xC1vSW8xk8Vy0MeXfdlXAE1eYuPg1ygd7i0SsPLVdjj0FL8IRh7V/j/GL2+0t/o
	 jaCyIvpJjkFr5PxhxGOW62ourstKP6Dcp0BelSjCQL6OauTwEh+LMBdatomgtwY1ksy4m
	 ACLeozlBWnPNm3C9jsatcD1dwpJXhSgj0LPgcKyKXd4RSL4aWGHkvFaO4TfBhsvXvZGkD
	 urkGPNFIEGCRLOPwSAxOGYvzTBarJnB0/NJziLbK268klLHNxx+BDq3hSwUHl6SJ2yCSB
	 Zi6gDQUGwQPQDJiS+Tm6opiBJYdGX25JBW9r0ZDns3KRoqG4oW6XNGl9VQEj7cgoc6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7Xvosn0;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90F5606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 14:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7Xvosn0
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so135517915e9.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 06:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220091; x=1796824891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
        b=y7Xvosn0g0u1GOOTXBrpPbLjUhH9zxqwsbFinL6MIGdP54Er1ud7v2vxdl+ykhluVw
         fCFVqJWSi2iOE3E5VlNwPlpCM8ABRik2R4bDY6LMeNZ9YhKZV4GeiQ2+KtDpa0m7OKNw
         YxTcSDYjFO/tDltZZYjmgA7D5aWGyC3t+5ZowpVixhNzMQ0+OYHr/YtAHS4wC4+gQSeh
         8ubaZNudnV0yOVtxAgbPOoQhsBkJg0EjJwYzXuw0ah1uFRzuAjeVGy6W9fC/fgWLnlV8
         /qA+b7c6XcJ1KyEFfEzG6DPeFm3q8OGlXeoQaR1b3Z/ns5nbt+BDcOyV5KMrXf28yL3W
         v29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220091; x=1796824891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fNd/FT4eIT+PY1/YphKZGEd7U24MhOyn+c1xyGsuP48=;
        b=WU4K4fZgPgE1576zrRkb2NDbo25bKndQ1gUmzrtnF8+ETnzygqWliVcc9PfcbhJXsE
         l+77H3XXJrQNGf+n9MEFX/sVhIgCcNMCXR9itQm2HPNryehCyJ3sy9mFQZnUNdt3vM5K
         13ExITN92bOFW1dS/IKM+qDKEw2IqwwL9ixntz/BkzshPrudu8AGFBu30WXZsmVjGZ9+
         P0zh8dPtTag9d/72gB8eNBU9rfg7/+wxHU5706/T/ZAU8X8PyYLT+HavjAXHMQrEKJCp
         f+sTS0Bwxh/PjXMLAwLFGxGufwUUu2bn7tW0pfqqKKbvhruVIptEIsnh4dgM8ZxBacqo
         UbTA==
X-Gm-Message-State: APuU4Z/qVn9Ay2Ls89Vlh8QH6Lz7iUjCBXatIt98ngfwCTdDOYqk1m0n
	wVxqu6Y46KtqqERiCB7NJe6+0NMAOnQPZSUhmHjXwgQjwMg9SEDP2jpC
X-Gm-Gg: AZFdTZfuHVLJKZYj8On0MZKRCUsgUrWlKdv+Fkbfl0eAHmN90uzFYY52aqfK87egmJd
	7o43p+OLovRswcPBEQz4LeBJg3jYta00XMTAXGM4MjPWEndyYDIoIF+lFa5oqhSBQ56l3sxolqx
	vKf7Jg8rFG4FHV/l9HkSPqjoiMwkGZz9KiiE0DB8rNWAz5nyRD4sA55NW79U0dHe4wNAlPWL6Uj
	2Lq0OE0ap2/TOjBkNcwJyG30EKz2euolLBWi9XlTFJ01tvdnwJXxk7ggUgPt6pZ0KTY7TMnCKZ6
	QvsUab9n23krIFJIC6AtZTR0QWkeNJ86hcau5Ok0PuaYtPRHqseBCwEiqKt8Xt+6J3bCbDE2Dx5
	KT23LansPyNwOdLZRCa55rwo+0V1BgVPgpM3XzN1r4sgxqCwjmWHzffa2MIjOdOCWe550dU/kXE
	OYO0ZtfJAC3GeXpxJNd/OGj8bgBgMXjRX0U+gtbjyuZQxgCa2V1t8VI9QUL4EYsRuTSrKJ6Z06h
	W7aam662+jOPOHmVaa86eC6d3a7B2sck4InkquwbDbcuLVX/0ssCdzRa8cwvTHIV1wfzgjdXC9P
	wBfrcUhX7lKmTA9LGi9M3misVaaRCBWiM40T6crzn1cjI8uwUfeMsjttHU/cpigz
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr913998975e9.8.1796220090998;
        Wed, 02 Dec 2026 06:01:30 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:30 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ALSA: pcm: Remove is_oss_stream() bypass of mmap_count check
Date: Wed,  2 Dec 2026 14:01:15 +0000
Message-ID: <20261202140117.1164633-2-ahmedabdelmoumen05@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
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

hw_params_state_check() skips the mmap_count guard for OSS streams via
the is_oss_stream() condition. This lets hw_params run while userspace
holds a live VM_PFNMAP mapping obtained through /dev/dsp.

remap_pfn_range() mappings (VM_PFNMAP) carry no page reference counts,
so the kernel cannot revoke them when hw_params reconfigures or
reallocates the DMA buffer. The buffer can be cleared or freed while
userspace retains read/write access to it.

Removing the bypass restores the intended safety invariant: an OSS
caller holding a mapping gets -EBADFD on reconfiguration, the same as a
native PCM stream. Reconfiguring the buffer under an active mapping is
never safe regardless of stream type.

Fixes: 92ee3c60ec9f ("ALSA: pcm: Fix races among concurrent hw_params and hw_free calls")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 897975e43..d77045aba 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -784,8 +784,7 @@ static int hw_params_state_check(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_OPEN:
 	case SNDRV_PCM_STATE_SETUP:
 	case SNDRV_PCM_STATE_PREPARED:
-		if (check_mmap && !is_oss_stream(substream) &&
-		    atomic_read(&substream->mmap_count))
+		if (check_mmap && atomic_read(&substream->mmap_count))
 			return -EBADFD;
 		return 0;
 	default:
-- 
2.43.0

