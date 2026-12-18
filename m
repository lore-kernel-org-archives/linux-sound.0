Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579791;
	b=YxR9GfwpeulUsfwORYbPUP5+Zr2Z51pnKrI6y8tX4MDZJfBq1NxoUnZdMMqxEl8+MZSk
	 bFfRP5zH6t8Rj72tGbkN5dTXPrUOL9rDslsIb6QPn4Z9Hr/2WpDrba0FHNrZMWxEG1UN7
	 Esz3soYcFQjeudBbL24FKB4Dtuki0RBFxuFYFBeNgE3Eac9DKsoSHzaYDckPIMYSB0edi
	 vqlQ1Vpg3eZz44xKkxmM2ZkASOEKHTAMXU7AoeYMhpSAM+xQkgB1Bq8RM2YDvJeK7+xIL
	 oYeEtOyWSVboAlPhB3OrWOeGwpEcpUUNLWgan7mcuwv38d/z4aFTo/E7PjUOZTBnXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579791;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w1heZJI7n613wjHBmUbHihSnZD1kdnO5F8VIrP/FZC4=;
	b=iP2RSS7xg0WEcCfKDtPzSwT3mg9stwocnat8z+AH2pvfA1WFGDIXqBCwgfwVeN5UHDZv
	 mWcnuOrk6piq3gKHVv5Wt1H3K30RmQm9DhRR+GvoLDCOVjqOjYz0hBh71LRkzFPs7Fo5B
	 bGKp4FPWMesJPIrNqaMUgLvQh57QWGR5dQinWW+ZbIGcxq2da/AJ1mGHLhRhtrNhlNRng
	 mNTUQ49zqj4ZO8oHRxBgUAluXg2bF7dmSzsyr1Hm78nG7KeS5nS/nBe9Wyfc2Rnz3jzvJ
	 pS0xh4SwYq2N/0T3Ge3m13GhOmjncRIdBYrbQC1gnsdnIPehmi2n+b1ZUr2PsB3kfGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W4tkVGaa;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970B8606A333
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 07:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970B8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W4tkVGaa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=w1
	heZJI7n613wjHBmUbHihSnZD1kdnO5F8VIrP/FZC4=; b=W4tkVGaa7Ii8EQzRjn
	BejPtbP1cPyb697qx5ej3WF1pnCJtclleK+pB8QfwpCOTz8/9aklktMe50hRj+MD
	8Of/T1OjdtVKgudOQO7ycYEYJUPtk9NWjAvM27fjNgVC9Qvd45NDllTKCCIjvj84
	xcYMe5PYtTdijOeXLH2Vrppx8=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBnIRjx4yRrbGcpLw--.51520S2;
	Fri, 18 Dec 2026 15:42:42 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-sound@vger.kernel.org
Cc: perex@perex.cz,
	tiwai@suse.com
Subject: [PATCH] ALSA: usb-audio: reject short UAC2 range counts
Date: Fri, 18 Dec 2026 07:42:41 +0000
Message-Id: <20261218074241.141084-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PSgvCgBnIRjx4yRrbGcpLw--.51520S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr18ZFWfJr17Ar1kXw1UJrb_yoW8Ww15pF
	W0gFZ5JrW8trnFvrZrta18Xa43Jwn7ZFW5Ka4rtw1kWrs8Kr9rtay8Kryjk39rGr4rGryx
	tr4Yqw15Ca1jyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2eHgUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RIZJ2sk4-LabwAA32

ALSA: usb-audio: reject short UAC2 range counts

parse_audio_format_rates_v2v3() requests the two-byte UAC2 sample-rate
count into an uninitialized stack buffer, but only checks for negative
transfer results. A short positive response leaves one byte unset. The
driver then uses that byte to size a second GET_RANGE request, exposing a
stack-derived value to the attached USB device and parsing a response using
a count that was not fully received.

Require the complete count before reading either byte.

Fixes: 67c103664a06 ("ALSA: usb-audio: parse UAC2 sample rate ranges correctly")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: x86_64 QEMU with dummy_hcd and a configfs UAC2 gadget returning
    one byte for the two-byte count; baseline and fixed runs; USB Audio
    object/full-kernel builds; scripts/checkpatch.pl --no-tree --strict.
Related report: CVE-2026-74500 covers a different short control-IN
    caller in sound/usb/mixer_quirks.c; this patch covers the UAC2 GET_RANGE
    count in format.c.
Reproduction material: https://gist.github.com/shaos26/16252b00d8f0556ce0297bbe88ec4d1d

sound/usb/format.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/usb/format.c b/sound/usb/format.c
--- a/sound/usb/format.c
+++ b/sound/usb/format.c
@@ -661,6 +661,13 @@ static int parse_audio_format_rates_v2v3(struct snd_usb_audio *chip,
 		ret = ret_l6;
 		goto err;
 	}
+	if (ret != sizeof(tmp)) {
+		dev_err(&dev->dev,
+			"%s(): incomplete sample rate count (clock %d)\n",
+			__func__, clock);
+		ret = -EINVAL;
+		goto err;
+	}
 
 	nr_triplets = (tmp[1] << 8) | tmp[0];
 	data_size = 2 + 12 * nr_triplets;

