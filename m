Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582164;
	b=tM8MRSQ2Wpdw2UdhtVgh1TRbqolzk9PZUa8aeZ7DsTIM7+mrJ2E1nU3ROpBZA5WVYt9u
	 2Q6XdPsURZFKvkePcur8o5k5quYfy3Fk6mMUhwbZ28lH0Zsd/m2lDDpe2/WKxvWJvazK4
	 HI26sCl0/5QHa3bxNHL6bqkC4jTsd9PFBa5IcV/b9rsBpr7/OgVSTDRdEJqq2+GEnzwxv
	 VQdYmgUouoLfwpX38r062DdKk6I1DGjY/7vkotL8Zbw/pSOW0O/DQII0U3dwEkMZPmI4/
	 Z1m5HPcueDDos4cTYqt13JSU+HuVF1oYZTXaZFf+kWkSnqVgv8KhM2MUrMo5Kn4tpeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582164;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Received:MIME-Version:From:
	 Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=CGgZ1pBDzry+GKMnUis+voeyYpN0bTtlLyPZcmvyms4=;
	b=g9FcNuVxlPOikTmvYCiuy4MDG3HYFc1/bqBS4fw1BU2P6Zuyj7G/WljiYdYNEqRGkxG9
	 RKfFdy5PAqz5QQmyUbRGhwpA9qXNyfIgh8OdQCsJcF/jofWJqghgzArPk6GAc/o0bJJv6
	 uEsAgAjpSwJ2nXZ4INO2BxJZ7uFkPXtKq6hAN4nUGBFSVnahIQvvroDyy8u2hUyd5os1a
	 31hT9EFoXIULFNMPB2G5AtSm2VYRd9BrkkDN7+1fPvzqukK+zXn5mcQ9H9jooNwJp3WgK
	 8T1Fskk9/A76Pd+SMfGCAiQYQwtnjIn/s8qdoWmSE+uSSW5Df4l7TdAmgfhKzAliDwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jers.net;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA4D606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 22:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jers.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bca87acdd7so1079326a91.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 14:09:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582163; x=1799186963;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CGgZ1pBDzry+GKMnUis+voeyYpN0bTtlLyPZcmvyms4=;
        b=Dkfeqpw36vxD5q4ig9/Wp5tZlx/Wvx9LmgEOzGb0jxqTSUa/GLEl2GuWvB96lZh3iu
         QWE7ipajUIVg5B6ctNSGYFaskHqHMuv0x48RtrATBZ5QhgrMYo/FzfPQcGV2EcCfySA5
         W4WRxYpLp35Cmp49TTVlTt7xESX467K0CNLTg+QEJek+4c6L9f/UA56zuSmqOdlOY2TJ
         jxRK6itfvE2B4peLQa8TCUdAVScQj7w4BZyasChOZuoGJvjWsnK+C9gq+29H1elRyN5o
         X6mzPzB/Oaokc/Qap0EdUDGDeJRv9EJMjSXYFfylkJitQ5r6TbMBjRDGWo8exv1TiQJ1
         HyfQ==
X-Gm-Message-State: AB4q+uE3GqSSrnY29KSmSGV1Nw0FlpGCOF6wvy4C7QOFqc38P9F+quMS
	iY3Hm/tWBshollWptmUSdTnUNdyk2yEU1vJBtzqhNpCkvw+Rf9e1ksAM1/E1Xg==
X-Gm-Gg: AZFdTZctnZuNVJQ9pPN3mNHm5bMInARiMA6IaiaxMV0HwYTWPV+Ul+M2L7BmJhsUSLq
	8astrAE1g5pzG+f49GvPY4dzxKxnmBP4NjY10Grxn+fNV1nuz0/r/Obad3Im7mIlmkd9WUsQ0PS
	9fLOoQpkijn2vCwfh+XO8rQjFXSQJV+uH7Y7KxsLvnEnM5JAixh34mkb2VNU+NTzBIp06/LzUfl
	i5aqTho8w0JmkPT1GOwvsu/zkx7oIVlP5AVGZt/ydFx9Pn3OoefwhPmF1aZNFOEZ94DtmXXFgax
	N/iYuqiDFr8Epk/igPcIxOEH/pIVSm/0Kb3lKzNnVZ8eZo0lWY/D9ZlBzFXxzi1zsxGSuLZEvaj
	7760gcec4nlhLXW//lJlvAwagIXS6wNAcuF5IBAgezW2xqraagW2FrneLbEnI3jj0HeFdEKzH6J
	pm96HSqnspi4U2nn9IFpey6vkZq8cUz5r8VhsRG3ZBAkjbx+lCqdpFrMUXuh33Fy0PEZksJc1i7
	opaP+JbnV8VM1GcESBco5EHSZvXx/t90Ls3KNo29veERrWjqJnpaF3LNJeu9xvDMhw6AlUcD2ul
	fgh9uk/G460NaQu/Ujko+XaRhGg/Rr3WVWJzEktwCCyVYqEmyyoWt20gTfUV+SfKZHNjrs0mhr8
	3
X-Received: by 2002:a17:90b:3ecd:b0:3bb:6c5f:bf7c with SMTP id 98e67ed59e1d1-3bbbb443927mr12802782a91.13.1798582162851;
        Tue, 29 Dec 2026 14:09:22 -0800 (PST)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com. [74.125.82.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm52534173a91.9.2026.12.29.14.09.22
        for <linux-sound@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 14:09:22 -0800 (PST)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b6202bd026so2204606c88.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 14:09:22 -0800 (PST)
X-Received: by 2002:a05:701a:cc85:20b0:1be:6443:787c with SMTP id
 a92af1059eb24-1c9b581540fmr18831865c88.2.1798582161707; Tue, 29 Dec 2026
 14:09:21 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jeremy Garff <jer@jers.net>
Date: Tue, 29 Dec 2026 15:09:10 -0700
X-Gmail-Original-Message-ID: <CAKbvp-OnNERj+KwH7-VUQ3nrD_wa=yhvipSSi22uKJZDYDLWUw@mail.gmail.com>
X-Gm-Features: Aa3M54pU6ImPFWlHi6RvTevqWovJSunFQAIbPX0Ili1VByZTPXPgUGvuR2MndhI
Message-ID: <CAKbvp-OnNERj+KwH7-VUQ3nrD_wa=yhvipSSi22uKJZDYDLWUw@mail.gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Add quirk for Alienware x17 R1
To: linux-sound@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Content-Type: text/plain; charset="UTF-8"

The Alienware x17 R1 (Realtek ALC289/ALC3281) has a second speaker
pair (woofers) on pin 0x17 which the BIOS leaves unconnected, so
Linux plays only the tweeters. Add the machine to the
ALC289_FIXUP_DUAL_SPK quirk table (same fix as Alienware m17 R3,
commit eb296114d5ba): pin 0x17 becomes a speaker on DAC 0x02, one
volume control covers both pairs, and the Dell4 mic-no-presence
fixup chains through so the microphone keeps working.

Subsystem ID 1028:0a8f confirmed via sysfs on an actual x17 R1
(Tiger Lake-LP 8086:43c8, 2026-12-29).

Boot-tested on the same machine with a 7.3.11-arch1 based kernel
carrying this patch: pin 0x17 now reports "Pin-ctls: 0x40: OUT" with
an active connection to DAC 0x02 (previously Pin-ctls 0x00 with no
connection), and a "Bass Speaker" playback control appears and is
enabled. Bass speakers verified producing sound.  Microphone recording
and playback verified working after boot.

Target trees: v7.3.11-arch1 and current master of archlinux/linux.

Signed-off-by: Jeremy Garff <jer@jers.net>
---
--- a/sound/hda/codecs/realtek/alc269.c 2026-12-29 17:23:36.612837675 +0000
+++ b/sound/hda/codecs/realtek/alc269.c 2026-12-29 17:47:55.661154702 +0000
@@ -7438,6 +7438,7 @@
       SND_PCI_QUIRK(0x1028, 0x0a58, "Dell", ALC255_FIXUP_DELL_HEADSET_MIC),
       SND_PCI_QUIRK(0x1028, 0x0a61, "Dell XPS 15 9510", ALC289_FIXUP_DUAL_SPK),
       SND_PCI_QUIRK(0x1028, 0x0a62, "Dell Precision 5560",
ALC289_FIXUP_DUAL_SPK),
+       SND_PCI_QUIRK(0x1028, 0x0a8f, "Alienware x17 R1",
ALC289_FIXUP_DUAL_SPK),
       SND_PCI_QUIRK(0x1028, 0x0a9d, "Dell Latitude 5430",
ALC269_FIXUP_DELL4_MIC_NO_PRESENCE),
       SND_PCI_QUIRK(0x1028, 0x0a9e, "Dell Latitude 5430",
ALC269_FIXUP_DELL4_MIC_NO_PRESENCE),
       SND_PCI_QUIRK(0x1028, 0x0b19, "Dell XPS 15 9520", ALC289_FIXUP_DUAL_SPK),
