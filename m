Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565549;
	b=WkLsJC+mWg8prilJ9VJ+dfzoCObuVPbFvGaXELlg9nYefphiqzwBPHrmS4aJbLZygTPV
	 ljAGByaRYlLsm6txCeiP6vIRTYQKRa0nqrh7rAEMgE2r9FMZYptLFUERx1yJxJUyXjrCi
	 jHC9vbumquEbDNGxViZg4LmRtrzLkWNX8GfUElNDItMCi+Hbm86B0c+fummJ74VOXnGXD
	 5BLQCcT2s5lWJpELbDG8OgweJV7VSzxXEv8jzsBCeleD38f1tkzGnhuf+U+HpTg4GkqGR
	 Q1tCa/mppF2xkak4uYLXrOisAUpZ5cWK3/GSpVwmOnZ2eOVOrM8gqeKweB2BYUCG0Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SWlXQ+tMwQPUfyJz/L8AZLrgVqvIGRYepipjMcRR9aI=;
	b=n8r+Ji7LdSdSMQyD6BVE+6MNlXkeOX2K8ZjI4xywhO8qo69zxd/1R0zSgHfJmlq8Qh0r
	 /F0CDnAOGuo9GTOEadcoPf4mYYtSj9sx8YmNV/lblE81xDFokC+0/vAMfnZ7j1YJi8oao
	 pDSdWnDieazb9ePMSNKlQrAnWe2YBUIkZsy3ibspmmHZj27jKHbQtRSQfVVDrW3NuyaEP
	 xonVFzDl0hTQWzPBt1oijsaaYTFI1pV8gURaEjVl7xIZalzc+uiQHA0ERelkXtKrgb6Pu
	 GHGIWjBPcm6ih64SCCylrBBRnfGtR/R2tcSkwQfF6Tj6/p+pOKu1vnTksyUOE45y1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IN3+1EwJ;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96533606A31D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 03:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96533606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IN3+1EwJ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f560026eb6so982475ad.1
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 19:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565548; x=1798170348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWlXQ+tMwQPUfyJz/L8AZLrgVqvIGRYepipjMcRR9aI=;
        b=IN3+1EwJsUIYu6vK9381kDlXDDcemWFo0YKiCjCzIvbxTAwJQeKlut0/deV71WXvNo
         hZiG9WYFxvxcnZ/EmFZNW8Tw0dicB+3ssJbjalmRGvnviDCxNyY8dflY6F1UOn1zA2qh
         yRPcu+kYjqd0BfWNeoQsT8z8ZVyto+o7dYwFsF6EGi6P2mC//v/g78FotU0hPOF9AG8Y
         zk5zqPWQYR2VTDBxVFr0V77c4K0RjJoosVDJSqN94TMtEmBUsn3vPfif8KbMPsEyOPWP
         i1MeZuKb3Txbn5HmprX/BKHZ/9kX7CQ9PtPSqKHzh4AbKLw2P4+5TejUwfTVNimtcyaw
         n0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565548; x=1798170348;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWlXQ+tMwQPUfyJz/L8AZLrgVqvIGRYepipjMcRR9aI=;
        b=zCdEW6P+PMAjked+pr+w5osELmGZZuAXDtdWvJL4rNljlnkQtnNp/ARikMT9gFpBpa
         sRKeqLBHA0YINAFqL/fZjXI1NKpJ3ID8WdrRle4PPHq3KOYG8UQg+wTOTLL/q82J4HGj
         V2nAwjtV2nx2wg1mtIohv6rdoZhGB1w0DLHQR2XMB9FfPtFAFoGmQhY2PItHcr+Oa7vM
         xQqadjO0hxNrDlwRqsu4x2wM0LXWusHtdM7wFp7sHAbiFCuStFh1Q+tYkI7GVQRsgVDC
         OFRNiIi7n5Q9s7c9UtrDQZ7DI+uZB1kBQybbUbaPh2sj0zeNG7pgR/mlOreWg2HBs0Jx
         DI0g==
X-Gm-Message-State: AB4q+uEZKB3ei+LHf4KUFHx/f0xptHwChcGek2kAijFjLmqzw7vHUKAF
	zC9yLnlJHpdKuBB+XNAQQz1UXxeMVNNT475Z7UzvymLVwDeAS5nS6EBW
X-Gm-Gg: AZFdTZcY0CqVTMD0qy0hcvMiu6HCKjSEIn+zVfen6BhjUUG1LQYiJkpp5EOoiLzPW+A
	8Ap9hZt/rinl3iwHHsmNRcS4Bh+59u6hGU+Ca5EWa9aGHmZPgsnZrBYZnPOZ8eD25bEjV7Ob5kF
	PsAKbMT279+b8P5VbzGW/eWbYHRoHxd3jRuwQVNErrjF5kgCtZVWEsxAs/soHMbkNVf1PGXxS5L
	K8yRjUT/HGFJ2BdSO2GjiOPubNbSSiIFbiFUAcZ2bb0wsmrldCrzZGZF3XeITXLq9/o0GUwXj58
	j6YR/thyMf6q+g2Vpmq8oDc7zItaT1sjOTp3c04915+cwKctFaFXSW+/xARU2xKB7aYFUTeboqV
	zpnY/HBrVhrIIApUM6QXbmXnb4HCTv+cTeDdzH8qJW8PDzDnQ8S+qxfgh3Ms+x6jvu2HNtHp1ci
	BP5B9jY1jNYk6DNbqfOcIlJwVjRO4gfC8sjazfmVOKbVxpv8VQOdNkYw20Xjw+FYIDzY3jTTmvC
	6Me7J5byqsoPRR2dU9OdrTRdqw7xqCrc7lLGFR7K+loSNzfZAt4jxaR9Q2WtT1K+qStP2RG6Li9
	VpLPyWSsTAmFg5150Yir5fE7xcuI9gd+O/7CSnOmVJ2W9SV2eo9C2OU987/66EjEMMCMhVsC7Rq
	DVHkVsHgU0qdeAQvZsdCEorm2fz4x7Dj///DRINb+1uJlZVA5RnpZtXgczA==
X-Received: by 2002:a17:902:cecc:b0:2e9:6468:2005 with SMTP id d9443c01a7336-2f548c72661mr60567125ad.2.1797565547591;
        Thu, 17 Dec 2026 19:45:47 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm58394355ad.40.2026.12.17.19.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:45:47 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: pcm: Don't start a linked stream alone at drain
Date: Fri, 18 Dec 2026 12:45:34 +0900
Message-ID: <20261218034534.135592-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

snd_pcm_do_drain_init() starts a playback stream that is still
PREPARED and has data queued. It calls snd_pcm_do_start() for that
stream only, also when the stream is linked.

Drivers that support the synchronized start, such as HD-audio, walk
the whole group in their trigger callback and start every linked
stream of the card. The core moves only the drained stream to
DRAINING, so a linked capture stream stays PREPARED while its hardware
runs, and once it is unlinked the stop at the end of the drain no
longer reaches it. The core then allows on that stream what is only
safe on a stopped one: a hw_params call with a bigger buffer can
free the DMA buffer while the stream is running.

Don't start a linked stream from drain and handle it like a prepared
stream without data. Linked streams then have to be started
explicitly, through the group action, which keeps the state of all
members consistent. An application that drains linked streams without
starting them now drops the queued data instead of playing it.

I reproduced the problem in QEMU with the emulated intel-hda device and
no IOMMU: the device kept writing into the freed pages. I can share the
reproducer privately. With this patch the drain does not start the
controller and nothing is overwritten.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 sound/core/pcm_native.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 50239b76960..7aecca365cf 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2181,7 +2181,8 @@ static int snd_pcm_do_drain_init(struct snd_pcm_substream *substream,
 		switch (runtime->state) {
 		case SNDRV_PCM_STATE_PREPARED:
 			/* start playback stream if possible */
-			if (! snd_pcm_playback_empty(substream)) {
+			if (!snd_pcm_playback_empty(substream) &&
+			    !snd_pcm_stream_linked(substream)) {
 				snd_pcm_do_start(substream, SNDRV_PCM_STATE_DRAINING);
 				snd_pcm_post_start(substream, SNDRV_PCM_STATE_DRAINING);
 			} else {
-- 
2.47.3

