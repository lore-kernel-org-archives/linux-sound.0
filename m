Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366854;
	b=cJP+35SSa/Nd7FFmvWo/DSklPK9QOhkooKdU90JlCa9Y1tD6rTuGzyzyuHulKLCWSArV
	 hA7IXM7CAAmcK8bgPw859GYrgBSJu+YD3rJ5RV8moC3xoLiMEALRQ6TddztwVmLH5nz7H
	 iaQvqwEJVKoeIJCiQ7LODvra2TmGcjj8OSWyb5ioLOIBvs7ITLLIIDqmd7ODCBS0NYHCK
	 P2tWRMAcb0h6dYpvG4x/+HIdyrE+3K2Udr599m7d/yXGgkS7Y81waxJ8NaNSwFCnQIIAi
	 6xUntIAHwze+S4fJMbZJUPkes4QRrgB4U4GQE0yAdXUwyxjMEbtUpHt8wtTkpMb5+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7v6lrVb9q8Y4IRLG92sfoTZjz2AQiXvErjF8UcL2j18=;
	b=ZZQuDMfUBBpTCg+SpLOvW55gyfis6zbiUP18vI8SPLoGC+sM0RLzxLsmg+5qlxxNychp
	 hqwWGTnjN5sxU8y8AqHdkRjTBxFffCaEOMhSD/ITzobrG6Xy+LCgmLGelwcjgmTwIT/SB
	 BFvrUTcY9GdoJnpWtgiEozSvSGiZw3GYCoviAxVGb3WwAQRPM8hQGwcwFPCtGQd+JX7h3
	 kk499V0JpI93Loag71b2AxDPvWeeDPXiFvWJBiAax8pSKdqXJzua+FSjRODxf3n9+onDH
	 R0t3NmTd2aioKmfKMSpw/NBrD2W85Wq+95oD7zMXNkfwsrGUxLJHBuLg7Fa/uBwHGGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHeI1cMh;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B82606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 06:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B82606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHeI1cMh
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0213202fdso3868425ad.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 22:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366853; x=1796971653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7v6lrVb9q8Y4IRLG92sfoTZjz2AQiXvErjF8UcL2j18=;
        b=ZHeI1cMhMtYfrysfaprR3wxWMdAfcIux6yoDVDwrcEpRqgRFIGjloYT74ePc2soCiB
         Nhb+rmSXW2bFj8lvMBxg+z7VoHjbSxE5JLuNN84B3EMu+sD4SGsTWxroPgwBHLRX8hmY
         uJ6TICNEqlSvXqhwljvGoLz54ZqEXFw29mjMzG4Y0cm999Nyy+wMPGSGCzWPidMtPAiq
         6VIrDeA8oLWgucYMRwMc5TRBvRmMZC1askCjfb24OFt9OMnH+ULa08pgLtXNWkwqbAdG
         Ur0K1rj6VKoYM1kqUqNrZ4ixVcADISHLfxv3+xfqXtr5mN/q22dr2dDObd42ZyLPaojZ
         gpNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366853; x=1796971653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7v6lrVb9q8Y4IRLG92sfoTZjz2AQiXvErjF8UcL2j18=;
        b=QcKHuVgUAg/SrmapYnMw/34gHkJENvcIPaYxTb2+iU3ZfTk+s9V+gvmjxrDUmIPkF+
         02haoOo2Ze6tBjovBE9P6fknDN8gokyNZYXE1cTdZNCe+ZX2/27zSk1SB3w1YM9K9ql3
         ybfgpzMd4JyNbx6kHNbsVg41aOeXLivIUZxaYXeqprsrvulajY5Zcts83hwJgRv2IUnq
         qggn9pMSJ7U+YpP4AaQGNruJLQH90ltFKFXpvj45SB0e0SSSUuEdQhYte/birI7T5fFX
         LR79B9/XcH9jaaiKZE9jWkwfuc5NhfKTXKM64KvlA9cvOscE6Kz5cszNpiB5+xCNyyac
         x3bQ==
X-Forwarded-Encrypted: i=1; AL+hErFZCPjw47JGBFLc0BRZxiJLPAMBfYPEHfuVtNF0BpqmH69lWkIYIkIOwzQeUjB/kc3zSlPNWV3xN/DUTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4gVNbY4rEYpzbQ7aVTC0bpPugmkxxfmhQf/73hMrN44bkIL+B
	qJ0pv1n0lTa8TYB4xWPy6miE1wURvaFICMPHmWtsaYl0U3BII8xuS1wa
X-Gm-Gg: AZFdTZcoyXIHps0tuRGRjXCaccCFXhlYl/+OzYJWTgon72G6h6+Zib62L+mjMoahedL
	vWg4J+JOYnJa2ulay2LInHk8ckrdOOO2FtvQaIOmpc7nFCA/O42EY95rebfnbvXZd5husJMSpr2
	zfPNnnSAeXXxQ2m4qZ+5Y7uB/dowseKM4vDJi8PV5X1lH9oKCTfzo+M9IfuKdXC34ZOKsA1VToe
	sX8fd3rhl7oriC/KJXtg7zly1VwZccZuxYD1HEs6MLx7GVDzjizu5IaeyG9Nr7qWTlJJTMqcvHc
	vRiiE58xCBpRu7zIu966EGQTMP2i28t8czK0v8ScmiZF1plrd/HMAO4zbcCm56qJnxGTU8Be6+C
	ZWFmzZOG2V6F203PJmYh0MAxdHmEOTHijFUNkWU4rCP+vZ2sIzvdzknrHIl5yEsEP5CoeMQDnZ2
	9dFrE8oNle8CttcpgNYPMW9GFa4kUGecAFbfiekM5KZjZ+NCPHlQnAM+etYvDFEiZJPKVxfDc+t
	WvHUKfhbPT/OfB2Ed7X+dOC8nyIfBHi+WwnUYUt/hJr2mZ1vxPlabvHg0RGONAynUazeAMH2jGL
	yhzmMdxeDHnvd+4=
X-Received: by 2002:a17:903:1904:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f1ba1ca3c9mr8970895ad.43.1796366853235;
        Thu, 03 Dec 2026 22:47:33 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa54sm5893565ad.24.2026.12.03.22.47.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:47:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Mark Brown <broonie@kernel.org>
Cc: Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ASoC: SOF: Intel: hda-codec: fix double put_device() on registration error
Date: Fri,  4 Dec 2026 14:47:17 +0800
Message-ID: <20261204064717.851431-1-0xbeac@gmail.com>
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
Content-Transfer-Encoding: 8bit

When probing an HD-audio codec, hda_codec_probe() allocates the codec
via hda_codec_device_init() -> snd_hda_codec_device_init() ->
snd_hdac_device_init(), which initializes the embedded device reference
count (kref == 1) and inserts the codec into bus->codec_list and
bus->caddr_tbl[] without taking an additional device reference.

hda_codec_probe() then calls hda_codec_load_module(), which calls
snd_hdac_device_register(&codec->core).  If snd_hdac_device_register()
fails (either device_add() fails or hda_widget_sysfs_init() fails and
rolls back via device_del()), hda_codec_load_module() calls
put_device(&codec->core.dev) and returns the negative error code.  That
put_device() drops the sole reference and frees codec via
snd_hda_codec_dev_release().

Back in hda_codec_probe() -- the sole caller of hda_codec_load_module()
-- any negative return value enters the `out:` error path, which calls
snd_hdac_device_unregister(&codec->core) and put_device(&codec->core.dev)
a second time on the already-freed codec structure.

Exercising hda_codec_probe_bus() in an x86_64 KASAN QEMU guest when
snd_hdac_device_register() fails with -EEXIST reproduces the
use-after-free and refcount underflow:

  hdaudio ehdaudio0D0: failed to register hdac device
  BUG: KASAN: slab-use-after-free in snd_hdac_device_unregister
  Call Trace:
   snd_hdac_device_unregister
   hda_codec_probe_bus

followed immediately by:

  BUG: KASAN: slab-use-after-free in kobject_put
  refcount_t: underflow; use-after-free.

Remove the redundant put_device(&codec->core.dev) call from
hda_codec_load_module() so hda_codec_probe()'s `out:` handler owns
device unregistration and the final put_device() uniformly across all
error paths, matching how snd_hda_codec_configure() handles
snd_hdac_device_register() failures.

Fixes: c344ef36dbc2 ("ASoC: SOF: Intel: hda-codec: Delay the codec device registration")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Update Fixes tag from 9c25af250214 to c344ef36dbc2 ("ASoC: SOF: Intel:
  hda-codec: Delay the codec device registration"), which moved
  snd_hdac_device_register() and put_device() into hda_codec_load_module().
- Trim the KASAN backtrace in the commit message (drop hex offsets,
  addresses, PIDs, and Allocated/Freed sections).

Testing:
- Compiled sound/soc/sof/intel/hda-codec.o with W=1 on x86_64
  (CONFIG_SND_SOC_SOF_HDA_AUDIO_CODEC=y, CONFIG_KASAN=y) with 0 warnings
  and 0 errors.
- Verified in an x86_64 KASAN QEMU guest using a reproducer module that
  triggers hda_codec_probe_bus() when snd_hdac_device_register() fails
  with -EEXIST: before this fix it reliably triggered KASAN
  slab-use-after-free and refcount_t underflow; with this fix, 10
  consecutive iterations returned -EEXIST cleanly with 0 KASAN, BUG, or
  WARNING messages and clean bus teardown on unload.

 sound/soc/sof/intel/hda-codec.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/sof/intel/hda-codec.c b/sound/soc/sof/intel/hda-codec.c
index a2b2ecf1e..a0d97f4d5 100644
--- a/sound/soc/sof/intel/hda-codec.c
+++ b/sound/soc/sof/intel/hda-codec.c
@@ -57,7 +57,6 @@ static int hda_codec_load_module(struct hda_codec *codec)
 	ret = snd_hdac_device_register(&codec->core);
 	if (ret) {
 		dev_err(&codec->core.dev, "failed to register hdac device\n");
-		put_device(&codec->core.dev);
 		return ret;
 	}
 
