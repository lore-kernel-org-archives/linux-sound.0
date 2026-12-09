Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801832;
	b=LsQ4Xb2PTLvM1NKD+X3MyFiif9fTr5NdSDwfmFc9BuG6j323H4w+VkAgxBPCevRIAVBA
	 gkGVQKzQR/PtWxAxWsl8NzlF6Op5tqzJw4YFFKPZbZP5kH2DxcyI95my/lrs5NF4Tl0Ov
	 VqmgBiGD1ZKanLN/sxzOhWnC/b+L1E6U+s4Je1+okyLSfAsdMvJpE9FCWLGmJnCasBYN5
	 BzpXl9KYP8SD0MLTbn0QFhBK18YQd7mO7fDjhI1qXP1HafM4Ta1Rp6MBPrKSe3cote25s
	 GOPIdUk/yScN8SkNy+Jdrdzu9/lKACZuuzXtsUL7kvUklf3VwD6N+A5SQOLjh+3S0YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801832;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A44RaicaTlBACLQ3ZDhlqgz8/6g6zaN8XYreEI2LKqc=;
	b=FPTZ3qffiq0ARASEIk4qmdiFXbuP8d7rOhK0Lu1EONTaJ9V3WYy0EL5t2uoKO8oimONN
	 sjcYY8fulCcaIrqfsIYu2dbaI+A4JJfYv70pvgQMFuaQgKKo6h0cZXv7GMYEfmyJA17v7
	 //Rzjrugu3IligyejWNkX+oVqqIHtBcDxpEPpFtOZ7Fx6/XUoxC7SlusNFXt29Zf6huyN
	 yX9QKcXGw/ANL5VKgNLV6Yz79YXibnwjf5fwOyMZvyvTFuBv7BZZgineJzuj7cA5jJ8Fv
	 k9V39LqMa+YgIQraUiaS1TSG+wzIwc+sWAyQutTR3KlzBCwrmqy3Ud3L/pQGdnM3W1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy+m91iJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53594606A334
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 07:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy+m91iJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796801832;
	b=dMj+iv5Sy47xSmSvWphJxP3G2wAvwcYNjjk9G11gyaSKgKfE1Wjp3JwBjCTTnZei1qyg
	 ldrDejyUzZnc2ML7XeZgLICwwDEtxMBVcbHiSPZRizNE2zFon96LCcjI5aCO+zl9QsCH9
	 dIAHcdutQC/ZmeVY1rj5oD/3nggcRkVzfF7yNRApRsVQduWexPXv4Wl6DkWOfZ8nWXkRD
	 bXqKr4nssp8sRG3tuRWo6hmEYnal4CLAmzy2zUTMkfahNdparii/LrmQgzNX4Ey4KiQDy
	 JoU383YD6O1crljdpscgrFdk7rfsvTKR4fv4/9OFfMq7QlJn/Z/KKTCNGMR3y7fr0bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796801832;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A44RaicaTlBACLQ3ZDhlqgz8/6g6zaN8XYreEI2LKqc=;
	b=xisHJnaZ2Omd/pfrcZ2ZVff+bORFOgSZMmWDMdHGA0MJBeK+3o08E0YNDyT3nXJdEYVL
	 xkBFdCEDGhK3mM7SQWv7xCanJ5zPcklDlIwAuc+Z/n5ZR+u3BOtK2Ms6eULdynra/dVH1
	 CBrfgKvgDB0xUIG3xyBFjUyc6TbNuY9HVtyUP9fCYNBsIQCWf9thgGvYQsN4Zcu3LI005
	 mhjSx+V6ePV3Xhd0wu7YtDi7VmkDmwYlTJ9DiatDRJPvU2b4tSIQdsKSvmHGd80bi6kBQ
	 XaUkRbQNzBOzlC1tD6tDfiLlmFvDE6GHQ/RTAHJlZKLA7J38hH0VbHJgTfYS8IRLerg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7540A1F00A04;
	Wed,  9 Dec 2026 07:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801832;
	bh=A44RaicaTlBACLQ3ZDhlqgz8/6g6zaN8XYreEI2LKqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cy+m91iJby/+YrrJ6imYZBHaCIFnb1KwfOqktZpLnMhbkFifq8qg5SGLENViYmLYK
	 11tDQ8oad3qZDP33ZNaPrBmn9GFcERLurl3bEjGpRXUhayj6EiJ9z+n/YvYAwiZw04
	 KIcn4mNAe97SudPCK0HjLPYdCGguUS/1/1X1uQOCvj6yiyA7zKFTr1QG8c/0Qad69P
	 RNHddzzKIxGgLDCszOuoJ1xApeBnv9hFtqjIrvTYWDE8/XituDaFxOVl694NLTijjV
	 u75FNZB5oCGe4DGzhT/6duUiIurI0XpRVrq8b8F0BVE4MkIub7Pcs6pd9fA85cDxuW
	 7Ybpn8fbABYhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0594A51798;
	Wed,  9 Dec 2026 07:37:11 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:37:11 +0800
Subject: [PATCH v7 2/3] ALSA: bebob: bound the stream format entries to the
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
Message-Id: <20261209-firewire-avc-bounds-v7-2-f7676b006292@gmail.com>
References: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
In-Reply-To: <20261209-firewire-avc-bounds-v7-0-f7676b006292@gmail.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796801829; l=1768;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=FI3UaQxPm1j+y1X05gLmR8S2CRl9G6b40n6xN/OzDD0=;
 b=YvG2i+HxI9V7eH5nXPw4AOggYAY4nv7rie+0rixbpgayiNjfRH6hnoMrNCPKI7sSel52uEQVf
 oTFlNlY/z+dAfS8G4cPsD19KqeKidq8IZx+utxfGwua0gCQU+cb+vXq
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

v7: No change.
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


