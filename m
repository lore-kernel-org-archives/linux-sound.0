Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028861;
	b=EVoLl0Ljid1ch/75NsfMTCaMPUwp9VRB1cy85qlPXeu9Oxb3xo+WvK7KTH4pVdjLTY5m
	 sN6k9tT4TWNwsYTbjs4tM3f0da1AS+6ELM0c3nv/4umKhkf1prRyH4kPG2BEE4xYLwiu7
	 e9Qn4uo4GpJsqRj13S9fHzlEiXbCZYKKLRUhfJxzv8yMC181FMgDVrVsWohw0CeMT69LH
	 4yPiPGwu08IEErIhs/hExvtQL8qsDxIWOa1XzXWIqPfLOxphEC37eV0C/Ogri/mVg222K
	 SIT98cKADxM7KRtpLdyniIdoq3+P6ih9llfoph5vMyj2X7zVg0NkvPHSIPPOV9cqxjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
	b=aIiaYzRhoKfJaiQV+oEMUkzKrS7k7zIG5MqtIDLylD+DoOgfMxWLR+qSWKEM3ymNOvSD
	 LMOPp7wsIqClkzm/I4woK6qMRNohua+VdhM3gQvoVAGw1yzXtYPwRHAV7rttOHk4TMUdE
	 eT/b5LeCLsQNtIvsCfJFa41fStBaxXYA6cT3yUHydGHRn3NuzxYr5hfEKSoBSfrNKBQL9
	 bJ5AAlmUwMAp2cjQawl5sXnDpNE4ByZDceP9k0tGkRElSz4MMLkAyBg4h0K2wwttBZas2
	 waeSDooKoOGEqD70hfH0LHhUrNM9uq3CFPkUwZC+rucYm0yG3qohr5niKTOiQd3NprA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqh1A96t;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C52D606A327
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C52D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqh1A96t
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f037bc348dso80061085ad.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 00:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028859; x=1796633659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
        b=kqh1A96tSusEZuv3ut1Hw2i/6A52fnAt6Gf+rJmvzokUqQRDRFv41fHO5rDlGtIMWa
         g1i5LbelepUx05POeIDWjoVZUHAZwEyI8lkM1NRN1UapZo4BKjObNCK40Z35LvlrZQ42
         8XBZNrcdwZav7pP0y9OiUHPaWEd3bzQLGT4ll0fEU5ylj9nXYyw7ov55O9YO7hoI/EMl
         CC2xuGk6iYgi1+3RaevBGdioidLT1M62CHm0iwMn217ELES8m7GN+c6kb0XJb6dZlzHz
         BhwKJUkqwc6f7NGKqXN9pnbHnHG3Og+u7BfNbraoQkLTFE93wnkasbT7YN/Ym3y3+09/
         jCMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028859; x=1796633659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daio6VLncmOOROsWLcw1j/D6nYYtkd123n9Lq6I6rBA=;
        b=DmQebW/nS5j+M2fFQCrNrhEZ0jtM4dHkCXh+ldud5bAviAs64+VHrgICZ0lWZ0wo4H
         r7Oy9voioWI4b7BTo7meDM0RgEtuLh5mDWl+jbtS1TrF+x9ZlcmvmpYGeYXXz0PCQKV2
         3idtRcm7Auhiyr2LTs4q4QpIw8rQ9BoxjQmz7oJBB41tYXlfx2u3rM0yVriz+4+ryTi3
         zc56feNAYSSpy4Ykl4u8B5n5tCs9FVTv2y7Vn6EPRcVh6WsVEBqCpRFCUqKQHKp0v/0H
         l0EXrmc3uZDk55On5JXURYP2LrWEP97szER3H57Yhkbfth3iH8DS0HK0/vN21qeNGZ6O
         PbCQ==
X-Forwarded-Encrypted: i=1; AL+hErGVzaQtsz6T4YGihe7Jf4s2yI/M8dU2E24cFS0F082KTnN3o9l5BsjXMUAGsesaFQy7T4puIBRVIsboaA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ea+d90O1PrJb4hlNSmG3d8Y+u+eCyPsh51AVuDsFgwvQdA0pi
	LYdSWMzx4qVXrqnXvjahbg4eVZcPgXre1wNJGPiD8nzmiAiYRnfkF2Kw
X-Gm-Gg: AZFdTZdvlJrpdAM7to2BrgsJyo9WFro5C3xZG1A0zMcz5yqkMRdYDWEY1tpzGFyPv34
	EpvNiUDt3HJp1FIXk6re9xjEePnTHdV8QxyLYO3Pps2+T+oqLBwlEFlcEeaxqF5766+RDPpkz/F
	b9Dm2eN5w8XHIUQK8Q6Y2/C0iK1jOiOvffOhNGR7xQYUUtYVG8pmeyA498EQIDaQuao6uUQCq49
	mk8dmlkotcgKjNPLp00NC9iEv9snyF4c4EjhR5r2+vpV1AM5eWfHyMXYq1KwFmRdec4L8Zppfmq
	xzxMzA1XkGshOcor4a/oHR8cKEDLnE72hYWoUbN1ur0Jz+pYIbhWqV7JzdA6I4qHBDFLWN56dZ6
	LT/9FTTN3vPrmD2V8gDqa0mgc0Q2O/HU6Sh5+HRWCmG48fQBm8OxZvKM+3jyGPAZfNCOI5TkIZh
	UVgNMEy4/TONTSVg/lki/jSmSENB6ARmPNJrMnMhF6tWnNguAeiPEhXP8BpQIojLoPsaIAeKJ/C
	NwQ1+7KS0d1spwrxZkbUGAbzyPLEbWLCkUMuU4yP+R8A8Pp9ws5u1A9vRaceNBwMyIQ6J6GDMrQ
	3myvAYVIMlwinvMeg/97zNqYld35pbZkXoysLrNT3W2Qq0ZN4lYiREx8prv0wrfgmi+FLSA0z0K
	WbehTTWN154F4L1ziF/l8fiMZSL3pnGAhlFxSVdflgmo=
X-Received: by 2002:a17:90b:3d4d:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3b41c905a3dmr31577551a91.27.1796028859426;
        Mon, 30 Nov 2026 00:54:19 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm51425418a91.4.2026.11.30.00.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:54:18 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: broonie@kernel.org,
	tiwai@suse.com
Cc: perex@perex.cz,
	shuah@kernel.org,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] selftests/alsa: Check that dB scaled controls are named Volume
Date: Mon, 30 Nov 2026 17:54:14 +0900
Message-ID: <20261130085414.1348615-1-sammiee5311@gmail.com>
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

control-names.rst gives Volume as the function of a control that sets
a gain, and new drivers keep naming such controls "... Gain" or
similar. mixer-test only checks the Switch suffix, so it does not
report them.

Fail the name test for a writeable integer control that has a dB scale
but does not end in " Volume". Read-only controls such as meters are
left alone.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
I checked the control lists in recent mixer-test logs from the LAVA lab
at lava.sirena.org.uk (8 boards) against the drivers, and found none
that the new check would fail.

On a Dell Latitude 9420, "rt714 FU0C Boost" and "rt714 FU0E Boost" from
rt715-sdca now fail it. The other SDCA codec drivers name these controls
"... Boost Volume". Nothing else changes on that machine, and the channel
map controls, which have a TLV but no dB scale, still pass. The DMIC
Boost controls of the older rt715 driver would fail too, and
alsa-ucm-conf uses those names.

Tested there, and on HDA and snd-dummy with two user controls that have
a dB scale: "Injected Gain" fails and "Injected Volume" passes.

Prepared with Claude Code (Claude Opus 5.5).

 tools/testing/selftests/alsa/mixer-test.c | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tools/testing/selftests/alsa/mixer-test.c b/tools/testing/selftests/alsa/mixer-test.c
index 966ef83354b9..eabbe8dfd1c9 100644
--- a/tools/testing/selftests/alsa/mixer-test.c
+++ b/tools/testing/selftests/alsa/mixer-test.c
@@ -490,6 +490,21 @@ static bool strend(const char *haystack, const char *needle)
 	return strcmp(haystack + haystack_len - needle_len, needle) == 0;
 }
 
+static bool ctl_has_db_scale(struct ctl_data *ctl)
+{
+	unsigned int tlv[256];
+	long min, max;
+
+	if (!snd_ctl_elem_info_is_tlv_readable(ctl->info))
+		return false;
+	if (snd_ctl_elem_tlv_read(ctl->card->handle, ctl->id, tlv, sizeof(tlv)) < 0)
+		return false;
+
+	min = snd_ctl_elem_info_get_min(ctl->info);
+	max = snd_ctl_elem_info_get_max(ctl->info);
+	return snd_tlv_get_dB_range(tlv, min, max, &min, &max) == 0;
+}
+
 static void test_ctl_name(struct ctl_data *ctl)
 {
 	bool name_ok = true;
@@ -516,6 +531,16 @@ static void test_ctl_name(struct ctl_data *ctl)
 		}
 	}
 
+	/* Writeable integer controls with a dB scale should end in Volume */
+	if (snd_ctl_elem_info_get_type(ctl->info) == SND_CTL_ELEM_TYPE_INTEGER &&
+	    snd_ctl_elem_info_is_writable(ctl->info) && ctl_has_db_scale(ctl)) {
+		if (!strend(ctl->name, " Volume")) {
+			ksft_print_msg("%d.%d %s has a dB scale but is not a Volume\n",
+				       ctl->card->card, ctl->elem, ctl->name);
+			name_ok = false;
+		}
+	}
+
 	ksft_test_result(name_ok, "name.%s.%d\n",
 			 ctl->card->card_name, ctl->elem);
 }
-- 
2.43.0

