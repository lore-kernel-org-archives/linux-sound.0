Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220096;
	b=w/wQaC0OkZQdXSk5hhsB4YwClhQubUPSCDXgnrYhugfbguSOcxRTjgkcHQ98Yu9IWJeV
	 npFWImLQGe0DxzJ8JjPHjJR4e/W3foQoLELBOt8zdEnOqV7BOv19950mpoeF4+cY83jRq
	 CZnZJt29Znja2yVX4ql496PtT9Cq0VFldigtpBX6/TBV/hW9AlEAOzvJ+5NA06nvwHyMH
	 xYswLAtjHrygQh57HYPIWSPtlflgAXlRkotF3U1wifzpYo2Hnu4CoWZcz2FOf/Zi5Gfb9
	 +zEeyQchP45nE6kM/eHD/RUUcR+dfxFiEVj3K9YT0ICFpAc81wlAeeFeHPgZ93BRqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
	b=e/IAoZ5MKcayxZB23u7s/APu2JiFlRBtA7WI1x5m9V1KanTiTGb25j9bFWLq0zbqZOYT
	 ehAnX15JzhVcIQ3OBNZGXcr5Oaa+aKJWX0q1Pg9ivSdhRxUXTpLMBtPvv/pykXt7wdlmU
	 UIzMux+aifkHbVlbEq8Km4qPS53RhB5jbshVC/FGKYMh54ybaI7rGw5hz4sxS8TCb3s74
	 uxLbdbTK8SG07ZFS/MiOFIqG3EqkvCyvUybkq/XvrqxkQMiz4nRpg71X0s/DIO1z1hdGr
	 G0XSciqjF58RyHZf0tIR+wpOFHwJrR4mNv/TI2K7FCJbkcBYxtmM/ZI4ZNa0xZPZwRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WO/K9i99";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE13606A32E
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 14:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE13606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO/K9i99
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so137172735e9.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 06:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220095; x=1796824895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
        b=WO/K9i99EQjsSd9ybeqtAcERh53K5+ni1ILz+X6RzrsZJTqB9sGC2Ulw6oPhD1FMj8
         AToN8/iFiFSyAf/XVazr4MFy/I0wbetNT4e9tUJoY15arMW2g2Z1Wxw/I/RWGC3O6uDX
         SalBDmP4i7rUPEziokU6ixqNRE4OTwVzsbUGJJVLBdqxEsUCJVlkmVqwwRP1Ew9ZEgDg
         Z60Q4r3D6cpY3UdDilqMRMEsTKO72MncKT50AWM4oglYmiwyHfJQ0yS+/g92qoCjrX70
         NQmsSGn4fNYRxKmDrxBVtKPHXjuClMBxTN4SLrWvsnosCWsoYx2lwICWrH0Nav1PVSBo
         rQlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220095; x=1796824895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
        b=sP3Tc4iQflm6S1jtOIX01A+ZJ3viuad9CLOBn2QgYbO1T3lif5EZrtaQ3XLZRX3CAE
         Ocd1dYNrqwQeXb4zhRyz5VTOCOYYtg8MKqEYOIfVK6LmwLPJv+EpgxlrSaN2hTgEHhvj
         SfqB/1mRodP4b3d7armLvWALyIwZq2IeU22vxFeamXWtcYCh6NWnB37kxtf72rvSUQTR
         ZPv1kPo8jep5i9DfD7bSOIKyKjxrcQn4iml2t9SpHioNP0E54Aly/nKPMG2qCH4Zu9yg
         uBGfLvbZSton2UcQGogdQa4QFznYpSxK/7yctsbVP+wJSQ51khkvjdH7cOfBt3pbMiYR
         81LQ==
X-Gm-Message-State: APuU4Z/yhQ2R42GtfiN8PM40siEtD8FL0/YwF6g52mrrUneNk8XZQlbH
	Qlo7ka/I6MtR0teEkd6s8nBHVyP5bmGpiTmSfvbGBaWOs/RSli2K+QDQ
X-Gm-Gg: AZFdTZe3+laaJjNivYZLHmslItG3/TZiQLjlWjePQNLN74yNE9xGJFzbWyZqVw8qG6s
	TXguqjZLBkaSkReiSl7UKZNOGq//dmXMPBOvWK/nPxdA6XS0MPR2nYuHqhvrEZUPHC1sJdy3LJM
	h77AM0Jy1Y2wIit6LXVuhX0Sy2Ijo5WGD18ZPLbulh5b/4jCq10GWfXzz63ni4pvfM8fVEEYagH
	zLwMeldNHn2z0sEupzDO7tyZ4SPmJxZ3OldWicZxdgyZOhum14ecepBGSNDAKWSKhiQ3H9vV7Q0
	sxjE8rYWa+Tafz58w3CGQnh9/m7ABTjZ8wNOJHxHqD2r7kV8NXajfWaKaIzW9sLPr9ImmhhHVyn
	PwjCfuVG1SACntRfgkdyKZcoXw8u0nonR8qEoUFpm6vYrH/2t/HkFyrXPPmLVzC8wPRNGJqZCUo
	u9XDleNn7zKVelpmV4uH45/gYOs84v89d3OLgetAT8nuJcQLjgn/vkfRWdzDaLATqqW4fM3+8SW
	2s2hTb0GmOIIzGFgHq+tjdsHYvtpQ0J0aeZE1TPdLGDVtbWT8PHbzzYKJ7iDKxPuWAQZfC/mfjm
	gj7fOZ5wqn/ogqnVVtDzLCB0eAYAgjem7QZdyVEPs5R2ry/8wCQqok3u5waM/DgI
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr830360875e9.13.1796220094547;
        Wed, 02 Dec 2026 06:01:34 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:34 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] ALSA: pcm: Clear mmap tail padding to avoid info leak
Date: Wed,  2 Dec 2026 14:01:17 +0000
Message-ID: <20261202140117.1164633-4-ahmedabdelmoumen05@gmail.com>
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

snd_pcm_mmap_data() validates the request against
PAGE_ALIGN(runtime->dma_bytes), so when the logical buffer is smaller
than a page (e.g. 512 bytes via OSS SETFRAGMENT) userspace may map the
whole page. The tail padding is backed by the same page and may hold
data from prior use of the buffer. hw_params zeroes
PAGE_ALIGN(dma_bytes) for MMAP-capable streams, but a stream mapped
through the OSS path can be exposed without that memset having run.

Zero the padding in the mmap path, immediately before the mapping is
established, so bytes beyond the logical buffer are always zero.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index f8d9d145b..605e596db 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -4136,6 +4136,12 @@ int snd_pcm_mmap_data(struct snd_pcm_substream *substream, struct file *file,
 		return -EINVAL;
 	if (offset > dma_bytes - size)
 		return -EINVAL;
+	/* Zero the page tail beyond the logical buffer so the mapping
+	 * cannot expose stale contents (DMA buffers are page-granular).
+	 */
+	if (runtime->dma_area && runtime->dma_bytes < dma_bytes)
+		memset(runtime->dma_area + runtime->dma_bytes, 0,
+		       dma_bytes - runtime->dma_bytes);
 
 	area->vm_ops = &snd_pcm_vm_ops_data;
 	area->vm_private_data = substream;
-- 
2.43.0

