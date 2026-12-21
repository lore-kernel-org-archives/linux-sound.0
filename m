Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897386;
	b=ms2Rx1eorLV/jcb+LIjpIXXLXGCD0bIqsLp24Ft9t02Ze9etQxLOWIRhcg5dG5bDNVzo
	 cLAT1AYs+TKpZlyqQZy8Uk/2JpH4KlB+ggPj5dKovVsto1O3rcbYUbcWIEvVZBmDEo5aH
	 fIlHmwf1HSUoPaobifbRm9r7mfz7+yX2CZmnqA+k4pQfbs712SnQ+8bKLM2hRbaCDicMS
	 ub86kJscZ8ZtSGUMe7xCyh6GDEW9bo3nTNsXZK2wJrJy+AgFzNlUzJHO+y15CsYOtd9mp
	 Owk/RUfU4LUGyy6iReHp4veXO1IzmSGidpFuK/018v3kZjdTDXpCeD6xJcJjhTbeeeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OrM+cnHTai5PPMazZWtM2lFb7vhPzw2YA9y3f2OkZZE=;
	b=mVxLcmmRdrCqL8lcWfxywMir/wq6UB412CQJwPz+RODG4lQlrmdVd40Q2BR5Yl+s4GUV
	 ZsEt8QUKhlkI07hpsmFsoiqDNB4OJjXXDJzPty1gz/uC5FywPcKighO2c+9VqTqxMhtGT
	 RooOYsjDBGUnIM/+w+JmZFhGv2JhNb9eKNAnZPmJV91bijnKVxk9aX6lzjmlZ7y+9IaK5
	 7+ghLBc5RFLmpYZNGWNnjbikUCcFAmYNQmZFI4515mbEB1wac6Y9oM3U1wUUMrYqXmKN1
	 YUdPfeZu4ImjxvR7jo4cVRuxcGIKGg3Cmv5l3CAzo/t9wVN15XJ8EKkFPPI4JlrDBoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1uMopJ7;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71700606A336
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 23:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71700606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1uMopJ7
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86288992de5so200053a34.1
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 15:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897385; x=1798502185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OrM+cnHTai5PPMazZWtM2lFb7vhPzw2YA9y3f2OkZZE=;
        b=L1uMopJ76l1uCzTC7RicdbPe/eo8gB89d4sH9dMlv4NWqodzA98yUnPe4mOuU+fbsw
         RCoAF/k4/x4OF1LShfqvP8QiVGtEXOkaGWiud+ngwuDwwSjmMGIyXnHRScy93OAQSYHt
         A0osTL0CfpBaWUEc6tfNaVGYwolneW+3bUEUgnsKTdgmjWTRwSMeXoLETE9AezW8cknf
         R2YKeG2yAdnVIfP92PTQw5sft7XzaY2lVQlAkem0YbHwEPBF4PO3UyR7bIGjveqG5AWH
         +88jqDsnqpy7sVhmStDy3/5dQeMcZ4ORgM5C55G8FEZD/h8ICG1BXvi5vTOEdmnzYW/C
         JMIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897385; x=1798502185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrM+cnHTai5PPMazZWtM2lFb7vhPzw2YA9y3f2OkZZE=;
        b=Yt+QaBZTuBsaqjczZQGb7tPuMttsDtCoIAvTC7r3nkR7HhMshl+f/dKkG540QhlyQG
         grVDGAinSMfkR2CxCtoj6b0wKAnfJdW1dUQrC7X7stwBtWLVlWb++e1ltuVfzRayqFpR
         TxW7x07xs/ijRc9gc8tU54CJgtw1A4nrg3yyfiKh8za1lBBzoU7CXA8FJL1ol/9QXJt2
         DYGf0hrmYStrRiPxFC9Lezd4/45bcg/P1nz7EnwmhSme4VljVCL6zUWkn/jEN5QGGJRL
         fC2pcT+dBi8kd36TIWndvv1rOoVJURPsgDOkRSY7CgPFaINDuHUGO97u9M1mUt2cgwEd
         l7qw==
X-Forwarded-Encrypted: i=1; AL+hErHSWl51CUoRk28Emq+fXPx/JS40hqG10A7HwO0e8INM7zMcfCR90Zr33zLyxPzErlqwFpBnZ4JI87slNw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVq+F135LmXKmUT27Dn06R8tzEPL+mFo8tEliFPKecN3egLVsT
	0XjjavXChdqjjLx4PpTxI9QpAmq4cAeb1BlpV3gs1RZPhgLIWen90juK
X-Gm-Gg: AZFdTZdEsN0cJek1WXxr7Q8hE+dz5KQ+dvadAKOp/gYC6l0PkkJB89oGSkh45vkuIds
	0bk24xOxPypLxKC2xDvNkAmG0ZIltsLBx/vUTxr6bB8ENRXtG8wQiftetaIDHJHPnpd7EkQJ4Ge
	KQUQOKSbPm91Gc1qDRc38wtMoFYFi9RY4+P+EI0dBdFd1RRD6cWKq4lpG7Y5PW54wXNEYAq4VtN
	eI+YHyWksLcogOGVXN3HdyPpm+tU80V87aXnOgCrRAKGlwE6VlrHmgt+s5F9cTuvwcwSFiTNCa2
	TAybxRzVpdn/SnRYPL9SjKri5+LyBL6oGVIMY6getxuGhHPV5doLfwcdVAp+XxKnH5zu8cByaRl
	+JjuXkx1QUDk0iFiG/3pdh5i0oJhNDwmiYE4luo66VcBouIg+V5r6gVgOJfOdkN0LVeDnXZrPdt
	+ttp8gyqe4UG1jDaQLMOburzftWnQV6HS/VVOVXHk1VC+KsmKOzEDiqEsVrbkpEIPwI9lIeumdF
	+rf0GrjZLWC4ZoaHvVTUyvy+hB7xJ7ACVwzgFWxXWyCY/2H6Qo5fH93l+eQRrPkyxjPwTTxKWYV
	sxIlYyK/z9MDWTKU1Zm0uaDSx9fzQUGRzA0KDGdEB1uoaqH42pR4lTxODzKY+SbEDZLrtTsWZ6v
	3Ufstg7N4vHYu0/Fvzj9zI7czO5tnKgj4o5Zisw4=
X-Received: by 2002:a05:6830:25d0:b0:866:65d2:1832 with SMTP id 46e09a7af769-8667b645a93mr1214125a34.36.1797897385302;
        Mon, 21 Dec 2026 15:56:25 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm8456213a34.19.2026.12.21.15.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:25 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Cezary Rojewski <cezary.rojewski@intel.com>,
	Liam Girdwood <liam.r.girdwood@linux.intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Maciej Strozek <mstrozek@opensource.cirrus.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Ranjani Sridharan <ranjani.sridharan@linux.intel.com>,
	HyeongJun An <sammiee5311@gmail.com>,
	Deep Harsora <Deep_Harsora@dell.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jairaj Arava <jairaj.arava@intel.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: Intel: sof_sdw: Fix sof_ends leak on aux allocation failure
Date: Mon, 21 Dec 2026 23:56:21 +0000
Message-ID: <20261221235621.1020808-1-bailuyao1997@gmail.com>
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

sof_card_dai_links_create() allocates sof_dais and then sof_ends, and
frees them on the error path through the err_end and err_dai labels.
When the devm allocation of sof_aux fails, the code jumps to err_dai,
which only frees sof_dais, so the sof_ends array allocated just before
is leaked. This needs a card with at least one auxiliary device; with
num_aux == 0 nothing is allocated for sof_aux and the allocation cannot
fail.

Jump to err_end instead, so that sof_ends is freed as well.

This was found with an experimental script that looks for error gotos
that skip the release of something the function has already acquired.
We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I tested without audio hardware, in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, with a test module that provides a SoundWire
bus without hardware, a CS42L45 peripheral on it, and the sof_sdw
platform device with a machine description for that codec, which has an
auxiliary device. The unmodified mc_probe() then runs through the
driver core, and the N-th allocation of the binding task is made to
fail (fail-nth), in 10 sweeps over N. Allocations and frees of the task
were followed with the kmalloc and kfree tracepoints. Without this
patch the sof_aux allocation failed in 12 probes, and each of them left
the 192-byte sof_ends array allocated. With this patch it failed in 9
probes and nothing was left allocated. (Without a fault the probe ends
with -EPROBE_DEFER after sof_card_dai_links_create() has returned,
because the guest has no driver for the codec; no card is registered
in this test.) The failures of the sof_dais and
sof_ends allocations (10 and 11 probes without the patch, 11 and 11
with it) left nothing allocated in either case. Not tested on real
hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: c66297d09e1a ("ASoC: intel: sof_sdw: Add ability to have auxiliary devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 sound/soc/intel/boards/sof_sdw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/sound/soc/intel/boards/sof_sdw.c b/sound/soc/intel/boards/sof_sdw.c
index 1e5de71c0f21..6abe757711a2 100644
--- a/sound/soc/intel/boards/sof_sdw.c
+++ b/sound/soc/intel/boards/sof_sdw.c
@@ -1295,7 +1295,7 @@ static int sof_card_dai_links_create(struct snd_soc_card *card)
 	sof_aux = devm_kzalloc_objs(dev, *sof_aux, num_aux);
 	if (!sof_aux) {
 		ret = -ENOMEM;
-		goto err_dai;
+		goto err_end;
 	}
 
 	ret = asoc_sdw_parse_sdw_endpoints(dev, ctx, sof_aux, sof_dais, sof_ends, &num_confs);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

