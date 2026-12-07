Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635639;
	b=ZCdwLVrTHrV0+flcANLVDmtJCL7iLt8M6cAX05hT8sOJTnqABBx6ns7q5kpcW9uh//a/
	 s18PhMFxRJbdX842Y4CUtEwjJZfTAVTALZ0qFUs5ekwx/d0mFJGo3sYUVqwOGvasxs78w
	 PG50qtdjayXMGDzN0DIgwlSOGDAfRJF21BMFrVsHJHH+rPAnfEHPHKjN3Z4SmHIkFb+wQ
	 mddHey0sp8uUoS+3a1w5qHzq7yln72d5cXgYhdL04rBoIqs88Mu6LkIdUbP4oSw93cdaB
	 we/4j9sQJem7gTCzdrTPjWAn2SANjS523Kz5Kb4B8qg6JfRMWxXXUPs0rheff+eZ2Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635639;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T7zDLaMH2HdS52eO2rLYjKJybKhAKQFE7peoYdPdOV4=;
	b=jFDSaM3t/QWiGCKC2z5jF5mzhlxGg6wrEXAOl2fohnuteBhZQJdKLm5wfM9GI6ZnstTG
	 qtxb26wjZj82CxrtIaST7KwmrfNPl1MDTtJEtZ+TqA0Gg4c6YB7s/+UlPwPdTYxkRE+Pk
	 KPkssvnDs46VdiXC5M2hf+TZ7KvyzgSldmdkVt8SmEzxSlhJrBzSHAMp7bXxbcSUvavxH
	 cQdF1cug8i8EoqMvx9tzZ/jZtuRcv6j38TL70OESDiabAVYE3pjW9p3vElb1UQg8TzA6H
	 JCgAwul/okc6ASopaD/bTf5JDMMvnXI9lKiVvQEtBZksCIVkPrQ8mcoggkF+SJCJgRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6g05XuF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F654606A684
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6g05XuF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635639;
	b=awGNpslO+WED5IJT4bobXwFXX3XZpzDJay1EnSxHcumMWhvacg3me6/aPO0youi+NooG
	 0xOIJZbbGXPbSNLumGgfOl2yq8BgxivVgP2mOGX3rR0ATTYuZqab/tfjXXVytlTnl49sl
	 dwegZCb0TpHt4oB2su1IVQ2BrzzVxnGunt47HhqwKQyOz9i4wUx6XTNiVwRn6IBZX6Zs5
	 ttPPh5xcGr+k/KpkZoWD/qpqRSZmtRuspp13ilM5cvoe7tAHXUQN0EWDNsm6Y1M3hkk2s
	 9dL65hQr6qJ8WeBFL60lMC2KPMQq+xFgm5WJMooxsAuckS1BTVLIeH87p9ZVBaM9sQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635639;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T7zDLaMH2HdS52eO2rLYjKJybKhAKQFE7peoYdPdOV4=;
	b=q/n1guou3CcUPoPRKSdA5SIwNsMJatG482bJgX1WhhqlHNhXIppQS1PD8YykVFDdyuki
	 /70Fb4CKC5BsiUPmnO30llbOayVXCATVuhzAe9PZwL5yKjnbHM7MR3sfK29PIMBpoPLDD
	 cHBUS3Lq/rKytueL3HKWeuBvDyb9ZKKVq8Fh3n+63WvXk5EMnfLA/USIHUOz5HdqE6WKf
	 7f0Smynq87OadGpOzFl/RNP9M2xRO+Rob9KQmRW8gbJvVZinGuGJ/P9odT2uqsPF+kUHj
	 bj/0juKFn5jIyB1hzAwpDlWpKRCKjmDrEKaUL2TakJgtr7DWZolsLtfANA0rQ4IvwMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32D481F00A1C;
	Mon,  7 Dec 2026 09:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635639;
	bh=T7zDLaMH2HdS52eO2rLYjKJybKhAKQFE7peoYdPdOV4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M6g05XuF7CRNxScOT6oPcCBHSKK+15yxCYpFlJ/VISimjCsYsWmAQ3eaxvo+vfnp5
	 aFAFNbTIwF+hhegRRo4dvH05hCPUJaTm4dNvkat6sAGrhzkqCNnXxTw6MmWwfBvJ0A
	 XRtc3lrZBmyhnlziBPDOvyfgCC92fZWs2seuer4L1mnexTK36uxbCKeuQd1eNdIn6A
	 6os2nA8NB3q6iAxy8usjBREOfFsGPRKRDM2h/vYcHCgv3Ekf5mKdFSVKyALZCcqMK5
	 8KZzuqAIlioVusfmBnPM6brLf7+m2Y6v8+v/50S6qh/TUV4gxKvP8xkfg5ie4vNerZ
	 hJxtWZx/G3cRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3BBF50C19;
	Mon,  7 Dec 2026 09:27:17 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 17:27:18 +0800
Subject: [PATCH v6 3/3] ALSA: oxfw: bound the stream format entries to the
 response length
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-firewire-avc-bounds-v6-3-7a37a140790e@gmail.com>
References: <20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com>
In-Reply-To: <20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 Maoyi Xie <maoyixie.tju@gmail.com>, Jaroslav Kysela <perex@perex.cz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635636; l=3955;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=GI1CmraAWvG6HOqyOQu4rbTWX2FfysVud+oLFid/mcU=;
 b=rwtRT4mqXjOMMWXtcW2jyGawQIPB+de63jah5pjj0mERhAsBsQxFuEtxvz8S3NdrHWuoBGg2m
 QXpkKmJAkJWCcK5z9F2hjsqfXwDLwG74BXV2hQq0bIxyhs7VfdJ7gIp
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

snd_oxfw_stream_parse_format() takes the number of two-byte entries of
a stream format from format[4] and never sees the length of the
response. A count of 254 or 255 can read past the 512-byte response
buffer. An accepted format is copied into a buffer of the response
length and parsed again later. A count that needs more than that length
reads past the copy.

Add check_and_parse_format() for each response from the unit, at
discovery and in snd_oxfw_stream_get_current_formation(). It takes the
check for AM824 compound from snd_oxfw_stream_parse_format() and still
returns -ENXIO for any other format. It returns -EIO when the entries
do not fit into the response. Otherwise it calls
snd_oxfw_stream_parse_format(). The cached formats passed both checks.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 5cd1d3f47a63 ("ALSA: oxfw: Change the way to make PCM rules/constraints")
Fixes: 3c96101f1900 ("ALSA: oxfw: Add proc interface for debugging purpose")
Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v6: Check for AM824 compound in check_and_parse_format() only. The
length check stays there, because the cached formats have no length.
---
 sound/firewire/oxfw/oxfw-stream.c | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
index 5e36d7153a7b..29ce18d6cf5d 100644
--- a/sound/firewire/oxfw/oxfw-stream.c
+++ b/sound/firewire/oxfw/oxfw-stream.c
@@ -484,6 +484,25 @@ void snd_oxfw_stream_update_duplex(struct snd_oxfw *oxfw)
 	}
 }
 
+/* Check the format in a response from the unit before it is parsed. */
+static int check_and_parse_format(const u8 *format, unsigned int len,
+				  struct snd_oxfw_stream_formation *formation)
+{
+	/*
+	 * this module can support a hierarchy combination that:
+	 *  Root:	Audio and Music (0x90)
+	 *  Level 1:	AM824 Compound  (0x40)
+	 */
+	if (format[0] != 0x90 || format[1] != 0x40)
+		return -ENXIO;
+
+	/* The entries should be within the response. */
+	if (len < 5 || len < 5 + format[4] * 2)
+		return -EIO;
+
+	return snd_oxfw_stream_parse_format(format, formation);
+}
+
 int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 				enum avc_general_plug_dir dir,
 				struct snd_oxfw_stream_formation *formation)
@@ -504,7 +523,7 @@ int snd_oxfw_stream_get_current_formation(struct snd_oxfw *oxfw,
 			if (len < 3)
 				err = -EIO;
 			else
-				err = snd_oxfw_stream_parse_format(format, formation);
+				err = check_and_parse_format(format, len, formation);
 		}
 
 		kfree(format);
@@ -555,14 +574,6 @@ int snd_oxfw_stream_parse_format(const u8 *format,
 
 	memset(formation, 0, sizeof(struct snd_oxfw_stream_formation));
 
-	/*
-	 * this module can support a hierarchy combination that:
-	 *  Root:	Audio and Music (0x90)
-	 *  Level 1:	AM824 Compound  (0x40)
-	 */
-	if ((format[0] != 0x90) || (format[1] != 0x40))
-		return -ENXIO;
-
 	/* check the sampling rate */
 	for (i = 0; i < ARRAY_SIZE(avc_stream_rate_table); i++) {
 		if (format[2] == avc_stream_rate_table[i])
@@ -664,7 +675,7 @@ assume_stream_formats(struct snd_oxfw *oxfw, enum avc_general_plug_dir dir,
 
 	/* parse and set stream format */
 	eid = 0;
-	err = snd_oxfw_stream_parse_format(buf, &formation);
+	err = check_and_parse_format(buf, *len, &formation);
 	if (err < 0)
 		goto end;
 
@@ -746,7 +757,7 @@ static int fill_stream_formats(struct snd_oxfw *oxfw,
 		}
 
 		/* parse and set stream format */
-		err = snd_oxfw_stream_parse_format(buf, &dummy);
+		err = check_and_parse_format(buf, len, &dummy);
 		if (err < 0)
 			break;
 

-- 
2.34.1


