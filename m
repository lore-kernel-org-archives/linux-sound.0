Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673106;
	b=ki5tlhg1EdUqLI4v7AZwYdDJs0vgTX4/HODPf3UrNi1wdaGsUo6NHw5Z18J+yGleDWF6
	 BaJL7T/3kCyebQWn/TaumfOcR/Vphx3ZPFhmPa18aw/QCCRrUXsL4ctEYuweaVGFf4lzr
	 K1mThFZzA+4fdt3ZQrz4XdERn8DYiRBmnZFnNpcsJovrm5qdKNHYIrxnZha3AJwkQrwNz
	 TOE+qPMLYysf18lR64K3cGSDcyDbAPSH55FUrEpT90x9y5QAjSqeqlq0xZttimGIbnANI
	 B6cGPKWwdVcsPjNBhHmQ4ynfxJakS3Obm7t/t8cAfRUxpyA7S50t5rHiiYTD8jBpq9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gkAFYE7o6IZRoNI9RDVd0gM3y39u9qo0q8eJaCmxvAI=;
	b=3z9OJoNMl/1nHG1swKamODp/WFzamyENZaVWDJ81OXQkj1WKkfGaaRNbC5Bf8BqzGTtw
	 LcZmu/eMTvaM2U5IAK1KtAX9YQP1iuqJJAa/GykK1E+G5SeawcjKlfQrZ2EiKSUB/FyRS
	 i258Wt3yWNwWXklmJAOeeK/cO0EU5LFzJRItrvEVwt6BdJ1+ZNYrW4cMzmGPGJOBQpEXg
	 Dvt7Zn8Kl9ICzysHAG+kuHgdE2pu81+Gn6bDZb8j+nvewvwOfcxwczrgWmwEU1ZY9T8u6
	 m17hyEofDM7i5QI85G9dLFD9CHKQsWSeFub1Vr/bLCxRFr6Xha2jIOpbF+2B7cRXo/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bf9u/PKF";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E2F606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 19:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bf9u/PKF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so68280f8f.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 11:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673104; x=1797277904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkAFYE7o6IZRoNI9RDVd0gM3y39u9qo0q8eJaCmxvAI=;
        b=bf9u/PKFPjaQW5pHwUcCTMr5wPtvvIeQi4oROpD/PXoftl/1B00smajohruYarZjJO
         9xR3tj4vLkJ8az1XBdKw7/U5yhX01Nq4LkWEE/cC6dfemBn2ezCkruRvBcj3K8YR16Og
         urNXey31+J+aFnjN5KgK0gntG46Rjd1ZbEb3dG1YRiVsiba63i6DCiuyKzI0N0sZaxlM
         LloO1krOFDy8vqm3Fyam72e6A6LGt631UHqjjixQ613IR2xsnlgBbh6XElP4jXdsZonR
         FuoSk/kN/lFDneYhNdBChERXYA72L0jZi5lCECZSpVia8miSq6GpwijCwvL9ldHEKyfB
         XN4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673104; x=1797277904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkAFYE7o6IZRoNI9RDVd0gM3y39u9qo0q8eJaCmxvAI=;
        b=y2Ii6bB6iB//B6pABaFles3mWl9hRpRjDzGdJrtaILGhSShSJkmbJGbNkgJef8okA+
         jE5vrDD3ER8cQfG3jYksLykOHU5m8Wl2nJC02cocRjglrMFrFvsk3L2AuHTtUAKuzkYv
         d/xrUHwO0HXOdt2IUoqVXDhAwFSVPZUV8vNY8sOjgavt/eIV7UNNF8RO5KuiEJ6HZnPA
         ZG2fiFOl1Lg6vGFd85Q4eLeDnxd7nO/DrA2WL3fsIdBiDpnszJL4ZOu/IFyH5l9xvZ8v
         1uVLViDdvWEDEOrdEMzzcwFCfzD/rfz2w3ZWgQybhd4Y0hBQW4eR6Ny/MNYRGH+20rAy
         9HCQ==
X-Forwarded-Encrypted: i=1; AL+hErED6CQcXm2n5Gb6t5hPAvCGh8CJNNSEFt9SEvKDltT6+EskIn3Q0LQg1dkX4rlLhLj5KfJ9o04+DufmYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTsTe7i8OaFGkws4FCUs29oeh0Am5lDPrXiOKGC5Ug6DXTOJl/
	Vtacg1Jaw7dpVltnikAvh8E3ZyKnPvLTsJfLCgXgESdwuouJaeglLOr2
X-Gm-Gg: AZFdTZdMVKKZZsNr9KmCZgXq3cgUpsnLND9V5lCUCxDrt1M4uSm0hAFbSsJivR4rvIY
	AvxpAi6oqz0rCIUR6uhRwphYabWf49o9KUZ2NN2LbwIGYqSYX6Nsr023DVoRC1PK42mDVUX78/N
	7eVXcvY/oZSmb08yoFDmTLIL2gbuALmI+PinYYaotIqjb9rwzHDGkp2zOrWVVpmLikKK+j9Q+GZ
	12z/TjIz2pmRTUfqSuOlvM4dMyTdzene33zPGmERyOAhjXH2zKFJN7gAbzHueX51CSgLTgp7GDH
	ZTNGPUrllkDiNfWNBq8XZUx+2Wsl6DXZ8BL0sx/4etyOZyPAzlo/6R4V3kQWusaOvGZZFx8yV2X
	nYFtunZiTvoaBRf77iUUr9FrU+SjAzCa7t6tc/CGFq5YkBwzvtIX1XhH9ZqKZVMBfyrDl2r4jlH
	3UFKeUO/rchnwhILS/KxI4+ED+iPX3TaZ982fpyMCBpQ7FsIHVfP7baht9M8BK7jA7Wsq7OqwDZ
	H3lW63r+8X0J98pcgrIhn1Z2J/w/mfLPoYJsoSpYncUWufmZt2CQ2CPUpHUoFJqVI/k3mQNT0sn
	h7gVgOd7DiR1r6bMOdZYxw1/mQ0eZ565uw1BtWfzq9NuDSFzueu6pLXtwdCANJJsjriGFmH4f1l
	Mrdcs4ffbhZqztrdf7pv1C6QdCffhsNqjNkgWCG1z+LMZo4a+Ro7M0SjOdqMDrbPJ5lg46lpBGE
	WXZ82a6juFAzZGrvVAy/kz19EnGeEU++RVqzIP3D65ITYbevFEEvTUm/fBvsyMazjIC2hl9QPfY
	mjsU1h8gXRgct/nktdUzt7E27Hj2Dtn9Fx41g+N
X-Received: by 2002:a5d:5f51:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4d1e23603f7mr21220884f8f.1.1796673104214;
        Mon, 07 Dec 2026 11:51:44 -0800 (PST)
Received: from px13.tail3a7e86.ts.net (91-201-161-69.ip4.as24916.net. [91.201.161.69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm26001704f8f.24.2026.12.07.11.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:51:43 -0800 (PST)
From: Lee Mann <leepaulmann@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org
Cc: Baojun Xu <baojun.xu@ti.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Niranjan H Y <niranjan.hy@ti.com>,
	Waldemar Hamm <waldemarhamm@gmail.com>,
	Antoine Monnet <antoine@montane.tech>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: tas2783-sdw: only split the stereo stream when the amps share a link
Date: Mon,  7 Dec 2026 19:51:32 +0000
Message-ID: <20261207195132.12285-1-leepaulmann@gmail.com>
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

Commit 5310547c148b ("ASoC: tas2783-sdw: restore the stereo split when
no SDCA function data") gives each of two amps a single channel and
relies on sdw_compute_slave_ports() placing them in consecutive slots
on the link.

If each amp sits on its own SoundWire link and the links are grouped in
one DAI link, slot placement runs per link and each amp is the only
peripheral there, so both amps take the first slot: both play the left
channel and the right channel is lost.

Only split when the DAI link has a single CPU DAI. The SoundWire
machine drivers create one CPU DAI per link in a group, so this means
both amps are on the same link. Otherwise keep the full mask, as
before the split.

Tested on the ASUS ProArt PX13 (two TAS2783 on SoundWire link 1) with
the v7.4 driver backported to v7.3.7, speaker-test -c2 -t wav: left
and right correct. Not tested on a board with one amp per link.

Fixes: 5310547c148b ("ASoC: tas2783-sdw: restore the stereo split when no SDCA function data")
Suggested-by: Mark Brown <broonie@kernel.org>
Link: https://lore.kernel.org/all/179665692717.222727.18245024100632105389.b4-review@b4/
Assisted-by: LLM
Signed-off-by: Lee Mann <leepaulmann@gmail.com>
---
Follow-up to Mark's comment on v3, against broonie/sound for-7.4.

AI note: written with Claude Code; I reviewed, built and tested it.

 sound/soc/codecs/tas2783-sdw.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index cc9a3e1..0dcc0e6 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -999,17 +999,19 @@ static s32 tas_sdw_hw_params(struct snd_pcm_substream *substream,
 	 * Without the SDCA SmartAmp function data from ACPI DisCo, the per-amp
 	 * init table is never written and both amps keep the PPU21 Posture
 	 * Number from tas2783_init_seq, so with the full mask from
-	 * snd_sdw_params_to_config() the pair does not render stereo.  On a
-	 * link with one amp per channel, give each amp a single channel, as
-	 * the prefix-based split did before; sdw_compute_slave_ports() then
-	 * places the amps in consecutive slots in link order.  Links with more
-	 * amps than channels keep the full mask, as do platforms where the
-	 * init table is applied.
+	 * snd_sdw_params_to_config() the pair does not render stereo.  When
+	 * both amps share one link, one per channel, give each a single
+	 * channel, as the prefix-based split did before;
+	 * sdw_compute_slave_ports() then places the amps in consecutive slots
+	 * in codec order in the DAI link.  Links with more amps than channels,
+	 * amps on separate links and platforms where the init table is
+	 * applied keep the full mask.
 	 */
 	if (!tas_dev->sa_func_data &&
 	    substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
 	    params_channels(params) == 2 &&
 	    snd_soc_substream_to_rtd(substream)->dai_link->num_codecs == 2 &&
+	    snd_soc_substream_to_rtd(substream)->dai_link->num_cpus == 1 &&
 	    component->name_prefix) {
 		const char *idx_str = strrchr(component->name_prefix, '-');
 		unsigned long idx;
-- 
2.56.1

