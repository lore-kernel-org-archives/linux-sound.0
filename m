Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196757;
	b=LFfKmubspkP6mym015O38iiQn0fflPGT91prW6lLh7td2mT3vxZS8gKMuBqnbyLsoV8w
	 O2w/OP++Q0EvwrT6XMWB541MR5iRPTUyqsmcdwnLjUKj2dG5VWns7GS9vqJ/oYfmSbeHp
	 aSLkHTqax+FVQ2TeIwBfQpCilC+HbHfOkZnKLIRSgViSsUHs18Ypn3i0MQBeEaJphCsMP
	 hy7yQtQYXokUBujFgaTLUyyyvf97NdiTXsA/6jIRawpEbJ0oaymqVEeubruyVRrGopxlV
	 KoCPOd4Z3kwDwd2yN+Fr9UD9nRjijii5FP+ahFvkqyLwc0URzMjz0uHUCtCgkhaD4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ngHZQyDj0J+7Z8FOuiBLDsLW+0cjmUAlOW9GAe5Bd4A=;
	b=FkhEA9In04JSQ7iobMRrJ+2BjU+MgnNjH5uwKVQHaR5PP6A47tJc9trQyNzOat14xiOl
	 ZM5is2f0uYZaik3oT0EMl/gvGMbM1ycOrd0wq7/tF+AKHo/rW7haNeDUJcsu7MXPP5HB/
	 zHFFbH9yCS8O5kucqfj7A8EJQfq8HONrcxrwVG7L7yv1lIVI3pGlOqN5TIONlkosIdOSJ
	 qu41MdnHh1csIAwZtDKfU3kgspt3Zbhf8yl7xrLL617VajN/iFfblMSMO6kdDC/DMyefl
	 fBGZSVcXuigraZ76OqpiPtFvPiByL73RM/Bp0N6F1haVMYl7gTKZMEIKKGk6qtdX9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctmPdDiN;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C19606A331
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C19606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctmPdDiN
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so6361165b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196757; x=1796801557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngHZQyDj0J+7Z8FOuiBLDsLW+0cjmUAlOW9GAe5Bd4A=;
        b=ctmPdDiNU4vwW5RaO2hFRhJO9N9he3TS4rC9JVxmtbulUQ4s5Ij/yf4QL37z3Ytw0M
         mRMbmqU1j31agxpji+RLBblGTHLz/Wl5od+PGFcPr40ro852ahNSAuvt9zO6de32o47r
         YAHVyYsq34nx+IiZoHCzgrSoLuiPl2R3LlkSxSK/S41ivNhs/0D63ttpbdnVYVKBcnrZ
         VO7cI9rZ9adPZaCE6hFfwl2qq8obk9OuN+wIBduA3dbiricgl42d1I4l0uhWw2NsPIF8
         JjdxImSzC8cYjUu0rJS6msLJ+0ruO7PmokcLwQKlXZ/oJeWXffCdR3w25D7A0rs1Ubj0
         5Iyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196757; x=1796801557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngHZQyDj0J+7Z8FOuiBLDsLW+0cjmUAlOW9GAe5Bd4A=;
        b=uNNlOUPxXLHgUSlJmi63bRA6xwKL7mxM46p/ombTQwqSuJ+mEj5nzg+LUhQapU4XrU
         +b0Ucsfb0g954JRZH+QYaSVzBgDDbV5X3HUeSKFSPW45Qy8Zi10P2owf6xcztCNBdY/p
         755uPFh7iD+I6r2Mhr8jRDPeUU5DLFg1+20HjMD+dgxgASAs48qs39TtvzJKLbgOV65z
         ibgwb+Lg6syThstdxeWstyq++xooD1jnaUprMMmCh6e7wOaRPnfpiOMGnBCYve5yGtPm
         yG7A5tMZbylO5OQYtT2ELhXl3sOfPL0MO97QLSGoi37TJEzHNQGNHW01wYx4kY5cBEOg
         mGsQ==
X-Forwarded-Encrypted: i=1; AL+hErHONBKIPIfAsmIUTrT331sctHbo2aDbTAhLnvIyu6cCNdnH5LidtV2DBfKc9cuHyi1nmSEOviZ2D1gF1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9hpb+JnzfWSa8neRQ9S4zReRuBww4zyPU9oT0VbdccyPHpwNpi
	Vca6Y1a9HPFQN1SAuyDe9TRcDY07w3HAHkG0ntuHb8UQEHOiiepmxS0x
X-Gm-Gg: AZFdTZeqr36QyOvgFhm4bSeh97kuynGhY7yDLz36VqyXPY90ktA1DBiaOIyqjT41hRO
	rLhRg2E7oYO3F6G/IKjuZ46vMWZ/ur5QlvtHNE/dI3ewkM67KjsY1zjX/Q9SADN6I2Y6bx6l5SB
	F/FhM3nMYhjL0BBTzVqDPKg++PTzE1BHgP/yq7F0vjcProM9WWbvaUKU8H6w4M9weymxWOgSxfP
	bbEgQN13MvXygmIK4P0nwE9kjKcJvYdBgLdkklBMttA9ECzsFs2vCoZ+F1fnu8LFkb86tqytmPg
	5Yz/6QxxZYDs02cZPgD9DJgs9Bn8AGMZ95XpCLyrbJ63lfmda/4hsFQwDIQqqWeXUn9peoeH3vi
	aL249qUAsnogPVkl9Htqrl46uhA2IG+51JiAYggF/xTegJAn2bIb8bU+n1Y6OSpcb+jMG9/YMth
	nNzWYMUzGMO79ZvVEQ/uC82hJKQtyBHWBIzjfGykC5N1O+hxfotHxf2/bnQzxJhmKsqbGP06/be
	Hv74wFqAcKW5n77StYlTKT8oP7aaIXzPZRVuHkV+s5u77uwBWzmHiOSqMcvQT69FgJ2BjfJ7uI7
	tDhZSTyHgYaed058CUaNzUQ+Wq+u8TOFJfwhyUNltRauSNIEOuRUdajIgT6Z3PrpYMWhUkngOYD
	D6gFgGB3XuGMG9hxE94YEhdJEkrVpvvf0Jb/E9jCt
X-Received: by 2002:a05:6a00:6d58:20b0:886:9078:546 with SMTP id d2e1a72fcca58-8cf8cbc7aeamr21057492b3a.26.1796196756734;
        Tue, 01 Dec 2026 23:32:36 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:36 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 3/4] selftests/alsa: Test the sequencer UMP SysEx conversion
Date: Wed,  2 Dec 2026 16:32:14 +0900
Message-ID: <20261202073215.2588603-4-sammiee5311@gmail.com>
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

Check that a SysEx event from a legacy client reaches a UMP client as
one packet with up to six data bytes, and as start, continue and end
packets when it is longer. Also check that a SysEx split over two events
continues in the second one. The six data bytes in the first packet come
from commit 952b13c21523 ("ALSA: seq: ump: Optimize conversions from
SysEx to UMP").

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 tools/testing/selftests/alsa/seq-ump-test.c | 67 +++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/tools/testing/selftests/alsa/seq-ump-test.c b/tools/testing/selftests/alsa/seq-ump-test.c
index f2051777a9dc5..a0855dd451c2a 100644
--- a/tools/testing/selftests/alsa/seq-ump-test.c
+++ b/tools/testing/selftests/alsa/seq-ump-test.c
@@ -145,6 +145,34 @@ static int send_note(struct seq_client *src, struct seq_client *dst,
 	return 0;
 }
 
+/* send a SYSEX event, with the data after the event in the same write */
+static int send_sysex(struct seq_client *src, struct seq_client *dst,
+		      const unsigned char *data, int len)
+{
+	struct {
+		struct snd_seq_event ev;
+		unsigned char data[32];
+	} buf;
+	int size = sizeof(buf.ev) + len;
+
+	if (len > (int)sizeof(buf.data))
+		return -EINVAL;
+	memset(&buf, 0, sizeof(buf));
+	buf.ev.type = SNDRV_SEQ_EVENT_SYSEX;
+	buf.ev.flags = SNDRV_SEQ_TIME_STAMP_TICK |
+		       SNDRV_SEQ_EVENT_LENGTH_VARIABLE;
+	buf.ev.queue = SNDRV_SEQ_QUEUE_DIRECT;
+	buf.ev.source.client = src->id;
+	buf.ev.source.port = src->port;
+	buf.ev.dest.client = dst->id;
+	buf.ev.dest.port = dst->port;
+	buf.ev.data.ext.len = len;
+	memcpy(buf.data, data, len);
+	if (write(src->fd, &buf, size) != size)
+		return -errno;
+	return 0;
+}
+
 /* send a UMP packet from a UMP client */
 static int send_ump(struct seq_client *src, struct seq_client *dst,
 		    unsigned int w0, unsigned int w1)
@@ -286,6 +314,13 @@ static int send_events(struct seq_client *src, struct seq_client *dst,
 #define SEND_UMP(w0, w1) \
 	ASSERT_EQ(0, send_ump(&self->src, &self->dst, w0, w1))
 
+#define SEND_SYSEX(...) do {						\
+	const unsigned char data[] = { __VA_ARGS__ };			\
+									\
+	ASSERT_EQ(0, send_sysex(&self->src, &self->dst, data,		\
+				sizeof(data)));				\
+} while (0)
+
 /* RPN 0/1 with Data Entry */
 TEST_F(seq_ump, rpn)
 {
@@ -504,6 +539,38 @@ TEST_F(seq_ump, c14_program_bank)
 	EXPECT_PACKETS({ 0x40c70001, 0x09000304 });
 }
 
+/* SysEx of up to six data bytes goes in one packet */
+TEST_F(seq_ump, sysex_short)
+{
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0xf7);
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0xf7);
+	EXPECT_MT_PACKETS(3, { 0x30030102, 0x03000000 },
+			  { 0x30060102, 0x03040506 });
+}
+
+/* longer SysEx goes in start, continue and end packets of six data bytes */
+TEST_F(seq_ump, sysex_long)
+{
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0xf7);
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
+		   0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0xf7);
+	EXPECT_MT_PACKETS(3, { 0x30160102, 0x03040506 },
+			  { 0x30310700, 0 },
+			  { 0x30160102, 0x03040506 },
+			  { 0x30260708, 0x090a0b0c },
+			  { 0x30310d00, 0 });
+}
+
+/* SysEx sent in two events continues in the second one */
+TEST_F(seq_ump, sysex_split)
+{
+	SEND_SYSEX(0xf0, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08);
+	SEND_SYSEX(0x09, 0x0a, 0xf7);
+	EXPECT_MT_PACKETS(3, { 0x30160102, 0x03040506 },
+			  { 0x30220708, 0 },
+			  { 0x3032090a, 0 });
+}
+
 /* a UMP MIDI 1.0 client gets the CCs as they are, RPN selection included */
 TEST(midi1_passthrough)
 {
-- 
2.43.0

