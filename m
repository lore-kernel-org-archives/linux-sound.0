Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498830;
	b=ZBfSTibl3dqF8DPPjCdfm15qWckA3sUdJt0LldkWV5o6jqsCPYeK08g+ynOurRIbdZnX
	 DLfgVviagOlJ2u6GesIjsd2IQ4eI0payt4eifQ6Ug73B72D5uskOmEbZVjEcVNrBuQ6fH
	 UXfu1hbVfmR1EAadoem29n9frU4LDu8j7c2+tUIihnJZph4Vmsjc9UluJgup8wZu4k0EJ
	 y0nSghFdHfTIvoLF4GyCPMX3w2Rps5LV8X/p890lrUrQWhrJ6vFDyupnqt7Fn6J0wQPdi
	 2IQVVf78uE8hptKfDhsMEl3aViv9au8hx2el1JWS1ZEo1jiVI3qKVa1LWQz47eiEgsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
	b=Vziw68/o1nrRWmPABMP+NkgGe4WbkMbELAcbWQZp9fN3SbkrFUT9dh1rfuX4wrr+/FqH
	 23UW8Gcpi/LORGpxuI0o4ZmWNsOF9NWR/VI4lB4sVY4kXpz6AL29W1MdHsU2uIwncvZW2
	 lH5H3u4R+lE+i2zM1dJdsKL2C7tE0O0gJe3BGnMj7G7X0Qxm1p5lFIFMWZdMY2hXZNasy
	 znapIrUJHquZJLLfGwoWNwsV8c8zEOYZOByThG7oavUny25McxPkbjOS6mKqIsf2MCP5M
	 3TnJRGfYLJRyf0Mtf7kpNdYaaDI5CL9d9L2d0OIfCtm4qBQm52zLqclYC8BZqDFgHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdGTENzJ;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC418606A69A
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 23:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC418606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdGTENzJ
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so36400091fa.2
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 15:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498828; x=1799103628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
        b=cdGTENzJ2UiIj+ijG3RDoaEnac1Sqmbhs3h8nYjSO1Vp5eanHd+bOLMI7tXz1hk0Mj
         akJ1FMPDZx5fMP9uUoEGoebyCdTfNMxa9cOSfPAx6Gsfpdvy0rJxYM3f8FIbXubRXW8h
         7KJHSho/zruNsHkKMUpr48MAqqmhGlyTeuGWO9eI4alMeF87Xos0KkdwPMZ5xAycbkQ0
         l1bgFcYRWY61lexpiQY5FSYfsduatUY2bVq346dQnmTQmpIVRB+eI1glaujMqZukGCIe
         x/lAjfOi/gf/yVpPseSoiEFmmDPFtbLTT/Vih7fNG/TRhHnMouOeB/lnNbkR300vZQWS
         5nNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498828; x=1799103628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3qf3ky+LZfYsgSWbwHWDgRt/YUCHsDAs7E2Hi6gTKMI=;
        b=l5o2Wr46j3C5sf99GRMb9UfWfMLeUiwKeTUh0OuSNdvG6lpl9pjV7kgqYBr29Rcxvx
         JJOL8+Go9leJLgky4lLsD3U3tvnPBPwCa0goeyYUioMKeVGNm9N8Bu7u7dsT9vMHHVKS
         o9M50CZzA/Ak7t6/K5GSWcFvIfez24WiLGFL2r9CgRCoK3tTZn8SPdzHM6jUo+Jd942L
         30nIYC4oCYyaIp49cW8U2+KZJVeqZOkKlUe9a8QtF/BDnPeyHgS2W/0TvXnjTTzkFv6g
         VzrjDY9Rbo+BA+yqU2Io6vcpiBCCgFJO/+AAk6cBc8HQDPVel1QZDnDSgXeHlSSXCaL1
         abhQ==
X-Forwarded-Encrypted: i=1; AL+hErHvg96E0Sgzu7hWbVMg0MQ8sogIsCBhB+2imtwqKNrbWprfOw2BKZEwWXZrOTltMXMDZhAoUjH/6k+vNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+9WZuwcC45LNOcR/9WNgvhu09ZpwHRgUKotG+UhWv6pYeJnOg
	9z/PmURzxst57pfLIApvID0EWO+/BTBMPHX+GIBwCunGeCd9LaBHWy89
X-Gm-Gg: AZFdTZf7Db4Ww2w4qoSix5vNYMFHil9XjqkT7sHrUzDuPPMZ50YC8wXHDG0Itaxn57v
	JI9EiPc0IoGkaP/Mu+3ZiGNUkSj0iVXX89fV2j0uYQb/c81mHyazMAMVfGmsN3bv7TAKdaL/adm
	lVffCB+SsxxXipI/xP32+XOB8Ds1EkEsiRdfHaRbUtunaQqeiYB50iZ4Wa9GSP3vRwNwPjGN80x
	QRW2GmsG9cLBpgjOEgsqpzjuO4s+zMEc2TBitApltBUOVPBec5+9CifbYN7YC/QoZ/0EV/FCkiP
	DgAjmhOxcCOXElRwVCK+yHnh73eT2EWR4rokZW7S59BEa9xLXp9v0DTqoQlCaiTTk07IjTGWubA
	Hfuxnu6/kmz2DkVqzjOfBWrsYGX1+TnKHj5qUQPnNzWGbDvAcU74zGau15/jzk6Vmh/xWQ49JFz
	rAXljNC/z0baK2VW0Op8tvJ5IqUYXswzIUYFJGv+DA2u1bocSRKUBGqqA6EPS6M9zANxT6VP1zd
	s186aRhFsLMAVIijcgxzqIpbpzk2jZNTcYdvfKv+LSI0alZjXsId6wxcxNREa53d2xCYBwV5BZ3
	YbM9sdgD+kkehXs8od3xeMTibUtxGOcrB9mjJ151iL7lMTFbi+a28QLH9PXuQVHu8s20dI6u2zQ
	hqDomiuJZTLfNM19QFtuG5NvTxD7jYIUlZMT9o4gv0j2eRqeJS2A0rVC3GnOOeMxXDdBRGKhmDz
	oe6GEgMAQYG+UNAywh
X-Received: by 2002:a05:6512:2246:b0:5c5:8672:f6ac with SMTP id 2adb3069b0e04-5c5a3d07c8dmr4346901e87.43.1798498827865;
        Mon, 28 Dec 2026 15:00:27 -0800 (PST)
Received: from nitro-v15.taild78ab1.ts.net (28-74-201-46.pool.ukrtel.net. [46.201.74.28])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a040sm5551209e87.68.2026.12.28.15.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:00:27 -0800 (PST)
From: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	kailang@realtek.com,
	nguyenthanhnhat397@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ALSA: hda/realtek: Don't restart HP JD at each runtime resume
Date: Tue, 29 Dec 2026 00:59:28 +0200
Message-ID: <20261228225928.17700-3-oleg.kucheryavenko2018@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
References: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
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

alc2xx_fixup_headset_mic() restarts the HP jack detection at
HDA_FIXUP_ACT_INIT, which is also called at each runtime resume. The
headset mic pin reads as unplugged for about 700ms after the restart, so
the microphone disappears and comes back whenever the codec wakes up from
the runtime suspend, e.g. at starting a playback after 10 seconds of
silence. On Acer Nitro ANV15-41 (ALC245, 1025:1758), the jack input
device reported this at 4 out of 4 runtime resumes, and disabling
power_save avoided it.

Restart the detection only at probe and at S3/S4 resume, like
alc225_init() does for alc285_hp_init(). COEF 0x45 is still restored at
each resume.

Tested on Acer Nitro ANV15-41 with 7.3.11 plus this change and the
previous one: no jack event was reported at 4 runtime resumes, recording
works after a runtime resume and after s2idle, and a headset plugged in
while the codec is suspended is detected. The other machines using this
fixup were not tested.

An AI coding assistant (Claude) was used to analyze the problem, to write
the code and to draft this changelog.

Fixes: 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index c1ea5093462a..4a331ea60138 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4076,8 +4076,16 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 		break;
 	case HDA_FIXUP_ACT_INIT:
 		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
-		alc_combo_jack_hp_jd_restart(codec);
-		alc_wait_headset_mic_detect(codec, 0x19);
+		/*
+		 * HP JD restart makes the headset mic look unplugged for a
+		 * while; do it only at boot or S3 and S4 resume time, not at
+		 * each runtime resume
+		 */
+		if (!codec->core.registered ||
+		    is_s3_resume(codec) || is_s4_resume(codec)) {
+			alc_combo_jack_hp_jd_restart(codec);
+			alc_wait_headset_mic_detect(codec, 0x19);
+		}
 		break;
 	}
 }
-- 
2.98.0

