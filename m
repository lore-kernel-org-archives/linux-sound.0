Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246802;
	b=ICjSv25AF0cfaLATUEjgL+LqZQSK78+gnQokN0nee06bJudXeQUFWattIbIlrXMjEoS0
	 xG9Xv5oPAfUKYYfNyQHSBmcOrC+7xhKrrIVAULylUjmrLPeQahUI1pZ/SeFYzM2XIJm8C
	 7rooYtlAGv5jUViDD7TAMrhaZxPJAneMBFqexnckcz0gm9t+WxRYihhCYpUlf/eMhf4q+
	 pwFc+oDHpCs2ZegxRPB0P/RAxJEe0++KolXwGWeFluDsyDuheec7pAmJATrE8dqwSGB89
	 BZra8sic79A2SrNMqPNUu8ivaHiCiKVeXrIjj6M2qCha9m+Fd8EvOhLFr3GWv8ZUM3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246802;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FRLpIeEmgwEulA8wrs53N/d3aJnHPIv6Ec39VTEBdBI=;
	b=NAowH2Vljws1FXXTTYSrXpYRW8cTXEKmllTlsqbHeee53fFm3hzeul1h0zKt48Cls+Gv
	 6yQhpG4xXFW8K+E9cpGnUQ6kb4GkhgKEdqAaKX7B6f4/X4IFDCFjyuJfibPbys4LRm/4+
	 qxYWUeacWkUnL0C9vOrDSRz/HaZBs3kSlpyWoJyzlj78N+8RAhjecuHbFFvLuPMuoR7/V
	 o+x0rYP5EClrXUNLosyKNzjvbQcQ/7QNY9zw7ka8kpTnj0frAiL7BisyGSIW/WdUmWgEi
	 KeS9E6uK1FpYyni/qvwd31sJajRqS3eucgUGGjLts4LIHj1UtC6orwZueW4kIcvB7sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6cGhjIZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7634A606A33F
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6cGhjIZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797246802;
	b=26A1HPQpidKpg2vXQST2iYDH5TsBeXBw3q4wJp0yPJfNNq0HseuG0cJewTh2/RVLc51m
	 cjEs0xBEwrMAaFi/LaS0bn4upT82w/Z2C3Z5vS3dYTJYwK5DjJQcuChHvug7w5ug42xD5
	 am8yBIeKG1PshhoMOGNVNxTk4XfwCff2NHrfVU3lyu9pK3u+SarwxyY1dvdyFU/9ZJYmx
	 WkDEhGRUGiC+CNiQ74tYpl3WvXVyVpEgilUIuFPZgiFFtEJIutaL+kaOY3UUK5c2fe/nb
	 cYkxcoI4m/yHBm9bVhAvRupQhKrCRA+zY8e3Z0NvKEvdAiTxdb9FW6hvirTXjTTB/4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246802;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FRLpIeEmgwEulA8wrs53N/d3aJnHPIv6Ec39VTEBdBI=;
	b=y0q9mstMeZqJwRJhfkei0YfUOUpIR3mGEK0gATdiwX2WnMpGf0CNQuYy4dja6KFpBDVt
	 pCLHqbBhO7BnebPGViAyRDMiK/C7PBJEu3vZ1EZDJztaaHS+7TDWIvL8NWtdh2od9D/L4
	 BTHBEdiBU7ViksOwDVlVMmsaCEedXJtUQwNOfyILvWNAEi1Qdf91iaY6bck2KYkqoCPsh
	 MDvksvI04TZzgQI3iuKoIql46RneIEh63rha8rLp6EIpGU5qW+BaxM3v1rMkOxy5A8s32
	 vFQ/blZyrBmvf+oXz7tXRCm80Jze/XowiDzK9LwVr+v0hSrKnAY8e4IeA+FgU0NQjDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B998E1F00936;
	Mon, 14 Dec 2026 11:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246802;
	bh=FRLpIeEmgwEulA8wrs53N/d3aJnHPIv6Ec39VTEBdBI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=I6cGhjIZkPwe7FvP6u5IiUBZCPgNAPDFKeIwvu0cRZeks5JW5CmLvmAUDiR8vFrJZ
	 jkoayUdckHdjkpJ64Ssy6gHk9+I1CsB1YNcBxcy2VcwskEejnCklH2ln67WhuG+Mi7
	 G862olRKAlafDqmcLtaJKCtjGgXpaQrzkWmQkC/OlDohCEasiRy+d4G/VSDyiZe2O2
	 VIjgsJgPxPPdKpqxtzKfCW+JuOQu0LbR7zlq6sZRzklI+MMX7mS4OQOpawTvkj9+MA
	 Z0WZuMpn+v8jEjVDSy/etN6y/k2anSJNasI1c1kSIVqg7t5kBsvGzTXxDfuh4QkH2g
	 Bd0qviFo8qpfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1669853B16;
	Mon, 14 Dec 2026 11:13:21 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 19:13:12 +0800
Subject: [PATCH] ALSA: usx2y: Submit the playback URB in hwdep PCM mode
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
Message-Id: <20261214-usx2y-hwdep-play-submit-v1-1-d0d465a4a1f2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEfPH2sC/3WMQQrCMBBFr1Jm7YAJpYJXEReTZDQjGkOm1ZbSu
 5vo2uX7vP9WUC7CCsduhcIvUXmmCmbXgY+UrowSKoPd28FY0+Oks10wvgNnzHdaUCf3kBEtDcE
 eAnEfDNR3LnyR+Vs+nX9czRv7seWa4UgZXaHkY5v+hZsG2/YB8CZ7S6oAAAA=
X-Change-ID: 20261214-usx2y-hwdep-play-submit-2a6d27dae4d1
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797246792; l=1580;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=9FytNNJx1g5Ckqan+aJtQCloEqKvlBbHbNHnG3WYeBA=;
 b=wPppcJyjHuTuyWIdWthGZtoj0FAzotfKV1LBfmJbj+8wJRqzSg5SqkWFfVngtxY1l/ywy4hSl
 Kr2LUJJUa/EBs9SBUCOU7vXkEyZ3h/6QmJK4ovOydDyJbX81ffIWvGf
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

Commit a829dd5b3840 ("ALSA: usx2y: Coding style fixes") split the
prepare and submit check in usx2y_usbpcm_usbframe_complete() into two
checks. Both checks prepare the playback URB, so the URB is never
submitted. In the hwdep PCM mode, playback then never starts. The
playback prepare waits until a URB error stops the streams, for example
on unplug.

Submit the URB after preparing it, as the code did before that commit.

Noticed during an LLM-assisted review of
usx2y_usbpcm_usbframe_complete(). Reproduced in a userspace harness.
Not tested on hardware.

Fixes: a829dd5b3840 ("ALSA: usx2y: Coding style fixes")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 sound/usb/usx2y/usx2yhwdeppcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/usx2y/usx2yhwdeppcm.c b/sound/usb/usx2y/usx2yhwdeppcm.c
index d6f688377951..8bc4b5cac408 100644
--- a/sound/usb/usx2y/usx2yhwdeppcm.c
+++ b/sound/usb/usx2y/usx2yhwdeppcm.c
@@ -202,7 +202,7 @@ static int usx2y_usbpcm_usbframe_complete(struct snd_usx2y_substream *capsubs,
 		err = usx2y_hwdep_urb_play_prepare(playbacksubs, urb);
 		if (err)
 			return err;
-		err = usx2y_hwdep_urb_play_prepare(playbacksubs, urb);
+		err = usx2y_urb_submit(playbacksubs, urb, frame);
 		if (err)
 			return err;
 	}

---
base-commit: e6dbeaf573d11043052c0ea0dbfeb47885263aef
change-id: 20261214-usx2y-hwdep-play-submit-2a6d27dae4d1

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


