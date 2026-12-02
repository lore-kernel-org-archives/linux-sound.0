Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220089;
	b=HHftcUsONxKxRuODnNgavVsXejo6YJpTSWixPfXZ3ZQqipCTBSWG4G0tUkwTXAdy3EGM
	 +KQn5h+Aq76/haxqPJiKf2SaaJP/6Cmini8NjCcvasZwvh6zcier9YSWJQZhwTBRrO6p8
	 3RS7JsRD8ISHv0X6zgu+qK3NJ5Y0KgV3VJkYNzj8Tkdl9Y1CyYHfadbUQZQDv/U16KDVR
	 DBuaVzF9x6pAi0uaGLzZFaKRc5tx31S2+54fC6uMNlp2545OG9hkaf5skfbCGcnnUlc2u
	 ZdZ46ZRZgl+XASyP/gW3mAxOcg7XqSL+h/en7qDABc+FOr1V8gCYjuSnvNquXE7/6jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pmsz1M3ikMmg6y3DtHwoCY2+7/CK+3Jnn+M7/aOPLVo=;
	b=2je6/IsFvWJNhOWnZLQTxfv1xCPLmjJZ6w0tVNnWl1Wi3dZEeebwT1UeKTVGL7CuXdif
	 GWB5WOWfCeDhd1wVSTOxuSZG4OVXqrYgXZQW8ygD0cWAP1CDv3UZ08CWjdPR8lTkPtkeM
	 PJ+rCePurVTXW4w1g70VC8osA+9zTd6gXu5VqYECuPptIrSjjCD50Fvb+bHubNbqpf286
	 DRIA9qIlkuOlqsfN3Orvc4ikzdrKvB9INxbCz52yZHBnsBIhOGe1rALLK5MhWAu7ITTmr
	 JzPtVrieHlK8vJ2v4tc9J5iV1gc153g10BI+VJ3Yw+qS4+QR7EHhxZZj4MYUild5LBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1+Bbx19;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F53D606A332
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 14:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F53D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1+Bbx19
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so124864385e9.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 06:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220087; x=1796824887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pmsz1M3ikMmg6y3DtHwoCY2+7/CK+3Jnn+M7/aOPLVo=;
        b=k1+Bbx19ccXMW4lFCtacEgcTZ2PP+7aXnOq1W10QB+O/bxfAQCmITqvn1LUixsWiZd
         0eUJuOnDJTk0TYObdfqD61hGD4RU2WN5etv5MEvpbTYuic1piUmIPexMxztpxxY9qQm1
         onOvU351wMlriiqs5KABeKDjy5bgjVWnM0ez1EXikGy19onIOcwLQTAmx8XngsSvNvul
         UPXv+yHPCVr+y1isE9NmqXC6ybwjmpoPpUJ8xxZSzi3El1vx0AImEC6khMhRVPaAHLLu
         XjX3SQsj+iwjXKw3CUrtjMTu4TJy6c4OpwdhTIP0jHCkPpJJ5QPqZjqF8zW2MSbN0NJC
         LyLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220087; x=1796824887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pmsz1M3ikMmg6y3DtHwoCY2+7/CK+3Jnn+M7/aOPLVo=;
        b=hhwslBxWRZTtXBQMharghnuHjxUrZ5jIGNDqS4RSaSfXX0ixCIgivmEYN0kSxiDj26
         7YIp01tMsLnFIRNdSTlX/GoiCAtjcQ+xQ9nDWGkuxTBNE0JL1HQwkqK26Zr9jDAp6y9f
         bo+7+xX291SQTJSu5J6dkxkZ2VBjVRraoeq/ZFgtsZ+7GLcLytSwg40OY/TJJamAuu0o
         iWAmCtHXhJxJa/lU66SvVa2PsDwaMi8B1ctbKrBnLiFVxQ+D9ZFTUHKC382ZvrzWGQic
         HxuNvmSn7DC1CPZUn6yxi5wi05wTytCeTE454nBG/tF9r9CiSDVA5DgyRXkPmeiv60Jl
         kxKg==
X-Gm-Message-State: APuU4Z/qULFLZGLqsOfE5AWw73+ezKlvm+WnyWKYhwJk9dzZCyK4WPbZ
	LZCOvkDC9/a4jt6H8mdCUdnXncywX0tnL+Pvb0Yb0FtRG96WfE3fWbPF
X-Gm-Gg: AZFdTZds1H2gDSYvT3iItZ8EiMLdbXsWmST+Bx8WH2wzaWcFuZrIxOyxlz3KiU/VcIc
	Aw15fKD2FLIn0sde6XcNjsJk7owESYxRggk9rTtjo0qwENdcziAQEelzCxgJEyzfyZDclw/GNf6
	mwV1kWi+ZwAco7WjFDcoQcmUCpV+ooHMrSG7IzAvT1rW0/fmaE3QO7EfeHlXwNZe1HG0+uLnb1o
	CKU15N4cl/nZDH37D52PTrm8QoLmPPPSXu4fxHuhbcqzHpV2lNiGfpb0RoLMGXPS860D6CFa1pg
	2VWHy8wilkd2mUr8NDSQEyj4Twm78B7OAVfwYOTa7eAGgraPAzREmTkfjxR1B+cHgD22lGrn+i0
	dNLVnHIVn0HGm6X6HWGi+NE/WoCbAhdm/F3Mz70zKaTHW4MVX9Rc0HVqmFeZF2PdOcqn6MMjF7U
	3hEOikpboLFWw17XeSytShjelL3KA+VCMXwxO14LsDnGITYCDQg2eqkXh1GLA0SOkdeET+F3Yvf
	SrV3gcbL6rSaO/uod4D0pUccep9LBjECSpYYJfBK7fdMnUyx6nBayIj/bQRfFDcD110en2Qx6Lb
	pfnyZ/bSPN+d/LiwtBjBOOz9zm9Y0lHEVKcpT7sKN61d+cEdaYhuj636gIvIOd9s
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr753377545e9.32.1796220087412;
        Wed, 02 Dec 2026 06:01:27 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:27 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH 0/3] ALSA: pcm: Fix OSS mmap buffer-lifetime issues
Date: Wed,  2 Dec 2026 14:01:14 +0000
Message-ID: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
X-Mailer: git-send-email 2.43.0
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

These three patches fix memory-safety issues in the ALSA PCM OSS
compatibility path (sound/core/pcm_native.c, CONFIG_SND_PCM_OSS=y).
I reported them earlier; as Greg noted that went to a public list, so
here are the patches.

Common root cause: the DMA buffer is mapped to userspace with
remap_pfn_range() (VM_PFNMAP), which carries no page refcount. The
kernel therefore cannot revoke the mapping when the buffer is cleared,
reallocated, or freed. Each patch removes one way to reach that state.

Patch 1 - hw_params_state_check() skips the mmap_count guard for OSS
streams via is_oss_stream(). That lets hw_params reconfigure (clear or
reallocate) the buffer while userspace still holds a live mapping.
Removing the exception makes the guard apply to all stream types.

Patch 2 - the hw_params error path frees a managed buffer without
checking mmap_count. With preallocate_dma=0 the pages go back to the
allocator while a VM_PFNMAP mapping may still reference them - a
use-after-free. The free is guarded directly, so it holds even
independent of patch 1.

Patch 3 - snd_pcm_mmap_data() allows mapping PAGE_ALIGN(dma_bytes); when
the logical buffer is sub-page (e.g. 512 bytes via OSS SETFRAGMENT) the
page tail can be exposed with stale contents. The tail is now zeroed
before the mapping is established.

Reproduction: on an unprivileged /dev/dsp with preallocate_dma=0, a
mapping that outlives the buffer free (patches 1+2) can be used to read
and write pages after they are reallocated to other kernel objects. PoC
and a QEMU harness (x86-64, intel8x0/AC97, kernel 6.8.12):

  https://github.com/bohmiiidd/linux-UAF

The code paths are present in current mainline. Built and checkpatch-
clean against 7.4.0-rc with CONFIG_SND_PCM_OSS=m.

Feedback welcome - happy to respin.

Ahmed Abdelmoemen (3):
  ALSA: pcm: Remove is_oss_stream() bypass of mmap_count check
  ALSA: pcm: Check mmap_count before freeing buffer in error path
  ALSA: pcm: Clear mmap tail padding to avoid info leak

 sound/core/pcm_native.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

-- 
2.43.0

