Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220095;
	b=Jx5aXZgw7Ne8Y3zql3gQKGRZAfTHUjcl3XYBuv1SkIDbMrkBfLUv0n80cxk7/8q7G7Rc
	 XRlv+OGfobSgy/hqMSj+lf7lzy6y3uitIh7nB+VmrZIiEsw8fet91dKCQFsPRA7pv8n8z
	 CjAFDEPp/Sx4cnZqSJQ4ZsugWg7X7TA8luB0xx1l/N1lN0w02X76kitxZlQPIt7IH/lvr
	 U3yYunoONq/eQnusGsUXKhQ5VZwcTaQK/xrlXWaQwLwULHjZcSgi7Qd3JmeRkaGvGapLp
	 dncH+c/hYekEBgWf+FA+df7Xt8HwuCy6wp4kcRGdk7w4mEpR7P0oozFil3n5q2uR5Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
	b=iW59bgUKgR2dYeEEwcHwKy/cq/Xm8er7Txuv30fEP3R6iT4KbDUOAYIOxfdODXc9Q55P
	 D7vKVCV7ZLSNLyPa2VEOsxl99J/Mh2z0/D3GQLmkRbcFS/PUiewKgIkqgPgkbYHWS0J12
	 fTEft2O/jpV35EsJgaCtH6FaDU6FsehaV1MIMmiDBe2J+/NJ0SsLa/PU0cKdFE4VWwWQr
	 24GmKgV0HsiEgPs+2QvxX6hpsRRr5WHgegyfEwG/qQgEVSryuaCDTdRCFOynQC9gRxg9v
	 m0D95Sh4OnoHLiVu+R0kaG0udjqfLH8N6vZKhPk4SjCh+9Dat46qe6ZsKU2WUgmRXzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhApBGEz;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19559606A32C
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 14:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19559606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhApBGEz
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so101823625e9.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 06:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220093; x=1796824893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
        b=JhApBGEzn6H5thz6kxNvirCUMeFQwzR2ZICWnlV5SE1JZEebbk2tFhLDXZ4XxIOe86
         wnNqKFY0JMdrWXxVnINij7MoQPxZhJFQcqq/mlgYrqAUduswDjsm0m2p/0Ie/XkA1WkD
         4W2DLLl6FfvymiJLellu4XADeYxue9ZgcWrNqvwEQpB8kg539twXoZNaqL4gTJ/z7en7
         pHeBV2a6LxR4CAnYZFhcYua6MgUFyuEzO/awd2OXfj4axyFZ1eVzxX5ULm7e3Jirimj9
         br4oeJBOF3RQu5xmLvuZ/ZzY2m7/9pa90kVUIu61txPwg9ZwAsswzMRpKBbpZMAzbh9S
         uLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220093; x=1796824893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
        b=ovuaAca+LGT7njbUSCT8s3a0OOG61JFr0QLlaGC21R112DgKnNt8+8eXW9RRxwfE/R
         65+MYBIF7/Y9kgXr1Js78p8SJjaSYkTO01UVlcQ20qm5sfskvxsOH6f/ozeEFH/Drq1M
         MVn+INX1WUbM6Z3LKZ1ukP/WyNjPr98TIs9JpULVBbrmpkzmw6NyRvhslbehW4yEHMKI
         hvx9aa5/gAX4Hso4hCoNX0gzBdSjQ7ZqL1m038oZv9Ew95ckzD0z7jGrPm5nir6vOM9p
         XPPK4pLbcs4QThSjcugx5iI+vnanVlGn2bPfNwrPQIQijl9EH0kt4/xhnUBSQT/JRpRB
         WAWA==
X-Gm-Message-State: APuU4Z8JBy1jmDwPt9e07afYf4cv4bMPvgHwVESoyaMh4V6gugtOTpZf
	k31w9Fc2wN+VHUcOzhMrwsFHfDj5sKWY8DPLmgiuQMDDwqoJ5nfbNA/i
X-Gm-Gg: AZFdTZeIeYbZOAmNl1JVn/KGXAvlV+8fnJWyKbOQLikmV/ECx3jVR9OuA8/3h0xuNYf
	cvOp8zx0sZg5NBUL7yw9Oo0f8d/t/obBsuYwesjQcKq5feG2PZ5g2GPDXABnLvGtfsTGyqeYu4g
	CR2+VjdNhxD3u/S8tNqDGpwvQ0NPHOBFurVwYgQo0vcQgO3fJECZfZG1wyJrM7Ox2WF+B79+Wb0
	BZFvBfnqVL0qYv6FDbUd+b5RY6IS/qSUtCq2bWcknJ48BX0MWS+TQLA3g0maJH4JoXCGrnKWUjq
	SIDkR4uVz8KoV9aDplXxzPlhelkgmyPZ/KaqPTUaEmRfGpRzVa2ghElkjMBFzAoy8J5GCXwe46e
	j/FqW+Oigwxr1Mvjdy30nUDOFR7gHiVPe0X3M0sy7Mtl44lEoaf22vmB0KnXsF75izeYtX3uZ7m
	uY1hlZ8P9eG2XDpzS8bZdVQK7FwWi5har8lFHPOV+s2xdNVytU1cfE7HxJvZ/qR32b1/jbRXcJ3
	4KMflJ6I87eLr9aPncQgTXYHZPWxQ95j1J6dfcJSK3CJRE5eWt98MYlFdXHPIcm2SoE22DVEzx1
	prQjOzLrwCmJ7Jm35lCFFDnggW9knHBifvE+Lb74BeyYWbHMr48KDkyzb6JHXNrh
X-Received: by 2002:a05:600c:37ca:b0:4bb:ddef:1587 with SMTP id 5b1f17b1804b1-4bbddef15a2mr229335e9.6.1796220093123;
        Wed, 02 Dec 2026 06:01:33 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:32 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ALSA: pcm: Check mmap_count before freeing buffer in error path
Date: Wed,  2 Dec 2026 14:01:16 +0000
Message-ID: <20261202140117.1164633-3-ahmedabdelmoumen05@gmail.com>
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

The error cleanup in snd_pcm_hw_params() frees a managed buffer with
snd_pcm_lib_free_pages() without checking mmap_count. With
preallocate_dma=0 the pages are returned to the page allocator while a
VM_PFNMAP mapping may still reference them (no refcount), yielding a
use-after-free: userspace retains access to pages that can be
reallocated to security-sensitive objects such as struct cred.

The previous patch closes the primary route here (the is_oss_stream
bypass), but the free should not depend on an upstream guard remaining
in place. Guard it directly: if a mapping is still held, skip the free.
The buffer is freed on the normal teardown path (release -> do_hw_free)
once the mapping is gone and mmap_count has dropped to zero, so no leak
results.

Fixes: 0dba808eae26 ("ALSA: pcm: Introduce managed buffer allocation mode")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index d77045aba..f8d9d145b 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -900,7 +900,8 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 		snd_pcm_set_state(substream, SNDRV_PCM_STATE_OPEN);
 		if (substream->ops->hw_free != NULL)
 			substream->ops->hw_free(substream);
-		if (substream->managed_buffer_alloc)
+		if (substream->managed_buffer_alloc &&
+		    !atomic_read(&substream->mmap_count))
 			snd_pcm_lib_free_pages(substream);
 	}
  unlock:
-- 
2.43.0

