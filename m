Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797158428;
	b=wt/AcWcxKgFIRQ5zOtlmlUJQgYxa5IaeAEV0QgYB1BHVdG60FyqHE3k14Y+OmdMZkJ7Q
	 Lyh1kuLNgTQQCLDxifRWa1uOe+bXkiU3J7hO4cx0BaJ7t5VSdhDf6AAhpEcgHHUjCB4wV
	 ubZxsFSQbcYOKyBW/Xr7L+Wx/lAxw61PduJxd4T6ZtnMlTI3o/jCgQBddvLRrUD0vh22Z
	 fXzyeXjSYFNouNm2OD4/jdGUObpl1RQDcC8GJWk3G0qc5lXfewUnYaFdfJfKJ7Z72I9pe
	 PhUu4x4UmQ3hoGgzaiKe/rbzJa8szaCXZc0FT65BR+ghnNhxRoj1P+MNiIJgDKb53xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158428;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5L8GMXlPZKoXzOOTDEWRpU4Ljg5ddaNLj2NYHLPw3VY=;
	b=03ZRE4ES34O1ZaFat7VS0Y9b+zLQVYwAZAIcVQ+9wOuW4dVzOH6LB6iI193HuCQn4gg4
	 TrmiCF/2YtVcZUwENXMWU742dJsoajds8E/nKWJJTTnl5KMu9YYSGL3EiSLhCKmAS0oQz
	 /yA33wKDwg0uhI+i0xMzhiQlvTM0dTTfjIs2czbbhgof4MYx3KvhxdNsCN9RrfW3g0bbL
	 hjIr2PUF1TX7vU/Se8SRNm2xH50EW8Mq4JVa+tBBgKLznc5FxLEdPrJ/4qGuC4XaX2TPb
	 MKVEf7HxA4hzh98hw0clWLpn03B4onuui2tpJsyMfPzig32fiA3VpWBqdiRlPfXfQGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H31ZEMtO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF58E606A31D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 10:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H31ZEMtO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797158427;
	b=phf+X+gv3jbOoDRyY4XrZTs2R+70ZDHOYnCC1hG7y7WdGPNVv4KaqSsNMRmIJFVZdKc8
	 PNTuyCUPXOvqgVbcfQ1i495Cga8YzPKOXdNNPxvBdr9BBPeAND1X3RjtRtW/n9ELKpWLb
	 1QeCKotaPYnUFbjNxepnpcXOHzobhgUHyJjhRWEgzSSfjbUn8BPXymJXD8SgMq5R5opZ7
	 Dj5cMcq0QqvF0Rw+FbVcxodCqQHhy1h80Nlx5YSnCAS9l371FeVRM4XBN2ks3BanR1OG6
	 LP0KdmK4590/EDj6whlebsFPokZyWlWQ+8a9HoW+iqLPtj/6s4HzS1vf3Nbb1pikvrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797158427;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5L8GMXlPZKoXzOOTDEWRpU4Ljg5ddaNLj2NYHLPw3VY=;
	b=SxPZMWfhj3RS9kgD4YtLYVjt5QW/YNmXqGfzqvAQWtpZQ38NkfoYlKioOEzyP9Rc428s
	 x7Jdimb6b+273X/fedKX4qSXAbWnhVBT69oKjufAdAbjSQAaNChrvb4znWIq43ZeaIFzq
	 GbYD2iwfQGozNxn3WOAQSn7NH9/htTTvWGd1Ay1u8BP6lbBj9wDO8kolwt8mjB0Hef7Hy
	 2tpxsaQcg4qwB9Drf155840rk/Fp2uk4R0CJiM9pl0yBsRae8E7e8ND9uqboF/P3PS1OY
	 KHbdNjcuPsPEO9rmlSVjlGcpGoBfFQ3J7hfMiBftMQeLeNpGELFTs2wHL6fHU6qpDKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 561CA1F00936;
	Sun, 13 Dec 2026 10:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158427;
	bh=5L8GMXlPZKoXzOOTDEWRpU4Ljg5ddaNLj2NYHLPw3VY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=H31ZEMtO4o8qfFzzqncD7V+9xeD1lJsy0JN1a9SxOmUWH9brlAI0xRcCECTT7JKfl
	 KTMIIgk0Eg4KsEOhp3jOvzSH+1NpLsngWC8aWQZKnM5oWMtSJeQg82ECv5MuG5dbvH
	 NKkVjN1HUj22/tLidbINhJaPY19MoNkxeyE3Dh8QqFyAov6wuHMnCYql9KCJI3JOMp
	 s0P2EHWR1XvwhXCLp5g2LBc/6zAEVWEej/PCB7KQolOwRzhgiABYDPRl4HfUfhRSl9
	 D5l1rL//LskBQ1SMNXKuCiHisOlUVSBJdAYm+G319NpxzB0NHbyGfYbYtEMOY2LbxD
	 AJapZSQOh/2nQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABAF653440;
	Sun, 13 Dec 2026 10:40:26 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 18:40:25 +0800
Subject: [PATCH] ALSA: usx2y: Check the playback descriptors from the
 shared memory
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
Message-Id: <20261213-usx2y-play-desc-v1-1-1882a972a517@gmail.com>
X-B4-Tracking: v=1; b=H4sIABh2HmsC/12Myw6CMBBFf4XM2knsQxb+inExLaMMIZV0hEAI/
 26rO5fnPs4OyllY4drskHkRlVcqYE4NxJ7Sk1G6wmDPtjXWOJx1tRtOI23YsUa8+JaIvQvsPJT
 XlPkh69d4u/9Y5zBwfFdNXQRSxpApxb5G/8Jaw3F8AJ8w2sWaAAAA
X-Change-ID: 20261213-usx2y-play-desc-546aae43be34
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797158424; l=3017;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=dKQ0Ff+z+4jA/h2iZ8ZvfxBw5ITapf3kUBMvONbKazs=;
 b=Ix9LPSRdri+1zKHx/7Oli1WtWYokPYEFFEU3QEMLN0wWnpPwBCc8OnX4unIisifW1IAkYwRt7
 vhHGpwrXmraAn9u6g5lhfKlwYN7LUgoKClGFOglql3c5kx1K7cKHWTE
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

usx2y_hwdep_urb_play_prepare() fills the iso frame descriptors of a
playback URB from the hwdep PCM shared memory, which user space maps
writable. It indexes captured_iso[] with playback_iso_head without a
range check. It checks the length but reads it again for the
descriptor, and it does not check the offset. A process that can open
the hwdep device can make the kernel read past captured_iso[] and
clear memory past the playback buffer.

Read the head, offset and length once, check them, and return -EPIPE
as for a bad length.

Noticed during an LLM-assisted review of a report from a CodeQL-based
static analysis tool. Reproduced in a userspace harness under
AddressSanitizer. Not tested on hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 sound/usb/usx2y/usx2yhwdeppcm.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/sound/usb/usx2y/usx2yhwdeppcm.c b/sound/usb/usx2y/usx2yhwdeppcm.c
index 6bdb578eae0f..d6f688377951 100644
--- a/sound/usb/usx2y/usx2yhwdeppcm.c
+++ b/sound/usb/usx2y/usx2yhwdeppcm.c
@@ -117,20 +117,29 @@ static int usx2y_hwdep_urb_play_prepare(struct snd_usx2y_substream *subs,
 
 	count = 0;
 	for (pack = 0; pack < nr_of_packs(); pack++) {
+		int head = READ_ONCE(shm->playback_iso_head);
+		int offset, length;
+
+		if (head < 0 || head >= ARRAY_SIZE(shm->captured_iso))
+			return -EPIPE;
+		offset = READ_ONCE(shm->captured_iso[head].offset);
+		length = READ_ONCE(shm->captured_iso[head].length);
 		/* calculate the size of a packet */
-		counts = shm->captured_iso[shm->playback_iso_head].length / usx2y->stride;
+		counts = length / usx2y->stride;
 		if (counts < 43 || counts > 50) {
 			dev_err(&usx2y->dev->dev, "should not be here with counts=%i\n", counts);
 			return -EPIPE;
 		}
+		if (offset < 0 || offset > SSS - length)
+			return -EPIPE;
 		/* set up descriptor */
-		urb->iso_frame_desc[pack].offset = shm->captured_iso[shm->playback_iso_head].offset;
-		urb->iso_frame_desc[pack].length = shm->captured_iso[shm->playback_iso_head].length;
+		urb->iso_frame_desc[pack].offset = offset;
+		urb->iso_frame_desc[pack].length = length;
 		if (atomic_read(&subs->state) != STATE_RUNNING)
-			memset((char *)urb->transfer_buffer + urb->iso_frame_desc[pack].offset, 0,
-			       urb->iso_frame_desc[pack].length);
-		if (++shm->playback_iso_head >= ARRAY_SIZE(shm->captured_iso))
-			shm->playback_iso_head = 0;
+			memset((char *)urb->transfer_buffer + offset, 0, length);
+		if (++head >= ARRAY_SIZE(shm->captured_iso))
+			head = 0;
+		shm->playback_iso_head = head;
 		count += counts;
 	}
 	urb->transfer_buffer_length = count * usx2y->stride;

---
base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
change-id: 20261213-usx2y-play-desc-546aae43be34

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


