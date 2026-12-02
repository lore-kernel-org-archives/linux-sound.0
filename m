Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196762;
	b=b/3zBmvRKnWs6jhCkwymkyc7NuxVZ97tn7AHKmPvfLsFxukdDNxV0tiJ6TRo5lH5+rkO
	 TMXmSXCNlynDDI6ITKE2KNiCwDND2HwLi6ff1BUbs2xBorPKWvE8ugIvu7AfXg5jT9u8C
	 WZvxQ0WJXlrhM5rBW0Grqybuiuqzaof5Mz6G8kLiZcTY0DJdSY8bC9+a/JIvVSX8zORZl
	 ogt9LQ05EU0Dh2/lk9QXGqXmzsSx8KWOPyVtask4OzzmhmoXNFfjS0AFGTNUl45L67yj9
	 keuRWTCsoKJ0loLVlBCBi26KUT1hqRiNE8WT9/ESPefDacoRFTh2lk6sO4/nxo/k2sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
	b=Iu/VCPfzqNnWX0v8MtqZ8j0Z9UkjijUwgHWNkcDX2nKdHervmEdjaB/NXtbxyfzUtLrN
	 SwQiGxoFzGPvwKIQAmVFCbFKtu3+W+CTO6ss2uvuxpX1/OH+1vqioyjUQE92r6/vfprix
	 9jwSLlPMLU87xHpLe8LeP2Ej4xQLoXbReuUjQL1XAoEt7v/IHzqp4ARG8EASB3gD9vAgu
	 pJ6f4xViWFZBRdnrNVQndo4oJYDN+rjzVZiHYqUZX5plA0HTX9CYvJrzRZOSAlonxD7X7
	 qOrNeXeMW5xiBAUiZlKr9zBvmBFYBeHEseVlVlRIvgKTS5+lU9n+2T+X/WUdpC36VWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGcIO4US;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF19606A327
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF19606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGcIO4US
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so5184563b3a.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196760; x=1796801560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
        b=lGcIO4USXxiSopFhUJqZb2WOuAQhIQHWv0D3BqXhgXVbCIWU9bEqXwwZT4Qg9tZrst
         8oHTjp0AEob9qNEpbUHL9Wuyt+3gzrDAdFVj0JZ4QR8bUGp8uMTiD2vDfAJuvSUCCI2g
         IpQTfrZOqg1COIIj4XkFN5C6Q18K+ic9GMwtY6Jm6MZRCIlLhBZQsH/pF2YYibmjgbQB
         NhWsV9peGCS/S251fs2qOwnZJCioQVMoSfUsOsw5O4SdqzhaTtdmGiwZR5lwBjCGrn7Y
         iMMBqHxBCTWgW/yhRbhe2lqHHIPpLgLwgnRTo4YwqEp0SvwVuNVQI0q42PnLv351IBsb
         hEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196760; x=1796801560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ohewp4EVG9WnOMxiAhgmW66prTkVwDFEgeYH9AbjonM=;
        b=TeNE5zDtIW1bAEfHbJ5uc7VNcJC3d2eCK4f/953ocq/GMqwlZwHjCJe0PIu3swqJWW
         tTvbcykOzt4JY8+k+a5xaFS4nVuhBxuLbIxyIvJsS36PqcL3XwxN/ipJuCw2fPRg80i4
         EvNVrzsBkNB5Zh3t2Z5j9eFtAG8vvNaxT3iFFVbyJro+7+Q2rDNicjsFpmuvxjbyeudD
         VPrCn0IhfYsc2i/voMMMiHUB9wuVpBg8OJb90nCCWnN1G/cHXHJwVQnFodxFgSv9PHPf
         62H172MjdSW4tbAJyYsQKtvrHqYYc6pYZdA6YYIf9t8cB24bqlvUNXidG581d6NshV1c
         rDTw==
X-Forwarded-Encrypted: i=1; AL+hErE/RTcng/gLtaGARODR+izlx2Vzk7UKejF+7i0E0ZFai5E7F4xZ1SdUsRiJGd4Tw1Tt/5oCSZjn8ZR+YA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+okUf/2rSSH4D9Nwv4bpODLhLHtLo87uQMJFVIiNhJmDPO+DdS
	JP0Dl0KkjQIHG9nHoGr5PK+nAZR2azlT5vQk7MDzSHkYMVoCzUnWGrFTWCLJKIIrFvE=
X-Gm-Gg: AZFdTZcjWXzFzMEJypyTBKsUvKu7jG5XSg7LvZ9NLGgJcrHLuKJVgM9kGodkaXX6Bxz
	LYkZElnKykdITeb7MKprXKIcGBylxhiIEPQETwWD8wF7wtscU3rV06V2VkUFLJ75ghH3hMI/LWs
	nA71tZ80vGvpOMrsJzePc0a2gSrO6Y6dI72+NsriWT/hEk6Fft5itDo1WYexa7pjWYSR1KFO3fi
	3vuNeJQ63h/We+rUArR79RTlpviJxlZ46m1RpM/OKyI/ASou8U2RdEejyAOtKBYOtsygfPtzkpv
	weztbJnzqoFfeYYupk5CEEXgkJhs05dJJZeyjqQQO/xUK6jh9jGV48ZnxFUgpf9+0VgBvJjDQjC
	ZQoyMUxdU1INoyBKwwfEilnjY72gFMhK89rG1By09xyc9c5J3QdvBMCOoO/bx8oIHh9w1+c81oG
	zYTORhJS+uZLnQk4RNBylK5oUHP7unUApPC/ENguL63PdEoYkxzA0DnH9NTcmTCgSU5PwQuEwyh
	T7tXjfgQkpDDQZ/BKrIh34UNlMi/nW2e3V3EYBj60FU2lkLa5F3TBT/7xK3R2nWE1uAfBWNf22k
	Tjc/+0AVacbgs7I7Vcmdfh2pTe7zj+yWOMxH4Pe5pgI7v0coqwS6/Z4iYfQuXcZ3XNco+rsDPon
	dbzHomD/rnNMr+3eutjnD0IYZFu8OlaaT26tM+cgG
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id d2e1a72fcca58-8c87c672510mr36828094b3a.30.1796196760513;
        Tue, 01 Dec 2026 23:32:40 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:40 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 4/4] selftests/alsa: Test the sequencer UMP system message conversion
Date: Wed,  2 Dec 2026 16:32:15 +0900
Message-ID: <20261202073215.2588603-5-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073215.2588603-1-sammiee5311@gmail.com>
References: <20261202073215.2588603-1-sammiee5311@gmail.com>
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

Check that a song position, a song select and a system reset from a
legacy client reach UMP MIDI 1.0 and MIDI 2.0 clients as UMP system
packets, with the song position LSB first and both of its bytes.

These were fixed by commit edb32776196a ("ALSA: seq: Fix incorrect UMP
type for system messages"), commit 700fe6fd093d ("ALSA: seq: Fix yet
another spot for system message conversion"),
commit 310fa3ec2859 ("ALSA: seq: ump: Fix swapped song position pointer
data"), commit 9d65ab6050d2 ("ALSA: seq: Fix missing MSB in MIDI2 SPP
conversion") for the MIDI 2.0 client, and commit 55fac50ea46f ("ALSA:
seq: ump: Fix missing System Reset message handling").

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 tools/testing/selftests/alsa/seq-ump-test.c | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/tools/testing/selftests/alsa/seq-ump-test.c b/tools/testing/selftests/alsa/seq-ump-test.c
index a0855dd451c2a..5745cfd522972 100644
--- a/tools/testing/selftests/alsa/seq-ump-test.c
+++ b/tools/testing/selftests/alsa/seq-ump-test.c
@@ -262,6 +262,8 @@ struct event {
 	{ SNDRV_SEQ_EVENT_CONTROL14, ch, param, value }
 #define PGM(ch, value) \
 	{ SNDRV_SEQ_EVENT_PGMCHANGE, ch, 0, value }
+#define SYS(type, value) \
+	{ SNDRV_SEQ_EVENT_##type, 0, 0, value }
 
 static int send_events(struct seq_client *src, struct seq_client *dst,
 		       const struct event *ev, int n)
@@ -571,6 +573,14 @@ TEST_F(seq_ump, sysex_split)
 			  { 0x3032090a, 0 });
 }
 
+/* system messages are UMP system packets, with both song position bytes */
+TEST_F(seq_ump, system)
+{
+	SEND(SYS(SONGPOS, 0x1234), SYS(SONGSEL, 5), SYS(RESET, 0));
+	EXPECT_MT_PACKETS(1, { 0x10f23424, 0 }, { 0x10f30500, 0 },
+			  { 0x10ff0000, 0 });
+}
+
 /* a UMP MIDI 1.0 client gets the CCs as they are, RPN selection included */
 TEST(midi1_passthrough)
 {
@@ -729,6 +739,24 @@ TEST_F(seq_pair, ump_midi2_to_midi1_rpn)
 			  { 0x20b10609, 0 }, { 0x20b1260d, 0 });
 }
 
+/* the same system messages to a UMP MIDI 1.0 client */
+TEST_F(seq_pair, midi1_system)
+{
+	int skip = 0;
+	int err;
+
+	err = open_pair(&self->dst, SNDRV_SEQ_CLIENT_UMP_MIDI_1_0,
+			&self->src, 0, &skip);
+	if (skip)
+		SKIP(return, "UMP sequencer client unavailable: %s",
+		     strerror(-err));
+	ASSERT_EQ(0, err);
+
+	SEND(SYS(SONGPOS, 0x1234), SYS(SONGSEL, 5), SYS(RESET, 0));
+	EXPECT_MT_PACKETS(1, { 0x10f23424, 0 }, { 0x10f30500, 0 },
+			  { 0x10ff0000, 0 });
+}
+
 /* UMP MIDI 1.0 to MIDI 2.0: the bank select CCs go into the program change */
 TEST_F(seq_pair, ump_midi1_to_midi2_program)
 {
-- 
2.43.0

