Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196755;
	b=FxZxhQMV7dhDHyd1Ou9TlYxfVsm9ikHWxjDVm+rpD9VcaAukqHrwaFSHFzaAeqhh2k4e
	 cPMgs36ndCY/RoIFcTcI+XeWMS8rmej0BjGDzHTbUjGAXLJxSxb/tWctcokNWsWMXPSnv
	 7N9+OVIZ3zpPG+kNC/JXEwGdR8zCeQrtZBcFXsYocev0+x7/JCUlll/EVdLJ2t7tvxPdL
	 nRxpfMKQP7Caf1p0prOqFZHsOdvKW9r0kjiu40iD46OcXAykEG3UHeNRrf8mEqwR/6soS
	 dpmmKZXIrZdOTB4/3AS7U1+PVuhGncGuBUVe3yEEKNZFOKDTtAShIGTsETbfYGa/jrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iHBLiCkmHEenGWyHmkeiKNmCFohCsUOL0nK9J4dPvoI=;
	b=EQ1/PvRIjM+G7Mkz0aMzNjWe/UyMxWsvHrrCRpQdK0rcHuOCknDjqKicOG1HNYhNjxIl
	 EoK9HAGn2iu/c3xT9xOd3NjS8PnOfmbgDw+EtwUeBWXJX4gb7K+Sker3rnp/SrHCCG46A
	 oLvG4m3FrRcgAND/3dSkHikFrTnut39aISscH4unZV64CQlnWEEOb6Pp32jLONy0xvaSq
	 UYQ1SebnNZHZb5vXDtDAxqOeidtASWa9KeGh7Z/lygyYVAJ5Vbnb616bkIEJgztO1Yj+J
	 itu9yeM2UAOJFreIJ5gyGoZtRCquy/7Z+LUi+Ap7qjlHTc4lhMy0xfMQI/fMty4ivBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL8LI5Og;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D7A606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D7A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL8LI5Og
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a9f9473029so9474999b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196754; x=1796801554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHBLiCkmHEenGWyHmkeiKNmCFohCsUOL0nK9J4dPvoI=;
        b=qL8LI5OgJ/J2XwePobfv1kVvK8o5+yZ7dfbCP8uGYRmdIvo4u1z8v6VKu6u7YfRV6Y
         u+n4ROawLwYGA9Q+vRb313oo1muW/5tbIIyLa1BYH8S0Fgr9P+2CpG6tN+G2MJD1YHPq
         F2NCyIofTgs8Ak9bRwGZpufrjNzjxZEAidzYEqfJAZfWK/mzgWixQvlO/36MYGfyKS95
         U9NnB8boLlz6b8hvcsfqBzU3hex+HuEE/ObrfGv9G4n+gnY+8GkLQC76dhEFtlHrHN/q
         em6RtHwt/kkVkByp/4da1Qv7KUwQqOzDDz0SV85OmJEhkjxIWZBsIxSWUksUgOF2w5j5
         SlSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196754; x=1796801554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iHBLiCkmHEenGWyHmkeiKNmCFohCsUOL0nK9J4dPvoI=;
        b=Xh5qnAt1tgl594Wrn9MVc2PbBnZz42vmlH4uUjKvdkR/laxxj2qXbIr3s4FsDsgboj
         p+NWvseTaCGQcRcgRXBBxLLXMLCVnaB5a237wN7Z6NjhUcnAs/IWi+UNOldjiDxnuGpe
         L+3GKTNUgTrwIh1GEt5eJFFck+UOjtGQ+QHtjgeHL/U1ucgE00p2RbGZLabvS4m0t2pV
         IG72G2PdhKMeq+YnxS2nv6DnVetYJXMHfoumpYFdub6+hQIzng9vN1X0WhjCCDMwAz9T
         L2sdTTLz3tj5vqO0cvDky9cZyEQfXiDv29W0Qdd8uLMaOC8GQPcCNm3ZAQmGi7vLOgZU
         gsoA==
X-Forwarded-Encrypted: i=1; AL+hErHsNwrp9K0BcSdlHh1lGGOGYJjUIIo5C9YkKHvsY6qw4PIjfGW/Qs/PVzkogm7dhnJNxo40a4KjVcJHeA==@vger.kernel.org
X-Gm-Message-State: APuU4Z83uGXlKUAP01VhN0NfBSEaBlKDM9CHHEcBagFoXibgJfFnR+wX
	TbCP3m5gHsNLteD8thDYC4ooT9p/8/XXg2iCO2gIFbQl52gFPpvfjT5f
X-Gm-Gg: AZFdTZd+VOr12GRUkJ+wl+noHM8U9ablxkr25rfe8ZdP/NvE4BfI53q2PyY5+cLfXXX
	BsQw7agGz1vCPWlQa2TrkJGj+bwvc1eNmLu7nRxIYF+NYyMGkJcro1z8KmScaSIRdumxokDOtRQ
	FKhttFrTT6Fe+yYj+P6MWVlofiAReARxkHDODYd8lTHUqMqt/jlN3OCrQptkTBCWBNexntEIwph
	3zNQd7W+WN7KUPs8xp4nj0cNPAPobC3nthY/UXq7NnCy5n1DjQPNORrYF62IzoeIR8Ub02V+czf
	FHfztPuvdGkIJ9oxK5T8xvoGdaQxiTTSOHY4qhAhg8QlKk34fYNdLVdCWdYuuYdemorMnS2K2ar
	32t06opnAyou31TgDKxi/n4D01/YbvybRCXfveYcJidNM4lTSV9953adVMdnF66B8txD1NccCQ/
	aJVgQ2w6toGU8ocSXFwIlTnYIoCH0y4dQbjiU6boWGlaWv4VzNdNPIZVh0LtXT1cdtpmP52yif0
	AIDWlB1PsKu2XjYe1OTXGQpyPQz8ULqwfVKRi08Qfuj9jOx9jBLVf7p7Bhsn0mvRXN8k+qkxmrQ
	bGrl2D5lwG/LbjYMflkNKOXsmj1HSOKp7xcjlyUa0yi6+z36/f+B7qMp957yCXbg1+Lxw3bxwWE
	AIpXDb/4vM5q9CQZvCG8ZT4R9Q9kIHMS72BIWdM5r
X-Received: by 2002:a05:6a00:b48:b0:89f:ed19:f093 with SMTP id d2e1a72fcca58-8c87c864e92mr39743978b3a.34.1796196753761;
        Tue, 01 Dec 2026 23:32:33 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:33 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 2/4] selftests/alsa: Test the sequencer UMP bank and program change conversion
Date: Wed,  2 Dec 2026 16:32:13 +0900
Message-ID: <20261202073215.2588603-3-sammiee5311@gmail.com>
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

Check that a bank select from a legacy client goes to a UMP MIDI 2.0
client with the next program change, sent as CCs and as CONTROL14. For
the CCs, also check that the program change after that has no bank, and
that a later bank select LSB keeps the MSB. The latter was fixed by
commit a200df7deb31 ("ALSA: seq: Don't clear bank selection at event ->
UMP MIDI2 conversion"). Also check the bank of a program change between
UMP MIDI 1.0 and MIDI 2.0 clients.

ump_midi2_to_midi1_program fails without "ALSA: seq: ump: Don't leave
the bank LSB in a MIDI 1.0 program change".

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 tools/testing/selftests/alsa/seq-ump-test.c | 64 ++++++++++++++++++++-
 1 file changed, 62 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/alsa/seq-ump-test.c b/tools/testing/selftests/alsa/seq-ump-test.c
index 7030d061dfae8..f2051777a9dc5 100644
--- a/tools/testing/selftests/alsa/seq-ump-test.c
+++ b/tools/testing/selftests/alsa/seq-ump-test.c
@@ -4,8 +4,8 @@
  * packets between MIDI 1.0 and MIDI 2.0 clients.
  *
  * A client sends events to a UMP client, and the test checks the packets
- * that the UMP client receives. The converter keeps its RPN/NRPN state
- * per destination port and channel, so each test uses new clients.
+ * that the UMP client receives. The converter keeps its RPN/NRPN and bank
+ * state per destination port and channel, so each test uses new clients.
  */
 #include <errno.h>
 #include <fcntl.h>
@@ -232,6 +232,8 @@ struct event {
 	{ SNDRV_SEQ_EVENT_CONTROLLER, ch, param, value }
 #define C14(ch, param, value) \
 	{ SNDRV_SEQ_EVENT_CONTROL14, ch, param, value }
+#define PGM(ch, value) \
+	{ SNDRV_SEQ_EVENT_PGMCHANGE, ch, 0, value }
 
 static int send_events(struct seq_client *src, struct seq_client *dst,
 		       const struct event *ev, int n)
@@ -482,6 +484,26 @@ TEST_F(seq_ump, key_pressure)
 	EXPECT_PACKETS({ 0x40a24000, 0 });
 }
 
+/*
+ * A bank select goes with the next program change only, and a later
+ * bank select LSB keeps the MSB
+ */
+TEST_F(seq_ump, program_bank)
+{
+	SEND(CC(0, 0, 1), CC(0, 32, 2), PGM(0, 5));
+	SEND(CC(0, 32, 3), PGM(0, 6), PGM(0, 7));
+	EXPECT_PACKETS({ 0x40c00001, 0x05000102 },
+		       { 0x40c00001, 0x06000103 },
+		       { 0x40c00000, 0x07000000 });
+}
+
+/* the same with the bank select sent as CONTROL14 */
+TEST_F(seq_ump, c14_program_bank)
+{
+	SEND(C14(7, 0, (3 << 7) | 4), PGM(7, 9));
+	EXPECT_PACKETS({ 0x40c70001, 0x09000304 });
+}
+
 /* a UMP MIDI 1.0 client gets the CCs as they are, RPN selection included */
 TEST(midi1_passthrough)
 {
@@ -640,4 +662,42 @@ TEST_F(seq_pair, ump_midi2_to_midi1_rpn)
 			  { 0x20b10609, 0 }, { 0x20b1260d, 0 });
 }
 
+/* UMP MIDI 1.0 to MIDI 2.0: the bank select CCs go into the program change */
+TEST_F(seq_pair, ump_midi1_to_midi2_program)
+{
+	int skip = 0;
+	int err;
+
+	err = open_pair(&self->dst, SNDRV_SEQ_CLIENT_UMP_MIDI_2_0,
+			&self->src, SNDRV_SEQ_CLIENT_UMP_MIDI_1_0, &skip);
+	if (skip)
+		SKIP(return, "UMP sequencer client unavailable: %s",
+		     strerror(-err));
+	ASSERT_EQ(0, err);
+
+	SEND_UMP(0x20b00001, 0);
+	SEND_UMP(0x20b02002, 0);
+	SEND_UMP(0x20c00500, 0);
+	EXPECT_PACKETS({ 0x40c00001, 0x05000102 });
+}
+
+/* UMP MIDI 2.0 to MIDI 1.0: a program change with a bank is three messages */
+TEST_F(seq_pair, ump_midi2_to_midi1_program)
+{
+	int skip = 0;
+	int err;
+
+	err = open_pair(&self->dst, SNDRV_SEQ_CLIENT_UMP_MIDI_1_0,
+			&self->src, SNDRV_SEQ_CLIENT_UMP_MIDI_2_0, &skip);
+	if (skip)
+		SKIP(return, "UMP sequencer client unavailable: %s",
+		     strerror(-err));
+	ASSERT_EQ(0, err);
+
+	SEND_UMP(0x40c00001, 0x05000102);
+	SEND_UMP(0x40c00000, 0x06000000);
+	EXPECT_MT_PACKETS(2, { 0x20b00001, 0 }, { 0x20b02002, 0 },
+			  { 0x20c00500, 0 }, { 0x20c00600, 0 });
+}
+
 TEST_HARNESS_MAIN
-- 
2.43.0

