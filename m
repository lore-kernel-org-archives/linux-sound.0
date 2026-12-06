Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796553057;
	b=RBsZIQub12LLslrS5/8bTeVQYxDlc8gRui98sJqys0pN4JCVsn8JZVneJLGFokP+VzQH
	 MFbURuBIfR/tdtH7ySFRpnDt74BAgcTS4L5CKE8C4mkYtaLkAj+ufpJUzA/KhHihICDZb
	 C/SE+t8aeasfUmaEp0L6RZEI+c/SZHAPBRYLGPI2DpHHrIR9VfRLncA8T1Qq6MwvvO9j/
	 efjRz8HShElZHlJAX+8HTs6p8oVe3HLIb8y8WpOhu1pHMzTAlOaf9fsJ8AstyXEh6ObKd
	 t1AoVnioWajH/0XvFOkd+VwuqPaTkvUNyyZGIjygxjnk4fmexdZ/XlO1rlwVCBih5SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553057;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9RV3ukNYYhrMSob6Esval/L+SH9ZfK9wVxCGs+SZ5bo=;
	b=2pCnK0G/wBzeIKdWfyxJNYcHtN2IsJHDlr78Gr6np/k2SDoYTLDHCCS/qpExv9gTBzVz
	 eiClmvDgTmCbqMXxZGlvdzmyG4XmJbOyobruiqIFUmOCPmNFbsYOFUoJKD2MWt+r7rl6Y
	 pGnTkYIdUbMU3MMJeSe0w00NtIqS2j2LJMnmVt905coxGMEFXaGvCuLxnt0TRga9aXmQA
	 mqfSCJVVnjSXDK+DeconJ6vPkD80S6FYDiQLDufA0aTH9Hsj2cKnmHGNYcwDnKiXJClD/
	 FjgxnmZ5r1iOWTOcU9IkQ/+1uVqyDS+cCXJgUurpubWYSuimJAWkxvJo5y4NbiD4yEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmJAz1x7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A79D606A324
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 10:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmJAz1x7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796553057;
	b=XufI2SOh1L0PwFdpXX9EHhLYoMetgxMP5Paf+jrFd82BVQp15m88hEGMzeirT8+A6ess
	 oU3yaGpGqKJLz0AWNOQb8ZnUjPSC8fI3G9hxsQVe9RQEFxq4xzvP9CjnLjqClq3qv5hKF
	 V493g457IRClveHtXiKR05gTIbkg92tzVYYhqfbH5JMWOpDEbTS5E050YdEFoLo4YzoWT
	 Zj/KjskuUTdKMk+t0mIMznsjxgavQo/Yh8B0unIyQ92tSv8879MsPVGjk+kSkkIIAcqSG
	 +wo8Q/4L6JeAYQJNwYIgEQXygMe8ScGRp6FCdi+v5znsf9YsHDJKCzXBZV1fqpy0Ivw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796553057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9RV3ukNYYhrMSob6Esval/L+SH9ZfK9wVxCGs+SZ5bo=;
	b=jwSE9nciBDTLlb3TxkhsWZed+6gE85nwyKlnyy3L1rPb8uOWdPPD1xuq73wOG1nolwUg
	 JPKwgWigybRGY8eQfuj+KnqKBaSHZ7l+Ei04+SUCMOqvHasnaJzqeE9hMekFvnAjUFSXL
	 NfQ2GXYgwqUbmYx43szRCf4+/uvacUqzV8OMir/3kYM855oNFiRWMQgDYREg1qgfqmn0G
	 hpwD1fTVTaMf0b4NN2MLkrtnrzW2iSkNud/0NLuj+BEDEGOyz+P/f68k1lPYBVYnFKt+v
	 Iw3ho6nH7zhC6WOtn9OqKX8QnVbG0H/y75VJ9kcUVCqlVFpVo82O/VDsh1TEQOdRDLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4288B1F00A07;
	Sun,  6 Dec 2026 10:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796553057;
	bh=9RV3ukNYYhrMSob6Esval/L+SH9ZfK9wVxCGs+SZ5bo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TmJAz1x7o6NHOd1rGJhwHZWhJpCbVNckf+x4dZTpnrXnXjFKxgR0Yj/1iLLdWRkLa
	 IhF7a4OCLb1HM0p1j52qmkmm6XV0YI49YJfPlv1GdOsVWeImcIwQo+tFbeAvWsH4O0
	 HZ6DPBesm/UGCQSPmOqQQZxE1BzCrmLa7RbyTOfBFXyp118uceOmVZt8qSvfE5ewrK
	 SoE8ryKaXBC0kZNb4Eh2sTAdXOGJ4TtyeYhHX5EM3VsBdwS6iDLxrqM3Dh96g5VRUf
	 7cO12LEW9ONsfSZUIR+4a2fYOVO/jiKLae61mpeL7+//4JnHqM6Dbx6wUhlTNQf0nj
	 X/J33WSc1UCZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C37B450705;
	Sun,  6 Dec 2026 10:30:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 18:30:56 +0800
Subject: [PATCH v5 2/3] ALSA: bebob: bound the stream format entries to the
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
Message-Id: <20261206-firewire-avc-bounds-v5-2-90b1f7e5ac3d@gmail.com>
References: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
In-Reply-To: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, Takashi Iwai <tiwai@suse.com>, 
 Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796553054; l=1823;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=mLAuIV4tJ+j9UyyNU4b6zZNN8lvx5MNw2S7jRaVlPr0=;
 b=YqHKeEAoQhw2CkIZ8gNSDt/IuqWMgNbWE/AyGb9SXj4Mh4QLdv5Hs8MHvTFZrak+nQgTRzw5d
 0PDHXWj/KqlAXjHn+Tznq/AMwCNHIkbyiSOLRh+GKv1aJz9PAPQNlYA
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

parse_stream_formation() takes the number of two-byte entries of a
stream format from buf[4]. It ignores its len argument. A count of 62
or more can read past the 128-byte buffer. A smaller count can still
read bytes that are not part of the response.

Return -EIO when the response ends before the entry count or when the
entries do not fit into it.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: eb7b3a056cd8 ("ALSA: bebob: Add commands and connections/streams management")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v5: Check the length before reading the header, as Sashiko suggested.
---
 sound/firewire/bebob/bebob_stream.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/bebob_stream.c
index 5850357cb3da..0cf6304028c7 100644
--- a/sound/firewire/bebob/bebob_stream.c
+++ b/sound/firewire/bebob/bebob_stream.c
@@ -714,6 +714,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
 {
 	unsigned int i, e, channels, format;
 
+	/* The response should hold the header and the entry count. */
+	if (len < 5)
+		return -EIO;
+
 	/*
 	 * this module can support a hierarchy combination that:
 	 *  Root:	Audio and Music (0x90)
@@ -730,6 +734,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
 	if (i == ARRAY_SIZE(bridgeco_freq_table))
 		return -ENOSYS;
 
+	/* The entries should be within the response. */
+	if (len < 5 + buf[4] * 2)
+		return -EIO;
+
 	/* Avoid double count by different entries for the same rate. */
 	memset(&formation[i], 0, sizeof(struct snd_bebob_stream_formation));
 

-- 
2.34.1


